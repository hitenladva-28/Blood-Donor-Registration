import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/register")
public class register extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/blood_donation";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullname = request.getParameter("fullname");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // Check if username exists
            PreparedStatement checkStmt = conn.prepareStatement("SELECT * FROM users WHERE username=?");
            checkStmt.setString(1, username);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                // Username already exists → forward back to register.jsp
                request.setAttribute("message", "Username already exists! Choose another.");
                RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
                rd.forward(request, response);
                return;
            }

            // Insert new user
            PreparedStatement insertStmt = conn.prepareStatement(
                "INSERT INTO users (fullname, username, password) VALUES (?, ?, ?)"
            );
            insertStmt.setString(1, fullname);
            insertStmt.setString(2, username);
            insertStmt.setString(3, password);

            int rows = insertStmt.executeUpdate();

            if (rows > 0) {
                // Registration success → redirect to dashboard with username
                response.sendRedirect("userDashboard.jsp?username=" + java.net.URLEncoder.encode(username, "UTF-8"));
            } else {
                request.setAttribute("message", "Registration failed. Try again!");
                RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
                rd.forward(request, response);
            }

            // Close resources
            insertStmt.close();
            rs.close();
            checkStmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
            rd.forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("register.jsp");
    }
}
