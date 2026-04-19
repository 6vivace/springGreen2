<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>

<nav class="w3-bar w3-black w3-card">
  <!-- <a href="http://192.168.50.64:9090/springGreen2/" class="w3-bar-item w3-button w3-padding-large">HOME</a> -->
  <a href="http://localhost:9090/springGreen2/" class="w3-bar-item w3-button w3-padding-large">HOME</a>

  <%-- 1. 제품 및 기술 메뉴 추가 (valveProducts & seatMaterials 활용) --%>
  <div class="w3-dropdown-hover w3-hide-small">
    <button class="w3-padding-large w3-button" title="More">밸브 제품 <i class="fa fa-caret-down"></i></button>     
    <div class="w3-dropdown-content w3-bar-block w3-card-4">
      <a href="${ctp}/valve/valveList" class="w3-bar-item w3-button">밸브 라인업</a>
      <a href="${ctp}/valve/seatMaterial" class="w3-bar-item w3-button">시트/패킹 사양</a>
    </div>
  </div>

  <%-- 2. 견적 관련 메뉴 (향후 견적 테이블 활용) --%>
  <a href="${ctp}/psd/psdList" class="w3-bar-item w3-button w3-padding-large w3-hide-small">자료실</a>
  <a href="${ctp}/board/boardList" class="w3-bar-item w3-button w3-padding-large w3-hide-small">게시판</a>
  <a href="${ctp}/quote/quoteRequest" class="w3-bar-item w3-button w3-padding-large w3-hide-small">견적요청 (Quote)</a>

  <div class="w3-right">
    <c:choose>
      <c:when test="${empty user}">
        <a href="${ctp}/member/memberLogin" class="w3-bar-item w3-button w3-padding-large">로그인</a>
        <a href="${ctp}/member/memberJoin" class="w3-bar-item w3-button w3-padding-large">회원가입</a>
      </c:when>
      
      <c:otherwise>
        <span class="w3-bar-item w3-padding-large w3-text-aqua">${user.name}님</span>
        <%-- 로그인한 회원만 볼 수 있는 '나의 견적함' 메뉴 --%>
        
        <!-- 내정보 메뉴 시작 -->
        <div class="w3-dropdown-hover w3-hide-small">
			    <button onclick="location.href='${ctp}/member/memberMain'" class="w3-padding-large w3-button">
			      내정보 <i class="fa fa-caret-down"></i>
			    </button>      
			    <div class="w3-dropdown-content w3-bar-block w3-card-4">
			      <c:if test="${sLevel < 3}">
			        <a href="${ctp}/schedule/scheduleForm" class="w3-bar-item w3-button">일정관리</a>
			        <a href="${ctp}/study/mapping/testMain" class="w3-bar-item w3-button">회원 리스트</a>
			      </c:if>
			      <a href="${ctp}/member/memberPwdCheck/p" class="w3-bar-item w3-button">비밀번호변경</a>
			      <a href="${ctp}/member/memberPwdCheck/u" class="w3-bar-item w3-button">정보수정</a>
			      <a href="${ctp}/user2/userMain" class="w3-bar-item w3-button">회원탈퇴</a>
			      <c:if test="${user != null && user.level == 0}">
			        <a href="${ctp}/admin/index" class="w3-bar-item w3-button">관리자메뉴</a>
			      </c:if>
			    </div>
			  </div>
        <!-- 내정보 메뉴 끝 -->
        
        
        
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