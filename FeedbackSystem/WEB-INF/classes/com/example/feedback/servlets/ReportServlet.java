package com.example.feedback.servlets;

import com.example.feedback.model.FacultyReport;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.util.*;
import javax.xml.parsers.*;
import org.w3c.dom.*;

@WebServlet("/reports")
public class ReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = getServletContext().getRealPath("/WEB-INF/feedbacks/feedbacks.xml");
        List<FacultyReport> reports = new ArrayList<>();

        try {
            File xmlFile = new File(path);
            if (xmlFile.exists()) {
                DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
                DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
                Document doc = dBuilder.parse(xmlFile);

                NodeList list = doc.getElementsByTagName("feedback");
                Map<String, List<Integer>> facultyRatings = new HashMap<>();

                for (int i = 0; i < list.getLength(); i++) {
                    Element e = (Element) list.item(i);
                    String faculty = e.getElementsByTagName("faculty").item(0).getTextContent();
                    int rating = Integer.parseInt(e.getElementsByTagName("rating").item(0).getTextContent());
                    facultyRatings.computeIfAbsent(faculty, k -> new ArrayList<>()).add(rating);
                }

                for (String faculty : facultyRatings.keySet()) {
                    List<Integer> ratings = facultyRatings.get(faculty);
                    double avg = ratings.stream().mapToInt(Integer::intValue).average().orElse(0);
                    reports.add(new FacultyReport(faculty, avg, ratings.size()));
                }
            }

            request.setAttribute("reports", reports);
            RequestDispatcher rd = request.getRequestDispatcher("/facultyReport.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
