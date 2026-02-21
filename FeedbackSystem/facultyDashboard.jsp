<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");

    if (username == null || !"Faculty".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Faculty Dashboard | AI Feedback Intelligence</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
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

    /* Floating particles */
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
      z-index: 2;
      position: relative;
      text-align: center;
    }

    .glass-card {
      backdrop-filter: blur(15px);
      background: rgba(255, 255, 255, 0.1);
      border-radius: 25px;
      box-shadow: 0 8px 35px rgba(0,0,0,0.3);
      padding: 3rem 4rem;
      width: 750px;
      animation: fadeIn 1.2s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background: radial-gradient(circle, #10b981, #1e3a8a);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2rem;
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
      padding: 10px 20px;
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
    }

    .stat-box {
      background: rgba(255,255,255,0.15);
      border-radius: 15px;
      padding: 20px;
      width: 180px;
      text-align: center;
      box-shadow: 0 4px 20px rgba(0,0,0,0.3);
    }

    .stat-box h4 {
      color: #10B981;
      font-size: 1.4rem;
      margin-bottom: 5px;
    }

    .stat-box span {
      color: #A5F3FC;
      font-size: 0.9rem;
    }
  </style>
</head>
<body>

  <!-- Floating Particles -->
  <div class="particle" style="width: 60px; height: 60px; top: 25%; left: 15%; animation-delay: 0s;"></div>
  <div class="particle" style="width: 30px; height: 30px; top: 65%; left: 75%; animation-delay: 2s;"></div>
  <div class="particle" style="width: 40px; height: 40px; top: 80%; left: 25%; animation-delay: 3s;"></div>
  <div class="particle" style="width: 20px; height: 20px; top: 45%; left: 60%; animation-delay: 1s;"></div>

  <div class="dashboard-container">
    <div class="glass-card">
      <div class="avatar">👨‍🏫</div>
      <h2>Welcome, <%= username %></h2>
      <p>Empowering Education through Smart AI Analytics</p>

      <div class="stats">
        <div class="stat-box">
          <h4>4.5 ⭐</h4>
          <span>Average Rating</span>
        </div>
        <div class="stat-box">
          <h4>128</h4>
          <span>Feedbacks Received</span>
        </div>
        <div class="stat-box">
          <h4>AI Insights</h4>
          <span>Updated Today</span>
        </div>
      </div>

      <div class="mt-4">
        <a href="reports" class="btn-custom">📊 View Performance Reports</a>
        <a href="aiResult.jsp" class="btn-custom">🧠 AI Insights</a>
        <a href="logout.jsp" class="btn-custom" style="background: linear-gradient(90deg, #ef4444, #b91c1c);">🚪 Logout</a>
      </div>
    </div>
  </div>

  <footer>© 2025 Ayush | AI Feedback Intelligence 💻</footer>

</body>
</html>
