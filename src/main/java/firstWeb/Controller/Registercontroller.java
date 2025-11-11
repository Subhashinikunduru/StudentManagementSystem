package firstWeb.Controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

import firstWeb.DAO.StudentDAO;
import firstWeb.Dto.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/register")
public class Registercontroller extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private String hashPassword(String password) {
        if (password == null) return null;
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] digest = md.digest(password.getBytes(StandardCharsets.UTF_8));
            // convert to hex
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return password; // fallback (not ideal) — but rarely happens
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       
System.out.println("--------------------------------------------------------------------------------");
        String username = req.getParameter("username");
        String fullname = req.getParameter("fullname");
        String password = req.getParameter("password");
        String mobile = req.getParameter("mobile");

        // Basic server-side validation
        if (username == null || username.trim().isEmpty()
                || fullname == null || fullname.trim().isEmpty()
                || password == null || password.trim().isEmpty()
                || mobile == null || mobile.trim().isEmpty()) {

            try (PrintWriter out = resp.getWriter()) {
                out.println("<script type='text/javascript'>");
                out.println("alert('Please fill all fields');");
                out.println("location='" + req.getContextPath() + "/register.jsp';"); // refresh registration page
                out.println("</script>");
            }
            return;
        }

        // Hash the password before storing
        String hashedPassword = hashPassword(password);

        Student student = new Student();
        student.setName(fullname.trim());
        student.setUsername(username.trim());
        student.setPassword(hashedPassword);
        student.setMobile(mobile.trim());

        StudentDAO dao = new StudentDAO();
        boolean saved = dao.saveStudent(student);

        try (PrintWriter out = resp.getWriter()) {
            if (saved) {
                // alert and redirect to login page
                out.println("<script type='text/javascript'>");
                out.println("alert('Data inserted successfully');");
                out.println("location='" + req.getContextPath() + "/login.jsp';");
                out.println("</script>");
            } else {
                // failed insert - alert and refresh registration
                out.println("<script type='text/javascript'>");
                out.println("alert('Data not inserted. Username may already exist or server error occurred.');");
                out.println("location='" + req.getContextPath() + "/register.jsp';");
                out.println("</script>");
            }
        }
    }
}
