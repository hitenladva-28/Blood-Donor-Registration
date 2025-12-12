import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.sql.*;

public class RegisterDonor extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read form inputs safely
        String name = request.getParameter("name") != null ? request.getParameter("name").trim() : "";
        String bloodGroup = request.getParameter("blood_group") != null ? request.getParameter("blood_group") : "";
        String contact = request.getParameter("contact") != null ? request.getParameter("contact").trim() : "";
        String camp = request.getParameter("camp") != null ? request.getParameter("camp") : "";
        String username = request.getParameter("username") != null ? request.getParameter("username") : "";

        String message = "";
        boolean success = false;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/blood_donation", "root", ""
            );

            // Check if donor already exists
            PreparedStatement checkStmt = con.prepareStatement(
                    "SELECT * FROM donors WHERE name=? AND contact=?"
            );
            checkStmt.setString(1, name);
            checkStmt.setString(2, contact);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                message = "Donor already exists!";
                success = false;
            } else {
                // Insert new donor
                PreparedStatement insertStmt = con.prepareStatement(
                        "INSERT INTO donors (name, blood_group, contact, camp) VALUES (?, ?, ?, ?)"
                );
                insertStmt.setString(1, name);
                insertStmt.setString(2, bloodGroup);
                insertStmt.setString(3, contact);
                insertStmt.setString(4, camp);

                int rows = insertStmt.executeUpdate();
                if (rows > 0) {
                    message = "Donor registered successfully! Take a screenshot of this receipt.";
                    success = true;
                } else {
                    message = "Failed to register donor!";
                    success = false;
                }
                insertStmt.close();
            }

            rs.close();
            checkStmt.close();
            con.close();

        } catch (Exception e) {
            message = "Error: " + e.getMessage();
            e.printStackTrace();
            success = false;
        }

        // Set all donor details as request attributes
        request.setAttribute("message", message);
        request.setAttribute("success", success);
        request.setAttribute("name", name);
        request.setAttribute("bloodGroup", bloodGroup);
        request.setAttribute("contact", contact);
        request.setAttribute("camp", camp);
        request.setAttribute("username", username);

        // Forward to result.jsp
        RequestDispatcher rd = request.getRequestDispatcher("result.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("registerDonor.jsp");
    }
}
