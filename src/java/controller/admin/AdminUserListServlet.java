package controller.admin;

import data.dao.Database;
import data.dao.UserDao;
import data.utils.API;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;


@WebServlet(name = "AdminUserListServlet", urlPatterns = {"/admin-users"})
public class AdminUserListServlet extends HttpServlet {

    UserDao userDao = Database.getUserDao();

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
                User user = userDao.findById(idEdit);
                loadForm(request, response, user);
                break;

            case "delete":
                int idDelete = Integer.parseInt(request.getParameter("id"));
                userDao.deleteUser(idDelete);
                response.sendRedirect("admin-users");
                break;

            default:
                listUsers(request, response);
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
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String password = request.getParameter("password");
        int role = Integer.parseInt(request.getParameter("role"));

        User u = new User(id, name, email, phone, API.getMd5(password), address, String.valueOf(role));

        if (id == 0) {
            userDao.insertUser(u);
        } else {
            userDao.updateUser(u);
        }

        response.sendRedirect("admin-users");
    }

    //Truyền danh sách sang JSP để hiển thị table
    private void listUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("loggedUser", request.getSession().getAttribute("user"));
        request.setAttribute("listUsers", userDao.findAll());

        request.getRequestDispatcher("/admin/admin-users.jsp").forward(request, response);
    }

     //hiển thị form thêm, sửa tài khoản
    private void loadForm(HttpServletRequest request, HttpServletResponse response, User u)
            throws ServletException, IOException {

    // user đăng nhập
    request.setAttribute("loggedUser", request.getSession().getAttribute("user"));

    // user đang sửa hoặc null nếu thêm mới
    request.setAttribute("userForm", u);

    request.getRequestDispatcher("/admin/user-form.jsp").forward(request, response);
    }
}
