package data.impl;

import data.dao.UserDao;
import data.driver.MySQLDriver;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.User;

public class UserImpl implements UserDao {

    Connection con = MySQLDriver.getConnection();

    @Override
    public User findUser(String emailphone, String password) {
        // SỬA: Sử dụng Prepared Statement để ngăn SQL Injection
        String sql;
        if (emailphone.contains("@")) {
            sql = "SELECT * FROM users WHERE email = ? AND password = ?";
        } else {
            // Theo như logic cũ bạn viết, cả email và phone đều dùng email/phone làm tham số
            // Tuy nhiên trong DB chỉ có một bản ghi dùng password '123' là Hoang (email: hoangnguyen@gmail.com)
            // LƯU Ý: Password của Admin là đã mã hóa. User Hoang dùng password '123' KHÔNG được mã hóa.
            // Điều này có thể là nguyên nhân khiến việc đăng nhập không hoạt động đúng nếu bạn dùng mã hóa.
            sql = "SELECT * FROM users WHERE phone = ? AND password = ?"; // Giả định có thể tìm bằng phone
        }

        try (PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setString(1, emailphone);
            sttm.setString(2, password);
            try (ResultSet rs = sttm.executeQuery()) {
                if (rs.next()) {
                    return new User(rs);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    @Override
    public User findUser(String emailphone) {
        // SỬA: Sử dụng Prepared Statement
        String sql;
        if (emailphone.contains("@")) {
            sql = "SELECT * FROM users WHERE email = ?";
        } else {
            sql = "SELECT * FROM users WHERE phone = ?";
        }

        try (PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setString(1, emailphone);
            try (ResultSet rs = sttm.executeQuery()) {
                if (rs.next()) {
                    return new User(rs);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    @Override
    public void insertUser(String name, String email, String phone, String address, String password) {
        // SỬA: Sử dụng Prepared Statement và chỉ định role = 0 cho người dùng mới
        String sql = "INSERT INTO users (name, email, password, address, phone, role) VALUES (?, ?, ?, ?, ?, 0)";

        try (PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setString(1, name);
            sttm.setString(2, email);
            sttm.setString(3, password);
            sttm.setString(4, address);
            sttm.setString(5, phone);

            sttm.execute();
        } catch (SQLException e) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, e);
        }
    }

    
    // ADMIN CRUD ------------
    @Override
    public List<User> findAll() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new User(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public User findById(int id) {
        String sql = "SELECT * FROM users WHERE id = ?";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new User(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public boolean insertUser(User u) {
        String sql = "INSERT INTO users(name, email, phone, password, address, role) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getName());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPhone());
            ps.setString(4, u.getPassword());
            ps.setString(5, u.getAddress());
            ps.setString(6, u.getRole());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateUser(User u) {
        String sql = "UPDATE users SET name=?, email=?, phone=?, password=?, address=?, role=? "
                + "WHERE id=?";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getName());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPhone());
            ps.setString(4, u.getPassword());
            ps.setString(5, u.getAddress());
            ps.setString(6, u.getRole());
            ps.setInt(7, u.getId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteUser(int id) {
        String sql = "DELETE FROM users WHERE id=?";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}



