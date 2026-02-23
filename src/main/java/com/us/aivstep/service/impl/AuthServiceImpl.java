package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.EMAIL_ALREADY_EXISTS;
import static com.us.aivstep.constant.Message.FULLNAME_ALREADY_EXISTS;
import static com.us.aivstep.constant.Message.INVALID_CREDENTIALS;
import static com.us.aivstep.constant.Message.INVALID_REFRESH_TOKEN;
import static com.us.aivstep.constant.Message.REFRESH_TOKEN_EXPIRED;
import static com.us.aivstep.constant.Message.USER_UNVERIFIED_EXPIRED;
import static com.us.aivstep.constant.Message.USER_UNVERIFIED_NOT_EXPIRED;
import static com.us.aivstep.constant.Message.VERIFICATION_CODE_NOT_FOUND;

import com.us.aivstep.configs.JwtUtil;
import com.us.aivstep.dto.auth.LoginRequest;
import com.us.aivstep.dto.auth.LoginResult;
import com.us.aivstep.dto.auth.RegisterRequest;
import com.us.aivstep.dto.auth.TokenResponse;
import com.us.aivstep.dto.auth.UserResponse;
import com.us.aivstep.dto.user.UserProfileResponse;
import com.us.aivstep.entity.User;
import com.us.aivstep.enums.user.ERole;
import com.us.aivstep.enums.user.EStatus;
import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.AuthService;
import com.us.aivstep.service.UserService;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.ExpiredJwtException;
import java.time.Instant;
import java.util.Date;
import org.apache.commons.lang3.RandomStringUtils;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class AuthServiceImpl implements AuthService {
    private final UserRepository userRepo;
    private final PasswordEncoder encoder;
    private final JwtUtil jwtUtil;
    private final UserService userService;
    private final MailServiceImpl mailService;

    private final static String BE_URL = "http://194.233.77.39:8080/";

    public AuthServiceImpl(UserRepository userRepo, PasswordEncoder encoder, JwtUtil jwtUtil, UserService userService,
                           MailServiceImpl mailService) {
        this.userRepo = userRepo;
        this.encoder = encoder;
        this.jwtUtil = jwtUtil;
        this.userService = userService;
        this.mailService = mailService;
    }

    public UserResponse register(RegisterRequest req) {
        if (userRepo.findByFullname(req.getFullname()).isPresent()) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, FULLNAME_ALREADY_EXISTS);
        }
        if (userRepo.findByEmail(req.getEmail()).isPresent()) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, EMAIL_ALREADY_EXISTS);
        }
        User user = User.builder()
            .fullname(req.getFullname())
            .email(req.getEmail())
            .phone(req.getPhone())
            .password(encoder.encode(req.getPassword()))
            .role(ERole.USER)
            .status(EStatus.UNVERIFIED)
            .verificationCode(RandomStringUtils.randomAlphanumeric(49))
            .build();
        user = userRepo.save(user);


        mailService.sendEmail(req.getEmail(),
            "Xác minh email của bạn cho VSER",
            geneVerificationMailBody(req.getFullname(), BE_URL + user.getVerificationCode(),
                "",
                "",
                user.getCreatedAt()
            )
        );

        return UserResponse.fromEntity(user);
    }

    public LoginResult login(LoginRequest req) {
        User user = userRepo.findByEmail(req.getEmail())
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.UNAUTHORIZED, INVALID_CREDENTIALS));

        if (!encoder.matches(req.getPassword(), user.getPassword())) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, INVALID_CREDENTIALS);
        }

        if (EStatus.UNVERIFIED.equals(user.getStatus())) {
            if(Date.from(Instant.now()).equals(user.getCreatedAt()))
                throw new ResponseStatusException(HttpStatus.valueOf(405), USER_UNVERIFIED_NOT_EXPIRED);
            else
                throw new ResponseStatusException(HttpStatus.valueOf(406), USER_UNVERIFIED_EXPIRED);
        }

        String accessToken = jwtUtil.generateAccessToken(user.getEmail(), user.getRole().toString());
        String refreshToken = jwtUtil.generateRefreshToken(user.getEmail(), user.getRole().toString());

        user.setLastLogin(Instant.now());
        userRepo.save(user);

        // Get user profile
        UserProfileResponse userProfile = userService.getProfile(user.getId());

        return new LoginResult(accessToken, refreshToken, userProfile);
    }

    public TokenResponse refreshToken(String refreshToken) {
        try {
            Claims claims = jwtUtil.parseToken(refreshToken);
            String email = claims.getSubject();
            String role = claims.get("role", String.class);

            String newAccess = jwtUtil.generateAccessToken(email, role);

            return new TokenResponse(newAccess);
        } catch (ExpiredJwtException ex) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, REFRESH_TOKEN_EXPIRED);
        } catch (Exception ex) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, INVALID_REFRESH_TOKEN);
        }
    }

    @Override
    public void verification(String code) {
        User user = userRepo.findByVerificationCode(code)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, VERIFICATION_CODE_NOT_FOUND));

        if (Date.from(Instant.now()).equals(user.getCreatedAt())) {
            user.setStatus(EStatus.ACTIVE);
            user.setVerificationCode(null);
            user.setUpdatedAt(Date.from(Instant.now()));

            userRepo.save(user);
        } else
            throw new ResponseStatusException(HttpStatus.valueOf(406), USER_UNVERIFIED_EXPIRED);
    }

    private String geneVerificationMailBody(String fullname, String verifyUrl, String helpUrl, String privacyUrl, Date expireTime) {
        return """
            <!DOCTYPE html>
            <html lang="vi">
            
            <head>
                <meta charset="UTF-8" />
                <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                <meta http-equiv="X-UA-Compatible" content="IE=edge" />
                <title>Xác minh email – VSER</title>
                <style>
                    * {
                        margin: 0;
                        padding: 0;
                        box-sizing: border-box;
                    }
            
                    body {
                        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Arial, sans-serif;
                        background: #e8f4fd;
                        -webkit-text-size-adjust: 100%;
                    }
            
                    table {
                        border-collapse: collapse;
                    }
            
                    img {
                        border: 0;
                        display: block;
                    }
            
                    a {
                        text-decoration: none;
                    }
            
                    @media only screen and (max-width:580px) {
                        .wrap {
                            padding: 24px 12px !important;
                        }
            
                        .card {
                            padding: 32px 24px 36px !important;
                        }
            
                        .logo {
                            width: 52px !important;
                            height: 52px !important;
                        }
            
                        .cta-td {
                            padding: 14px 36px !important;
                            font-size: 15px !important;
                        }
                    }
                </style>
            </head>
            
            <body style="margin:0;padding:0;background:#e8f4fd;">
            
                <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#e8f4fd;">
                    <tr>
                        <td class="wrap" align="center" style="padding:48px 16px;">
            
                            <table role="presentation" width="560" cellpadding="0" cellspacing="0"
                                style="max-width:560px;width:100%;">
            
                                <tr>
                                    <td style="border-radius:16px 16px 0 0;overflow:hidden;
                             background:linear-gradient(135deg,#1e40af 0%,#3b82f6 40%,#06b6d4 75%,#a855f7 100%);">
            
                                        <table role="presentation" width="100%" cellpadding="0" cellspacing="0">
                                            <tr>
                                                <td align="center" style="padding:40px 40px 44px;">
                                                    <div style="display:inline-block;background:rgba(255,255,255,0.95);
                                      border-radius:50%;padding:14px;
                                      box-shadow:0 8px 32px rgba(0,0,0,0.20),0 0 0 4px rgba(255,255,255,0.3);
                                      margin-bottom:20px;">
                                                        <img src="https://res.cloudinary.com/dszu0fyxg/image/upload/v1771836689/logo_rarzsz.png"
                                                            alt="VSER" width="72" height="72"
                                                            style="width:72px;height:72px;display:block;" />
                                                    </div>
                                                    <p style="color:#fff;font-size:11px;font-weight:500;
                                     letter-spacing:4px;text-transform:uppercase;
                                     margin:0 0 6px;opacity:0.75;">Xác minh tài khoản</p>
                                                    <p style="color:#fff;font-size:28px;font-weight:800;
                                     letter-spacing:0.5px;margin:0;line-height:1.2;">
                                                        Xác nhận email của bạn
                                                    </p>
                                                </td>
                                            </tr>
                                        </table>
            
                                    </td>
                                </tr>
            
                                <tr>
                                    <td class="card" style="background:#ffffff;
                           padding:44px 52px 48px;
                           border-left:1px solid rgba(59,130,246,0.12);
                           border-right:1px solid rgba(59,130,246,0.12);
                           border-bottom:none;
                           box-shadow:0 4px 0 rgba(30,64,175,0.06);">
            
                                        <p style="font-size:15px;color:#111827;margin:0 0 8px;">
                                            Xin chào <strong>""" + " " + fullname + """
                                        </strong>,
                                        </p>
                                        <p style="font-size:14.5px;color:#6b7280;line-height:1.75;margin:0 0 36px;">
                                            Cảm ơn bạn đã đăng ký <strong style="color:#1d4ed8;">VSER</strong> — nền tảng luyện thi
                                            VSTEP &amp; FLYERS cùng AI. Vui lòng xác minh địa chỉ email để kích hoạt tài khoản.
                                        </p>
            
                                        <table role="presentation" cellpadding="0" cellspacing="0" style="margin:0 auto 40px;">
                                            <tr>
                                                <td class="cta-td" align="center" style="background:linear-gradient(135deg,#2563eb 0%,#06b6d4 100%);
                                 border-radius:10px;
                                 box-shadow:0 6px 24px rgba(37,99,235,0.40);
                                 padding:16px 52px;
                                 font-size:16px;font-weight:700;color:#ffffff;
                                 letter-spacing:0.2px;white-space:nowrap;">
                                                    <a href=\"""" + verifyUrl + """
                                                \" style="color:#ffffff;text-decoration:none;font-size:16px;
                                               font-weight:700;white-space:nowrap;">
                                                                    Xác minh địa chỉ Email &nbsp;→
                                                                </a>
                                                            </td>
                                                        </tr>
                                                    </table>
            
                                                    <!-- Divider -->
                                                    <table role="presentation" width="100%" cellpadding="0" cellspacing="0">
                                                        <tr>
                                                            <td style="border-top:1px solid #f1f5f9;padding-bottom:24px;"></td>
                                                        </tr>
                                                    </table>
            
                                                    <!-- Fallback -->
                                                    <p style="font-size:13px;color:#6b7280;margin:0 0 8px;">
                                                        Hoặc, bạn có thể dán liên kết sau vào trình duyệt:
                                                    </p>
                                                    <p style="font-size:12px;word-break:break-all;
                                           color:#2563eb;background:#eff6ff;
                                           border:1px solid #bfdbfe;border-radius:8px;
                                           padding:11px 14px;margin:0 0 28px;line-height:1.6;">
                                                        <a href=\" """ + verifyUrl + """  
                                                                \" style="color:#2563eb;">\" """ + verifyUrl + """ 
                                        \" </a>
                                        </p>
            
                                        <p style="font-size:13px;color:#9ca3af;line-height:1.7;margin:0;">
                                            Liên kết này sẽ hết hạn sau <strong style="color:#374151;"> """ + expireTime.toString() + """
                                            </strong>.
                                            Nếu bạn không thực hiện yêu cầu này, vui lòng bỏ qua email này.
                                        </p>
                                    </td>
                                </tr>
            
                                <!-- ── FOOTER ── -->
                                <tr>
                                    <td style="background:#1e293b;border-radius:0 0 16px 16px;padding:22px 32px;
                           border-left:1px solid rgba(59,130,246,0.12);
                           border-right:1px solid rgba(59,130,246,0.12);
                           border-bottom:1px solid rgba(59,130,246,0.12);
                           box-shadow:0 16px 48px rgba(30,64,175,0.09);">
                                        <table role="presentation" width="100%" cellpadding="0" cellspacing="0">
                                            <tr>
                                                <td>
                                                    <p style="font-size:12px;color:rgba(255,255,255,0.5);margin:0 0 4px;">
                                                        © 2025 VSER. All rights reserved.
                                                    </p>
                                                    <p style="font-size:11px;color:rgba(255,255,255,0.35);margin:0;">VSTEP &amp;
                                                        FLYERS · AI-powered English Learning</p>
                                                </td>
                                                <td align="right">
                                                    <a href=\"""" + helpUrl + """
                                                        \" style="font-size:11px;color:rgba(255,255,255,0.45);margin-left:14px;">Hỗ
                                                        trợ</a>
                                                    <a href=\"""" + privacyUrl + """
                                                        \" style="font-size:11px;color:rgba(255,255,255,0.45);margin-left:14px;">Quyền
                                                        riêng tư</a>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
            
                            </table>
            
                        </td>
                    </tr>
                </table>
            
            </body>
            
            </html>
            """;
    }
}
