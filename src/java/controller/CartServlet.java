/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import model.Product;

/**
 *
 * @author Toliman
 */
@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if(request.getParameter("clear")!=null)request.getSession().setAttribute("cart", new ArrayList<>());
        request.setAttribute("title", "Cart Detail");
        request.getRequestDispatcher("./views/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
    int id_product = Integer.parseInt(request.getParameter("id_product"));
    
    if (action != null) {
        // Nếu có action (từ nút + / - / xóa)
        updateDelete(request, response); 
    } else {
        // Nếu không có action (từ input number onchange)
        doUpdate(request, id_product);
        // Sau khi cập nhật xong, chuyển tiếp (forward) đến trang giỏ hàng
        request.setAttribute("title", "Cart Detail");
        request.getRequestDispatcher("./views/cart.jsp").forward(request, response);
    }
    }

     void updateDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
    String action = request.getParameter("action");
    int id_product = Integer.parseInt(request.getParameter("id_product"));
    
    switch(action){
        case "increase_quantity": // Xử lý nút "+"
            doUpdateQuantityChange(request, id_product, 1); // Tăng thêm 1
            break;
        case "decrease_quantity": // Xử lý nút "-"
            doUpdateQuantityChange(request, id_product, -1); // Giảm đi 1
            break;
        case "delete": // Xử lý nút thùng rác
            doDelete(request, id_product); 
            break;
    }
    
    // Sử dụng forward thay vì include để đảm bảo request attributes được giữ lại
    request.setAttribute("title", "Cart Detail");
    request.getRequestDispatcher("./views/cart.jsp").forward(request, response);
}

// Thêm hàm mới để xử lý thay đổi số lượng dựa trên delta (+1 hoặc -1)
void doUpdateQuantityChange(HttpServletRequest request, int id_product, int delta){
    List<Product> cart = (List<Product>)request.getSession().getAttribute("cart");
    
    for(Product pro: cart){
        if(pro.getId() == id_product){
            int newQuantity = pro.getQuantity() + delta;
            if (newQuantity >= 1) { // Đảm bảo số lượng không nhỏ hơn 1
                pro.setQuantity(newQuantity);
            } else if (newQuantity == 0) { // Nếu giảm về 0, xóa sản phẩm
                cart.remove(pro);
            }
            break;
        }
    }
    request.getSession().setAttribute("cart", cart);
}
    
    void doUpdate(HttpServletRequest request, int id_product){
        List<Product> cart = (List<Product>)request.getSession().getAttribute("cart");
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        for(Product pro: cart)
            if(pro.getId()==id_product && quantity > 0){
                pro.setQuantity(quantity); break;
            }
        request.getSession().setAttribute("cart", cart);
    }
    
    void doDelete(HttpServletRequest request, int id_product){
        List<Product> cart = (List<Product>)request.getSession().getAttribute("cart");
        for(Product pro: cart)
            if(pro.getId()==id_product){
                cart.remove(pro); break;
            }
        request.getSession().setAttribute("cart", cart);
    }
  
}
