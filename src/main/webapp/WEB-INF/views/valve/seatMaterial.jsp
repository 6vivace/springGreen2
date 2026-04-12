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
<div class="container mt-5">
    <h2 class="mb-4">Valve Seat Materials Master</h2>
    <p class="text-muted">현재 시스템에 등록된 표준 밸브 시트 재질 리스트입니다.</p>
    
    <table class="table table-hover align-middle shadow-sm">
        <thead class="table-dark">
            <tr>
                <th style="width: 15%">코드</th>
                <th style="width: 30%">재질명 (한글)</th>
                <th style="width: 30%">재질명 (영문)</th>
                <th style="width: 25%">등록일</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="seat" items="${seats}">
                <tr>
                    <td class="text-primary fw-bold">${seat.code}</td>
                    <td>${seat.name_ko}</td>
                    <td class="text-muted">${seat.name_en != null ? seat.name_en : '-'}</td>
                    <td>${seat.created_at}</td>
                </tr>
            </c:forEach>
            <c:if test="${empty seats}">
                <tr>
                    <td colspan="4" class="text-center py-4">등록된 재질 정보가 없습니다.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>
<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>