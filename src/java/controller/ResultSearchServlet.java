package controller;

import data.dao.ProductDao;
import data.impl.ProductImpl;
import java.io.IOException;
import java.util.List;          // ✔ SỬA Ở ĐÂY
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Product;

@WebServlet(name = "ResultSearchServlet", urlPatterns = {"/search"})
public class ResultSearchServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try {
            String keyword = request.getParameter("keyword");
            List<Product> listProduct = null;

            ProductDao dao = new ProductImpl();

            if (keyword != null && !keyword.trim().isEmpty()) {

                listProduct = dao.search(keyword.trim());
                request.setAttribute("keyword", keyword);

                if (listProduct == null || listProduct.isEmpty()) {
                    request.setAttribute("error_find", "Không tìm thấy món ăn: " + keyword);
                }
            }

            request.setAttribute("listProduct", listProduct);
            request.setAttribute("title", "Kết quả tìm kiếm");

            request.getRequestDispatcher("views/result-search.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
