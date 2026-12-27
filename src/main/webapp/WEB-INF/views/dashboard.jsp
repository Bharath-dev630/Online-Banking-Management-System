
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | SecureBank</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f1f5f9;
            color: #1e293b;
        }

        /* Navbar */
        .navbar {
            background: #0f172a;
            color: white;
            padding: 18px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .brand {
            font-size: 24px;
            font-weight: bold;
            color: white;
        }

        .brand span {
            color: #60a5fa;
        }

        .logout-btn {
            background: #ef4444;
            color: white;
            padding: 10px 20px;
            border-radius: 7px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .logout-btn:hover {
            background: #dc2626;
        }

        /* Main container */
        .container {
            width: 86%;
            max-width: 1200px;
            margin: 35px auto;
        }

        .welcome-section {
            margin-bottom: 30px;
        }

        .welcome-section h1 {
            font-size: 28px;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .welcome-section p {
            color: #64748b;
            font-size: 15px;
        }

        /* Balance card */
        .balance-card {
            background: linear-gradient(120deg, #1d4ed8, #2563eb, #38bdf8);
            color: white;
            padding: 32px;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(37, 99, 235, 0.2);
            margin-bottom: 30px;
        }

        .balance-card p {
            font-size: 15px;
            opacity: 0.9;
            margin-bottom: 12px;
        }

        .balance-card h2 {
            font-size: 36px;
            margin-bottom: 22px;
        }

        .balance-card .account-number {
            font-size: 14px;
            opacity: 0.9;
        }

        /* Account details */
        .section-title {
            font-size: 21px;
            margin-bottom: 18px;
            color: #0f172a;
        }

        .account-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 35px;
        }

        .detail-card {
            background: white;
            padding: 23px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.05);
            border: 1px solid #e2e8f0;
        }

        .detail-card p {
            color: #64748b;
            font-size: 14px;
            margin-bottom: 10px;
        }

        .detail-card h3 {
            font-size: 18px;
            color: #1e40af;
            word-break: break-word;
        }

        /* Action cards */
        .actions-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .action-card {
            background: white;
            padding: 28px 22px;
            border-radius: 12px;
            text-align: center;
            text-decoration: none;
            border: 1px solid #e2e8f0;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.05);
            transition: 0.3s;
        }

        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            border-color: #93c5fd;
        }

        .action-icon {
            font-size: 35px;
            margin-bottom: 14px;
        }

        .action-card h3 {
            color: #1e40af;
            font-size: 17px;
            margin-bottom: 8px;
        }

        .action-card p {
            color: #64748b;
            font-size: 13px;
            line-height: 1.5;
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 25px;
            margin-top: 45px;
            background: #0f172a;
            color: #94a3b8;
            font-size: 13px;
        }
        #bubbles {
            position: fixed;
            inset: 0;
            width: 100%;
            height: 100%;
            z-index: -1;              /* behind the content */
            pointer-events: none;     /* doesn't block clicks */
        }
        /* Responsive */
        @media (max-width: 768px) {
            .container {
                width: 92%;
            }

            .account-grid,
            .actions-grid {
                grid-template-columns: 1fr;
            }

            .welcome-section h1 {
                font-size: 23px;
            }

            .balance-card h2 {
                font-size: 29px;
            }
        }

        @media (max-width: 480px) {
            .navbar {
                padding: 16px 5%;
            }

            .brand {
                font-size: 20px;
            }

            .logout-btn {
                padding: 9px 13px;
            }

            .balance-card {
                padding: 24px;
            }
        }
    </style>
</head>

<body>
    <canvas id="bubbles" aria-hidden="true"></canvas>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="brand">Secure<span>Bank</span></div>

        <a href="${pageContext.request.contextPath}/logout"
           class="logout-btn">
            Logout
        </a>
    </nav>

    <main class="container">

        <!-- Welcome Section -->
        <section class="welcome-section">
            <h1>Welcome, ${sessionScope.customerName}!</h1>
            <p>Here's an overview of your banking account.</p>
        </section>

        <!-- Available Balance -->
        <section class="balance-card">
            <p>Available Balance</p>

            <h2>₹ ${account.balance}</h2>

            <div class="account-number">
                Account Number: ${account.accountNumber}
            </div>
        </section>

        <!-- Account Details -->
        <h2 class="section-title">Account Details</h2>

        <section class="account-grid">

            <div class="detail-card">
                <p>Account Number</p>
                <h3>${account.accountNumber}</h3>
            </div>

            <div class="detail-card">
                <p>Account Type</p>
                <h3>${account.accountType}</h3>
            </div>

            <div class="detail-card">
                <p>Account Status</p>
                <h3>${account.status}</h3>
            </div>

        </section>

        <!-- Banking Services -->
        <h2 class="section-title">Banking Services</h2>

        <section class="actions-grid">

            <a href="${pageContext.request.contextPath}/account/deposit"
               class="action-card">

                <div class="action-icon">💰</div>
                <h3>Deposit Money</h3>
                <p>Add money to your bank account securely.</p>

            </a>

            <a href="${pageContext.request.contextPath}/account/withdraw"
               class="action-card">

                <div class="action-icon">💸</div>
                <h3>Withdraw Money</h3>
                <p>Withdraw money from your available balance.</p>

            </a>

            <a href="${pageContext.request.contextPath}/transactions"
               class="action-card">

                <div class="action-icon">📊</div>
                <h3>Transaction History</h3>
                <p>View your previous banking transactions.</p>

            </a>

        </section>

    </main>

    <footer class="footer">
        © 2026 SecureBank. All rights reserved.
        <br><br>
        Your trusted banking partner.
    </footer>
    <script>
    const canvas = document.getElementById("bubbles");
    const ctx = canvas.getContext("2d");
    let balls = [];

    function setup() {
        canvas.width = window.innerWidth;
        canvas.height = window.innerHeight;
        const count = window.innerWidth < 550 ? 12 : 25;

        balls = Array.from({ length: count }, () => {
            const angle = Math.random() * Math.PI * 2;   // any direction
            const speed = 0.3 + Math.random() * 0.6;
            return {
                x: Math.random() * canvas.width,
                y: Math.random() * canvas.height,
                dx: Math.cos(angle) * speed,
                dy: Math.sin(angle) * speed,
                r: 12 + Math.random() * 28               // size
            };
        });
    }

    function drawBall(b) {
        const shine = ctx.createRadialGradient(
            b.x - b.r * 0.35, b.y - b.r * 0.35, b.r * 0.1,
            b.x, b.y, b.r
        );
        shine.addColorStop(0, "rgba(255, 255, 255, 0.9)");
        shine.addColorStop(0.4, "rgba(186, 230, 253, 0.25)");
        shine.addColorStop(1, "rgba(96, 165, 250, 0.3)");

        ctx.fillStyle = shine;
        ctx.beginPath();
        ctx.arc(b.x, b.y, b.r, 0, Math.PI * 2);
        ctx.fill();
    }

    function draw() {
        ctx.clearRect(0, 0, canvas.width, canvas.height);

        for (const b of balls) {
            b.x += b.dx;
            b.y += b.dy;
            if (b.x < b.r) b.dx = Math.abs(b.dx);        // bounce off edges
            if (b.x > canvas.width - b.r) b.dx = -Math.abs(b.dx);
            if (b.y < b.r) b.dy = Math.abs(b.dy);
            if (b.y > canvas.height - b.r) b.dy = -Math.abs(b.dy);
            drawBall(b);
        }

        requestAnimationFrame(draw);                     // repeat forever
    }

    window.addEventListener("resize", setup);
    setup();
    draw();
</script>
</body>
</html>
