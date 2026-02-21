<%@ page import="java.util.*, java.io.*, javax.xml.parsers.*, org.w3c.dom.*" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Load XML feedback data
    String xmlPath = application.getRealPath("/WEB-INF/feedbacks/feedbacks.xml");
    File xmlFile = new File(xmlPath);
    Map<String, List<Integer>> facultyRatings = new HashMap<>();

    if (xmlFile.exists()) {
        try {
            DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
            DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
            Document doc = dBuilder.parse(xmlFile);
            doc.getDocumentElement().normalize();

            NodeList feedbackList = doc.getElementsByTagName("feedback");
            for (int i = 0; i < feedbackList.getLength(); i++) {
                Element feedback = (Element) feedbackList.item(i);
                String faculty = feedback.getElementsByTagName("faculty").item(0).getTextContent();
                int rating = Integer.parseInt(feedback.getElementsByTagName("rating").item(0).getTextContent());

                facultyRatings.computeIfAbsent(faculty, k -> new ArrayList<>()).add(rating);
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
  <title>Faculty Performance Reports | AI Feedback Intelligence</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap');
    * { font-family: 'Poppins', sans-serif; margin: 0; padding: 0; }

    body {
      background: linear-gradient(135deg, #0f172a, #1e3a8a, #10b981);
      background-size: 300% 300%;
      animation: gradientShift 10s ease infinite;
      min-height: 100vh;
      color: white;
      padding: 40px;
    }

    @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    .glass-card {
      backdrop-filter: blur(20px);
      background: rgba(255, 255, 255, 0.12);
      border-radius: 25px;
      box-shadow: 0 8px 35px rgba(0,0,0,0.3);
      padding: 2.5rem;
      max-width: 900px;
      margin: auto;
      animation: fadeIn 1.2s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    h2 {
      color: #A5F3FC;
      text-align: center;
      font-weight: 700;
      margin-bottom: 2rem;
    }

    .chart-container {
      position: relative;
      height: 350px;
      width: 100%;
    }

    .btn-back {
      display: block;
      margin: 25px auto 0 auto;
      background: linear-gradient(90deg, #10B981, #3b82f6);
      border: none;
      border-radius: 12px;
      color: white;
      padding: 10px 25px;
      font-weight: 600;
      text-decoration: none;
      transition: 0.3s;
      width: fit-content;
    }

    .btn-back:hover {
      transform: scale(1.05);
      box-shadow: 0 0 20px rgba(59,130,246,0.6);
    }
  </style>
</head>
<body>

  <div class="glass-card">
    <h2>📊 Faculty Performance Report</h2>

    <%
      if (facultyRatings.isEmpty()) {
    %>
      <p class="text-center">No feedback data available yet.</p>
    <%
      } else {
    %>
      <div class="chart-container">
        <canvas id="facultyChart"></canvas>
      </div>
    <%
      }
    %>

    <a href="facultyDashboard.jsp" class="btn-back">⬅ Back to Dashboard</a>
  </div>

  <script>
    const labels = [];
    const averages = [];

    <% 
      for (Map.Entry<String, List<Integer>> entry : facultyRatings.entrySet()) {
          List<Integer> ratings = entry.getValue();
          double avg = ratings.stream().mapToInt(Integer::intValue).average().orElse(0.0);
    %>
        labels.push("<%= entry.getKey() %>");
        averages.push(<%= String.format("%.2f", avg) %>);
    <% } %>

    if (labels.length > 0) {
new Chart(document.getElementById("facultyChart"), {
  type: 'bar',
  data: {
    labels: labels,
    datasets: [{
      label: 'Average Rating',
      data: averages,
      backgroundColor: 'rgba(16,185,129,0.8)',
      borderColor: 'rgba(16,185,129,1)',
      borderWidth: 2,
      borderRadius: 10
    }]
  },
  options: {
    responsive: true,
    scales: {
      x: {
        ticks: { color: 'rgba(255,255,255,0.9)', font: { weight: '600' } },
        grid: { color: 'rgba(255,255,255,0.1)' }
      },
      y: {
        beginAtZero: true,
        max: 5,
        ticks: { color: 'rgba(255,255,255,0.9)', stepSize: 1 },
        grid: { color: 'rgba(255,255,255,0.1)' }
      }
    },
    plugins: {
      legend: {
        labels: { color: 'rgba(255,255,255,0.9)', font: { weight: 'bold' } }
      },
      title: {
        display: true,
        text: 'Average Faculty Ratings (1–5)',
        color: '#A5F3FC',
        font: { size: 18, weight: 'bold' }
      }
    }
  }
});

    }
  </script>

</body>
</html>
