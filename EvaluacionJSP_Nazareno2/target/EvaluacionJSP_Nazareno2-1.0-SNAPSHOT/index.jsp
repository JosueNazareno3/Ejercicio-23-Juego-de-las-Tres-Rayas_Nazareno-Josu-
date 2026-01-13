<%-- 
    Document   : index
    Created on : 13 ene 2026, 3:38:52 p. m.
    Author     : estudiante
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.Random" %>
<!DOCTYPE html>
<html>
<head>
    <title>Tres en Raya</title>
    <style>
        table {
            border-collapse: collapse;
            margin: 40px auto;
        }
        td {
            width: 65px;
            height: 65px;
            border: 2px solid #bdbdbd;
            text-align: center;
            vertical-align: middle;
        }

        /* CÍRCULO (O) */
        .o {
            width: 38px;
            height: 38px;
            border: 6px solid #111;
            border-radius: 50%;
            margin: auto;
        }

        /* CRUZ (X) - MÁS GRUESA Y BORDES SUAVES */
        .x {
            position: relative;
            width: 44px;
            height: 44px;
            margin: auto;
        }
        .x::before,
        .x::after {
            content: "";
            position: absolute;
            top: 19px;
            left: 0;
            width: 44px;
            height: 10px; /* grosor de la X */
            background: #c00;
            border-radius: 2px; /* bordes más sutiles */
        }
        .x::before {
            transform: rotate(45deg);
        }
        .x::after {
            transform: rotate(-45deg);
        }

        h2 {
            text-align: center;
            font-family: Arial;
        }
    </style>
</head>
<body>

<h2>Partida finalizada - Tres en Raya</h2>

<%
    Random r = new Random();
    int opcion = r.nextInt(3);
%>

<table>
<%-- TABLERO ALEATORIO --%>
<% if (opcion == 0) { %>
<tr>
    <td></td>
    <td><div class="o"></div></td>
    <td><div class="o"></div></td>
</tr>
<tr>
    <td></td>
    <td><div class="x"></div></td>
    <td><div class="o"></div></td>
</tr>
<tr>
    <td><div class="x"></div></td>
    <td></td>
    <td><div class="x"></div></td>
</tr>
<% } else if (opcion == 1) { %>
<tr>
    <td><div class="o"></div></td>
    <td><div class="x"></div></td>
    <td></td>
</tr>
<tr>
    <td></td>
    <td></td>
    <td><div class="o"></div></td>
</tr>
<tr>
    <td><div class="x"></div></td>
    <td><div class="x"></div></td>
    <td><div class="o"></div></td>
</tr>
<% } else { %>
<tr>
    <td><div class="x"></div></td>
    <td></td>
    <td><div class="x"></div></td>
</tr>
<tr>
    <td><div class="o"></div></td>
    <td></td>
    <td><div class="o"></div></td>
</tr>
<tr>
    <td></td>
    <td><div class="o"></div></td>
    <td><div class="x"></div></td>
</tr>
<% } %>
</table>

</body>
</html>








