<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ page import="domain.DealPlace"%>
<%
   
    DealPlace d1 = new DealPlace(1L, "Полное название 1", "Краткое 1");
    DealPlace d2 = new DealPlace(2L, "Полное название 2", "Краткое 2");
    DealPlace d3 = new DealPlace(3L, "Полное название 3", "Краткое 3");
    DealPlace[] places = new DealPlace[]{d1, d2, d3};
    pageContext.setAttribute("places", places);
%>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Площадки</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <script defer src="js/jquery-3.6.4.js"></script>
    <script defer src="js/bootstrap.min.js"></script>
</head>
<body>
<div class="container-fluid">
    <jsp:include page="/views/header.jsp" />
    <div class="row justify-content-start">
        <div class="col-8 border bg-light px-4">
            <h3>Список площадок</h3>
            <table class="table">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Полное название</th>
                    <th>Краткое название</th>
                    <th>Редактировать</th>
                    <th>Удалить</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="place" items="${places}">
                    <tr>
                        <td><c:out value="${place.id}"/></td>
                        <td><c:out value="${place.placeFull}"/></td>
                        <td><c:out value="${place.placeShort}"/></td>
                        <td><a href="#" class="btn btn-outline-primary"><img alt="Редактировать" src="images/icon-edit.png"/></a></td>
                        <td><a href="#" class="btn btn-outline-primary"><img alt="Удалить" src="images/icon-delete.png"/></a></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
        <div class="col-4 border px-4">
            <form method="POST" action="place">
                <h3>Новая площадка</h3>
                <div class="mb-3">
                    <label for="inputPlaceFull" class="form-label">Полное название</label>
                    <input type="text" name="inputPlaceFull" id="inputPlaceFull" class="form-control" required/>
                </div>
                <div class="mb-3">
                    <label for="inputPlaceShort" class="form-label">Краткое название</label>
                    <input type="text" name="inputPlaceShort" id="inputPlaceShort" class="form-control" required/>
                </div>
                <button type="submit" class="btn btn-primary">Добавить</button>
            </form>
        </div>
    </div>
    <jsp:include page="/views/footer.jsp" />
</div>
</body>
</html>
