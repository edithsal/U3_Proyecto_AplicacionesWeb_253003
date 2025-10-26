<%-- 
    Document   : index.jsp
    Created on : 26 oct 2025, 3:32:51 a.m.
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
                background: url('howarts.jpg') no-repeat center center fixed;
                background-size: cover;
                color: gold;
                font-family: 'Cinzel Decorative', cursive;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                text-align: center;
                overflow: hidden;
                position: relative;
            }

            .fog {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: url('nublado.gif') repeat;
                background-size: cover;
                opacity: 0.3;
                animation: moveFog 60s linear infinite;
                z-index: 0;
            }

            @keyframes moveFog {
                from { background-position: 0 0; }
                to { background-position: 1000px 0; }
            }

            h1 {
                font-size: 4rem;
                text-shadow: 0 0 20px gold, 0 0 40px goldenrod;
                animation: fadeIn 3s ease-out, glow 2s infinite alternate;
                z-index: 1;
            }

            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-50px); }
                to { opacity: 1; transform: translateY(0); }
            }

            @keyframes glow {
                from { text-shadow: 0 0 10px gold; }
                to { text-shadow: 0 0 40px goldenrod; }
            }

            a {
                margin-top: 30px;
                font-size: 1.3rem;
                color: gold;
                text-decoration: none;
                padding: 12px 30px;
                border: 2px solid gold;
                border-radius: 30px;
                background-color: rgba(0,0,0,0.5);
                transition: all 0.4s ease;
                z-index: 1;
            }

            a:hover {
                background-color: gold;
                color: black;
                box-shadow: 0 0 20px gold, 0 0 40px goldenrod;
                transform: scale(1.1);
            }

            
        </style>
    </head>
    <body>
        <div class="fog"></div>
        <h1>Bienvenido a Hogwarts</h1>
        <a href="login.jsp">Entrar al Mundo Magico</a>
    </body>
</html>