package com.us.aivstep.entity;

import com.us.aivstep.enums.user.ERole;
import com.us.aivstep.enums.user.EStatus;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import java.time.Instant;
import java.util.Date;
import lombok.Data;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.annotations.UpdateTimestamp;
import org.hibernate.type.SqlTypes;

@Entity
@Data
@Table(name = "users")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;  // PK

    @Column(nullable = false)
    private String fullname;

    @Column(unique = true, nullable = false)
    private String email;

    @Column(name = "password_hash", nullable = false)
    private String password;
    private String phone;
    private String salt;

    @Column(name = "google_id", length = 255)
    private String ggId;

    @Column(name = "facebook_id", length = 255)
    private String fbId;

    private Integer streak = 0;

    @Column(name = "longest_streak")
    private Integer longestStreak = 0;

    @Column(name = "diamond")
    private Integer diamond = 0;

    @Column(name = "created_at", length = 255)
    @Temporal(TemporalType.TIMESTAMP)
    @CreationTimestamp
    private Date createdAt;

    @Column(name = "updated_at", length = 255)
    @Temporal(TemporalType.TIMESTAMP)
    @UpdateTimestamp
    private Date updatedAt;

    @Column(name = "last_login_at", length = 255)
    private Instant lastLogin;

    @Enumerated(EnumType.STRING)
    @Column(columnDefinition = "user_role_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private ERole role;   // user / admin / moderator

    @Enumerated(EnumType.STRING)
    @Column(columnDefinition = "user_status_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private EStatus status; // active / deactive

    @Column(name = "avatar_url", length = 512)
    private String avatarUrl;

    public static UserBuilder builder() {
        return new UserBuilder();
    }

    public static class UserBuilder {
        private String fullname;
        private String email;
        private String password;
        private String phone;
        private String salt;
        private String ggId;
        private String fbId;
        private Integer streak = 0;
        private Integer longestStreak = 0;
        private Integer diamond = 0;
        private Date createdAt;
        private Date updatedAt;
        private Instant lastLogin;
        private ERole role;
        private EStatus status;
        private String avatarUrl;

        public UserBuilder fullname(String fullname) {
            this.fullname = fullname;
            return this;
        }

        public UserBuilder email(String email) {
            this.email = email;
            return this;
        }

        public UserBuilder password(String password) {
            this.password = password;
            return this;
        }

        public UserBuilder phone(String phone) {
            this.phone = phone;
            return this;
        }

        public UserBuilder salt(String salt) {
            this.salt = salt;
            return this;
        }

        public UserBuilder ggId(String ggId) {
            this.ggId = ggId;
            return this;
        }

        public UserBuilder fbId(String fbId) {
            this.fbId = fbId;
            return this;
        }

        public UserBuilder streak(Integer streak) {
            this.streak = streak;
            return this;
        }

        public UserBuilder longestStreak(Integer longestStreak) {
            this.longestStreak = longestStreak;
            return this;
        }

        public UserBuilder diamond(Integer diamond) {
            this.diamond = diamond;
            return this;
        }

        public UserBuilder createdAt(Date createdAt) {
            this.createdAt = createdAt;
            return this;
        }

        public UserBuilder updatedAt(Date updatedAt) {
            this.updatedAt = updatedAt;
            return this;
        }

        public UserBuilder lastLogin(Instant lastLogin) {
            this.lastLogin = lastLogin;
            return this;
        }

        public UserBuilder role(ERole role) {
            this.role = role;
            return this;
        }

        public UserBuilder status(EStatus status) {
            this.status = status;
            return this;
        }

        public UserBuilder avatarUrl(String avatarUrl) {
            this.avatarUrl = avatarUrl;
            return this;
        }

        public User build() {
            User user = new User();
            user.setFullname(fullname);
            user.setEmail(email);
            user.setPassword(password);
            user.setPhone(phone);
            user.setSalt(salt);
            user.setGgId(ggId);
            user.setFbId(fbId);
            user.setStreak(streak);
            user.setLongestStreak(longestStreak);
            user.setDiamond(diamond);
            user.setCreatedAt(createdAt);
            user.setUpdatedAt(updatedAt);
            user.setLastLogin(lastLogin);
            user.setRole(role);
            user.setStatus(status);
            user.setAvatarUrl(avatarUrl);
            return user;
        }
    }
}
