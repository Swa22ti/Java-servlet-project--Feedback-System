package com.example.feedback.servlets;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import javax.xml.parsers.*;
import org.w3c.dom.*;
import org.json.JSONArray;
import org.json.JSONObject;

public class FeedbacksJsonServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");

        JSONArray feedbackArray = new JSONArray();

        try {
            String xmlPath = getServletContext().getRealPath("/WEB-INF/feedbacks/feedbacks.xml");
            File xmlFile = new File(xmlPath);
            if (!xmlFile.exists()) {
                resp.getWriter().write("[]");
                return;
            }

            DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
            DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
            Document doc = dBuilder.parse(xmlFile);
            doc.getDocumentElement().normalize();

            NodeList list = doc.getElementsByTagName("feedback");

            for (int i = 0; i < list.getLength(); i++) {
                Element e = (Element) list.item(i);
                JSONObject fb = new JSONObject();

                fb.put("student", e.getElementsByTagName("student").getLength() > 0 ?
                        e.getElementsByTagName("student").item(0).getTextContent() : "Unknown");
                fb.put("course", e.getElementsByTagName("course").item(0).getTextContent());
                fb.put("faculty", e.getElementsByTagName("faculty").item(0).getTextContent());
                fb.put("rating", e.getElementsByTagName("rating").item(0).getTextContent());
                fb.put("comments", e.getElementsByTagName("comments").item(0).getTextContent());

                feedbackArray.put(fb);
            }

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        resp.getWriter().write(feedbackArray.toString());
    }
}
