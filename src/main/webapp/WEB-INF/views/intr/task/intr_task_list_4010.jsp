<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	// 주간 업무보고 초기화
	$(document).ready(function() {
		$("#weekList").on("click", ".role_card", function() {
			$("#weekList .role_card").removeClass("list_bg");
			$(this).addClass("list_bg");
			
			// 작성, 미작성 구분
			if ($(this).attr("twekId")) {
				detCall();
			} else {
				regCall();
			}
		});

		// 조회 연도와 월을 현재 연월로 초기화
		$("#weekReset").on("click", function() {
			var today = new Date();
			$("#weekYearList").siblings("ul").find("[setCd='" + today.getFullYear() + "']").trigger("click");
			$("#weekMonthList").siblings("ul").find("[setCd='" + (today.getMonth() + 1) + "']").trigger("click");
		});

		// 등록 및 수정 취소
		$("#tree_info").on("click", "#cancelBtn", function() {
			$("#weekList .list_bg").trigger("click");
		});

		// 작성한 주차, 현재 주차 또는 첫 번째 주차 선택
		var selected = $("#weekList .list_bg");
		if (!selected.length) {
			selected = $("#weekList .role_card").first();
		}
		//
		selected.trigger("click");
	});

	// 검색 조회
	function listCall() {
		try {
			//
			formSubmit("intrTaskInqy4010.do");
			
		} catch (error) {
			console.error("[Error] 검색 조회 : ", error.message);
		}
	}

	// 주간 업무보고 상세
	function detCall() {
		try {
			//
			var week = $("#weekList .list_bg");
			var param = {
				twekSdt: week.attr("twekSdt"),
				twekEdt: week.attr("twekEdt")
			};
			
			// 조회 중 버튼 비활성화 및 마지막 요청 정보 저장
			$("#tree_info .btn_action").prop("disabled", true);
			$("#tree_info").data("panelParam", param);
			//
			$.ajax({
				url: "intrTaskInqy4020.do",
				type: "POST",
				dataType: "html",
				data: param,
				success: function(data) {
					// 마지막 조회 결과만 표시
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info").html(data);
					}
				},
				error: function() {
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info .btn_action").prop("disabled", false);
						alert("<spring:message code='PROC.ERROR'/>");
					}
				}
			});
		} catch (error) {
			console.error("[Error] 주간 업무보고 상세 : ", error.message);
		}
	}

	// 주간 업무보고 등록
	function regCall() {
		try {
			//
			var week = $("#weekList .list_bg");
			var param = {
				twekSdt: week.attr("twekSdt"),
				twekEdt: week.attr("twekEdt")
			};
			
			// 조회 중 버튼 비활성화 및 마지막 요청 정보 저장
			$("#tree_info .btn_action").prop("disabled", true);
			$("#tree_info").data("panelParam", param);
			//
			$.ajax({
				url: "intrTaskInqy4030.do",
				type: "POST",
				dataType: "html",
				data: param,
				success: function(data) {
					// 마지막 조회 결과만 표시
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info").html(data);
					}
				},
				error: function() {
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info .btn_action").prop("disabled", false);
						alert("<spring:message code='PROC.ERROR'/>");
					}
				}
			});
		} catch (error) {
			console.error("[Error] 주간 업무보고 등록 : ", error.message);
		}
	}

	// 주간 업무보고 수정
	function modCall() {
		try {
			//
			var week = $("#weekList .list_bg");
			var param = {
				twekSdt: week.attr("twekSdt"),
				twekEdt: week.attr("twekEdt")
			};
			
			// 조회 중 버튼 비활성화 및 마지막 요청 정보 저장
			$("#tree_info .btn_action").prop("disabled", true);
			$("#tree_info").data("panelParam", param);
			//
			$.ajax({
				url: "intrTaskInqy4040.do",
				type: "POST",
				dataType: "html",
				data: param,
				success: function(data) {
					// 마지막 조회 결과만 표시
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info").html(data);
					}
				},
				error: function() {
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info .btn_action").prop("disabled", false);
						alert("<spring:message code='PROC.ERROR'/>");
					}
				}
			});
		} catch (error) {
			console.error("[Error] 주간 업무보고 수정 : ", error.message);
		}
	}

	// 주간 업무보고 일일보고 불러오기
	function dayCall() {
		try {
			//
			if ($("#twekWork").val() && !confirm("금주 업무내용을 일일보고로 덮어쓰시겠습니까?")) {
				return;
			}
			//
			var week = $("#weekList .list_bg");
			var param = {
				twekSdt: week.attr("twekSdt"),
				twekEdt: week.attr("twekEdt")
			};
			
			// 조회 중 버튼 비활성화 및 마지막 요청 정보 저장
			$("#tree_info .btn_action").prop("disabled", true);
			$("#tree_info").data("panelParam", param);
			//
			$.ajax({
				url: "intrTaskInqy4030.do",
				type: "POST",
				dataType: "html",
				data: param,
				success: function(data) {
					// 마지막 조회 결과만 표시
					if ($("#tree_info").data("panelParam") === param) {
						$("#twekWork").val($(data).find("#twekWork").val());
						$("#tree_info .btn_action").prop("disabled", false);
					}
				},
				error: function() {
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info .btn_action").prop("disabled", false);
						alert("<spring:message code='PROC.ERROR'/>");
					}
				}
			});
		} catch (error) {
			console.error("[Error] 주간 업무보고 일일보고 불러오기 : ", error.message);
		}
	}

	// 주간 업무보고 저장 처리
	function saveProc() {
		try {
			// 필수값 확인
			if (!requiredProc()) {
				return;
			}
			//
			if (!confirm("저장하시겠습니까?")) {
				return;
			}
			//
			$.ajax({
				url: "intrTaskProc4010.do",
				type: "POST",
				dataType: "text",
				data: $("#taskEdit :input").serialize(),
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						$("#selectedDt").val($("#weekList .list_bg").attr("twekSdt"));
						listCall();

					} else {
						alert("<spring:message code='PROC.ERROR'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 주간 업무보고 저장 처리 : ", error.message);
		}
	}

	// 주간 업무보고 삭제 처리
	function delProc() {
		try {
			//
			if (!confirm("삭제하시겠습니까?")) {
				return;
			}
			//
			$.ajax({
				url: "intrTaskProc4030.do",
				type: "POST",
				dataType: "text",
				data: $("#taskDetail :input").serialize(),
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						$("#selectedDt").val($("#weekList .list_bg").attr("twekSdt"));
						listCall();

					} else {
						alert("<spring:message code='PROC.ERROR'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 주간 업무보고 삭제 처리 : ", error.message);
		}
	}

</script>
<body id="main">
<form id="form" name="form" method="POST" onsubmit="return false;">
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
								<div class="post_wrap role_workspace week_workspace">
									<input type="hidden" id="menuUrl" name="menuUrl" value="intrTaskInqy4010.do">
									<input type="hidden" id="selectedDt" name="selectedDt">
									<h2 class="content_heading">주간 업무보고</h2>

									<div class="srch_wrap">
										<div class="right_srch_area">
											<div class="srch_area">
												<label class="srch_label">연도</label>
												<div class="select_wrap">
													<div id="weekYearList" class="sList select_box choice_value">
														${srchYear}년
													</div>
													<input type="hidden" id="srchYear" name="srchYear" value="${srchYear}">
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="num" begin="${thisYear - 10}" end="${thisYear + 1}">
															<li class="choice_item" setNm="${num}년" setCd="${num}">
																${num}년
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											<div class="srch_area">
												<label class="srch_label">월</label>
												<div class="select_wrap">
													<div id="weekMonthList" class="sList select_box choice_value">
														${srchMonth}월
													</div>
													<input type="hidden" id="srchMonth" name="srchMonth" value="${srchMonth}">
													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="num" begin="1" end="12">
															<li class="choice_item" setNm="${num}월" setCd="${num}">
																${num}월
															</li>
														</c:forEach>
													</ul>
												</div>
												<input type="button" class="btn_blue btn_action" value="조회" onclick="listCall();">
												<input type="button" class="btn_outline btn_action" id="weekReset" value="초기화">
											</div>
										</div>
									</div>

									<!-- 주간 업무보고 목록 및 상세 -->
									<div class="tree_wrap tree_workspace">
										<div class="tree_navigation role_list_panel">
											<h3 class="role_list_heading">주간보고 목록</h3>
											<ul id="weekList" class="admin_role_list">
												<c:forEach var="list" items="${defaultList}" varStatus="status">
													<li class="role_card_item">
														<button type="button" class="role_card ${list.twekSdt eq (empty param.selectedDt ? thisWeek : param.selectedDt) ? 'list_bg' : ''}" twekSdt="${Encode.forHtmlAttribute(list.twekSdt)}" twekEdt="${Encode.forHtmlAttribute(list.twekEdt)}" twekId="${Encode.forHtmlAttribute(list.twekId)}">
															<span>
																<span class="role_card_name">
																	${srchMonth}월 ${status.count}주차
																</span>
																<span class="role_card_description">
																	${Encode.forHtml(list.twekSdt)} ~ ${Encode.forHtml(list.twekEdt)}
																</span>
															</span>
															<span class="role_card_status ${empty list.twekId ? '' : 'written'}">
																${empty list.twekId ? '미작성' : '작성완료'}
															</span>
														</button>
													</li>
												</c:forEach>
											</ul>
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
