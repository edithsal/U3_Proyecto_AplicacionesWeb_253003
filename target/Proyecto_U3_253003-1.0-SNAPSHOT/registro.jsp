<%-- 
    Document   : registro.jsp
    Created on : 25 oct 2025, 11:28:43 p.m.
    Author     : Edith Ramirez
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
         <link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@700&display=swap" rel="stylesheet">

        <style>
           * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                height: 100vh;
                background: url('amanecer.jpg') no-repeat center center fixed;
                background-size: cover;
                font-family: 'Cinzel Decorative', cursive;
                display: flex;
                justify-content: center;
                align-items: center;
                color: gold;
                overflow: hidden;
                position: relative;
            }

            .overlay {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.6);
                z-index: 0;
            }

            .caja {
                position: relative;
                z-index: 1;
                background-color: rgba(20, 20, 20, 0.85);
                border: 2px solid gold;
                padding: 45px;
                border-radius: 15px;
                box-shadow: 0 0 25px gold;
                text-align: center;
                width: 360px;
                backdrop-filter: blur(6px);
                animation: aparecer 2s ease-in;
            }

            @keyframes aparecer {
                from { opacity: 0; transform: translateY(50px); }
                to { opacity: 1; transform: translateY(0); }
            }

            .logo {
                width: 110px;
                height: auto;
                margin-bottom: 15px;
                animation: flotar 4s ease-in-out infinite;
            }

            @keyframes flotar {
                0%, 100% { transform: translateY(0); }
                50% { transform: translateY(-10px); }
            }

            h1 {
                font-size: 2.3em;
                margin-bottom: 10px;
                text-shadow: 0 0 20px goldenrod;
            }

            input {
                display: block;
                width: 85%;
                margin: 10px auto;
                padding: 10px;
                border: 2px solid gold;
                border-radius: 10px;
                background-color: rgba(0, 0, 0, 0.6);
                color: #fff;
                font-size: 1em;
                transition: all 0.3s ease;
            }

            input:focus {
                outline: none;
                box-shadow: 0 0 15px gold;
            }

            button {
                background-color: gold;
                color: black;
                border: none;
                padding: 12px 35px;
                border-radius: 25px;
                cursor: pointer;
                font-size: 1.1em;
                font-weight: bold;
                margin-top: 15px;
                transition: all 0.3s ease;
                box-shadow: 0 0 10px gold;
            }

            button:hover {
                background-color: goldenrod;
                box-shadow: 0 0 25px gold, 0 0 50px gold;
                transform: scale(1.1);
            }

            a {
                color: gold;
                text-decoration: none;
                font-weight: bold;
                transition: color 0.3s ease;
            }

            a:hover {
                color: #ffeb8a;
            }

            p {
                margin-top: 20px;
            }

            .mensaje {
                margin-top: 15px;
                font-weight: bold;
            }

            .error {
                color: #ff6060;
            }

            .exito {
                color: lightgreen;
            }
        </style>
    </head>

    <body>
        <div class="overlay"></div>

        <div class="caja">
            <img src="carta.jpg" alt="Carta de Hogwarts" class="logo">
            <h1>Registro en Hogwarts</h1>

            <form action="SvUsuario" method="post">
                <input type="text" name="nombre" placeholder="Nombre completo" required>
                <input type="email" name="email" placeholder="Correo electronico" required>
                <input type="password" name="password" placeholder="Contraseña" required>
                <button type="submit">Registrar</button>
            </form>

            <%
                String error = (String) request.getAttribute("error");
                String exito = (String) request.getAttribute("exito");
                if (error != null) {
            %>
                <p class="mensaje error"><%= error %></p>
            <%
                } else if (exito != null) {
            %>
                <p class="mensaje exito"><%= exito %></p>
            <%
                }
            %>

            <p>¿Ya tienes cuenta? <a href="login.jsp">Inicia sesion</a></p>
        </div>
    </body>
</html>