import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.sql.*;

public class addcamp extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/blood_donation?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String DB_USER = "root"; 
    private static final String DB_PASS = "";    

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("campName").trim();
        String date = request.getParameter("campDate").trim();
        String address = request.getParameter("campAddress").trim();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            PreparedStatement stmt = conn.prepareStatement(
                "INSERT INTO camp (name, date, address) VALUES (?, ?, ?)"
            );
            stmt.setString(1, name);
            stmt.setString(2, date);
            stmt.setString(3, address);

            int rows = stmt.executeUpdate();

            stmt.close();
            conn.close();

            if(rows > 0){
         
                response.sendRedirect("admindashboard.jsp");
            } else {
                response.getWriter().println("Failed to add camp. Try again.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
