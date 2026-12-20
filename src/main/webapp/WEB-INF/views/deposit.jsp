
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit Money | SecureBank</title>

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

        .deposit-container {
            width: 100%;
            max-width: 450px;
            background: #fff;
            padding: 38px;
            border-radius: 18px;
            box-shadow: 0 15px 45px rgba(0, 0, 0, 0.25);
        }

        .header {
            text-align: center;
            margin-bottom: 28px;
        }

        .icon {
            width: 65px;
            height: 65px;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto 15px;
            background: #dcfce7;
            color: #16a34a;
            border-radius: 18px;
            font-size: 32px;
        }

        .header h2 {
            color: #1e3a8a;
            font-size: 25px;
            margin-bottom: 8px;
        }

        .header p {
            color: #64748b;
            font-size: 14px;
        }

        .error-message {
            color: #dc2626;
            background: #fef2f2;
            border: 1px solid #fecaca;
            padding: 12px;
            border-radius: 8px;
            font-size: 14px;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            margin-bottom: 10px;
            color: #334155;
            font-weight: 600;
            font-size: 14px;
        }

        .amount-input {
            display: flex;
            align-items: center;
            border: 1px solid #cbd5e1;
            border-radius: 9px;
            overflow: hidden;
            transition: 0.3s;
        }

        .amount-input:focus-within {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
        }

        .currency {
            padding: 14px 16px;
            background: #f1f5f9;
            color: #1e40af;
            font-size: 17px;
            font-weight: bold;
        }

        .amount-input input {
            width: 100%;
            padding: 14px;
            border: none;
            outline: none;
            font-size: 16px;
            background: transparent;
        }

        .hint {
            margin-top: 9px;
            color: #94a3b8;
            font-size: 12px;
        }

        .deposit-btn {
            width: 100%;
            padding: 14px;
            background: #16a34a;
            color: white;
            border: none;
            border-radius: 9px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .deposit-btn:hover {
            background: #15803d;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(22, 163, 74, 0.25);
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 23px;
            color: #2563eb;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .security-note {
            text-align: center;
            margin-top: 25px;
            color: #94a3b8;
            font-size: 12px;
        }

        @media (max-width: 480px) {
            .deposit-container {
                padding: 28px 22px;
            }
        }
    </style>
</head>

<body>

    <div class="deposit-container">

        <div class="header">
            <div class="icon">💰</div>
            <h2>Deposit Money</h2>
            <p>Add money to your SecureBank account</p>
        </div>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="error-message">
                <%= request.getAttribute("errorMessage") %>
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/account/deposit"
              method="post">

            <div class="form-group">
                <label for="amount">Enter Deposit Amount</label>

                <div class="amount-input">
                    <span class="currency">₹</span>

                    <input type="number"
                           id="amount"
                           name="amount"
                           placeholder="Enter amount"
                           min="0.01"
                           step="0.01"
                           required>
                </div>

                <p class="hint">
                    Enter the amount you want to deposit.
                </p>
            </div>

            <button type="submit" class="deposit-btn">
                Deposit Money
            </button>

        </form>

        <a href="${pageContext.request.contextPath}/account/dashboard"
           class="back-link">
            ← Back to Dashboard
        </a>

        <div class="security-note">
            🔒 Secure banking transaction
            <br><br>
            © 2026 SecureBank. All rights reserved.
        </div>

    </div>

</body>
</html>
