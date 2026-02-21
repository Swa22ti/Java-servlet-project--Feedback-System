<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");

    if (username == null || !"Admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard | AI Feedback Intelligence</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <style>
    * { font-family: 'Poppins', sans-serif; }

    body {
      margin: 0;
      padding: 0;
      height: 100vh;
      background: linear-gradient(135deg, #0f172a, #1e3a8a, #10b981);
      background-size: 300% 300%;
      animation: gradientShift 10s ease infinite;
      overflow-x: hidden;
      color: #fff;
    }

    @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    .particle {
      position: absolute;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.15);
      animation: float 10s infinite ease-in-out;
    }
    @keyframes float {
      0% { transform: translateY(0); opacity: 0.8; }
      50% { transform: translateY(-40px); opacity: 0.4; }
      100% { transform: translateY(0); opacity: 0.8; }
    }

    .dashboard-container {
      display: flex;
      height: 100vh;
      align-items: center;
      justify-content: center;
      flex-direction: column;
      text-align: center;
      z-index: 2;
      position: relative;
    }

    .glass-card {
      backdrop-filter: blur(20px);
      background: rgba(255, 255, 255, 0.12);
      border-radius: 25px;
      box-shadow: 0 8px 35px rgba(0,0,0,0.3);
      padding: 3rem 4rem;
      width: 850px;
      animation: fadeIn 1.2s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .avatar {
      width: 90px;
      height: 90px;
      border-radius: 50%;
      background: radial-gradient(circle, #3b82f6, #10b981);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2.5rem;
      margin: 0 auto 20px;
      box-shadow: 0 0 25px rgba(16,185,129,0.6);
    }

    h2 {
      color: #A5F3FC;
      font-weight: 700;
      margin-bottom: 15px;
    }

    p {
      color: rgba(255,255,255,0.85);
    }

    .btn-custom {
      background: linear-gradient(90deg, #10B981, #3b82f6);
      border: none;
      border-radius: 12px;
      color: #fff;
      font-weight: 600;
      padding: 10px 25px;
      margin: 10px;
      transition: 0.3s;
      text-decoration: none;
      display: inline-block;
    }

    .btn-custom:hover {
      transform: scale(1.05);
      box-shadow: 0 0 20px rgba(59,130,246,0.6);
    }

    footer {
      position: fixed;
      bottom: 10px;
      right: 20px;
      color: rgba(255,255,255,0.8);
      font-size: 0.9rem;
    }

    .stats {
      display: flex;
      justify-content: center;
      gap: 1.5rem;
      margin-top: 20px;
      flex-wrap: wrap;
    }

    .stat-box {
      background: rgba(255,255,255,0.15);
      border-radius: 15px;
      padding: 20px;
      width: 200px;
      text-align: center;
      box-shadow: 0 4px 20px rgba(0,0,0,0.3);
    }

    .stat-box h4 {
      color: #10B981;
      font-size: 1.5rem;
      margin-bottom: 5px;
    }

    .stat-box span {
      color: #A5F3FC;
      font-size: 0.9rem;
    }

    canvas {
      max-width: 600px;
      margin-top: 30px;
    }
  </style>
</head>
<body>

  <!-- Floating Particles -->
  <div class="particle" style="width: 60px; height: 60px; top: 20%; left: 15%; animation-delay: 0s;"></div>
  <div class="particle" style="width: 30px; height: 30px; top: 65%; left: 75%; animation-delay: 2s;"></div>
  <div class="particle" style="width: 40px; height: 40px; top: 80%; left: 25%; animation-delay: 3s;"></div>
  <div class="particle" style="width: 20px; height: 20px; top: 45%; left: 60%; animation-delay: 1s;"></div>

  <div class="dashboard-container">
    <div class="glass-card">
      <div class="avatar">🧑‍💼</div>
      <h2>Welcome, <%= username %></h2>
      <p>Comprehensive Administrative Control with AI-driven Insights</p>

      <div class="stats">
        <div class="stat-box">
          <h4>24</h4>
          <span>Active Faculty</span>
        </div>
        <div class="stat-box">
          <h4>480+</h4>
          <span>Total Feedbacks</span>
        </div>
        <div class="stat-box">
          <h4>4.4 ⭐</h4>
          <span>Average Rating Overall</span>
        </div>
        <div class="stat-box">
          <h4>AI</h4>
          <span>Insights Generated</span>
        </div>
      </div>

      <canvas id="overviewChart"></canvas>

      <div class="mt-4">
        <a href="reports" class="btn-custom">📊 View All Reports</a>
        <a href="facultyDashboard.jsp" class="btn-custom">👩‍🏫 Faculty Overview</a>
        <a href="aiResult.jsp" class="btn-custom">🧠 AI Analytics</a>
        <a href="logout.jsp" class="btn-custom" style="background: linear-gradient(90deg, #ef4444, #b91c1c);">🚪 Logout</a>
      </div>
    </div>
  </div>

  <footer>© 2025 Ayush | AI Feedback Intelligence 💻</footer>

  <script>
    // Mini overview chart — placeholder sample data
    const ctx = document.getElementById("overviewChart").getContext("2d");
    new Chart(ctx, {
      type: "line",
      data: {
        labels: ["AI", "ML", "CN", "DSA", "OOP"],
        datasets: [{
          label: "Average Rating",
          data: [4.3, 4.6, 4.2, 4.7, 4.4],
          fill: true,
          borderColor: "#10B981",
          backgroundColor: "rgba(16,185,129,0.2)",
          tension: 0.3,
          borderWidth: 2,
          pointRadius: 5,
          pointBackgroundColor: "#10B981"
        }]
      },
      options: {
        scales: {
          y: { beginAtZero: true, max: 5 }
        },
        plugins: {
          legend: { labels: { color: "#A5F3FC" } }
        }
      }
    });
  </script>
</body>
</html>
