package com.example.feedback.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Get form data
        String username = req.getParameter("username");
        String role = req.getParameter("role");

        // Log for debugging
        System.out.println("🚀 LoginServlet triggered!");
        System.out.println("Username: " + username);
        System.out.println("Role: " + role);

        // Create session
        HttpSession session = req.getSession(true);
        session.setAttribute("username", username);
        session.setAttribute("role", role);

        // Redirect user based on role
        if (role == null) {
            System.out.println("❌ Role not provided! Redirecting to login.jsp");
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        switch (role.toLowerCase()) {
            case "admin":
                System.out.println("✅ Redirecting to adminDashboard.jsp");
                resp.sendRedirect(req.getContextPath() + "/adminDashboard.jsp");
                break;

            case "faculty":
                System.out.println("✅ Redirecting to facultyDashboard.jsp");
                resp.sendRedirect(req.getContextPath() + "/facultyDashboard.jsp");
                break;

            case "student":
                System.out.println("✅ Redirecting to studentDashboard.jsp");
                resp.sendRedirect(req.getContextPath() + "/studentDashboard.jsp");
                break;

            default:
                System.out.println("⚠️ Unknown role. Redirecting to login.jsp");
                resp.sendRedirect(req.getContextPath() + "/login.jsp");
                break;
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Redirect GET requests to login page
        resp.sendRedirect(req.getContextPath() + "/login.jsp");
    }
}
