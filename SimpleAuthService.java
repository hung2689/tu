import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.security.crypto.bcrypt.BCrypt; // Hoặc thư viện jbcrypt

public class SimpleAuthService {

    // Giả lập cơ sở dữ liệu: mật khẩu đã được mã hóa bằng BCrypt
    private final String savedEmail = "user@example.com";
    private final String savedHashedPassword = BCrypt.hashpw("mypassword123", BCrypt.gensalt(10));

    public boolean login(String email, String password) {
        // AC-1 & AC-3: Kiểm tra tham số đầu vào trống
        if (email == null || password == null || email.isBlank() || password.isBlank()) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Invalid credentials");
        }

        // AC-2: So sánh mật khẩu bằng BCrypt (Securely hashed check)
        if (savedEmail.equalsIgnoreCase(email) && BCrypt.checkpw(password, savedHashedPassword)) {
            return true; // Đăng nhập thành công
        }

        // AC-3: Trả về HttpStatus 401 Unauthorized khi sai tài khoản/mật khẩu
        throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Invalid credentials");
    }
}