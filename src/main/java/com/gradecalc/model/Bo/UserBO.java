package com.gradecalc.model.Bo;
import com.gradecalc.model.Bean.User;
import com.gradecalc.model.Dao.UserDAO;
import org.mindrot.jbcrypt.BCrypt;

import javax.print.DocFlavor;
import java.sql.SQLException;

public class UserBO {
    private final UserDAO userDAO;

    public UserBO() {
        this.userDAO = new UserDAO();
    }

    public void register(User user, String rawPassword) throws SQLException, InterruptedException {
        //null username
        if (user.getUsername() == null || user == null || user.getUsername().trim().isEmpty()){
            throw new IllegalArgumentException("Username không được phép để trống.");
        }

        //null fullname
        if (user.getFullname() == null || user.getFullname().trim().isEmpty()){
            throw new IllegalArgumentException("Fullname không được phép để trống.");
        }

        //null password, too short
        if (rawPassword == null || rawPassword.length() < 6){
            throw new IllegalArgumentException("Mật khẩu không hợp lệ (để trống/ ít hơn 6 ký tự).");
        }

        String cleanUsername = user.getUsername().trim();
        if (userDAO.checkUsernameExists(cleanUsername)){
            throw new IllegalArgumentException("Tên đăng nhập đã tồn tại.");
        }

        user.setUsername(cleanUsername);

        String hashedPassword = BCrypt.hashpw(rawPassword, BCrypt.gensalt(12));
        user.setPassword(hashedPassword);

        userDAO.save(user);

        //delete password of object user from memory/storage
        user.setPassword(null);
    }

    public User login(String username, String rawPassword) throws SQLException, InterruptedException{
        //username/password is null
        if (username == null || username.trim().isEmpty() || rawPassword == null || rawPassword.isEmpty()) {
            return null;
        }

        User user = userDAO.findByUsername(username.trim());
        if (user != null && BCrypt.checkpw(rawPassword, user.getPassword())) {
            //delete password of object user from memory/storage
            user.setPassword(null);
            return user;
        }
        return null;
    }

    public void updateFullname(User user, String newFullname) throws SQLException, InterruptedException{
        if (newFullname == null || newFullname.trim().isEmpty()){
            throw new IllegalArgumentException("Fullname không được phép để trống.");
        }

        String cleanFullname = newFullname.trim();

        if (!userDAO.updateFullname(user.getId(), cleanFullname)){
            throw new SQLException("Không thể cập nhật thông tin tài khoản.");
        }
        user.setFullname(cleanFullname);
    }

    public void updatePassword(String username, String currentPassword, String newPassword, String confirmPassword)
            throws Exception {
        if (currentPassword == null || newPassword == null || newPassword.length() < 6) {
            throw new IllegalArgumentException("Mật khẩu mới phải có ít nhất 6 ký tự!");
        }
        if (currentPassword.equals(newPassword)) {
            throw new IllegalArgumentException("Mật khẩu mới không được trùng với mật khẩu hiện tại!");
        }
        if (!newPassword.equals(confirmPassword)) {
            throw new IllegalArgumentException("Mật khẩu xác nhận không khớp!");
        }
        User dbUser = userDAO.findByUsername(username);
        if (dbUser == null || dbUser.getPassword() == null || !dbUser.getPassword().startsWith("$2")
                || !BCrypt.checkpw(currentPassword, dbUser.getPassword())) {
            throw new IllegalArgumentException("Mật khẩu hiện tại không chính xác!");
        }
        String newHashed = BCrypt.hashpw(newPassword, BCrypt.gensalt(12));
        if (!userDAO.updatePassword(dbUser.getId(), newHashed)) {
            throw new SQLException("Không thể cập nhật mật khẩu.");
        }
    }
}
