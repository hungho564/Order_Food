/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.ResultSet;
import java.sql.SQLException;
/**
 *
 * @author Toliman
 */
public class Product {
    int id, category_id, quantity;
    String image, name, description;
    double price;

    public Product(int id, String name, String description, double price, String image, int category_id, int quantity) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.price = price;
        this.image = image;
        this.category_id = category_id;
        this.quantity = quantity;
    }
    
    public Product(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        this.image = rs.getString("image");
        this.name = rs.getString("name");
        this.description = rs.getString("description");
        this.price = rs.getDouble("price");
        this.category_id = rs.getInt("category_id");
        this.quantity = 1;
    }

    public int getId() {
        return id;
    }

    public int getCategory_id() {
        return category_id;
    }

    public int getQuantity() {
        return quantity;
    }

    public String getImage() {
        return image;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public double getPrice() {
        return price;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setCategory_id(int category_id) {
        this.category_id = category_id;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public void setPrice(double price) {
        this.price = price;
    }
    
    
}
