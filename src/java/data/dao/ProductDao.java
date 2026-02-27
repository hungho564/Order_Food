/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Product;

/**
 *
 * @author Toliman
 */
public interface ProductDao {
    public List<Product> findAll();
    public Product findProduct(int id_product);
    
    //chức năng tìm kiếm
    List<Product> search(String keyword);
    
    
    // CRUD cho admin
    boolean insertProduct(Product p);
    boolean updateProduct(Product p);
    boolean deleteProduct(int id);
}
