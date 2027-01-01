<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" 	uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	//
	$(document).ready(function() {
		// 첫번째 코드 클릭
		$("#codeTree").find("a.role_card").first().trigger('click');
	});

	// 선택 항목 음영 처리
	$(document).on('click','#codeTree .a_btn',function() {
		$("#codeTree .a_btn").each(function() {
			$(this).removeClass('list_bg');
		});
		//
		$(this).addClass('list_bg');
	});

	// 코드 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrCodeInqy2011.do',
				data : $(f).find(".srch_wrap :input").serialize(),
				dataType : 'html',
				success : function(data){
					$("#codeTree").html(data);
					$(".tree_info").html("");
					$("#tree_area").scrollTop(0);
					$("#codeTree a.role_card").first().trigger('click');
					$("#toggleAll").text("전체 접기");
				},
				error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
		} catch (error) {
			console.error("[Error] 코드 조회 : ", error.message);
		}
	}

	// 코드 등록
	function regCall() {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrCodeInqy2020.do',
				data : null,
				dataType : 'html',
				success : function(data){
					$(".tree_info").html(data);
					$("#codeTree .a_btn").removeClass("list_bg");
				},
				error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
		} catch (error) {
			console.error("[Error] 코드 등록 : ", error.message);
		}
	}

	// 코드 상세보기
	function detCall(codeCd) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrCodeInqy2030.do',
				data : { codeCd : codeCd },
				dataType : 'html',
				success : function(data){
					$("#codeCd").val(codeCd);
					$(".tree_info").html(data);
				},
				error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
		} catch (error) {
			console.error("[Error] 코드 상세보기 : ", error.message);
		}
	}

	// 코드 수정화면
	function modCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrCodeInqy2040.do',
				data : $("#form").serialize(),
				dataType : 'html',
				success : function(data){
					$(".tree_info").html(data);
				},
				error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
		} catch (error) {
			console.error("[Error] 코드 수정화면 : ", error.message);
		}
	}

	// 코드 등록 처리
	function regProc(f) {
		try {
			// 유효성 검증
			if (!requiredProc()) {
				return;
			}
			//
			var param = $("#form").serialize();
			if (confirm("등록하시겠습니까?")) {
				//
				$.ajax({
					type : 'post',
					url : 'intrCodeProc2010.do',
					data : param,
					dataType : 'html',
					success : function(data){
						var json = JSON.parse(data.replace(/'/g, '"'));
						if (json[0].res == "YES") {
							alert("<spring:message code="PROC.SUCCESS"/>");
							listCall($("#form"));
							
						} else {
							alert("<spring:message code="PROC.FAIL"/>");
						}
					},
					error : function(data){
						alert("<spring:message code="PROC.ERROR"/>");
					}
				});
			}
		} catch (error) {
			console.error("[Error] 코드 등록 처리 : ", error.message);
		}
	}

	// 코드 수정 처리
	function modProc(f) {
		try {
			// 유효성 검증
			if (!requiredProc()) {
				return;
			}
			//
			var param = $("#form").serialize();
			if (confirm("수정하시겠습니까?")) {
				//
				$.ajax({
					type : 'post',
					url : 'intrCodeProc2020.do',
					data : param,
					dataType : 'html',
					success : function(data){
						var json = JSON.parse(data.replace(/'/g, '"'));
						if (json[0].res == "YES") {
							alert("<spring:message code="PROC.SUCCESS"/>");
							listCall($("#form"));
							
						} else {
							alert("<spring:message code="PROC.FAIL"/>");
						}
					},
					error : function(data){
						alert("<spring:message code="PROC.ERROR"/>");
					}
				});
			}
		} catch (error) {
			console.error("[Error] 코드 수정 처리 : ", error.message);
		}
	}

	// 코드 삭제 처리
	function delProc(f) {
		try {
			//
			var param = $("#form").serialize();
			if (confirm("삭제하시겠습니까?")) {
				//
				$.ajax({
					type : 'post',
					url : 'intrCodeProc2030.do',
					data : param,
					dataType : 'html',
					success : function(data){
						var json = JSON.parse(data.replace(/'/g, '"'));
						if (json[0].res == "YES") {
							alert("<spring:message code="PROC.SUCCESS"/>");
							listCall($("#form"));
							
						} else {
							alert("<spring:message code="PROC.FAIL"/>");
						}
					},
					error : function(data){
						alert("<spring:message code="PROC.ERROR"/>");
					}
				});
			}
		} catch (error) {
			console.error("[Error] 코드 삭제 처리 : ", error.message);
		}
	}

	// 그룹별 접기 및 펼치기
	$(document).on("click", "#codeTree .code_group", function() {
		var expanded = $(this).attr("aria-expanded") == "true";
		//
		$(this).attr("aria-expanded", expanded ? "false" : "true");
		$(this).parent().nextUntil(".code_group_item").toggle(!expanded);
		$("#toggleAll").text($("#codeTree .code_group[aria-expanded='true']").length ? "전체 접기" : "전체 펼치기");
	});

	// 전체 접기 및 펼치기
	function toggleCall() {
		var expanded = $("#codeTree .code_group[aria-expanded='true']").length > 0;
		//
		$("#codeTree .code_group").attr("aria-expanded", expanded ? "false" : "true");
		$("#codeTree .role_card_item:not(.code_group_item)").toggle(!expanded);
		$("#toggleAll").text(expanded ? "전체 펼치기" : "전체 접기");
	}
</script>
<body id="main">
<form id="form" name="form" onsubmit="return false;">
	<!-- 그룹코드 선택 팝업 -->
	<div id="grpArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_2060.jsp"></c:import>
	</div>

	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>

	<div class="main_wrap">
		<!-- 좌측 메뉴 -->
		<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1031.jsp" %>

		<div class="content_wrap">
			<div class="content_area">
				<article class="sub_article">
					<div class="content">
						<div id="sub_content">
							<div class="form_area">
								<div class="post_wrap role_workspace code_workspace">
									<input type="hidden" id="codeCd" name="codeCd" value="">

									<h2 class="content_heading">코드 관리</h2>
									<div class="tab_container">
										<div class="tab_wrapper tab_wrapper_with_action">
											<ul class="tab_list">
												<li class="tab_item"><a class="tab_link" href="${pageContext.request.contextPath}/intrCodeInqy1010.do">그룹코드 관리</a></li>
												<li class="tab_item active"><a class="tab_link" href="${pageContext.request.contextPath}/intrCodeInqy2010.do" aria-current="page">코드 관리</a></li>
											</ul>
											<input type="button" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
										</div>
									</div>

									<div class="srch_wrap mt5">
										<div class="right_srch_area">
											<div class="srch_area">
												<label class="srch_label" for="srchNm">코드명</label>
												<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" onkeydown="enterCall(this.form);">
												<input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
												<input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall(); listCall(this.form);">
											</div>
										</div>
										</div>

									<div class="tree_wrap tree_workspace permission_workspace">
										<div id="tree_area" class="scroll_wrap tree_area tree_navigation role_list_panel">
											<h3 class="role_list_heading">코드 목록<button type="button" id="toggleAll" onclick="toggleCall();">전체 접기</button></h3>
											<div id="codeTree" class="tree">
												<jsp:include page="intr_code_list_2011.jsp"/>
											</div>
										</div>
										<div id="tree_info" class="tree_info tree_detail pl20"></div>
									</div>
								</div><!-- End post_wrap -->
							</div><!-- End form_area -->
						</div><!-- End sub_content -->
					</div><!-- End content -->
				</article>
			</div>
		</div>
	</div>
</form>
</body>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>
