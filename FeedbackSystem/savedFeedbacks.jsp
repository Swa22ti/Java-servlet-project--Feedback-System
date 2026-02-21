<%@ page import="java.util.*, java.io.*, javax.xml.parsers.*, org.w3c.dom.*" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Read XML feedback data
    String xmlPath = application.getRealPath("/WEB-INF/feedbacks/feedbacks.xml");
    File xmlFile = new File(xmlPath);
    List<Map<String, String>> feedbackList = new ArrayList<>();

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
                    Element e = (Element) nNode;
                    Map<String, String> fb = new HashMap<>();
                    fb.put("student", e.getElementsByTagName("student").item(0).getTextContent());
                    fb.put("course", e.getElementsByTagName("course").item(0).getTextContent());
                    fb.put("faculty", e.getElementsByTagName("faculty").item(0).getTextContent());
                    fb.put("rating", e.getElementsByTagName("rating").item(0).getTextContent());
                    fb.put("comments", e.getElementsByTagName("comments").item(0).getTextContent());
                    feedbackList.add(fb);
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Saved Feedbacks | AI Feedback Intelligence</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap');
    * { font-family: 'Poppins', sans-serif; }

    body {
      background: linear-gradient(135deg, #0f172a, #1e3a8a, #10b981);
      background-size: 300% 300%;
      animation: gradientShift 10s ease infinite;
      color: white;
      min-height: 100vh;
      overflow-x: hidden;
      padding: 60px 0;
    }

    @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    .particle {
      position: absolute;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.25);
      animation: float 10s infinite ease-in-out;
    }

    @keyframes float {
      0% { transform: translateY(0); opacity: 0.8; }
      50% { transform: translateY(-50px); opacity: 0.4; }
      100% { transform: translateY(0); opacity: 0.8; }
    }

    .glass-card {
      backdrop-filter: blur(20px);
      background: rgba(255, 255, 255, 0.12);
      border-radius: 25px;
      box-shadow: 0 8px 35px rgba(0,0,0,0.3);
      padding: 2.5rem 3rem;
      width: 85%;
      max-width: 1100px;
      margin: auto;
      animation: fadeIn 1.2s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(30px); }
      to { opacity: 1; transform: translateY(0); }
    }

    h2 {
      text-align: center;
      color: #A5F3FC;
      font-weight: 700;
      margin-bottom: 1rem;
    }

    .subtitle {
      text-align: center;
      color: rgba(255,255,255,0.9);
      margin-bottom: 2rem;
    }

    table {
      color: white;
      width: 100%;
    }

    thead {
      background: rgba(255,255,255,0.2);
    }

    th {
      color: #A5F3FC;
      font-weight: 600;
      text-align: center;
    }

    td {
      background: rgba(255,255,255,0.08);
      text-align: center;
      vertical-align: middle;
    }

    tr:hover td {
      background: rgba(16,185,129,0.15);
    }

    .btn-back {
      display: inline-block;
      margin-top: 20px;
      background: linear-gradient(90deg, #10B981, #3b82f6);
      border: none;
      border-radius: 12px;
      padding: 10px 20px;
      color: white;
      font-weight: 600;
      text-decoration: none;
      transition: 0.3s;
    }

    .btn-back:hover {
      transform: scale(1.05);
      box-shadow: 0 0 20px rgba(59,130,246,0.6);
    }

    footer {
      text-align: center;
      margin-top: 40px;
      color: rgba(255,255,255,0.85);
    }
  </style>
</head>
<body>

  <!-- Floating Particles -->
  <div class="particle" style="width: 60px; height: 60px; top: 15%; left: 10%; animation-delay: 0s;"></div>
  <div class="particle" style="width: 30px; height: 30px; top: 60%; left: 75%; animation-delay: 2s;"></div>
  <div class="particle" style="width: 50px; height: 50px; top: 80%; left: 30%; animation-delay: 3s;"></div>
  <div class="particle" style="width: 25px; height: 25px; top: 40%; left: 60%; animation-delay: 1s;"></div>

  <div class="glass-card">
    <h2>📋 All Submitted Feedbacks</h2>
    <p class="subtitle">Here’s a live overview of all feedbacks collected by our AI system — updated in real-time.</p>

    <% if (feedbackList.isEmpty()) { %>
      <div class="text-center mt-4 mb-4">
        <h5>No feedbacks have been submitted yet.</h5>
      </div>
    <% } else { %>
      <div class="table-responsive">
        <table class="table table-hover table-borderless align-middle">
          <thead>
            <tr>
              <th>👨‍🎓 Student</th>
              <th>📘 Course</th>
              <th>👩‍🏫 Faculty</th>
              <th>⭐ Rating</th>
              <th>💬 Comments</th>
            </tr>
          </thead>
          <tbody>
            <% for (Map<String, String> fb : feedbackList) { %>
              <tr>
                <td><%= fb.get("student") %></td>
                <td><%= fb.get("course") %></td>
                <td><%= fb.get("faculty") %></td>
                <td><%= fb.get("rating") %> / 5</td>
                <td><%= fb.get("comments") %></td>
              </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    <% } %>

    <div class="text-center">
      <a href="<%= role != null && role.equals("Admin") ? "adminDashboard.jsp" : "studentDashboard.jsp" %>" class="btn-back">⬅ Back to Dashboard</a>
    </div>
  </div>

  <footer>© 2025 Ayush | AI Feedback Intelligence 💻</footer>

</body>
</html>
