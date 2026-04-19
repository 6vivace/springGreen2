<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>.jsp</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />
<p><br/></p>
<div class="container">
  <h2>Valve Lineup</h2>
  <table class="table table-hover">
    <tr class="table-dark">
      <th>Model</th><th>Type</th><th>Size</th><th>Pressure</th>
    </tr>
    <c:forEach var="v" items="${valves}">
      <tr>
        <td>${v.modelName}</td>
        <td>${v.modelName}</td>
        <td>${v.sizeRange}</td>
        <td>${v.pressureRating}</td>
      </tr>
    </c:forEach>
  </table>
</div>
<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>