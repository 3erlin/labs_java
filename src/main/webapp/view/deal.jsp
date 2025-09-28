<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8" />
    <title>Сделки</title>
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <script defer src="js/jquery-3.6.4.js"></script>
    <script defer src="js/bootstrap.min.js"></script>
</head>
<body>

<div class="container-fluid">
    <jsp:include page="/views/header.jsp" />
    <div class="row mt-3">
        <div class="col-8 border bg-light px-4">
            <h3>Список сделок</h3>
            <table class="table table-bordered table-hover">
                <thead class="table-secondary">
                <tr>
                    <th>ID</th>
                    <th>Тип сделки</th>
                    <th>Площадка</th>
                    <th>Валюта</th>
                    <th>Номер</th>
                    <th>Тикер</th>
                    <th>Ордер</th>
                    <th>Количество</th>
                    <th>Цена</th>
                    <th>Общая стоимость</th>
                    <th>Трейдер</th>
                    <th>Комиссия</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="deal" items="${deals}">
                    <tr>
                        <td><c:out value="${deal.id}" /></td>
                        <td>
                            <c:forEach var="type" items="${dealTypes}">
                                <c:if test="${type.id == deal.typeId}">
                                    <c:out value="${type.type}" />
                                </c:if>
                            </c:forEach>
                        </td>
                        <td>
                            <c:forEach var="place" items="${dealPlaces}">
                                <c:if test="${place.id == deal.placeId}">
                                    <c:out value="${place.placeShort}" />
                                </c:if>
                            </c:forEach>
                        </td>
                        <td>
                            <c:forEach var="curr" items="${currencies}">
                                <c:if test="${curr.id == deal.currencyId}">
                                    <c:out value="${curr.currencyShort}" />
                                </c:if>
                            </c:forEach>
                        </td>
                        <td><c:out value="${deal.number}" /></td>
                        <td><c:out value="${deal.tiker}" /></td>
                        <td><c:out value="${deal.order}" /></td>
                        <td><c:out value="${deal.quantity}" /></td>
                        <td><c:out value="${deal.price}" /></td>
                        <td><c:out value="${deal.totalCost}" /></td>
                        <td><c:out value="${deal.trader}" /></td>
                        <td><c:out value="${deal.commition}" /></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
        <div class="col-4 border px-4">
            <h3>Добавить сделку</h3>
            <form method="POST" action="deal">
                <div class="mb-3">
                    <label for="typeId" class="form-label">Тип сделки</label>
                    <select name="typeId" id="typeId" class="form-select" required>
                        <option value="">Выберите тип</option>
                        <c:forEach var="type" items="${dealTypes}">
                            <option value="${type.id}"><c:out value="${type.type}" /></option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="placeId" class="form-label">Площадка</label>
                    <select name="placeId" id="placeId" class="form-select" required>
                        <option value="">Выберите площадку</option>
                        <c:forEach var="place" items="${dealPlaces}">
                            <option value="${place.id}"><c:out value="${place.placeShort}" /></option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="currencyId" class="form-label">Валюта</label>
                    <select name="currencyId" id="currencyId" class="form-select" required>
                        <option value="">Выберите валюту</option>
                        <c:forEach var="curr" items="${currencies}">
                            <option value="${curr.id}"><c:out value="${curr.currencyShort}" /></option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="number" class="form-label">Номер</label>
                    <input type="text" id="number" name="number" class="form-control" required />
                </div>
                <div class="mb-3">
                    <label for="tiker" class="form-label">Тикер</label>
                    <input type="text" id="tiker" name="tiker" class="form-control" required />
                </div>
                <div class="mb-3">
                    <label for="order" class="form-label">Ордер</label>
                    <input type="text" id="order" name="order" class="form-control" required />
                </div>
                <div class="mb-3">
                    <label for="quantity" class="form-label">Количество</label>
                    <input type="number" step="any" id="quantity" name="quantity" class="form-control" required />
                </div>
                <div class="mb-3">
                    <label for="price" class="form-label">Цена</label>
                    <input type="number" step="any" id="price" name="price" class="form-control" required />
                </div>
                <div class="mb-3">
                    <label for="trader" class="form-label">Трейдер</label>
                    <input type="text" id="trader" name="trader" class="form-control" required />
                </div>
                <div class="mb-3">
                    <label for="commition" class="form-label">Комиссия</label>
                    <input type="number" step="any" id="commition" name="commition" class="form-control" required />
                </div>
                <button type="submit" class="btn btn-primary">Добавить сделку</button>
            </form>
        </div>
    </div>
    <jsp:include page="/views/footer.jsp" />
</div>
</body>
</html>
