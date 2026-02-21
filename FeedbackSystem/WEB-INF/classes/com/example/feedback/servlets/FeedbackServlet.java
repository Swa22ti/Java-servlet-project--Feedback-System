package com.example.feedback.servlets;

import com.example.feedback.util.XMLStore;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/submitFeedback")
public class FeedbackServlet extends HttpServlet {
    private XMLStore xmlStore;

    @Override
    public void init() throws ServletException {
        String path = getServletContext().getRealPath("/WEB-INF/feedbacks");
        xmlStore = new XMLStore(path);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String faculty = req.getParameter("faculty");
        String course = req.getParameter("course");
        String rating = req.getParameter("rating");
        String comments = req.getParameter("comments");

        try {
            xmlStore.saveFeedback(faculty, course, rating, comments);
            resp.sendRedirect("confirm.jsp");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
