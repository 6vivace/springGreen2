<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<% pageContext.setAttribute("newLine", "\n"); %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>memberMain.jsp</title>
  <%@ include file="/WEB-INF/views/include/bs5.jsp" %>
  <link rel="stylesheet" type="text/css" href="${ctp}/css/orangeLink.css" />
  <script>
    'use strict';
    
    let str = '';
    
    function guestCnt(mid, name, nickName) {
    	let query = {
    			mid      : mid,
    			name     : name,
    			nickName : nickName
    	}
    	
    	$.ajax({
    		url  : '${ctp}/member/memberGuestCnt',
    		type : 'post',
    		data : query,
    		success: (res) => {
    			//console.log(res);
   			  str += '<div class="text-center m-2"><font size="4">방명록에 남긴글 리스트</font>';
    			str += '<a href="javascript:location.reload()" class="badge bg-danger ms-5 me-2">닫기</a>';
    			str += '<a href="#" onclick="guestShow()" class="badge bg-info" data-bs-toggle="modal" data-bs-target="#myModal">모달보기</a></div>';
    			for(let i=0; i<res.length; i++) {
    				str += '<table class="table table-bordered text-center">';
    				str += '<tr><th>번호</th><td>'+(res.length - i)+'</td><th>방문IP</th><td>'+res[i].clientIp+'</td></tr>';
    				str += '<tr><th>성명</th><td>'+res[i].name+'</td><th>방문일자</th><td>'+res[i].visitDate.substring(0,19)+'</td></tr>';
    				str += '<tr><th>메일주소</th><td colspan="3" class="text-start">'+res[i].email+'</td></tr>';
    				str += '<tr><th>홈페이지</th><td colspan="3" class="text-start">'+res[i].homePage+'</td></tr>';
    				str += '<tr><th>방문소감</th><td colspan="3" class="text-start" style="height:80px;white-space: pre-wrap;">'+res[i].content+'</td></tr>';
    				str += '</table>';
    				str += '<hr/>';
    			}
    			$("#guestDemo").html(str);
    			
    			// 아래는 '모달'로도 출력처리할 경우
    			//$("#guestList").click();
    		},
    		error : () => alert('전송오류')
    	});
    }
    
		// 아래는 모달로 출력처리할 경우
		function guestShow(mid, name, nickName) {
			let query = {
    			mid      : mid,
    			name     : name,
    			nickName : nickName
    	}
			
			$.ajax({
    		url  : '${ctp}/member/memberGuestCnt',
    		type : 'post',
    		data : query,
    		success: (res) => {
    			//console.log(res);
   			  str += '<div class="text-center m-2"><font size="4">방명록에 남긴글 리스트</font>';
    			//str += '<a href="javascript:location.reload()" class="badge bg-danger ms-5 me-2">닫기</a>';
    			//str += '<a href="#" onclick="guestShow()" class="badge bg-info" data-bs-toggle="modal" data-bs-target="#myModal">모달보기</a></div>';
    			for(let i=0; i<res.length; i++) {
    				str += '<table class="table table-bordered text-center">';
    				str += '<tr><th>번호</th><td>'+(res.length - i)+'</td><th>방문IP</th><td>'+res[i].clientIp+'</td></tr>';
    				str += '<tr><th>성명</th><td>'+res[i].name+'</td><th>방문일자</th><td>'+res[i].visitDate.substring(0,19)+'</td></tr>';
    				str += '<tr><th>메일주소</th><td colspan="3" class="text-start">'+res[i].email+'</td></tr>';
    				str += '<tr><th>홈페이지</th><td colspan="3" class="text-start">'+res[i].homePage+'</td></tr>';
    				str += '<tr><th>방문소감</th><td colspan="3" class="text-start" style="height:80px;white-space: pre-wrap;">'+res[i].content+'</td></tr>';
    				str += '</table>';
    				str += '<hr/>';
    			}
    			//$("#guestDemo").html(str);
    			
    			$("#guestList").click();
    		},
    		error : () => alert('전송오류')
    	});
		}
		
		// 아래는 모달로 출력처리할 경우 앞에서 불러온 자료(str)를 모달에 표시시켜준다.
		function guestListShow() {
			$("#modalGuest").html(str);
		}
  </script>
  <style>
    th {background-color: #eee !important;}
  </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/include/nav.jsp" />
<p><br/></p>
<div class="container">
  <h2>회원 메인 방</h2>
  <hr/>
  <div class="row">
    <div class="col">
		  <font color="blue"><b>${sNickName}</b></font>(${sMid}) 회원님 로그인중<br/>
		  현재 등급 : <font color="red"><b>${strLevel}</b></font>(${sLevel})<br/>
		  <hr/>
		  현재 총포인트 : <font color="orange"><b>${vo.point}</b></font>점<br/>
		  최근 방문일 : ${fn:substring(sLastDate,0,19)}<br/>
		  오늘 방문횟수 : <font color="orange"><b>${vo.todayCnt}</b></font> 건<br/>
	  </div>
	  <div class="col">
	    <img src="${ctp}/member/${vo.photo}" width="200px" class="rounded-circle"/>
	  <hr class="border-secondary"/>
	    <div>전체 공지사항 : 
	      <c:if test="${fn:length(adminVos) != 0}">
			    <c:forEach var="vo" items="${adminVos}" varStatus="st">
				    <div class="row">
				      <div class="col">
				        ${st.count}. ${fn:substring(vo.SDate,0,10)} : ${vo.content}
				      </div>
				    </div>
		    	</c:forEach>
		    </c:if>
		    <c:if test="${fn:length(adminVos) == 0}">없음</c:if>
	    </div>
	    <hr class="border-secondary"/>
	    <div>오늘의 일정 : 
	    	<c:if test="${fn:length(scheduleVos) != 0}">
			    <c:forEach var="vo" items="${scheduleVos}" varStatus="st">
				    <div class="row">
				      <div class="col">
				        ${st.count}. ${fn:replace(vo.content,newLine,"<br/>")}
				      </div>
				    </div>
				    <br/>
		    	</c:forEach>
		    </c:if>
		    <c:if test="${fn:length(scheduleVos) == 0}">없음</c:if>
	    </div>
	  </div>
  </div>
  <hr class="border-secondary"/>
  <div>
    방명록에 남긴글 : 총 <font color="blue"><b>
    <c:if test="${guestCnt != 0}">
      <a href="javascript:guestCnt('${sMid}','${vo.name}','${sNickName}')">${guestCnt}</a>
      <button type="button" onclick="guestShow('${sMid}','${vo.name}','${sNickName}')" class="badge bg-info" title="모달로출력">${guestCnt}</button>
      <button type="button" id="guestList" onclick="guestListShow()" data-bs-toggle="modal" data-bs-target="#myModal" style="display:none"></button>
    </c:if>
    <c:if test="${guestCnt == 0}">${guestCnt}</c:if>
    </b></font> 건
    <br/>
  </div>
  <div id="guestDemo"></div>
</div>
<p><br/></p>

<!-- The Modal -->
<div class="modal fade" id="myModal">
  <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
    <div class="modal-content">
      <div class="modal-header">
        <h4 class="modal-title">방명록에 남긴글 리스트</h4>
        <button type="button" onclick="location.reload()" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div id="modalGuest">333</div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-danger" onclick="location.reload()" data-bs-dismiss="modal">Close</button>
      </div>
    </div>
  </div>
</div>

<jsp:include page="/WEB-INF/views/include/footer.jsp" />
</body>
</html>