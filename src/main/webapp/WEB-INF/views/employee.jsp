<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<html>
<head>
    <title>Управление сотрудниками</title>
    <style type="text/css">
        .tg {
            border-collapse: collapse;
            border-spacing: 0;
            border-color: #ccc;
            width: 100%;
        }

        .tg td, .tg th {
            font-family: "Segoe UI", sans-serif;
            font-size: 14px;
            padding: 10px 5px;
            border-style: solid;
            border-width: 1px;
            border-color: #ccc;
        }

        .tg th {
            background-color: #f0f0f0;
        }
        .error {
            color: red;
            font-size: 12px;
        }
        .success {
            color: green;
            font-weight: bold;
        }

    </style>
    <script>
        function validateForm() {
            let phone = document.getElementById("phoneNumberEmployee").value;
            if (!/^\d{11}$/.test(phone)) {
                alert("Телефон должен содержать ровно 11 цифр");
                return false;
            }


            let site = document.getElementById("hospitalSite").value;
            if (!/^\d+$/.test(site)) {
                alert("Номер участка должен быть числом");
                return false;
            }
            let siteNum = parseInt(site);
            if (siteNum < 1 || siteNum > 10) {
                alert("Номер участка должен быть от 1 до 10");
                return false;
            }

            return true;
        }
    </script>
</head>
<body>
<a href="${pageContext.request.contextPath}/">На главную</a>

<br><br>

<c:if test="${not empty param.success}">
    <div class="success">✅ Операция выполнена успешно!</div>
</c:if>

<h1>Список сотрудников</h1>

<c:if test="${!empty listEmployee}">
    <table class="tg">
        <tr>
            <th width="20">ID</th>
            <th width="120">Имя</th>
            <th width="120">Фамилия</th>
            <th width="200">Адрес</th>
            <th width="50">Телефон</th>
            <th width="20">Участок</th>
            <th width="50">Редактировать</th>
            <th width="50">Удалить</th>
            <th width="50">Детали</th>
        </tr>
        <c:forEach items="${listEmployee}" var="employee">
            <tr>
                <td>${employee.id}</td>
                <td>${employee.firstNameEmployee}</td>
                <td>${employee.secondNameEmployee}</td>
                <td>${employee.adressEmployee}</td>
                <td>${employee.phoneNumberEmployee}</td>
                <td>${employee.hospitalSite}</td>
                <td style="text-align: center;"><a href="<c:url value='/edit'/>?id=${employee.id}" style="display: inline-block;">✏️</a></td>
                <td style="text-align: center;"><a href="<c:url value='/remove'/>?id=${employee.id}" onclick="return confirm('Удалить?')" style="display: inline-block;">❌</a></td>
                <td style="text-align: center;"><a href="<c:url value='/employeeData'/>?id=${employee.id}" style="display: inline-block;">👁️</a></td>
            </tr>
        </c:forEach>
    </table>
</c:if>

<h2>${empty employee.firstNameEmployee ? 'Добавить' : 'Редактировать'} сотрудника</h2>

<c:url var="addAction" value="/employee/add"/>

<form:form action="${addAction}" modelAttribute="employee" method="POST" onsubmit="return validateForm()">
    <table>
        <c:if test="${!empty employee.firstNameEmployee}">
            <tr>
                <td><form:label path="id">ID:</form:label></td>
                <td>
                        ${employee.id}
                    <form:hidden path="id"/>
                </td>
            </tr>
        </c:if>
        <tr>
            <td><form:label path="firstNameEmployee">Имя:</form:label></td>
            <td><form:input path="firstNameEmployee" required="true"/></td>
        </tr>
        <tr>
            <td><form:label path="secondNameEmployee">Фамилия:</form:label></td>
            <td><form:input path="secondNameEmployee" required="true"/></td>
        </tr>
        <tr>
            <td><form:label path="adressEmployee">Адрес:</form:label></td>
            <td><form:input path="adressEmployee" required="true"/></td>
        </tr>
        <tr>
            <td><form:label path="phoneNumberEmployee">Телефон:</form:label></td>
            <td>
                <form:input path="phoneNumberEmployee" id="phoneNumberEmployee" required="true" maxlength="11"/>
                <div class="error">11 цифр, например 89136134371</div>
            </td>
        </tr>
        <tr>
            <td><form:label path="hospitalSite">Участок (1-10):</form:label></td>
            <td>
                <form:input path="hospitalSite" id="hospitalSite" required="true" type="number" min="1" max="10"/>
                <div class="error">Число от 1 до 10</div>
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <input type="submit" value="${empty employee.firstNameEmployee ? 'Добавить' : 'Сохранить'}"/>
            </td>
        </tr>
    </table>
</form:form>

</body>
</html>