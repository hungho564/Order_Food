/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller.admin;

import data.dao.Database;
import data.dao.ProductDao;
import data.dao.CategoryDao;
import model.Product;
import model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import model.User;

/**
 *
 * @author Toliman
 */

@WebServlet(name = "AdminProductServlet", urlPatterns = {"/admin-products"})
public class AdminProductServlet extends HttpServlet {

    ProductDao productDao = Database.getProductDao();
    CategoryDao categoryDao = Database.getCategoryDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {

            case "create":
                loadForm(request, response, null);
                break;

            case "edit":
                int idEdit = Integer.parseInt(request.getParameter("id"));
                Product product = productDao.findProduct(idEdit);
                loadForm(request, response, product);
                break;

            case "delete":
                int idDelete = Integer.parseInt(request.getParameter("id"));
                productDao.deleteProduct(idDelete);
                // Cần cập nhật lại chuyển hướng sau khi xóa
                response.sendRedirect("admin-products"); 
                break;

            default:
                listProducts(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        int id = request.getParameter("id") == null || request.getParameter("id").isEmpty()
                ? 0 : Integer.parseInt(request.getParameter("id"));
        
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String image = request.getParameter("image");
        int category_id = Integer.parseInt(request.getParameter("category_id"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        Product product = new Product(id, name, description, price, image, category_id, quantity);

        if (id == 0) {
            productDao.insertProduct(product);
        } else {
            productDao.updateProduct(product);
        }

        // Cần cập nhật lại chuyển hướng sau khi POST (tạo/sửa)
        response.sendRedirect("admin-products");
    }

    
    //hiển thị danh sách sản phẩm
    private void listProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("user", request.getSession().getAttribute("user"));
        
        List<Product> list = productDao.findAll();
        request.setAttribute("list", list);

        request.getRequestDispatcher("/admin/admin-products.jsp").forward(request, response);
    }

    //hiển thị form thêm, sửa sản phẩm
    private void loadForm(HttpServletRequest request, HttpServletResponse response, Product p)
            throws ServletException, IOException {
        request.setAttribute("user", request.getSession().getAttribute("user"));

        List<Category> categories = categoryDao.findAll();
        request.setAttribute("categories", categories);

        request.setAttribute("product", p);
        request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
    }
}