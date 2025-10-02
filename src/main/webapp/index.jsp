<%-- 
    Document   : index.jsp
    Created on : 2/10/2025, 10:50:34?a.?m.
    Author     : 2005j
--%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Formulario de Reserva</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef1f7;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
            width: 400px;
        }
        h2 {
            text-align: center;
            color: #2d89ef;
        }
        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }
        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        button {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 6px;
            background: #2d89ef;
            color: white;
            font-size: 16px;
            cursor: pointer;
        }
        button:hover {
            background: #1a5bb8;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Formulario de Reserva</h2>
        <form action="reserva.jsp" method="post">
            <label>Nombre del Cliente:</label>
            <input type="text" name="cliente" required>

            <label>Habitación:</label>
            <select name="habitacion">
                <option value="Sencilla">Sencilla</option>
                <option value="Doble">Doble</option>
                <option value="Suite">Suite</option>
            </select>

            <label>Noches:</label>
            <input type="number" name="noches" min="1" required>

            <button type="submit">Reservar</button>
        </form>
    </div>
</body>
</html>
     