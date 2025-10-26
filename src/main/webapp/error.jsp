<%-- 
    Document   : error.jsp
    Created on : 25 oct 2025, 11:35:25 p.m.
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
            body {
              background: url('amanecer.jpg') no-repeat center center fixed;
              background-size: cover;
              font-family: 'Cinzel Decorative', cursive;
              color: #ffde59;
              text-align: center;
              display: flex;
              flex-direction: column;
              justify-content: center;
              height: 100vh;
            }

            .overlay {
              position: fixed;
              top:0; left:0; width:100%; height:100%;
              background: rgba(0,0,0,0.7);
              z-index: 1;
            }

            .caja {
              position: relative;
              z-index: 2;
              background: rgba(30,30,50,0.85);
              padding: 40px 60px;
              border-radius: 15px;
              box-shadow: 0 0 25px #ffde59;
              display: inline-block;
            }

            h1 {
             font-size: 50px;
             margin-bottom: 20px;
             text-shadow: 0 0 20px #ffde59, 0 0 40px #744da9;
            }

            p {
             font-size: 20px;
             margin-bottom: 30px;
            }

            a {
             color: #ffde59;
             text-decoration: none;
             font-weight: bold;
             padding: 12px 25px;
             border: 2px solid #ffde59;
             border-radius: 12px;
             transition: all 0.3s;
             box-shadow: 0 0 10px #ffde59;
            }

            a:hover {
             background: linear-gradient(135deg, #744da9, #9c36b5);
             color: #fff;
             box-shadow: 0 0 25px #ffde59, 0 0 40px #744da9;
             transform: scale(1.1);
            }

            .logo {
             width: 120px;
             margin-bottom: 25px;
             animation: giro 2s infinite alternate;
            }

            @keyframes giro {
             0% { transform: rotate(-10deg); }
             50% { transform: rotate(10deg); }
             100% { transform: rotate(-10deg); }
            }
       </style>
    </head>
<body>
    <div class="overlay"></div>
    <div class="caja">
        <img src="som2.jpg" alt="Sombrero seleccionador" class="logo">
        <h1>¡OHH NOO!</h1>
        <p>Algo salió mal. Intenta nuevamente.</p>
        <a href="home.jsp">Volver al inicio</a>
    </div>
</body>
</html>