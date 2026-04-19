<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctp" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>memberJoin.jsp</title>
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
  
  <form method="post" action="${ctp}/member/memberJoin" enctype="multipart/form-data" id="joinForm">
        <h5 class="text-primary mb-3">기본 정보 <small class="text-danger">* 필수</small></h5>
        
        <div class="mb-3">
          <label class="form-label">아이디 <span class="text-danger">*</span></label>
          <div class="input-group">
            <input class="form-control" name="loginId" id="mid" value="${memberVO.loginId}" required maxlength="30" autocomplete="username">
            <button type="button" class="btn btn-outline-secondary" id="btnCheckMid">중복확인</button>
          </div>
          <div class="form-text" id="midHelp"></div>
        </div>
        <div class="mb-3">
          <label class="form-label">비밀번호 <span class="text-danger">*</span></label>
          <input class="form-control" name="password" id="pwd" type="password" required autocomplete="new-password">
        </div>
        <div class="mb-3">
          <label class="form-label">비밀번호 확인 <span class="text-danger">*</span></label>
          <input class="form-control" id="pwdConfirm" type="password" required autocomplete="new-password">
          <div class="form-text" id="pwdHelp"></div>
        </div>
        <div class="mb-3">
          <label class="form-label">닉네임 <span class="text-danger">*</span></label>
          <div class="input-group">
            <input class="form-control" name="nickName" id="nickName" value="${memberVO.nickName}" required maxlength="20">
            <button type="button" class="btn btn-outline-secondary" id="btnCheckNickName">중복확인</button>
          </div>
          <div class="form-text" id="nickNameHelp"></div>
        </div>
        <div class="mb-3">
          <label class="form-label">이름 <span class="text-danger">*</span></label>
          <input class="form-control" name="name" value="${memberVO.name}" required maxlength="20">
        </div>
        <div class="mb-3">
          <label class="form-label">이메일 <span class="text-danger">*</span></label>
          <div class="input-group">
            <input class="form-control" name="email" id="email" type="email" value="${param.email}" required maxlength="255" autocomplete="email">
          </div>
          <div class="input-group mt-2">
            <button type="button" class="btn btn-outline-primary" id="btnSendEmailKey">인증키 발송</button>
            <input class="form-control" id="emailKey" placeholder="인증키(8자리)">
            <button type="button" class="btn btn-primary" id="btnVerifyEmailKey">인증 확인</button>
          </div>
          <div class="form-text" id="emailHelp"></div>
        </div>
        <br/>
      
        <h5 class="text-primary mb-3">상세 정보<small> (선택)</small></h5>
        <div class="mb-3">
          <label class="form-label">프로필 사진(선택)</label>
          <input class="form-control" type="file" name="photoFile" accept="image/*">
          <div class="form-text">미선택 시 기본 이미지가 설정됩니다.</div>
        </div>
          <div class="mb-3">
            <label class="form-label">성별</label>
            <select class="form-select" name="gender">
              <option value="남자" selected>남자</option>
              <option value="여자">여자</option>
            </select>
          </div>
          <div class="mb-3">
            <label class="form-label">생년월일</label>
            <input class="form-control" type="date" name="birthday">
          </div>
        <div class="mb-3">
          <label class="form-label">전화번호</label>
          <input class="form-control" name="tel" placeholder="010-1234-5678">
        </div>
        <div class="mb-3">
          <label class="form-label">주소</label>
          <input class="form-control" name="address" placeholder="주소를 입력하세요">
        </div>
        <div class="mb-3">
          <label class="form-label">취미</label>
          <div>
            <input type="checkbox" name="hobby" value="등산"> 등산
            <input type="checkbox" name="hobby" value="독서"> 독서
            <input type="checkbox" name="hobby" value="운동"> 운동
          </div>
        </div>
        <div class="mb-3">
          <label class="form-label">자기소개</label>
          <textarea class="form-control" name="content" rows="3"></textarea>
        </div>

        <button type="submit" class="btn btn-primary w-100">가입하기</button>
        <a href="${ctp}/member/memberLogin" class="btn btn-link d-block text-center mt-2">이미 계정이 있으신가요? 로그인</a>
  </form>
