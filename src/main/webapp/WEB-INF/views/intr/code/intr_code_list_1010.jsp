<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" 	uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	//
	$(document).ready(function() {
		// 첫번째 그룹코드 클릭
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

	// 그룹코드 조회
	function listCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrCodeInqy1011.do',
				data : $(f).find(".srch_wrap :input").serialize(),
				dataType : 'html',
				success : function(data){
					$("#codeTree").html(data);
					$(".tree_info").html("");
					$("#tree_area").scrollTop(0);
					$("#codeTree a.role_card").first().trigger('click');
				},
				error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
		} catch (error) {
			console.error("[Error] 그룹코드 조회 : ", error.message);
		}
	}

	// 그룹코드 등록
	function regCall() {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrCodeInqy1020.do',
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
			console.error("[Error] 그룹코드 등록 : ", error.message);
		}
	}

	// 그룹코드 상세보기
	function detCall(grpCd) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrCodeInqy1030.do',
				data : { grpCd : grpCd },
				dataType : 'html',
				success : function(data){
					$("#grpCd").val(grpCd);
					$(".tree_info").html(data);
				},
				error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
		} catch (error) {
			console.error("[Error] 그룹코드 상세보기 : ", error.message);
		}
	}

	// 그룹코드 수정화면
	function modCall(f) {
		try {
			//
			$.ajax({
				type : 'post',
				url : 'intrCodeInqy1040.do',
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
			console.error("[Error] 그룹코드 수정화면 : ", error.message);
		}
	}

	// 그룹키 중복 조회
	function chqGrpKey(f) {
		try {
			//
			var input = $("#grpKey");
			var grpKey = input.val().trim();
			if (grpKey == "") {
				alert("<spring:message code="CODE.GRP.KEY.EMPTY"/>");
				return;
			}
			//
			input.val(grpKey).removeAttr("checkedKey");
			
			$.ajax({
				type : 'post',
				url : 'intrCodeInqy1050.do',
				data : { grpKey : grpKey },
				dataType : 'html',
				success : function(data){
					if (input[0] !== $("#grpKey")[0] || input.val() != grpKey) {
						return;
					}
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res == "NO") {
						input.attr("checkedKey", grpKey);
						alert("<spring:message code="CODE.GRP.KEY.SUCCESS"/>");
					} else {
						alert("<spring:message code="CODE.GRP.KEY.DUPLICATE"/>");
					}
				},
				error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});
		} catch (error) {
			console.error("[Error] 그룹키 중복 조회 : ", error.message);
		}
	}

	// 그룹코드 등록 처리
	function regProc(f) {
		try {
			// 유효성 검증
			if (!requiredProc()) {
				return;
			}
			if ($("#grpKey").attr("checkedKey") != $("#grpKey").val()) {
				alert("<spring:message code="CODE.GRP.KEY.CHECK"/>");
				return;
			}
			//
			var param = $("#form").serialize();
			if (confirm("등록하시겠습니까?")) {
				//
				$.ajax({
					type : 'post',
					url : 'intrCodeProc1010.do',
					data : param,
					dataType : 'html',
					success : function(data){
						var json = JSON.parse(data.replace(/'/g, '"'));
						if (json[0].res == "YES") {
							alert("<spring:message code="PROC.SUCCESS"/>");
							// 재 조회
							listCall($("#form"));
						} else {
							$("#grpKey").removeAttr("checkedKey");
							alert("<spring:message code="CODE.GRP.KEY.DUPLICATE"/>");
						}
					},
					error : function(data){
						alert("<spring:message code="PROC.ERROR"/>");
					}
				});
			}
		} catch (error) {
			console.error("[Error] 그룹코드 등록 처리 : ", error.message);
		}
	}

	// 그룹코드 수정 처리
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
					url : 'intrCodeProc1020.do',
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
			console.error("[Error] 그룹코드 수정 처리 : ", error.message);
		}
	}

	// 그룹코드 삭제 처리
	function delProc(f) {
		try {
			//
			var param = $("#form").serialize();
			if (confirm("삭제하시겠습니까?")) {
				//
				$.ajax({
					type : 'post',
					url : 'intrCodeProc1030.do',
					data : param,
					dataType : 'html',
					success : function(data){
						var json = JSON.parse(data.replace(/'/g, '"'));
						if (json[0].res == "YES") {
							alert("<spring:message code="PROC.SUCCESS"/>");
							listCall($("#form"));
							
						} else {
							alert("<spring:message code="CODE.DELETE.CHILD"/>");
						}
					},
					error : function(data){
						alert("<spring:message code="PROC.ERROR"/>");
					}
				});
			}
		} catch (error) {
			console.error("[Error] 그룹코드 삭제 처리 : ", error.message);
		}
	}
</script>
<body id="main">
<form id="form" name="form" onsubmit="return false;">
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
								<div class="post_wrap role_workspace grp_code_workspace">
									<input type="hidden" id="grpCd" name="grpCd" value="">

									<h2 class="content_heading">코드 관리</h2>
									<div class="tab_container">
										<div class="tab_wrapper tab_wrapper_with_action">
											<ul class="tab_list">
												<li class="tab_item active"><a class="tab_link" href="${pageContext.request.contextPath}/intrCodeInqy1010.do" aria-current="page">그룹코드 관리</a></li>
												<li class="tab_item"><a class="tab_link" href="${pageContext.request.contextPath}/intrCodeInqy2010.do">코드 관리</a></li>
											</ul>
											<input type="button" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
										</div>
									</div>

									<div class="srch_wrap mt5">
										<div class="right_srch_area">
											<div class="srch_area">
												<label class="srch_label" for="srchNm">그룹코드명</label>
												<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" onkeydown="enterCall(this.form);">
												<input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
												<input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall(); listCall(this.form);">
											</div>
										</div>
										</div>

									<div class="tree_wrap tree_workspace permission_workspace">
										<div id="tree_area" class="scroll_wrap tree_area tree_navigation role_list_panel">
											<h3 class="role_list_heading">그룹코드 목록</h3>
											<div id="codeTree" class="tree">
												<jsp:include page="intr_code_list_1011.jsp"/>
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
