import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class login extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/blood_donation?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String DB_USER = "root";      
    private static final String DB_PASS = "";          

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("unm");
        String password = request.getParameter("pass");

        try {

            if(username.equals("admin") && password.equals("admin123")) {
          
                response.sendRedirect("admindashboard.jsp");
                return;
            }

            
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, password);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                response.sendRedirect("userDashboard.jsp?username=" + username);
            } else {
                response.sendRedirect("loginfail.jsp");
            }

            rs.close();
            stmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=db");
        }
    }
}
