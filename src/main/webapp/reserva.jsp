<%-- 
    Document   : reserva.jsp
    Created on : 2/10/2025, 10:51:23 a. m.
    Author     : 2005j
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Confirmación de Reserva</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
            width: 400px;
            text-align: center;
        }
        h2 {
            color: #2d89ef;
        }
        p {
            font-size: 16px;
            margin: 10px 0;
        }
        .btn {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background: #2d89ef;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }
        .btn:hover {
            background: #1a5bb8;
        }
    </style>
</head>
<body>
    <div class="card">
        <h2>¡Reserva exitosa!</h2>
        <p><strong>Cliente:</strong> <%= request.getParameter("cliente") %></p>
        <p><strong>Habitación:</strong> <%= request.getParameter("habitacion") %></p>
        <p><strong>Noches:</strong> <%= request.getParameter("noches") %></p>
        <a href="index.jsp" class="btn">Volver al inicio</a>
    </div>
</body>
</html>

