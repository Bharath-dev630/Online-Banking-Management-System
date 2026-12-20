
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction History | SecureBank</title>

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
        }

        .brand span {
            color: #60a5fa;
        }

        .back-btn {
            color: white;
            background: #2563eb;
            padding: 10px 17px;
            border-radius: 7px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .back-btn:hover {
            background: #1d4ed8;
        }

        /* Main content */
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
        }

        .heading {
            margin-bottom: 25px;
        }

        .heading h1 {
            color: #0f172a;
            font-size: 28px;
            margin-bottom: 8px;
        }

        .heading p {
            color: #64748b;
            font-size: 14px;
        }

        /* Table card */
        .table-card {
            background: white;
            padding: 25px;
            border-radius: 14px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            border: 1px solid #e2e8f0;
        }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .table-header h2 {
            color: #1e3a8a;
            font-size: 20px;
        }

        .transaction-count {
            background: #eff6ff;
            color: #1d4ed8;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        /* Responsive table */
        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        thead {
            background: #eff6ff;
        }

        th {
            padding: 16px 13px;
            text-align: left;
            color: #1e40af;
            font-size: 13px;
            font-weight: 600;
            white-space: nowrap;
        }

        td {
            padding: 16px 13px;
            border-bottom: 1px solid #e2e8f0;
            color: #475569;
            font-size: 13px;
            white-space: nowrap;
        }

        tbody tr:hover {
            background: #f8fafc;
        }

        .transaction-id {
            color: #2563eb;
            font-weight: 600;
        }

        .type-badge {
            display: inline-block;
            padding: 6px 11px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .deposit {
            color: #15803d;
            background: #dcfce7;
        }

        .withdrawal {
            color: #dc2626;
            background: #fee2e2;
        }

        .amount {
            font-weight: 600;
            color: #0f172a;
        }

        .balance {
            font-weight: 600;
            color: #1e40af;
        }

        .description {
            white-space: normal;
            min-width: 150px;
            max-width: 220px;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 55px 20px;
        }

        .empty-icon {
            font-size: 45px;
            margin-bottom: 15px;
        }

        .empty-state h3 {
            color: #334155;
            margin-bottom: 9px;
            font-size: 19px;
        }

        .empty-state p {
            color: #94a3b8;
            font-size: 14px;
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 25px;
            margin-top: 50px;
            background: #0f172a;
            color: #94a3b8;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            .navbar {
                padding: 16px 5%;
            }

            .brand {
                font-size: 20px;
            }

            .container {
                width: 94%;
                margin: 25px auto;
            }

            .heading h1 {
                font-size: 23px;
            }

            .table-card {
                padding: 16px;
            }

            .table-header h2 {
                font-size: 17px;
            }
        }
    </style>
</head>

<body>

    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="brand">Secure<span>Bank</span></div>

        <a href="${pageContext.request.contextPath}/account/dashboard"
           class="back-btn">
            ← Dashboard
        </a>
    </nav>

    <main class="container">

        <!-- Page Heading -->
        <section class="heading">
            <h1>Transaction History</h1>
            <p>View and track your previous banking transactions.</p>
        </section>

        <!-- Transaction Table -->
        <section class="table-card">

            <div class="table-header">
                <h2>All Transactions</h2>

                <span class="transaction-count">
                    <c:out value="${transactions.size()}" default="0"/>
                    Transactions
                </span>
            </div>

            <c:choose>

                <c:when test="${not empty transactions}">

                    <div class="table-wrapper">

                        <table>
                            <thead>
                                <tr>
                                    <th>Transaction ID</th>
                                    <th>Type</th>
                                    <th>Amount</th>
                                    <th>Balance After</th>
                                    <th>Description</th>
                                    <th>Date & Time</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="transaction"
                                           items="${transactions}">

                                    <tr>

                                        <td class="transaction-id">
                                            #<c:out value="${transaction.transactionId}"/>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${transaction.transactionType eq 'DEPOSIT'}">
                                                    <span class="type-badge deposit">
                                                        Deposit
                                                    </span>
                                                </c:when>

                                                <c:when test="${transaction.transactionType eq 'WITHDRAWAL'}">
                                                    <span class="type-badge withdrawal">
                                                        Withdrawal
                                                    </span>
                                                </c:when>

                                                <c:otherwise>
                                                    <span class="type-badge">
                                                        <c:out value="${transaction.transactionType}"/>
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td class="amount">
                                            ₹ <c:out value="${transaction.amount}"/>
                                        </td>

                                        <td class="balance">
                                            ₹ <c:out value="${transaction.balanceAfter}"/>
                                        </td>

                                        <td class="description">
                                            <c:out value="${transaction.description}"/>
                                        </td>

                                        <td>
                                            <c:out value="${transaction.transactionDate}"/>
                                        </td>

                                    </tr>

                                </c:forEach>

                            </tbody>
                        </table>

                    </div>

                </c:when>

                <c:otherwise>

                    <div class="empty-state">
                        <div class="empty-icon">📋</div>

                        <h3>No Transactions Found</h3>

                        <p>
                            You haven't made any transactions yet.
                            Your transaction history will appear here.
                        </p>
                    </div>

                </c:otherwise>

            </c:choose>

        </section>

    </main>

    <footer class="footer">
        © 2026 SecureBank. All rights reserved.
        <br><br>
        Your trusted banking partner.
    </footer>

</body>
</html>
