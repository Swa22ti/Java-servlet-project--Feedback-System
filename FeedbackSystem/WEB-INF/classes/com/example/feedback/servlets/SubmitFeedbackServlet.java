package com.example.feedback.servlets;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.net.*;
import javax.xml.parsers.*;
import org.w3c.dom.*;
import org.xml.sax.SAXException;
import javax.xml.transform.*;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;

public class SubmitFeedbackServlet extends HttpServlet {

    // ✅ Put your OpenAI API key here
    private static final String OPENAI_API_KEY = "sk-proj-XXXXXXXXXXXX"; // <-- Replace with your real key

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        String username = (String) session.getAttribute("username");
        if (username == null) username = "Unknown";

        String faculty = req.getParameter("faculty");
        String course = req.getParameter("course");
        String rating = req.getParameter("rating");
        String comments = req.getParameter("comments");

        // ✅ XML storage path
        String xmlPath = getServletContext().getRealPath("/WEB-INF/feedbacks/feedbacks.xml");
        File xmlFile = new File(xmlPath);

        try {
            DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
            DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
            Document doc;

            if (xmlFile.exists()) {
                doc = dBuilder.parse(xmlFile);
            } else {
                doc = dBuilder.newDocument();
                Element root = doc.createElement("feedbacks");
                doc.appendChild(root);
            }

            doc.getDocumentElement().normalize();

            // ✅ Create new feedback node
            Element feedback = doc.createElement("feedback");

            Element student = doc.createElement("student");
            student.appendChild(doc.createTextNode(username));
            feedback.appendChild(student);

            Element facultyElement = doc.createElement("faculty");
            facultyElement.appendChild(doc.createTextNode(faculty));
            feedback.appendChild(facultyElement);

            Element courseElement = doc.createElement("course");
            courseElement.appendChild(doc.createTextNode(course));
            feedback.appendChild(courseElement);

            Element ratingElement = doc.createElement("rating");
            ratingElement.appendChild(doc.createTextNode(rating));
            feedback.appendChild(ratingElement);

            Element commentsElement = doc.createElement("comments");
            commentsElement.appendChild(doc.createTextNode(comments));
            feedback.appendChild(commentsElement);

            // Append new feedback to root
            doc.getDocumentElement().appendChild(feedback);

            // ✅ Save XML back to file
            TransformerFactory transformerFactory = TransformerFactory.newInstance();
            Transformer transformer = transformerFactory.newTransformer();
            DOMSource source = new DOMSource(doc);
            StreamResult result = new StreamResult(xmlFile);
            transformer.transform(source, result);

            // ✅ Get AI analysis from OpenAI
            String aiAnalysis = sendToOpenAI(faculty, course, rating, comments);

            // ✅ Pass data to JSP
            req.setAttribute("faculty", faculty);
            req.setAttribute("course", course);
            req.setAttribute("rating", rating);
            req.setAttribute("comments", comments);
            req.setAttribute("aiAnalysis", aiAnalysis);

            // ✅ Forward to AI Result page
            RequestDispatcher rd = req.getRequestDispatcher("aiResult.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.setContentType("text/html");
            resp.getWriter().println("<h3 style='color:red;'>Error saving feedback: " + e.getMessage() + "</h3>");
        }
    }

    // ✅ Send feedback details to OpenAI and receive analysis
    private String sendToOpenAI(String faculty, String course, String rating, String comments) {
        try {
            String prompt = "Analyze this student feedback for a faculty member:\n"
                    + "Faculty: " + faculty + "\n"
                    + "Course: " + course + "\n"
                    + "Rating: " + rating + "/5\n"
                    + "Comments: " + comments + "\n\n"
                    + "Summarize key strengths, weaknesses, and overall tone in 3-4 lines.";

            URL url = new URL("https://api.openai.com/v1/chat/completions");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Authorization", "Bearer " + OPENAI_API_KEY);
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setDoOutput(true);

            String jsonInput = "{"
                    + "\"model\": \"gpt-4-turbo\","
                    + "\"messages\": [{\"role\": \"user\", \"content\": \"" + prompt.replace("\"", "\\\"") + "\"}]"
                    + "}";

            try (OutputStream os = conn.getOutputStream()) {
                byte[] input = jsonInput.getBytes("utf-8");
                os.write(input, 0, input.length);
            }

            StringBuilder response = new StringBuilder();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream(), "utf-8"))) {
                String responseLine;
                while ((responseLine = br.readLine()) != null) {
                    response.append(responseLine.trim());
                }
            }

            String json = response.toString();

            // ✅ Extract AI content safely
            int start = json.indexOf("\"content\":\"");
            if (start > 0) {
                start += 11;
                int end = json.indexOf("\"}],", start);
                if (end > start) {
                    return json.substring(start, end)
                               .replace("\\n", "\n")
                               .replace("\\\"", "\"");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            return "AI analysis failed: " + e.getMessage();
        }
        return "No response from AI.";
    }
}
