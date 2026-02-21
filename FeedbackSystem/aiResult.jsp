<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String faculty = (String) request.getAttribute("faculty");
    String course = (String) request.getAttribute("course");
    String rating = (String) request.getAttribute("rating");
    String aiAnalysis = (String) request.getAttribute("aiAnalysis");

    if (faculty == null) faculty = "N/A";
    if (course == null) course = "N/A";
    if (rating == null) rating = "N/A";
    if (aiAnalysis == null) aiAnalysis = "AI is analyzing your feedback...";
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>AI Feedback Insights | AI Feedback Intelligence</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap');
    * { font-family: 'Poppins', sans-serif; margin: 0; padding: 0; }

    body {
      background: linear-gradient(135deg, #0f172a, #1e3a8a, #10b981);
      background-size: 300% 300%;
      animation: gradientShift 10s ease infinite;
      color: white;
      min-height: 100vh;
      padding: 50px 0;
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
      padding: 2.5rem 3rem;
      max-width: 1000px;
      margin: auto;
      animation: fadeIn 1.2s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    h2 {
      text-align: center;
      font-weight: 700;
      color: #A5F3FC;
      margin-bottom: 1rem;
    }

    .ai-badge {
      background: linear-gradient(90deg, #10B981, #3b82f6);
      padding: 0.6rem 1.2rem;
      border-radius: 20px;
      color: #fff;
      font-weight: 600;
      display: inline-block;
      margin-bottom: 1.5rem;
    }

    .section-title {
      font-size: 1.2rem;
      font-weight: 600;
      color: #A5F3FC;
      margin-top: 2rem;
      margin-bottom: 1rem;
    }

    .progress {
      height: 20px;
      background: rgba(255,255,255,0.1);
      border-radius: 12px;
      overflow: hidden;
    }

    .progress-bar {
      transition: width 1s ease;
    }

    .insight-box {
      background: rgba(255,255,255,0.08);
      border-radius: 15px;
      padding: 15px 20px;
      margin-bottom: 1rem;
      text-align: left;
    }

    .ai-output {
      background: rgba(255,255,255,0.1);
      border-radius: 15px;
      padding: 20px;
      font-size: 1rem;
      line-height: 1.6;
      white-space: pre-wrap;
      text-align: left;
      color: #e0f2fe;
      box-shadow: 0 0 10px rgba(59,130,246,0.3);
      animation: fadeIn 2s ease;
    }

    .btn-custom {
      background: linear-gradient(90deg, #10B981, #3b82f6);
      border: none;
      border-radius: 12px;
      padding: 10px 20px;
      color: white;
      font-weight: 600;
      transition: 0.3s;
    }

    .btn-custom:hover {
      transform: scale(1.05);
      box-shadow: 0 0 20px rgba(59,130,246,0.6);
    }

    .footer {
      text-align: center;
      color: rgba(255,255,255,0.8);
      margin-top: 30px;
    }

    .typing {
      border-right: 2px solid #A5F3FC;
      white-space: nowrap;
      overflow: hidden;
      width: 0;
      animation: typing 4s steps(60, end) forwards, blink 0.8s infinite;
    }

    @keyframes typing {
      from { width: 0; }
      to { width: 100%; }
    }

    @keyframes blink {
      50% { border-color: transparent; }
    }
  </style>
</head>
<body>

  <div class="glass-card text-center">
    <h2>🤖 AI Feedback Analysis Complete</h2>
    <p class="ai-badge">AI-Generated Insights for <strong><%= username %></strong></p>

    <div class="text-start mb-4">
      <p><strong>Faculty:</strong> <%= faculty %></p>
      <p><strong>Course:</strong> <%= course %></p>
      <p><strong>Rating:</strong> <%= rating %> / 5</p>
    </div>

    <!-- AI Summary -->
    <div class="section-title text-start">📊 AI Summary</div>
    <div class="ai-output">
      <div id="typedAI" class="typing"></div>
    </div>

    <!-- Performance Insights -->
    <div class="section-title">⭐ Performance Overview</div>
    <div class="mb-3 text-start">
      <p>Overall Teaching Satisfaction</p>
      <div class="progress">
        <div class="progress-bar bg-success" role="progressbar" style="width: 90%">Excellent (90%)</div>
      </div>
    </div>

    <div class="mb-3 text-start">
      <p>Content Clarity</p>
      <div class="progress">
        <div class="progress-bar bg-info" role="progressbar" style="width: 85%">Very Good (4.3/5)</div>
      </div>
    </div>

    <div class="mb-3 text-start">
      <p>Student Sentiment Positivity</p>
      <div class="progress">
        <div class="progress-bar bg-primary" role="progressbar" style="width: 88%">Positive (88%)</div>
      </div>
    </div>

    <!-- Sentiment Chart -->
    <div class="section-title">📈 Sentiment Chart</div>
    <canvas id="sentimentChart" height="130"></canvas>

    <div class="mt-4">
      <button class="btn-custom" onclick="location.href='studentDashboard.jsp'">⬅ Back to Dashboard</button>
      <button class="btn-custom ms-3" onclick="alert('Re-analyzing feedback with AI...')">🔁 Re-Analyze</button>
    </div>
  </div>

  <div class="footer">© 2025 Ayush | AI Feedback Intelligence 💻</div>

  <script>
    // ✅ Simulate AI typing output safely
    const aiText = `<%= aiAnalysis.replace("\"", "\\\"").replace("\n", "\\n") %>`;
    const aiContainer = document.getElementById('typedAI');
    let i = 0;
    function typeAI() {
      if (i < aiText.length) {
        aiContainer.textContent += aiText.charAt(i);
        i++;
        setTimeout(typeAI, 25);
      }
    }
    typeAI();

    // ✅ Sentiment visualization
    const rating = parseFloat("<%= rating %>");
    let positive = 70, neutral = 20, negative = 10;
    if (!isNaN(rating)) {
      positive = Math.min(100, rating * 18);
      neutral = 100 - positive - 10;
      negative = 10;
    }

    new Chart(document.getElementById('sentimentChart'), {
      type: 'doughnut',
      data: {
        labels: ['Positive', 'Neutral', 'Negative'],
        datasets: [{
          data: [positive, neutral, negative],
          backgroundColor: ['#10B981', '#FBBF24', '#EF4444'],
          hoverOffset: 8
        }]
      },
      options: {
        plugins: {
          legend: { labels: { color: 'white', font: { weight: 'bold' } } },
        }
      }
    });
  </script>

</body>
</html>
