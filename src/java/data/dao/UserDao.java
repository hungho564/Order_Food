/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.User;

/**
 *
 * @author Toliman
 */
public interface UserDao {
     // Login
    public User findUser(String emailphone, String password);
    public User findUser(String emailphone);
    
    // Register
    public void insertUser(String name, String email, String phone, String address, String password);
    
    //quản lý người dùng Admin
    List<User> findAll();
    User findById(int id);
    boolean insertUser(User u);
    boolean updateUser(User u);
    boolean deleteUser(int id);
}
