<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>회원가입</title>
  <jsp:include page="/WEB-INF/views/include/bs5.jsp" />
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />
<p><br/></p>
<div class="container" style="max-width:480px">
  <h3 class="mb-3">회원가입</h3>
  <c:if test="${not empty joinErrorMessage}">
    <div class="alert alert-danger">${joinErrorMessage}</div>
  </c:if>
  <form method="post" action="${ctp}/member/memberJoin">
    <div class="mb-3">
      <label class="form-label">아이디</label>
      <input class="form-control" name="loginId" value="${param.loginId}" required maxlength="50" autocomplete="username">
    </div>
    <div class="mb-3">
      <label class="form-label">비밀번호</label>
      <input class="form-control" name="password" type="password" required autocomplete="new-password">
    </div>
    <div class="mb-3">
      <label class="form-label">이름</label>
      <input class="form-control" name="name" value="${param.name}" required maxlength="50">
    </div>
    <div class="mb-3">
      <label class="form-label">이메일</label>
      <input class="form-control" name="email" type="email" value="${param.email}" required maxlength="255" autocomplete="email">
    </div>
    <button type="submit" class="btn btn-primary">가입</button>
    <a href="${ctp}/member/memberLogin" class="btn btn-link">로그인</a>
  </form>
</div>
<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>
