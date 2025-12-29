<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About - Maven Spring Web App</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            max-width: 600px;
            width: 90%;
        }
        h1 { color: #4facfe; margin-bottom: 25px; text-align: center; }
        .info-grid {
            display: grid;
            gap: 15px;
        }
        .info-item {
            background: #f0f9ff;
            padding: 15px;
            border-radius: 10px;
            border-left: 4px solid #4facfe;
        }
        .info-item label {
            color: #4facfe;
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }
        .info-item span { color: #333; }
        a {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 30px;
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            text-decoration: none;
            border-radius: 25px;
        }
        .links { text-align: center; }
    </style>
</head>
<body>
    <div class="container">
        <h1>About This Project</h1>
        <div class="info-grid">
            <c:forEach var="entry" items="${projectInfo}">
                <div class="info-item">
                    <label>${entry.key}</label>
                    <span>${entry.value}</span>
                </div>
            </c:forEach>
            <div class="info-item">
                <label>Java Version</label>
                <span>${javaVersion}</span>
            </div>
        </div>
        <div class="links">
            <a href="${pageContext.request.contextPath}/">← Back to Home</a>
        </div>
    </div>
</body>
</html>
