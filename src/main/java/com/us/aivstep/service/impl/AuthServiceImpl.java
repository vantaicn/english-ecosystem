package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.EMAIL_ALREADY_EXISTS;
import static com.us.aivstep.constant.Message.FULLNAME_ALREADY_EXISTS;
import static com.us.aivstep.constant.Message.INVALID_CREDENTIALS;
import static com.us.aivstep.constant.Message.INVALID_REFRESH_TOKEN;
import static com.us.aivstep.constant.Message.REFRESH_TOKEN_EXPIRED;
import static com.us.aivstep.constant.Message.USER_NOT_FOUND;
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
import com.us.aivstep.service.MailService;
import com.us.aivstep.service.UserService;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.ExpiredJwtException;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;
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
    private final MailService mailService;

    private final static String VERIFICATION_URL = "http://194.233.77.39:8080/api/v1/auth/";

    public AuthServiceImpl(UserRepository userRepo, PasswordEncoder encoder, JwtUtil jwtUtil, UserService userService,
                           MailService mailService) {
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
            "verification",
            "Xác minh email của bạn cho VSER",
            geneVerificationMailBody(req.getFullname(), VERIFICATION_URL + user.getVerificationCode(),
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

        ZoneId zone = ZoneId.systemDefault();
        LocalDate createdDate = user.getCreatedAt().toInstant().atZone(zone).toLocalDate();
        if (LocalDate.now(zone).equals(createdDate)) {
            user.setStatus(EStatus.ACTIVE);
            user.setVerificationCode(null);
            user.setUpdatedAt(Date.from(Instant.now()));

            userRepo.save(user);
        } else
            throw new ResponseStatusException(HttpStatus.valueOf(406), USER_UNVERIFIED_EXPIRED);
    }

    @Override
    public void forgotPassword(String email) {
        User user = userRepo.findByEmail(email)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, USER_NOT_FOUND));

        String newPassword = RandomStringUtils.randomAlphanumeric(20);

        user.setPassword(encoder.encode(newPassword));
        userRepo.save(user);

        mailService.sendEmail(user.getEmail(),
            "new password",
            "Mật khẩu mới cho tài khoản VSER",
            geneForgotPasswordMailBody(user.getEmail(), user.getEmail(),
                "",
                "",
                newPassword
            )
        );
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

    private String geneForgotPasswordMailBody(String email, String fullname, String helpUrl, String privacyUrl, String newPassword) {
        return """
            <!DOCTYPE html>
            <html lang="vi">
            
            <head>
                <meta charset="UTF-8" />
                <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                <meta http-equiv="X-UA-Compatible" content="IE=edge" />
                <title>Đặt lại mật khẩu – VSER</title>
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
            
                    /* ── Password reveal widget ── */
                    .pwd-box {
                        background: #f8fafc;
                        border: 1.5px solid #bfdbfe;
                        border-radius: 10px;
                        overflow: hidden;
                        margin: 0 0 32px;
                    }
            
                    .pwd-box summary {
                        display: flex;
                        align-items: center;
                        gap: 10px;
                        padding: 14px 18px;
                        cursor: pointer;
                        user-select: none;
                        font-size: 13px;
                        font-weight: 600;
                        color: #2563eb;
                        background: #eff6ff;
                        list-style: none;
                        border-bottom: 1.5px solid transparent;
                        transition: background 0.15s;
                    }
            
                    .pwd-box summary::-webkit-details-marker {
                        display: none;
                    }
            
                    .pwd-box summary::before {
                        content: '';
                        display: inline-block;
                        width: 18px;
                        height: 18px;
                        background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%232563eb' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z'/%3E%3Ccircle cx='12' cy='12' r='3'/%3E%3C/svg%3E") center/contain no-repeat;
                        flex-shrink: 0;
                    }
            
                    .pwd-box[open] summary {
                        background: #eff6ff;
                        border-bottom: 1.5px solid #bfdbfe;
                    }
            
                    .pwd-box[open] summary::before {
                        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%232563eb' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24'/%3E%3Cline x1='1' y1='1' x2='23' y2='23'/%3E%3C/svg%3E");
                    }
            
                    .pwd-hidden-hint {
                        padding: 16px 18px;
                        text-align: center;
                        letter-spacing: 6px;
                        font-size: 20px;
                        color: #94a3b8;
                    }
            
                    .pwd-value {
                        padding: 16px 18px;
                        text-align: center;
                        font-family: 'Courier New', Courier, monospace;
                        font-size: 22px;
                        font-weight: 700;
                        letter-spacing: 3px;
                        color: #1e40af;
                        word-break: break-all;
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
            
                                <!-- ── HEADER BANNER ── -->
                                <tr>
                                    <td style="border-radius:16px 16px 0 0;overflow:hidden;
                             background:linear-gradient(135deg,#064e3b 0%,#065f46 30%,#0284c7 75%,#06b6d4 100%);">
            
                                        <table role="presentation" width="100%" cellpadding="0" cellspacing="0">
                                            <tr>
                                                <td align="center" style="padding:40px 40px 44px;">
                                                    <div style="display:inline-block;background:rgba(255,255,255,0.95);
                                      border-radius:50%;padding:14px;
                                      box-shadow:0 8px 32px rgba(0,0,0,0.25),0 0 0 4px rgba(255,255,255,0.3);
                                      margin-bottom:20px;">
                                                        <img src="https://res.cloudinary.com/dszu0fyxg/image/upload/v1771836689/logo_rarzsz.png"
                                                            alt="VSER" width="72" height="72"
                                                            style="width:72px;height:72px;display:block;" />
                                                    </div>
                                                    <p style="color:#fff;font-size:11px;font-weight:500;
                                     letter-spacing:4px;text-transform:uppercase;
                                     margin:0 0 6px;opacity:0.70;">Quên mật khẩu</p>
                                                    <p style="color:#fff;font-size:28px;font-weight:800;
                                     letter-spacing:0.5px;margin:0;line-height:1.2;">
                                                        Mật khẩu đã được đặt lại
                                                    </p>
                                                </td>
                                            </tr>
                                        </table>
            
                                    </td>
                                </tr>
            
                                <!-- ── BODY ── -->
                                <tr>
                                    <td class="card" style="background:#ffffff;
                           padding:44px 52px 48px;
                           border-left:1px solid rgba(59,130,246,0.12);
                           border-right:1px solid rgba(59,130,246,0.12);
                           border-bottom:none;
                           box-shadow:0 4px 0 rgba(30,64,175,0.06);">
            
                                        <p style="font-size:15px;color:#111827;margin:0 0 8px;">
                                            Xin chào <strong>""" + fullname + """
                                        </strong>,
                                        </p>
                                        <p style="font-size:14.5px;color:#6b7280;line-height:1.75;margin:0 0 32px;">
                                            Chúng tôi nhận được yêu cầu đặt lại mật khẩu cho tài khoản
                                            <strong style="color:#1d4ed8;">VSER</strong> của bạn.
                                            Mật khẩu đã được đặt lại về mật khẩu mặc định bên dưới.
                                            Vui lòng đăng nhập và <strong style="color:#111827;">đổi mật khẩu ngay</strong> để bảo vệ tài khoản.
                                        </p>
            
                                        <!-- Login info block -->
                                        <table role="presentation" width="100%" cellpadding="0" cellspacing="0"
                                            style="margin:0 0 32px;">
                                            <tr>
                                                <td style="background:#f8fafc;border:1.5px solid #e2e8f0;
                                   border-radius:10px;padding:20px 22px;">
                                                    <table role="presentation" width="100%" cellpadding="0" cellspacing="0">
                                                        <tr>
                                                            <td style="padding-bottom:14px;border-bottom:1px solid #e2e8f0;">
                                                                <p style="font-size:11px;font-weight:600;letter-spacing:2px;
                                           text-transform:uppercase;color:#94a3b8;margin:0 0 4px;">
                                                                    Email đăng nhập
                                                                </p>
                                                                <p style="font-size:15px;font-weight:600;color:#1e293b;margin:0;">""" + email + """
                                                                </p>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="padding-top:14px;">
                                                                <p style="font-size:11px;font-weight:600;letter-spacing:2px;
                                           text-transform:uppercase;color:#94a3b8;margin:0 0 10px;">
                                                                    Mật khẩu tạm thời
                                                                </p>
            
                                                                <!-- Password reveal using <details> / <summary> -->
                                                                <details class="pwd-box">
                                                                    <summary>
                                                                        <span>Nhấn để hiện mật khẩu</span>
                                                                    </summary>
                                                                    <!-- Hidden placeholder shown before open -->
                                                                    <p class="pwd-value">""" + newPassword + """
                                                                </p>
                                                                </details>
            
                                                                <!-- Fallback for email clients that don't support <details> -->
                                                                <!--[if mso]>
                                                                <p style="font-family:'Courier New',Courier,monospace;
                                                                           font-size:20px;font-weight:700;letter-spacing:3px;
                                                                           color:#1e40af;text-align:center;
                                                                           background:#eff6ff;border:1.5px solid #bfdbfe;
                                                                           border-radius:10px;padding:16px;">""" + newPassword + """
                                                                </p>
                                                                <![endif]-->
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                        </table>
            
                                        <!-- CTA button -->
                                        <table role="presentation" cellpadding="0" cellspacing="0" style="margin:0 auto 40px;">
                                            <tr>
                                                <td class="cta-td" align="center" style="background:linear-gradient(135deg,#0284c7 0%,#06b6d4 100%);
                                 border-radius:10px;
                                 box-shadow:0 6px 24px rgba(2,132,199,0.45);
                                 padding:16px 52px;
                                 font-size:16px;font-weight:700;color:#ffffff;
                                 letter-spacing:0.2px;white-space:nowrap;">
                                                    <a href="http://194.233.77.39:3000/auth/login"
                                                        style="color:#ffffff;text-decoration:none;font-size:16px;
                                   font-weight:700;white-space:nowrap;">
                                                        Đăng nhập ngay &nbsp;→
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
            
                                        <!-- Login portal card -->
                                        <table role="presentation" width="100%" cellpadding="0" cellspacing="0"
                                            style="margin:0 0 28px;">
                                            <tr>
                                                <td style="background:linear-gradient(135deg,#f0f9ff 0%,#e0f2fe 100%);
                                   border:1.5px solid #bae6fd;border-radius:12px;padding:20px 22px;">
                                                    <table role="presentation" width="100%" cellpadding="0" cellspacing="0">
                                                        <tr>
                                                            <!-- Icon -->
                                                            <td width="44" valign="middle" style="padding-right:14px;">
                                                                <div style="width:40px;height:40px;
                                             background:linear-gradient(135deg,#0284c7,#06b6d4);
                                             border-radius:10px;
                                             display:flex;align-items:center;justify-content:center;
                                             text-align:center;line-height:40px;font-size:20px;">
                                                                    🌐
                                                                </div>
                                                            </td>
                                                            <!-- Text -->
                                                            <td valign="middle">
                                                                <p style="font-size:13px;font-weight:700;color:#0c4a6e;
                                             margin:0 0 2px;">Cổng đăng nhập VSER</p>
                                                                <p style="font-size:12px;color:#0369a1;margin:0;">
                                                                    Truy cập nền tảng học tiếng Anh AI của bạn
                                                                </p>
                                                            </td>
                                                            <!-- Ghost button -->
                                                            <td align="right" valign="middle" style="padding-left:12px;white-space:nowrap;">
                                                                <a href="http://194.233.77.39:3000/auth/login"
                                                                    style="display:inline-block;
                                               font-size:12px;font-weight:700;color:#0284c7;
                                               background:#ffffff;
                                               border:1.5px solid #0284c7;
                                               border-radius:8px;
                                               padding:7px 16px;
                                               text-decoration:none;
                                               letter-spacing:0.2px;">
                                                                    Mở &nbsp;↗
                                                                </a>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                        </table>
            
                                        <!-- Warning note -->
                                        <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="margin:0;">
                                            <tr>
                                                <td style="background:#fff7ed;border:1.5px solid #fed7aa;
                                   border-radius:10px;padding:14px 16px;">
                                                    <p style="font-size:13px;color:#92400e;line-height:1.7;margin:0;">
                                                        ⚠️&nbsp; Nếu bạn <strong>không</strong> yêu cầu đặt lại mật khẩu,
                                                        tài khoản của bạn có thể đang bị truy cập trái phép.
                                                        Hãy liên hệ hỗ trợ ngay lập tức.
                                                    </p>
                                                </td>
                                            </tr>
                                        </table>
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
                                                        " style="font-size:11px;color:rgba(255,255,255,0.45);margin-left:14px;">Hỗ
                                                        trợ</a>
                                                    <a href=\"""" + privacyUrl + """
                                                        " style="font-size:11px;color:rgba(255,255,255,0.45);margin-left:14px;">Quyền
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
