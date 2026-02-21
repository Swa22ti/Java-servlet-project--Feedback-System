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
  <title>Student Dashboard | AI Feedback Intelligence</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap');
    * { font-family: 'Poppins', sans-serif; margin: 0; padding: 0; }

    body {
      background: linear-gradient(135deg, #0f172a, #1e3a8a, #10b981);
      background-size: 300% 300%;
      animation: gradientShift 10s ease infinite;
      height: 100vh;
      overflow: hidden;
      display: flex;
      align-items: center;
      justify-content: center;
      position: relative;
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
      background: rgba(255, 255, 255, 0.2);
      animation: float 10s infinite ease-in-out;
    }
    @keyframes float {
      0% { transform: translateY(0); opacity: 0.8; }
      50% { transform: translateY(-50px); opacity: 0.4; }
      100% { transform: translateY(0); opacity: 0.8; }
    }

    .dashboard-container {
      backdrop-filter: blur(20px);
      background: rgba(255, 255, 255, 0.12);
      border-radius: 25px;
      box-shadow: 0 8px 35px rgba(0,0,0,0.3);
      padding: 2rem 3rem;
      width: 85%;
      max-width: 1000px;
      z-index: 2;
      text-align: center;
      animation: fadeIn 1.2s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .dashboard-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 2rem;
    }

    .ai-avatar {
      width: 70px;
      height: 70px;
      border-radius: 50%;
      background: radial-gradient(circle at center, #10b981 0%, #1e3a8a 100%);
      box-shadow: 0 0 25px rgba(16,185,129,0.6);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.8rem;
      color: #fff;
      animation: glowPulse 3s infinite;
    }
    @keyframes glowPulse {
      0%, 100% { box-shadow: 0 0 20px rgba(16,185,129,0.7); }
      50% { box-shadow: 0 0 35px rgba(16,185,129,1); }
    }

    .brand-title {
      font-size: 1.7rem;
      font-weight: 700;
      color: #A5F3FC;
    }

    .welcome-text {
      font-size: 1.2rem;
      font-weight: 500;
      color: rgba(255,255,255,0.9);
    }

    .card {
      background: rgba(255, 255, 255, 0.1);
      border: 1px solid rgba(255,255,255,0.2);
      border-radius: 20px;
      padding: 1.5rem;
      color: #fff;
      transition: all 0.3s ease;
      height: 100%;
    }

    .card:hover {
      transform: scale(1.05);
      box-shadow: 0 0 20px rgba(59,130,246,0.6);
    }

    .btn-custom {
      background: linear-gradient(90deg, #10B981, #3b82f6);
      border: none;
      border-radius: 12px;
      padding: 10px 0;
      font-weight: 600;
      color: white;
      transition: 0.3s;
    }

    .btn-custom:hover {
      transform: scale(1.05);
      box-shadow: 0 0 20px rgba(59,130,246,0.6);
    }

    .btn-logout {
      background: linear-gradient(90deg, #ef4444, #f97316);
      border: none;
      border-radius: 12px;
      padding: 8px 16px;
      color: white;
      font-weight: 600;
      transition: 0.3s;
    }

    .btn-logout:hover {
      transform: scale(1.05);
      box-shadow: 0 0 20px rgba(239,68,68,0.6);
    }

    footer {
      position: fixed;
      bottom: 10px;
      right: 20px;
      font-size: 0.9rem;
      color: rgba(255,255,255,0.8);
    }
  </style>
</head>
<body>

  <!-- Floating Particles -->
  <div class="particle" style="width: 60px; height: 60px; top: 20%; left: 15%; animation-delay: 0s;"></div>
  <div class="particle" style="width: 30px; height: 30px; top: 60%; left: 75%; animation-delay: 2s;"></div>
  <div class="particle" style="width: 40px; height: 40px; top: 80%; left: 25%; animation-delay: 3s;"></div>
  <div class="particle" style="width: 20px; height: 20px; top: 40%; left: 60%; animation-delay: 1s;"></div>

  <div class="dashboard-container">
    <div class="dashboard-header">
      <div class="ai-avatar">🎓</div>
      <div class="brand-title">Student Dashboard</div>
      <button class="btn-logout" onclick="window.location.href='login.jsp'">Logout</button>

    </div>

    <div class="welcome-text mb-4">
      Welcome, <strong><%= username %></strong> 👋<br>
      Ready to share your valuable feedback?
    </div>

    <div class="row g-4">
      <div class="col-md-3">
        <div class="card">
          <h5>📝 Submit Feedback</h5>
          <p>Provide feedback for your courses and faculty to improve learning outcomes.</p>
          <a href="feedbackForm.jsp" class="btn btn-custom w-100">Go</a>
        </div>
      </div>

      <div class="col-md-3">
        <div class="card">
          <h5>📋 View Submitted Feedbacks</h5>
          <p>See all your feedback submissions saved in the system.</p>
          <a href="savedFeedbacks.jsp" class="btn btn-custom w-100">View</a>
        </div>
      </div>

      <div class="col-md-3">
        <div class="card">
          <h5>📈 View Progress</h5>
          <p>Track how your feedback contributes to performance and course improvement.</p>
          <a href="progress.jsp" class="btn btn-custom w-100">Open</a>
        </div>
      </div>

      <div class="col-md-3">
        <div class="card">
          <h5>🧠 AI Insights</h5>
          <p>See analytics generated by our AI model to enhance your academic journey.</p>
          <a href="aiInsights.jsp" class="btn btn-custom w-100">Explore</a>
        </div>
      </div>
    </div>
  </div>

  <footer>© 2025 Ayush | AI Feedback Intelligence 💻</footer>

</body>
</html>
