<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Submit Feedback | AI Feedback Intelligence</title>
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
      overflow-x: hidden;
      color: #fff;
      padding: 50px 0;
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
      0% { transform: translateY(0); opacity: 0.9; }
      50% { transform: translateY(-50px); opacity: 0.4; }
      100% { transform: translateY(0); opacity: 0.9; }
    }

    .glass-card {
      backdrop-filter: blur(20px);
      background: rgba(255, 255, 255, 0.1);
      border-radius: 25px;
      padding: 2.5rem 3rem;
      box-shadow: 0 8px 35px rgba(0,0,0,0.4);
      animation: fadeIn 1.2s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(25px); }
      to { opacity: 1; transform: translateY(0); }
    }

    h2 {
      color: #A5F3FC;
      text-align: center;
      font-weight: 700;
      margin-bottom: 1rem;
    }

    .ai-subtitle {
      text-align: center;
      color: rgba(255,255,255,0.85);
      margin-bottom: 2rem;
    }

    /* 🔹 Dropdown & input fields */
    .form-control, .form-select {
      background: rgba(255,255,255,0.15);
      border: 1px solid rgba(255,255,255,0.3);
      color: #ffffff !important;
      border-radius: 12px;
      transition: all 0.3s ease;
      appearance: none;
      background-image: linear-gradient(45deg, transparent 50%, #10B981 50%), 
                        linear-gradient(135deg, #10B981 50%, transparent 50%);
      background-position: calc(100% - 20px) calc(1em + 2px), calc(100% - 15px) calc(1em + 2px);
      background-size: 6px 6px, 6px 6px;
      background-repeat: no-repeat;
      padding-right: 2.5rem;
    }

    .form-select option {
      background-color: #0f172a !important;
      color: #ffffff !important;
    }

    .form-control:focus, .form-select:focus {
      border-color: #10B981;
      box-shadow: 0 0 15px #10B981;
      background-color: rgba(16, 185, 129, 0.1);
      color: #fff;
    }

    label { color: rgba(255,255,255,0.85); }

    .btn-submit {
      background: linear-gradient(90deg, #10B981, #3b82f6);
      border: none;
      border-radius: 12px;
      padding: 12px 0;
      font-weight: 600;
      color: white;
      width: 100%;
      transition: 0.3s;
    }
    .btn-submit:hover {
      transform: scale(1.05);
      box-shadow: 0 0 25px rgba(59,130,246,0.6);
    }

    .btn-back {
      background: linear-gradient(90deg, #3b82f6, #10B981);
      border: none;
      border-radius: 12px;
      padding: 8px 18px;
      color: white;
      font-weight: 600;
      text-decoration: none;
      transition: 0.3s;
    }
    .btn-back:hover {
      transform: scale(1.05);
      box-shadow: 0 0 20px rgba(16,185,129,0.6);
    }

    .insight-panel {
      backdrop-filter: blur(20px);
      background: rgba(255,255,255,0.12);
      border-radius: 20px;
      padding: 2rem;
      height: 100%;
    }
    .insight-item {
      background: rgba(255,255,255,0.1);
      border-radius: 10px;
      padding: 10px;
      margin-bottom: 10px;
      font-size: 0.95rem;
      transition: transform 0.3s ease, background 0.3s ease;
    }
    .insight-item:hover {
      transform: scale(1.03);
      background: rgba(16,185,129,0.15);
    }

    footer {
      text-align: center;
      color: rgba(255,255,255,0.85);
      margin-top: 30px;
    }
  </style>
</head>
<body>

  <!-- Floating Particles -->
  <div class="particle" style="width: 50px; height: 50px; top: 10%; left: 15%;"></div>
  <div class="particle" style="width: 30px; height: 30px; top: 60%; left: 80%;"></div>
  <div class="particle" style="width: 40px; height: 40px; top: 75%; left: 30%;"></div>
  <div class="particle" style="width: 25px; height: 25px; top: 35%; left: 65%;"></div>

  <div class="container">
    <h2>🧠 Submit Your Feedback</h2>
    <p class="ai-subtitle">Welcome, <strong><%= username %></strong> 👋 — Your feedback fuels our AI to enhance learning experiences and faculty insights.</p>

    <div class="row g-4 align-items-stretch">
      <!-- Feedback Form -->
      <div class="col-md-7">
        <div class="glass-card">
          <form action="submitFeedback.jsp" method="post">

            <div class="form-floating mb-3">
              <select class="form-select" name="course" id="course" required>
                <option value="">Select Course</option>
                <option value="AI">Artificial Intelligence</option>
                <option value="ML">Machine Learning</option>
                <option value="CN">Computer Networks</option>
                <option value="DBMS">Database Systems</option>
                <option value="OS">Operating Systems</option>
              </select>
              <label for="course">Course</label>
            </div>

            <div class="form-floating mb-3">
              <select class="form-select" name="faculty" id="faculty" required>
                <option value="">Select Faculty</option>
                <option value="Dr. Sharma">Dr. Sharma</option>
                <option value="Prof. Gupta">Prof. Gupta</option>
                <option value="Ms. Ritu">Ms. Ritu</option>
                <option value="Mr. Suresh">Mr. Suresh</option>
              </select>
              <label for="faculty">Faculty</label>
            </div>

            <div class="form-floating mb-3">
              <input type="number" class="form-control" id="rating" name="rating" min="1" max="5" placeholder="Rating (1–5)" required>
              <label for="rating">Rating (1–5)</label>
            </div>

            <div class="form-floating mb-3">
              <textarea class="form-control" name="comments" id="comments" style="height: 120px;" placeholder="Your feedback..." required></textarea>
              <label for="comments">Comments</label>
            </div>

            <button type="submit" class="btn-submit">🚀 Submit Feedback</button>
            <div class="text-center mt-3">
              <a href="studentDashboard.jsp" class="btn-back">⬅ Back to Dashboard</a>
            </div>
          </form>
        </div>
      </div>

      <!-- Right AI Insight Panel -->
      <div class="col-md-5">
        <div class="insight-panel">
          <h5 class="text-info mb-3">🤖 AI Smart Suggestions</h5>
          <div class="insight-item">📊 More detailed feedback enables AI to analyze trends effectively.</div>
          <div class="insight-item">💡 Courses like <strong>AI</strong> and <strong>ML</strong> are trending — your feedback drives improvement.</div>
          <div class="insight-item">📈 Constructive comments strengthen AI-based curriculum insights.</div>
          <div class="insight-item">🎯 Honest ratings allow AI to predict satisfaction metrics accurately.</div>

          <canvas id="sentimentGauge" height="150"></canvas>
        </div>
      </div>
    </div>
  </div>

  <footer>© 2025 Ayush | AI Feedback Intelligence 💻</footer>

  <script>
    // Chart.js: simulated sentiment
    new Chart(document.getElementById('sentimentGauge'), {
      type: 'doughnut',
      data: {
        labels: ['Positive', 'Neutral', 'Negative'],
        datasets: [{
          data: [72, 23, 5],
          backgroundColor: ['#10B981', '#FBBF24', '#EF4444'],
          borderWidth: 1
        }]
      },
      options: {
        cutout: '70%',
        plugins: {
          legend: { labels: { color: 'white' } },
          title: {
            display: true,
            text: 'Live Sentiment Gauge',
            color: '#A5F3FC',
            font: { weight: 'bold', size: 16 }
          }
        }
      }
    });
  </script>
</body>
</html>
