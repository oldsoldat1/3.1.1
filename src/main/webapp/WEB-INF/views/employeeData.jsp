<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>

<head>
    <title>Детали сотрудника</title>
    <style type="text/css">
        .tg {
            border-collapse: collapse;
            border-spacing: 0;
            border-color: #ccc;
            width: 80%;
            margin: 20px auto;
        }

        .tg td {
            font-family: Segoe UI, sans-serif;
            font-size: 14px;
            padding: 10px 5px;
            border-style: solid;
            border-width: 1px;
            border-color: #ccc;
        }

        .tg th {
            font-family: Segoe UI, sans-serif;
            font-size: 14px;
            padding: 10px 5px;
            border-style: solid;
            border-width: 1px;
            border-color: #ccc;
            background-color: #f0f0f0;
            width: 150px;
        }
        .button {
            display: inline-block;
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            margin: 10px;
        }
    </style>
</head>
<body>
<h1 style="text-align: center;">Детали сотрудника</h1>

<table class="tg">
    <tr>
        <th>ID:</th>
        <td>${employee.id}</td>
    </tr>
    <tr>
        <th>Имя:</th>
        <td>${employee.firstNameEmployee}</td>
    </tr>
    <tr>
        <th>Фамилия:</th>
        <td>${employee.secondNameEmployee}</td>
    </tr>
    <tr>
        <th>Адрес:</th>
        <td>${employee.adressEmployee}</td>
    </tr>
    <tr>
        <th>Телефон:</th>
        <td>${employee.phoneNumberEmployee}</td>
    </tr>
    <tr>
        <th>Номер участка:</th>
        <td>${employee.hospitalSite}</td>
    </tr>
</table>

<div style="text-align: center;">
    <a href="${pageContext.request.contextPath}/employee" class="button">Вернуться к списку</a>
</div>
</body>
</html>