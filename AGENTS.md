# 인트라넷 작업 규칙

## 기존 코드가 기준

- 매 작업 시작 시 소스 조회·수정 전에 상위 작업공간의 `../AGENTS.md`와 이 파일의 최신 내용을 순서대로 읽는다. 이전 대화에서 읽었더라도 현재 파일을 기준으로 한다.
- 어떤 작업이든 수정 대상과 가장 가까운 기존 코드를 먼저 읽고 프로젝트의 구조와 코딩 스타일을 그대로 따른다. 사용자가 참고 파일이나 화면을 지정하면 해당 구현을 기준으로 삼는다.
- 앞으로 작성하거나 수정하는 조건문은 `if (조건) {`, `} else if (조건) {`, `} else {`처럼 각 구간을 공백 한 칸으로 구분한다. 기존 코드는 일괄 변경하지 않는다.
- 요청한 범위만 수정한다. 별도 검증 분기, 공통 유틸 변경, 공통 폼 래퍼, 버튼, 안내 문구를 임의로 추가하지 않는다. 기존 방식에서 벗어날 이유나 개선안이 있으면 먼저 설명하고 사용자가 적용을 결정한 뒤 반영한다.
- 완료 전에는 변경한 계층과 화면을 기준 코드와 직접 대조한다. 비교하거나 검증한 범위만 완료 보고에 적는다.

## Eclipse Tomcat 반영

- 인트라넷 소스를 수정하면 작업 완료 전에 변경분을 로컬 Eclipse Tomcat의 `/intr` 배포 경로에 반영한다. 배포 경로는 해당 서버의 `server.xml`에서 `/intr`의 `docBase`를 확인한다.
- JSP·CSS·JavaScript는 수정한 원본과 배포 파일을 대조한다. Java와 리소스는 빌드 후 변경된 산출물이 배포 경로의 `WEB-INF/classes`에 반영됐는지 확인한다.
- 배포 파일 반영과 실행 화면 확인을 구분해 보고한다. 반영하지 못한 변경분이나 재시작이 필요한 경우에는 그 내용을 명시한다.

## MVC와 공통 처리

- 기존 디렉터리, 파일명, `Const.java`의 뷰 상수, URL과 메서드 번호 체계를 따른다. 메서드 시그니처, 파라미터 전달 방식, 처리 순서, 단계별 주석, 예외 처리와 로그 형식도 참고 구현에 맞춘다.
- 일반 요청은 해당 컨트롤러의 `paramMap` 패턴을 따른다. 다건 삭제는 공지사항처럼 JSP에서 `deleteList` 배열을 보내고 컨트롤러와 서비스에서 `String [] deleteList`를 사용한다.
- 목록 서비스는 JSP에서 전달한 `paramMap`으로 `setPaging`을 호출한 뒤 DAO를 조회해 `defaultList`에 담는다. 상세 서비스는 DAO를 직접 조회해 `defaultInfo`에 담는다. 페이징 계산을 다시 구현하거나 서비스에서 `pageUrl`을 덮어쓰지 않는다.
- 서비스에서 DAO 조회 결과를 모델에 추가할 때는 인접 메서드와 같은 위치에 결과 변수를 선언하고, DAO 호출 결과를 변수에 담은 뒤 별도 줄에서 `model.addAttribute()`를 호출한다. 결재선 유형 조회는 `AprvServiceImpl`의 `defaultList` 사용 형식을 따른다.
- 서비스의 `String.format()` 응답은 인접 메서드의 따옴표와 반환 구조까지 그대로 따른다. 처리 결과는 `defaultStr = String.format("[{'res':'%s'}]", resStr);`처럼 작은따옴표를 유지하고, JSP도 기존 응답 형식에 맞춰 처리한다.
- 파일 처리는 기존 `setFormData()`와 `fileUpload()`를 재사용한다. 배너처럼 첨부파일이 필수인 화면은 기존 공통 필수값 검사 방식을 따른다.

## MyBatis

- `mybatis-config.xml`의 전역 `useGeneratedKeys` 설정은 `false`로 유지하고, 개별 매퍼의 `<insert>`에는 `useGeneratedKeys` 속성을 추가하지 않는다.
- 조회 컬럼은 한 줄씩 명시하고, 페이징 서브쿼리에는 `SUB_DATA`를 사용한다. SQL ID와 용도를 기존 형식으로 주석에 적는다. `SELECT *`, `<sql>` 조각, `<include>`는 새로 사용하지 않는다.
- 목록과 건수 조회의 검색 조건은 동일하게 유지한다. `Core_Sql.xml`의 건수 조회는 인접 분기의 `pageUrl.contains(...)`와 `COUNT(대상 테이블의 PK)` 형식을 따른다. 요청에 없는 상태·첨부파일 조건은 추가하지 않는다.

## JSP와 화면

- `.jspf` 파일을 생성하거나 include하지 않는다. 등록·수정 폼은 팝업을 포함해 각 화면의 JSP에 직접 작성한다.

