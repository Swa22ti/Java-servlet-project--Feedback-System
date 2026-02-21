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
  <title>AI Insights | AI Feedback Intelligence</title>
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

    .container-glass {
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

    .title {
      font-size: 1.8rem;
      font-weight: 700;
      color: #A5F3FC;
      margin-bottom: 1.5rem;
    }

    .ai-section {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 1.5rem;
      margin-bottom: 2rem;
    }

    .card {
      background: rgba(255,255,255,0.1);
      border: 1px solid rgba(255,255,255,0.2);
      border-radius: 18px;
      padding: 1.5rem;
      transition: transform 0.3s ease;
    }

    .card:hover {
      transform: scale(1.05);
      box-shadow: 0 0 25px rgba(16,185,129,0.6);
    }

    .progress-bar {
      background: linear-gradient(90deg, #10B981, #3b82f6);
    }

    .btn-back {
      background: linear-gradient(90deg, #3b82f6, #10B981);
      border: none;
      border-radius: 12px;
      padding: 8px 18px;
      color: white;
      font-weight: 600;
      transition: 0.3s;
    }

    .btn-back:hover {
      transform: scale(1.05);
      box-shadow: 0 0 20px rgba(16,185,129,0.6);
    }

    footer {
      position: fixed;
      bottom: 10px;
      right: 20px;
      font-size: 0.9rem;
      color: rgba(255,255,255,0.85);
    }
  </style>
</head>
<body>

  <!-- Floating Particles -->
  <div class="particle" style="width: 60px; height: 60px; top: 20%; left: 15%; animation-delay: 0s;"></div>
  <div class="particle" style="width: 30px; height: 30px; top: 60%; left: 75%; animation-delay: 2s;"></div>
  <div class="particle" style="width: 40px; height: 40px; top: 80%; left: 25%; animation-delay: 3s;"></div>
  <div class="particle" style="width: 20px; height: 20px; top: 40%; left: 60%; animation-delay: 1s;"></div>

  <div class="container-glass">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div class="title">🤖 AI Insights Dashboard</div>
      <a href="studentDashboard.jsp" class="btn-back">⬅ Back</a>
    </div>

    <h5 class="mb-4">Welcome back, <%= username %> 👋</h5>

    <div class="ai-section">
      <div class="card">
        <h5>📊 Learning Efficiency</h5>
        <p>AI model estimates your learning efficiency based on feedback and consistency.</p>
        <div class="progress">
          <div class="progress-bar" style="width: 85%;">85%</div>
        </div>
      </div>

      <div class="card">
        <h5>💡 Concept Mastery</h5>
        <p>Based on recent evaluations, you’ve improved your understanding in core subjects.</p>
        <div class="progress">
          <div class="progress-bar bg-info" style="width: 78%;">78%</div>
        </div>
      </div>

      <div class="card">
        <h5>🎯 Focus Index</h5>
        <p>AI analysis shows your focus sessions have increased by 12% this month.</p>
        <div class="progress">
          <div class="progress-bar bg-success" style="width: 92%;">92%</div>
        </div>
      </div>

      <div class="card">
        <h5>📈 Feedback Impact</h5>
        <p>Your input has contributed to a 15% improvement in course engagement metrics.</p>
        <div class="progress">
          <div class="progress-bar bg-warning" style="width: 88%;">88%</div>
        </div>
      </div>
    </div>

    <div class="mt-4 p-3 rounded" style="background: rgba(255,255,255,0.1); border: 1px solid rgba(255,255,255,0.2);">
      <h5>🧠 AI Summary:</h5>
      <p>
        “Great job, <%= username %>! You’re showing consistent growth across all metrics.  
        Keep maintaining feedback regularity — our AI predicts your academic improvement will continue rising by 10% next term.” 🚀
      </p>
    </div>
  </div>

  <footer>© 2025 Ayush | AI Feedback Intelligence 💻</footer>

</body>
</html>
