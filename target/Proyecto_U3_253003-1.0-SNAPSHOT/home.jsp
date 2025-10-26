<%-- 
    Document   : home.jsp
    Created on : 25 oct 2025, 11:24:07 p.m.
    Author     : Edith Ramirez
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.util.List" %>
<%@ page import="modelos.personajes" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@700&display=swap" rel="stylesheet">
        
    <style>
        * { margin:0; 
            padding:0;
            box-sizing:border-box;
        }
        
        body {
            font-family: 'Cinzel Decorative', cursive;
            background-image: linear-gradient(to bottom, rgba(27,27,47,0.7), rgba(13,13,26,0.7)), url('fondo3.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: #f0e6c2;
            text-align: center;
            position: relative;
        }

        .overlay {
            position: fixed;
            top:0; left:0; width:100%; height:100%;
            background: rgba(0,0,0,0.4);
            z-index: 1;
            pointer-events: none;
        }

        .bienvenida {
            margin: 20px 0 10px 0;
            font-size: 1.5em;
            color: #ffde59;
            text-shadow: 0 0 10px #ffde59;
            position: relative;
            z-index: 5;
        }

        .topbar {
            margin-bottom: 15px;
        }
        
        .topbar a.boton {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: linear-gradient(135deg, #6a0572, #9c36b5);
            color: #ffde59;
            padding: 10px 20px;
            border-radius: 25px;
            border: 2px solid #ffde59;
            font-weight: bold;
            text-decoration: none;
            margin: 5px;
            transition: all 0.3s;
            z-index: 10;
            position: relative;
            box-shadow: 0 0 15px #ffde59;
        }
        
        .topbar a.boton:hover {
            background: linear-gradient(135deg, #9c36b5, #6a0572);
            color: #fff;
            box-shadow: 0 0 25px #ffde59;
            transform: scale(1.1);
        }

        h1 {
            margin-top: 30px;
            font-size: 2.5em;
            color: #ffde59;
            text-shadow: 0 0 15px #ffde59;
            position: relative;
            z-index: 5;
        }

        form button {
            background: linear-gradient(135deg, #6a0572, #9c36b5);
            color: #ffde59;
            border: 2px solid #ffde59;
            padding: 10px 25px;
            border-radius: 25px;
            margin: 10px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s;
            z-index: 10;
            position: relative;
            box-shadow: 0 0 15px #ffde59;
        }
        
        form button:hover {
            background: linear-gradient(135deg, #9c36b5, #6a0572);
            color: #fff;
            transform: scale(1.1);
            box-shadow: 0 0 25px #ffde59;
        }

        .contenedor {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            margin: 25px 10px;
            position: relative;
            z-index: 5;
        }

        .carta {
            background: rgba(30, 30, 50, 0.85);
            border: 2px solid #6a0572;
            border-radius: 15px;
            width: 220px;
            margin: 15px;
            padding: 15px;
            text-align: center;
            backdrop-filter: blur(4px);
            box-shadow: 0 0 15px #6a0572;
            transition: transform 0.3s, box-shadow 0.3s;
            position: relative;
            z-index: 5;
        }
        
        .carta:hover {
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0 0 25px #ffde59;
        }
        
        .carta img {
            width: 100%;
            border-radius: 10px;
            margin-bottom: 10px;
        }
        
        .carta h3 {
            margin: 10px 0 5px 0;
            font-size: 1.2em;
            color: #ffde59;
            text-shadow: 0 0 8px #ffde59;
        }
        
        .carta p {
            margin: 3px 0;
            color: #f0e6c2;
        }
        
    </style>
</head>
<body>

    <div class="overlay"></div>

    <div class="bienvenida">
        <i class="fa-solid fa-hat-wizard"></i>
        <c:choose>
            <c:when test="${not empty sessionScope.nombre}">
                Bienvenido, ${sessionScope.nombre}
            </c:when>
            <c:otherwise>
                Bienvenido
            </c:otherwise>
        </c:choose>
    </div>

    <div class="topbar">
        <a href="SvLogout" class="boton"><i class="fa-solid fa-door-open"></i> Cerrar sesión</a>
    </div>

    <form action="SvPersonajes" method="get">
        <button type="submit"><i class="fa-solid fa-eye"></i> Mostrar personajes</button>
        <a href="home.jsp"><button type="button"><i class="fa-solid fa-arrow-left"></i> Volver</button></a>
    </form>

    <h1>Personajes del Mundo Mágico</h1>

    <div class="contenedor">
        <c:if test="${not empty requestScope.personajes}">
            <c:forEach var="p" items="${requestScope.personajes}">
                <div class="carta">
                    <img src="${p.image}" alt="${p.name}">
                    <h3>${p.name}</h3>
                    <p>Casa: ${p.house}</p>
                    <p>Actor: ${p.actor}</p>
                </div>
            </c:forEach>
        </c:if>
    </div>

</body>
</html>