- 인트라넷 화면 스크립트는 jQuery를 기본으로 작성한다. 입력값은 `$("#newPwdConf").val()`처럼 읽고 쓰며, 체크 상태 등 DOM 속성은 `.prop()`으로 처리한다.
- HTML 사용자 정의 속성에 `data-*`를 사용하지 않는다. 기존 `setNm`, `empIdx`처럼 camelCase 속성명을 사용하고 jQuery의 `.attr()`로 읽고 쓴다.
- 기안 화면의 클래스명에는 `draft`를 사용하지 않는다. 기안 영역은 `aprv`, 하위 요소는 `aprv_pair`, `aprv_picker`처럼 `aprv_` 접두어를 사용한다.

- 경고창(`alert()`) 문구는 `message.properties`에서 관리하고, JSP에서는 `<spring:message>`로 불러온다.
- 필수값 검증 실패 시 입력란으로 포커스를 옮기는 처리는 공통 `head_script.js`의 `requiredProc()`에만 둔다. 개별 JSP 검증에는 `.focus()`를 추가하지 않는다.
- 메뉴, 검색 폼, 표, 페이징, 버튼 위치, 함수 이름, 들여쓰기와 주석은 해당 화면의 기존 패턴을 따른다. 등록·수정 화면은 공지사항처럼 각각의 JSP에 구현하고, 등록 화면의 목록 복귀는 하단 취소 버튼으로 처리한다.
- 목록은 관리자 업무보고처럼 최초 화면(1010·2010)에 목록 JSP(1011·2011)를 jsp:include로 포함하고, 조회 버튼은 listCall(this.form), 검색 입력란은 enterCall(this.form)을 사용한다. listCall(f)에서 각 화면의 재조회 URL을 직접 지정해 AJAX로 갱신한다. listUrl은 사용하지 않는다.
- 페이징 목록은 `listCall(f)`에서 AJAX POST와 `data : $(f).serialize()`를 사용해 현재 입력한 검색 조건과 페이지 번호를 함께 전송한다. 조회 버튼과 엔터로 조회할 때도 `page`를 제외하거나 1로 초기화하지 않는다. 초기화 버튼은 검색 조건만 변경한다.
- `setPageMenu()`에서 이전·번호·다음 링크의 클릭 동작을 `onclick="pageCall(this, 3); return false;"`처럼 생성한다. 숫자는 각 링크의 이동 대상 페이지 번호다. `head_script.js`의 `pageCall(obj, page)`는 클릭한 링크가 속한 폼의 hidden `page`에 해당 번호를 설정하고 `listCall(form)`을 호출한다. hidden `page`는 목록 JSP(1011·2011)에 둔다.
- 페이징 링크에 검색 조건을 붙이거나 직전 조회 조건을 따로 저장하지 않는다. 기존 `listParam()`, `pageQuery`, `setPageUrl()`은 사용하지 않는다.
- FullCalendar는 기존 달력을 유지하며 이벤트만 갱신한다. 회의 시간표와 주간보고 주차 목록은 부분 JSP로 갱신한다.
- JSP에서 문자열은 출력 위치에 맞춰 EL로 한 번 인코딩한다. 일반 본문은 `Encode.forHtml()`, 따옴표로 감싼 HTML 속성은 `Encode.forHtmlAttribute()`, JavaScript 문자열은 `Encode.forJavaScript()`를 사용한다. URL의 동적 쿼리 값은 `Encode.forUriComponent()`로 처리한 뒤 HTML 속성에 맞게 인코딩한다.
- `param.page` 등 요청 파라미터는 문자열로 취급한다. 서버에서 숫자 타입이 보장된 값과 산술 결과는 일반 EL로 출력한다. 일반 출력에 `<c:out>`, `fn:escapeXml`을 추가하지 않는다. 값이나 이미지가 없으면 해당 영역을 비워 둔다.
- 에디터 HTML은 상세에서 `XssUtils.sanitize()`로 정제해 표시하고 편집용 textarea에는 정제한 결과를 `Encode.forHtml()`로 감싸 넣는다. 공통 페이징 HTML은 링크를 생성할 때 인코딩하고 JSP에서는 `${pageMenu}`로 출력한다.
- JSP에 `<spring:escapeBody>` 태그를 새로 추가하지 않는다.
- 태그 본문에 EL로 값을 출력할 때는 여는 태그 다음 줄에 EL을 한 단계 들여쓰고, 닫는 태그는 그다음 줄에 쓴다. 태그 속성값에 쓰는 EL은 기존 작성 방식을 따른다.
- JSP에서 출력값 앞뒤의 공백이나 줄바꿈을 제거하기 위해 JSP 주석(`<%-- --%>`)을 사용하지 않는다. 공백이 화면에 그대로 표시되는 경우에는 여는 태그, EL, 닫는 태그를 한 줄에 작성한다.
- 날짜 입력값을 변환할 때는 `fmt:parseDate`와 `fmt:formatDate`를 해당 입력란 바로 위에 둔다.