</div>

<p><br/></p>
<jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
  const ctp = "${ctp}";
  const $ = (sel) => document.querySelector(sel);
  let isMidChecked = false; // 아이디 중복 확인 성공 여부
  let isNickChecked = false; // 닉네임 중복 확인 성공 여부
  let isEmailVerified = false; // 이메일 인증 여부
  
  // 헬프 텍스트 유틸리티
  function setHelp(el, msg, ok) {
    el.textContent = msg || "";
    el.className = "form-text " + (ok === true ? "text-success" : ok === false ? "text-danger" : "");
  }

  // API 호출용 공통 함수 (500 에러 방지를 위해 encodeURIComponent 수정)
  async function getInt(url) {
    const res = await fetch(url, { method: "GET", headers: { "Accept": "text/plain" } });
    const text = await res.text();
    return parseInt(text, 10);
  }

  async function postForm(url, params) {
    const body = new URLSearchParams(params);
    const res = await fetch(url, { method: "POST", headers: { "Content-Type": "application/x-www-form-urlencoded" }, body });
    const text = await res.text();
    return parseInt(text, 10);
  }

	// 1.아이디 중복 확인 버튼 이벤트 내부
  $("#btnCheckMid").addEventListener("click", async () => {
	  const mid = $("#mid").value.trim();
	  if (!mid) return setHelp($("#midHelp"), "아이디를 입력해 주세요.", false);
	      
	  // 주의: 컨트롤러가 @RequestParam("loginId")로 받기로 했다면 여기서도 loginId로 보내야 함!
	  const exists = await getInt(ctp + "/member/midExists?loginId=" + encodeURIComponent(mid));
	  
		// 결과에 따라 상태값 변경
	  isMidChecked = !exists;
	  
	  setHelp($("#midHelp"), exists ? "이미 사용 중인 아이디입니다." : "사용 가능한 아이디입니다.", !exists);
  });

	//아이디 입력값이 바뀌면 다시 중복 확인을 하도록 설정 (가장 중요!)
  $("#mid").addEventListener("input", () => {
    isMidChecked = false; // 내용이 바뀌면 다시 확인해야 함
    setHelp($("#midHelp"), "", null); // 도움말 초기화
  });
	
  // 2.닉네임 중복 확인
  $("#btnCheckNickName").addEventListener("click", async () => {
    const nickName = $("#nickName").value.trim();
    if (!nickName) return setHelp($("#nickNameHelp"), "닉네임을 입력해 주세요.", false);
    // URL도 mid 기반으로 호출
    const exists = await getInt(ctp + "/member/nickNameExists?nickName=" + encodeURIComponent(nickName));
    
		// 결과에 따라 상태값 변경
	  isNickChecked = !exists;
	  setHelp($("#nickNameHelp"), exists ? "이미 사용 중인 닉네임입니다." : "사용 가능한 닉네임입니다.", !exists);
  });
  
	//닉네임 입력값이 바뀌면 다시 중복 확인을 하도록 설정 (가장 중요!)
  $("#nickName").addEventListener("input", () => {
    isNickChecked = false; // 내용이 바뀌면 다시 확인해야 함
    setHelp($("#nickNameHelp"), "", null); // 도움말 초기화
  });
  	
  // 이메일 중복 확인
