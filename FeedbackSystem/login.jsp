<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Login | AI Feedback Intelligence</title>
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
    }

    @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    /* Floating particle lights */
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

    /* Glass Login Card */
    .glass-card {
      backdrop-filter: blur(18px);
      background: rgba(255, 255, 255, 0.12);
      border-radius: 25px;
      box-shadow: 0 8px 35px rgba(0,0,0,0.3);
      padding: 3rem 2.5rem;
      width: 400px;
      z-index: 2;
      text-align: center;
      color: #fff;
      animation: fadeIn 1.2s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: scale(0.9); }
      to { opacity: 1; transform: scale(1); }
    }

    .brand-title {
      font-size: 2rem;
      font-weight: 700;
      color: #A5F3FC;
    }

    .ai-avatar {
      width: 90px;
      height: 90px;
      border-radius: 50%;
      background: radial-gradient(circle at center, #10b981 0%, #1e3a8a 100%);
      box-shadow: 0 0 25px rgba(16,185,129,0.6);
      margin: 0 auto 15px auto;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2.2rem;
      color: #fff;
      animation: glowPulse 3s infinite;
    }

    @keyframes glowPulse {
      0%, 100% { box-shadow: 0 0 20px rgba(16,185,129,0.7); }
      50% { box-shadow: 0 0 35px rgba(16,185,129,1); }
    }

    .typing {
      font-size: 0.95rem;
      color: rgba(255,255,255,0.85);
      min-height: 25px;
      margin-bottom: 1rem;
      border-right: 2px solid #fff;
      white-space: nowrap;
      overflow: hidden;
      width: 0;
      animation: typing 3s steps(30) 1s forwards, blink 1s infinite;
    }

    @keyframes typing {
      from { width: 0; }
      to { width: 100%; }
    }

    @keyframes blink {
      50% { border-color: transparent; }
    }

    /* ✅ Fixed Dropdown Styling */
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
      box-shadow: 0 0 12px #10B981;
      background-color: rgba(16, 185, 129, 0.1);
      color: #fff;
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

    footer {
      position: fixed;
      bottom: 12px;
      right: 20px;
      font-size: 0.9rem;
      color: rgba(255,255,255,0.85);
    }
  </style>
</head>
<body>

  <!-- ✨ Floating Particles -->
  <div class="particle" style="width: 60px; height: 60px; top: 20%; left: 15%; animation-delay: 0s;"></div>
  <div class="particle" style="width: 30px; height: 30px; top: 60%; left: 75%; animation-delay: 2s;"></div>
  <div class="particle" style="width: 40px; height: 40px; top: 80%; left: 25%; animation-delay: 3s;"></div>
  <div class="particle" style="width: 20px; height: 20px; top: 40%; left: 60%; animation-delay: 1s;"></div>

  <!-- 🧠 Login Card -->
  <div class="glass-card">
    <div class="ai-avatar">🤖</div>
    <div class="brand-title mb-2">AI Feedback Intelligence</div>
    <div id="aiGreeting" class="mb-2 fw-semibold text-info"></div>
    <div class="typing" id="typedText"></div>

    <form action="login" method="post">
      <div class="form-floating mb-3">
        <input type="text" name="username" class="form-control" id="username" placeholder="Username" required>
        <label for="username">Username</label>
      </div>
      <div class="form-floating mb-3">
        <select class="form-select" name="role" id="role" required>
          <option value="">Select Role</option>
          <option value="Student">Student</option>
          <option value="Faculty">Faculty</option>
          <option value="Admin">Admin</option>
        </select>
        <label for="role">Role</label>
      </div>
      <button type="submit" class="btn btn-custom w-100">Login</button>
    </form>
  </div>

  <footer>© 2025 Ayush | AI Feedback Intelligence 💻</footer>

  <script>
    // 🤖 AI Greeting Logic
    const greetings = [
      "Hello, Human 👋",
      "Welcome back, Ayush 🚀",
      "System ready for your insights 🧠",
      "Let's improve learning today 🌟"
    ];
    document.getElementById("aiGreeting").textContent = greetings[Math.floor(Math.random() * greetings.length)];

    // ✍️ Typing Text Simulation
    const text = "Empowering Education through Smart AI Analytics...";
    let i = 0;
    const typingSpeed = 70;
    function typeText() {
      if (i < text.length) {
        document.getElementById("typedText").textContent += text.charAt(i);
        i++;
        setTimeout(typeText, typingSpeed);
      }
    }
    setTimeout(typeText, 1000);
  </script>

</body>
</html>
