show tables;

create table members (
	/* 1. 필수 기본 정보 */
  idx       int not null auto_increment,/* 회원 고유번호 */
  loginId   varchar(30) not null,				/* 회원 아이디(중복불허) */
  password  varchar(100) not null,			/* 회원 비밀번호(SHA256 암호화 처리) */
  name		  varchar(20) not null,				/* 회원 성명 */
  nickName  varchar(20) not null,				/* 회원 별명(중복불허/수정가능) */
  email		  varchar(60) not null,		  	/* 이메일(아이디/비밀번호 분실시에 사용)-형식체크필수 */
  
  /* 2. 상세 선택 정보 */
  photo		  varchar(100) default 'noimage.jpg', /* 회원 사진 */
  gender    char(2)	default '남자',				/* 회원 성별 */
  birthday  datetime default now(),			/* 회원 생일 */
  tel			  varchar(15),								/* 전화번호 : 010-1234-5678 */
  address   varchar(100),								/* 주소(다음 API 활용) */
  hobby		  varchar(100),								/* 취미(2개이상 선택가능, 구분자는 '/'로 처리한다. */
  content   text,												/* 회원 소개 */
  
  /* 3. 상태 및 운영 정보 */
  level     int default 3,							/* 회원등급(0:관리자, 1:우수회원, 2:정회원, 3:준회원,  , 99:탈퇴신청회원, 999:일반방문회원 */
  point		  int default 100,						/* 회원 누적포인트(가입포인트100점, 1회방문시 10포인트증가, 1일 최대 50포인트까지 허용, 물건구매시 100원당 1포인트 증가 */
  todayCnt  int default 0,							/* 오늘 방문한 횟수 */
  lastDate  datetime default now(),			/* 마지막 접속일 */
  startDate datetime default now(),			/* 최초 가입일 */
  visitCnt  int default 0,							/* 총 방문횟수 */
  userInfor char(3) default '공개',				/* 회원 정보 공개여부(공개/비공개) */
  userDel   char(2)  default 'NO',			/* 회원 탈퇴신청여부(NO:현재 활동중, OK:탈퇴신청중) */
  
  primary key (idx),
  unique(loginId)
);


desc members;

select * from members;


/* 테스트용 쿼리 */
/* 
select now();		/* 현재 날짜와 시간을 출력 */ 

select curdate();		/* 현재 날짜만 출력 */ 

select date(lastDate) from member;		/* member테이블의 lastDate필드를 날짜만 출력 */

select time(lastDate) from member;		/* member테이블의 lastDate필드를 시간만 출력 */

select idx, lastDate, curdate() date(lastDate)=curdate() from member;		/*  */

update member set todaycnt = if(date(lastDate)=curdate(), todayCnt+1, 1), lastDate=now() where mid = 'admin';

update member set point = point + 10 where mid = 'admin' and todayCnt <= 3;

 */
