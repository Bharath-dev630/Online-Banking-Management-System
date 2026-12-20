
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error | SecureBank</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            background: linear-gradient(135deg, #0f172a, #1d4ed8, #38bdf8);
        }

        .error-container {
            width: 100%;
            max-width: 450px;
            background: #ffffff;
            padding: 42px 35px;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 15px 45px rgba(0, 0, 0, 0.25);
        }

        .error-icon {
            width: 75px;
            height: 75px;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto 22px;
            border-radius: 50%;
            background: #fee2e2;
            color: #dc2626;
            font-size: 38px;
        }

        .error-container h2 {
            color: #1e293b;
            font-size: 25px;
            margin-bottom: 12px;
        }

        .subtitle {
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .error-message {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #dc2626;
            padding: 14px;
            border-radius: 9px;
            font-size: 14px;
            line-height: 1.5;
            margin-bottom: 25px;
            overflow-wrap: anywhere;
        }

        .dashboard-btn {
            display: inline-block;
            width: 100%;
            padding: 14px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 9px;
            font-size: 15px;
            font-weight: 600;
            transition: 0.3s;
        }

        .dashboard-btn:hover {
            background: #1d4ed8;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(37, 99, 235, 0.25);
        }

        .footer {
            margin-top: 28px;
            color: #94a3b8;
            font-size: 12px;
        }

        @media (max-width: 480px) {
            .error-container {
                padding: 32px 23px;
            }

            .error-container h2 {
                font-size: 22px;
            }
        }
    </style>
</head>

<body>

    <div class="error-container">

        <div class="error-icon">!</div>

        <h2>Something Went Wrong!</h2>

        <p class="subtitle">
            We couldn't complete your request.
            Please check the details below and try again.
        </p>

        <div class="error-message">
            ${errorMessage}
        </div>

        <a href="${pageContext.request.contextPath}/account/dashboard"
           class="dashboard-btn">
            ← Back to Dashboard
        </a>

        <div class="footer">
            SecureBank | © 2026 All rights reserved.
        </div>

    </div>

</body>
</html>
