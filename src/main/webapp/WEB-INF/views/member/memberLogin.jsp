<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>로그인</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />
<p><br/></p>
<div class="container" style="max-width:480px">
  <h3 class="mb-3">로그인</h3>
  <c:if test="${not empty loginInfo}">
    <div class="alert alert-success">${loginInfo}</div>
  </c:if>
  <c:if test="${not empty loginError}">
    <div class="alert alert-danger">${loginError}</div>
  </c:if>
  <form method="post" action="${ctp}/member/memberLogin">
    <div class="mb-3">
      <label class="form-label">아이디</label>
      <input class="form-control" name="loginId" value="${param.loginId}" required autocomplete="username">
    </div>
    <div class="mb-3">
      <label class="form-label">비밀번호</label>
      <input class="form-control" name="password" type="password" required autocomplete="current-password">
    </div>
    <button type="submit" class="btn btn-primary">로그인</button>
    <a href="${ctp}/member/memberJoin" class="btn btn-link">회원가입</a>
  </form>
</div>
<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>
