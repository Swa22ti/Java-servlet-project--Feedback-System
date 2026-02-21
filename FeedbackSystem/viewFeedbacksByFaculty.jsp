<%@ page import="java.util.*, java.io.*, javax.xml.parsers.*, org.w3c.dom.*" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");

    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Load XML feedback data
    String xmlPath = application.getRealPath("/WEB-INF/feedbacks/feedbacks.xml");
    File xmlFile = new File(xmlPath);

    Map<String, List<Map<String, String>>> facultyFeedbacks = new LinkedHashMap<>();

    if (xmlFile.exists()) {
        try {
            DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
            DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
            Document doc = dBuilder.parse(xmlFile);
            doc.getDocumentElement().normalize();

            NodeList nList = doc.getElementsByTagName("feedback");
            for (int i = 0; i < nList.getLength(); i++) {
                Node nNode = nList.item(i);
                if (nNode.getNodeType() == Node.ELEMENT_NODE) {
                    Element eElement = (Element) nNode;

                    String faculty = eElement.getElementsByTagName("faculty").item(0).getTextContent();
                    Map<String, String> feedback = new HashMap<>();
                    feedback.put("student", eElement.getElementsByTagName("student").item(0).getTextContent());
                    feedback.put("course", eElement.getElementsByTagName("course").item(0).getTextContent());
                    feedback.put("rating", eElement.getElementsByTagName("rating").item(0).getTextContent());
                    feedback.put("comments", eElement.getElementsByTagName("comments").item(0).getTextContent());

                    facultyFeedbacks.putIfAbsent(faculty, new ArrayList<>());
                    facultyFeedbacks.get(faculty).add(feedback);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Feedbacks by Faculty | AI Feedback Intelligence</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
  <style>
    * { font-family: 'Poppins', sans-serif; }

    body {
      background: linear-gradient(135deg, #0f172a, #1e3a8a, #10b981);
      background-size: 300% 300%;
      animation: gradientShift 10s ease infinite;
      color: white;
      min-height: 100vh;
      padding: 40px;
    }

    @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    .header {
      text-align: center;
      margin-bottom: 30px;
    }

    .glass-card {
      backdrop-filter: blur(20px);
      background: rgba(255, 255, 255, 0.12);
      border-radius: 20px;
      box-shadow: 0 8px 35px rgba(0,0,0,0.3);
      padding: 25px;
      margin-bottom: 15px;
      transition: all 0.3s ease;
    }

    .glass-card:hover {
      transform: scale(1.01);
      box-shadow: 0 0 20px rgba(16,185,129,0.5);
    }

    .rating-badge {
      padding: 6px 10px;
      border-radius: 10px;
      font-weight: bold;
      color: white;
    }

    .rating-high { background-color: #10B981; }
    .rating-mid { background-color: #FBBF24; }
    .rating-low { background-color: #EF4444; }

    .comment-box {
      background: rgba(255,255,255,0.1);
      border-radius: 10px;
      padding: 10px 15px;
      font-size: 0.95rem;
      color: rgba(255,255,255,0.85);
    }

    .accordion-button {
      background-color: rgba(255,255,255,0.15) !important;
      color: #A5F3FC !important;
      font-weight: 600;
      border-radius: 10px;
    }

    .accordion-item {
      background-color: transparent;
      border: none;
      margin-bottom: 15px;
    }

    .btn-back {
      background: linear-gradient(90deg, #10B981, #3b82f6);
      border: none;
      color: white;
      padding: 10px 20px;
      border-radius: 12px;
      text-decoration: none;
      font-weight: 600;
      transition: 0.3s;
    }

    .btn-back:hover {
      transform: scale(1.05);
      box-shadow: 0 0 15px rgba(59,130,246,0.6);
    }

    footer {
      text-align: center;
      margin-top: 40px;
      color: rgba(255,255,255,0.8);
    }
  </style>
</head>
<body>

  <div class="header">
    <h2 class="fw-bold text-info">👩‍🏫 Feedbacks by Faculty</h2>
    <p>Explore detailed feedback reports organized by faculty members</p>
    <a href="<%= role.equals("Admin") ? "adminDashboard.jsp" : "facultyDashboard.jsp" %>" class="btn-back">⬅ Back to Dashboard</a>
  </div>

  <div class="container">
    <div class="accordion" id="facultyAccordion">
      <%
        if (facultyFeedbacks.isEmpty()) {
      %>
          <div class="text-center mt-5">
            <h4>No feedbacks have been submitted yet.</h4>
          </div>
      <%
        } else {
          int index = 0;
          for (Map.Entry<String, List<Map<String, String>>> entry : facultyFeedbacks.entrySet()) {
              String faculty = entry.getKey();
              List<Map<String, String>> list = entry.getValue();
      %>
      <div class="accordion-item">
        <h2 class="accordion-header" id="heading<%= index %>">
          <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapse<%= index %>">
            👨‍🏫 <%= faculty %> — <%= list.size() %> Feedback(s)
          </button>
        </h2>
        <div id="collapse<%= index %>" class="accordion-collapse collapse" data-bs-parent="#facultyAccordion">
          <div class="accordion-body">
            <% for (Map<String, String> fb : list) {
                 int rating = Integer.parseInt(fb.get("rating"));
                 String ratingClass = rating >= 4 ? "rating-high" : (rating == 3 ? "rating-mid" : "rating-low");
            %>
            <div class="glass-card">
              <div class="d-flex justify-content-between align-items-center">
                <h5><strong>Course:</strong> <%= fb.get("course") %></h5>
                <span class="rating-badge <%= ratingClass %>"><%= rating %> / 5</span>
              </div>
              <p><strong>Student:</strong> <%= fb.get("student") %></p>
              <div class="comment-box mt-2"><%= fb.get("comments") %></div>
            </div>
            <% } %>
          </div>
        </div>
      </div>
      <% index++; } } %>
    </div>
  </div>

  <footer>© 2025 Ayush | AI Feedback Intelligence 💻</footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
