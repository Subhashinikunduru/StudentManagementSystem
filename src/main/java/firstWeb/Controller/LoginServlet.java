package firstWeb.Controller;


import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

import firstWeb.DAO.StudentDAO;
import firstWeb.Dto.Student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private String hashPassword(String password) {
        if (password == null) return null;
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] digest = md.digest(password.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return password;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        // basic server-side validation
        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            req.setAttribute("loginError", "Please enter both username and password.");
            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
            rd.forward(req, resp);
            return;
        }

        StudentDAO dao = new StudentDAO();
        Student dbStudent = dao.getStudentByUsername(username.trim());

        if (dbStudent == null) {
            // user not found
            req.setAttribute("loginError", "Invalid credentials.");
            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
            rd.forward(req, resp);
            return;
        }

        String hashedInputPassword = hashPassword(password.trim());
        if (hashedInputPassword.equals(dbStudent.getPassword())) {
            // success
            // Create a simple avatar URL using ui-avatars (or you can serve your own)
            String avatarUrl = "https://ui-avatars.com/api/?name=" + java.net.URLEncoder.encode(dbStudent.getName(), "UTF-8") + "&background=4A90E2&color=fff&size=128";

            req.setAttribute("loginSuccess", true);
            req.setAttribute("usernameDisplay", dbStudent.getName()); // show full name
            req.setAttribute("avatarUrl", avatarUrl);

            // Optionally set session attributes here if you want to keep user logged in
            // req.getSession().setAttribute("loggedUser", dbStudent);

            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
            rd.forward(req, resp);
        } else {
            // password mismatch
            req.setAttribute("loginError", "Invalid credentials.");
            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
            rd.forward(req, resp);
        }
    }
}

