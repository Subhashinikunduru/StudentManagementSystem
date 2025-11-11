package firstWeb.DAO;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import firstWeb.Dto.Student;
import firstWeb.util.DatabaseConnection;


public class StudentDAO {

    private static final String INSERT_SQL = "INSERT INTO students (name, username, password, mobile) VALUES (?, ?, ?, ?)";
    private static final String SELECT_BY_USERNAME = "SELECT id, name, username, password, mobile FROM students WHERE username = ?";

    public boolean saveStudent(Student student) {
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_SQL)) {

            ps.setString(1, student.getName());
            ps.setString(2, student.getUsername());
            ps.setString(3, student.getPassword());
            ps.setString(4, student.getMobile());

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Find a student by username. Returns Student or null if not found.
     */
    public Student getStudentByUsername(String username) {
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_BY_USERNAME)) {

            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Student s = new Student();
                    s.setId(rs.getLong("id"));
                    s.setName(rs.getString("name"));
                    s.setUsername(rs.getString("username"));
                    s.setPassword(rs.getString("password")); // hashed password stored
                    s.setMobile(rs.getString("mobile"));
                    return s;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
