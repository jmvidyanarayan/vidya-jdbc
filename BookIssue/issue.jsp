<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Issue Result</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            padding: 40px;
            text-align: center;
        }
        .success { color: #28a745; font-weight: bold; font-size: 18px; }
        .error { color: #dc3545; font-weight: bold; font-size: 18px; }
        .btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .btn:hover { background-color: #0056b3; }
    </style>
</head>
<body>
    <h2>Book Issue Status</h2>
    
    <%
        // 1. Retrieve form parameters sent by the HTML form
        String studentId = request.getParameter("studentId");
        String bookName = request.getParameter("bookName");
        String issueDate = request.getParameter("issueDate");
        
        // Ensure values are not empty
        if (studentId != null && bookName != null && issueDate != null && 
            !studentId.trim().isEmpty() && !bookName.trim().isEmpty() && !issueDate.trim().isEmpty()) {
            
            Connection conn = null;
            PreparedStatement pstmt = null;
            
            try {
                // 2. Load the JDBC Driver (Using MySQL as an example here)
                Class.forName("com.mysql.cj.jdbc.Driver");
                
                // 3. Establish the database connection
                // NOTE: Change the URL, Username, and Password to match your DB configuration
                String dbUrl = "jdbc:mysql://localhost:3306/library_db";
                String dbUser = "root";
                String dbPassword = "password";
                
                conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword);
                
                // 4. Prepare the SQL INSERT Query for issuing the book
                String sql = "INSERT INTO issued_books (student_id, book_name, issue_date) VALUES (?, ?, ?)";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, studentId);
                pstmt.setString(2, bookName);
                pstmt.setDate(3, java.sql.Date.valueOf(issueDate)); // Convert String to SQL Date
                
                // 5. Execute the update
                int rowsAffected = pstmt.executeUpdate();
                
                if (rowsAffected > 0) {
                    out.println("<p class='success'>✅ Book '" + bookName + "' has been issued successfully to Student ID: " + studentId + "</p>");
                } else {
                    out.println("<p class='error'>❌ Failed to issue the book. Please try again.</p>");
                }
                
            } catch (ClassNotFoundException e) {
                out.println("<p class='error'>❌ Database Driver not found: " + e.getMessage() + "</p>");
            } catch (SQLException e) {
                out.println("<p class='error'>❌ Database Error: " + e.getMessage() + "</p>");
                e.printStackTrace();
            } finally {
                // 6. Close the resources safely
                if (pstmt != null) try { pstmt.close(); } catch(SQLException e) {}
                if (conn != null) try { conn.close(); } catch(SQLException e) {}
            }
        } else {
            out.println("<p class='error'>❌ Invalid input data provided. Please fill the form completely.</p>");
        }
    %>
    
    <a href="issueForm.html" class="btn">Go Back to Form</a>
</body>
</html>
