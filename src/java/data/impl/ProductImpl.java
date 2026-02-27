/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import java.sql.Connection;
import data.dao.ProductDao;
import data.driver.MySQLDriver;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Product;

/**
 *
 * @author Toliman
 */
public class ProductImpl implements ProductDao {
   Connection con = MySQLDriver.getConnection();
    
   @Override
    public List<Product> findAll(){
        List<Product> listProduct = new ArrayList<>();
        String str = "select * from products";
        try {
            PreparedStatement sttm = con.prepareStatement(str);
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String description = rs.getString("description");
                String image = rs.getString("image");
                double price = rs.getDouble("price");
                int category_id = rs.getInt("category_id");
                int quantity = rs.getInt("quantity");
                listProduct.add(new Product(id, name, description, price, image, category_id, quantity)); //để nguyên new Product rồi ấn ctrl + phím cách
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProduct;
    }
    
    @Override
    public Product findProduct (int id_product){
        String sql = "select * from products where id="+id_product;
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            if(rs.next())return new Product(rs);
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    
    //chức năng tìm kiếm
    @Override
    public List<Product> search(String keyword) {
        List<Product> list = new ArrayList<>();

        String sql = "SELECT * FROM products WHERE name LIKE ?";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(new Product(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    
    
    
    //chức năng của admin
    //Thêm sản phẩm mới vào cơ sở dữ liệu.
    @Override
    public boolean insertProduct(Product p) {
        String sql = "INSERT INTO products(name, description, price, image, category_id, quantity) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, p.getName());
            ps.setString(2, p.getDescription());
            ps.setDouble(3, p.getPrice());
            ps.setString(4, p.getImage());
            ps.setInt(5, p.getCategory_id());
            ps.setInt(6, p.getQuantity());   
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    //Cập nhật thông tin sản phẩm theo ID.
    @Override
    public boolean updateProduct(Product p) {
        String sql = "UPDATE products SET name=?, description=?, price=?, image=?, category_id=?, quantity=? WHERE id=?";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, p.getName());
            ps.setString(2, p.getDescription());
            ps.setDouble(3, p.getPrice());
            ps.setString(4, p.getImage());
            ps.setInt(5, p.getCategory_id());
            ps.setInt(6, p.getQuantity());
            ps.setInt(7, p.getId());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    //Xóa sản phẩm theo ID.
    @Override
    public boolean deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE id=?";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

}
