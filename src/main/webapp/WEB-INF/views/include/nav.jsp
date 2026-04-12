<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>

<nav class="w3-bar w3-black w3-card">
  <a href="${ctp}/" class="w3-bar-item w3-button w3-padding-large">HOME</a>

  <%-- 1. 제품 및 기술 메뉴 추가 (valve_products & seat_materials 활용) --%>
  <div class="w3-dropdown-hover w3-hide-small">
    <button class="w3-padding-large w3-button" title="More">VALVE PRODUCTS <i class="fa fa-caret-down"></i></button>     
    <div class="w3-dropdown-content w3-bar-block w3-card-4">
      <a href="${ctp}/valve/valveList" class="w3-bar-item w3-button">밸브 라인업</a>
      <a href="${ctp}/valve/seatMaterial" class="w3-bar-item w3-button">시트/패킹 사양</a>
    </div>
  </div>

  <%-- 2. 견적 관련 메뉴 (향후 견적 테이블 활용) --%>
  <a href="${ctp}/quote/quoteRequest" class="w3-bar-item w3-button w3-padding-large w3-hide-small">견적 요청 (Quote)</a>

  <a href="${ctp}/board/boardList" class="w3-bar-item w3-button w3-padding-large w3-hide-small">게시판</a>
  <a href="${ctp}/psd/psdList" class="w3-bar-item w3-button w3-padding-large w3-hide-small">자료실</a>

  <div class="w3-right">
    <c:choose>
      <c:when test="${empty user}">
        <a href="${ctp}/member/memberLogin" class="w3-bar-item w3-button w3-padding-large">로그인</a>
        <a href="${ctp}/member/memberJoin" class="w3-bar-item w3-button w3-padding-large">회원가입</a>
      </c:when>
      <c:otherwise>
        <span class="w3-bar-item w3-padding-large w3-text-aqua">${user.name}님</span>
        <%-- 로그인한 회원만 볼 수 있는 '나의 견적함' 메뉴 --%>
        <a href="${ctp}/quote/myQuote" class="w3-bar-item w3-button w3-padding-large w3-hide-small">내 견적확인</a>
        <a href="${ctp}/member/memberLogout" class="w3-bar-item w3-button w3-padding-large">로그아웃</a>
      </c:otherwise>
    </c:choose>
  </div>
</nav>















<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<nav class="w3-bar w3-black w3-card">
  <a href="${ctp}/" class="w3-bar-item w3-button w3-padding-large">HOME</a>
  <!-- <a href="http://192.168.50.64:9090/jSpringGreen/" class="w3-bar-item w3-button w3-padding-large">HOME</a> -->

  <a href="${ctp}/board/boardList" class="w3-bar-item w3-button w3-padding-large w3-hide-small">게시판</a>
  <a href="${ctp}/psd/psdList" class="w3-bar-item w3-button w3-padding-large w3-hide-small">자료실</a>
  <div class="w3-right">
    <c:choose>
      <c:when test="${empty user}">
        <a href="${ctp}/member/memberLogin" class="w3-bar-item w3-button w3-padding-large">로그인</a>
        <a href="${ctp}/member/memberJoin" class="w3-bar-item w3-button w3-padding-large">회원가입</a>
      </c:when>
      <c:otherwise>
        <span class="w3-bar-item w3-padding-large w3-text-aqua">${user.name}님</span>
        <a href="${ctp}/member/memberLogout" class="w3-bar-item w3-button w3-padding-large">로그아웃</a>
      </c:otherwise>
    </c:choose>
  </div>
</nav> --%>