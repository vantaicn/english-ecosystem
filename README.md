# AIVStep Backend

Backend API cho hệ thống học tiếng Anh AIVStep

## 🛠 Công nghệ sử dụng

### Backend Framework
- **Spring Boot** 3.5.6
- **Spring Security** - Authentication & Authorization
- **Spring Data JPA** - ORM
- **Spring Validation** - Data validation

### Database
- **PostgreSQL** 17.6 - Primary database
- **Redis** 7 - Caching
- **Flyway** - Database migration
- **H2** - Testing database

### Documentation
- **Swagger/OpenAPI** 3.0 - API documentation
- **SpringDoc** - Auto-generate API docs

### Security
- **JWT** (JSON Web Tokens)
- **Spring Security**

### Build Tools
- **Maven** - Dependency management
- **Checkstyle** - Code quality
- **JaCoCo** - Code coverage

### DevOps
- **Docker & Docker Compose**
- **GitHub Actions** - CI/CD

## 💻 Yêu cầu hệ thống

- **Java**: JDK 17 hoặc cao hơn
- **Docker**: 20.10+ và Docker Compose
- **Git**: Để clone repository

## 📦 Cài đặt

### 1. Clone repository

```bash
git clone https://github.com/nlhdung/aivstep-backend.git
cd aivstep-backend
```

### 2. Cấu hình môi trường

Tạo file `.env` từ template:

```bash
# Windows
copy .env.sample .env

# Linux/Mac
cp .env.sample .env
```

### 3. Chỉnh sửa file `.env`

Mở file `.env` và cập nhật các giá trị cần thiết (optional)

## 🚀 Chạy ứng dụng

### Bước 1: Khởi động các services (PostgreSQL, Redis, PgAdmin)

```bash
docker-compose up -d
```

Kiểm tra services đang chạy:

```bash
docker-compose ps
```

#### Bước 2: Chạy Spring Boot application

**Windows:**
```powershell
.\mvnw.cmd spring-boot:run
```

**Linux/Mac:**
```bash
./mvnw spring-boot:run
```

## 📚 API Documentation

### Swagger UI

Sau khi ứng dụng chạy thành công, truy cập:

```
http://localhost:8080/swagger-ui.html
```

hoặc

```
http://localhost:8080/swagger-ui/index.html
```
# Backend

## Database Modeling

![ERD.png](ERD.png)