/*   $("#btnCheckEmail").addEventListener("click", async () => {
    const email = $("#email").value.trim();
    if (!email) return setHelp($("#emailHelp"), "이메일을 입력해 주세요.", false);
    const exists = await getInt(ctp + "/member/emailExists?email=" + encodeURIComponent(email));
    setHelp($("#emailHelp"), exists ? "이미 사용 중인 이메일입니다." : "사용 가능한 이메일입니다.", !exists);
  }); */

	//이메일 내용 변경 시 인증 초기화
  $("#email").addEventListener("input", () => {
    isEmailVerified = false;
    $("#email").readOnly = false; // 수정 가능하게 복구
    setHelp($("#emailHelp"), "", null);
  });
  
  // 3.이메일 인증키 발송
  $("#btnSendEmailKey").addEventListener("click", async () => {
		// 아이디나 닉네임이 확인되지 않았으면 발송 중단
	  if (!isMidChecked || !isNickChecked) {
	    alert("아이디와 닉네임 중복 확인을 먼저 완료해 주세요.");
	    return;
	  }
	  
    const email = $("#email").value.trim();
    if (!email) return setHelp($("#emailHelp"), "이메일을 입력해 주세요.", false);
    const ok = await postForm(ctp + "/member/emailCertSend", {email});
    setHelp($("#emailHelp"), ok ? "인증키를 발송했습니다. (5분 내 입력)" : "발송 실패. 다시 시도해 주세요.", ok === 1);
  });

  // 이메일 인증 확인
  $("#btnVerifyEmailKey").addEventListener("click", async () => {
    const email = $("#email").value.trim();
    const key = $("#emailKey").value.trim();
    if (!key) return setHelp($("#emailHelp"), "인증키를 입력해 주세요.", false);
    const ok = await postForm(ctp + "/member/emailCertVerify", { email, key });
    /* setHelp($("#emailHelp"), ok ? "인증되었습니다." : "인증 실패. 다시 시도해 주세요.", ok === 1); */
    if (ok === 1) {
        isEmailVerified = true; // 인증 성공 상태 저장
        $("#email").readOnly = true; // 이메일 수정 불가하게 설정
        setHelp($("#emailHelp"), "인증되었습니다.", true);
    } else {
        isEmailVerified = false;
        setHelp($("#emailHelp"), "인증 실패. 다시 시도해 주세요.", false);
    }
  });
  
  // 실시간 비밀번호 일치 확인
  const checkPwdMatch = () => {
    const pwd = $("#pwd").value;
    const pwdConfirm = $("#pwdConfirm").value;
    /* const help = $("#pwdHelp"); */
    
    if (!pwdConfirm) return setHelp($("#pwdHelp"), "", null);
    setHelp($("#pwdHelp"), pwd === pwdConfirm ? "비밀번호가 일치합니다." : "비밀번호가 일치하지 않습니다.", pwd === pwdConfirm);
    
    /* if (!pwdConfirm) {
      setHelp(help, "", null);
    } else if (pwd === pwdConfirm) {
      setHelp(help, "비밀번호가 일치합니다.", true);
    } else {
      setHelp(help, "비밀번호가 일치하지 않습니다.", false);
    } */
  };

  $("#pwd").addEventListener("input", checkPwdMatch);
  $("#pwdConfirm").addEventListener("input", checkPwdMatch);

  // 5.폼 제출 전 최종 검증
  $("#joinForm").addEventListener("submit", (e) => {
	  // 유효성 검사 실패 시
    if (!isMidChecked || !isNickChecked || !isEmailVerified || ($("#pwd").value !== $("#pwdConfirm").value)) {
      alert("입력 정보를 확인하거나 필수 인증(아이디, 닉네임, 이메일)을 완료해 주세요.");
      e.preventDefault();
      return false;
    }
  });
  
  
/*   $("#joinForm").addEventListener("submit", (e) => {
    const pwd = $("#pwd").value;
    const pwdConfirm = $("#pwdConfirm").value;
    
    if (!isMidChecked) {
        alert("아이디 중복 확인을 완료해 주세요.");
        $("#mid").focus();
        e.preventDefault();
        return false;
    }
    if (!isNickChecked) {
        alert("닉네임 중복 확인을 완료해 주세요.");
        $("#nickName").focus();
        e.preventDefault();
        return false;
    }
    
    if (!isEmailVerified) {
        alert("이메일 인증 확인 버튼을 눌러 인증을 완료해 주세요.");
        e.preventDefault();
        return false;
    }

    if (pwd !== pwdConfirm) {
      alert("비밀번호 확인이 일치하지 않습니다.");
      $("#pwdConfirm").focus();
      e.preventDefault();
      return false;
    }
  }); */
</script>
</body>
</html>