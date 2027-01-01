<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="application/json" id="calendarData">
	${defaultList}
</script>

<script type="text/javascript">
	var calendarView;

	// 일일 업무보고 초기화
	$(document).ready(function() {
		// 조회한 프로젝트 검색 조건
		$("#srchProjId").data("projId", $("#srchProjId").val());

		// 등록 화면 프로젝트 선택
		$("#tree_info").on("click", "#projBtn", function() {
			$("#projSrchNm").val("");
			projCall();
		});

		// 등록 및 수정 취소
		$("#tree_info").on("click", "#cancelBtn", function() {
			if ($("#calendarDt").data("projId")) {
				// 단건 조회
				detCall();
			} else if ($("#calendarDt").data("selected")) {
				// 일자 별 조회
				dayCall();
			} else {
				// 조회 결과 없음
				$("#tree_info").empty();
			}
		});

		// 일일 업무보고 달력
		var defaultList = JSON.parse($("#calendarData").text());
		var calendar = $("#calendar").get(0);
		//
		calendarView = initCalendar(calendar, defaultList, {
			initialDate: $("#calendarDt").val() || new Date(),
			headerToolbar: {start: "prev", center: "title", end: "next"},
			dayMaxEvents: 2,
			fixedWeekCount: false,
			showNonCurrentDates: false,
			eventOrder: "order",
			dayCellDidMount: function(info) {
				$(info.el).attr("tdyDt", info.view.calendar.formatIso(info.date, true));
			},
			datesSet: function(info) {
				// 조회 월 유지 및 선택 일자와 상세 초기화
				$("#calendarDt").val(info.view.calendar.formatIso(info.view.calendar.getDate(), true)).removeData("projId selected");
				$("#calendar .task_selected").removeClass("task_selected");
				$("#tree_info").removeData("panelParam").empty();
			},
			dateClick: function(info) {
				$("#calendarDt").val(info.dateStr);
				dayCall();
			},
			eventClick: function(info) {
				$("#calendarDt").val(info.event.startStr).data("projId", info.event.extendedProps.projId);
				detCall();
			},
			moreLinkClick: function(info) {
				$("#calendarDt").val(info.allSegs[0].event.startStr);
				dayCall();
				return true;
			}
		});
	});

	// 검색 조회
	function listCall(f) {
		try {
			//
			var projId = $(f).find("#srchProjId").val();
			var content = $(f).find("#srchCont").val();
			$.ajax({
				type : 'post',
				url : 'intrTaskInqy3011.do',
				data : $(f).find("#taskSearch :input").serialize(),
				dataType : 'json',
				success : function(data) {
					calendarView.batchRendering(function() {
						calendarView.getEventSources().forEach(function(source) {
							source.remove();
						});
						calendarView.addEventSource(data);
					});
					$("#srchProjId").data("projId", projId);
					$("#srchCont").prop("defaultValue", content);
					$("#calendarDt").val(calendarView.formatIso(calendarView.getDate(), true)).removeData("projId selected");
					$("#calendar .task_selected").removeClass("task_selected");
					$("#tree_info").removeData("panelParam").empty();
				},
				error : function() {
					alert("<spring:message code="PROC.ERROR"/>");
				}
			});

		} catch (error) {
			console.error("[Error] 검색 조회 : ", error.message);
		}
	}

	// 일일 업무보고 등록 화면 조회
	function regCall() {
		try {
			//
			var param = {
				tdyDt: $("#calendarDt").val()
			};

			// 조회 중 이전 업무의 버튼 비활성화
			$("#tree_info .btn_action").prop("disabled", true);
			$("#tree_info").data("panelParam", param);
			//
			$.ajax({
				url: "intrTaskInqy3030.do",
				type: "POST",
				dataType: "html",
				data: param,
				success: function(data) {
					// 마지막 조회 결과만 표시
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info").html(data);
						initDatepicker("#taskEdit");
						$("#calendar .task_selected").removeClass("task_selected");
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
			console.error("[Error] 일일 업무보고 등록 화면 조회 : ", error.message);
		}
	}

	// 일일 업무보고 날짜별 조회
	function dayCall() {
		try {
			//
			$("#calendarDt").removeData("projId");
			//
			var param = {
				tdyDt: $("#calendarDt").val(),
				projId: $("#srchProjId").data("projId"),
				srchCont: $("#srchCont").prop("defaultValue")
			};

			// 조회 중 이전 업무의 버튼 비활성화
			$("#tree_info .btn_action").prop("disabled", true);
			$("#tree_info").data("panelParam", param);
			//
			$.ajax({
				url: "intrTaskInqy3020.do",
				type: "POST",
				dataType: "html",
				data: param,
				success: function(data) {
					// 마지막 조회 결과만 표시
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info").html(data);
						$("#calendar .task_selected").removeClass("task_selected");
						$("#calendarDt").data("selected", true);
						$("#calendar [tdyDt='" + param.tdyDt + "']").addClass("task_selected");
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
			console.error("[Error] 일일 업무보고 날짜별 조회 : ", error.message);
		}
	}

	// 일일 업무보고 프로젝트별 상세 조회
	function detCall() {
		try {
			//
			var param = {
				tdyDt: $("#calendarDt").val(),
				projId: $("#calendarDt").data("projId"),
				srchCont: $("#srchCont").prop("defaultValue")
			};

			// 조회 중 이전 업무의 버튼 비활성화
			$("#tree_info .btn_action").prop("disabled", true);
			$("#tree_info").data("panelParam", param);
			//
			$.ajax({
				url: "intrTaskInqy3020.do",
				type: "POST",
				dataType: "html",
				data: param,
				success: function(data) {
					// 마지막 조회 결과만 표시
					if ($("#tree_info").data("panelParam") === param) {
						$("#tree_info").html(data);
						$("#calendar .task_selected").removeClass("task_selected");
						$("#calendar [tdyDt='" + param.tdyDt + "']").addClass("task_selected");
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
			console.error("[Error] 일일 업무보고 프로젝트별 상세 조회 : ", error.message);
		}
	}

	// 일일 업무보고 수정 화면 조회
	function modCall(btn) {
		try {
			//
			var param = {
				tdyId: $(btn).attr("tdyId"),
				tdySno: $(btn).attr("tdySno")
			};

			// 조회 중 이전 업무의 버튼 비활성화
			$("#tree_info .btn_action").prop("disabled", true);
			$("#tree_info").data("panelParam", param);
			//
			$.ajax({
				url: "intrTaskInqy3040.do",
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
			console.error("[Error] 일일 업무보고 수정 화면 조회 : ", error.message);
		}
	}

	// 일일 업무보고 등록 처리
	function regProc() {
		try {
			// 필수값 확인
			if (!requiredProc()) {
				return;
			}
			//
			if (!confirm("등록하시겠습니까?")) {
				return;
			}
			//
			$.ajax({
				url: "intrTaskProc3010.do",
				type: "POST",
				dataType: "text",
				data: $("#taskEdit :input").serialize(),
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						listCall($("#form"));
						
					} else if (json[0].res === "EXISTS") {
						alert("<spring:message code='TASK.PROJ.EXSIT'/>");
						
					} else {
						alert("<spring:message code='PROC.ERROR'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 일일 업무보고 등록 처리 : ", error.message);
		}
	}

	// 일일 업무보고 수정 처리
	function modProc() {
		try {
			// 필수값 확인
			if (!requiredProc()) {
				return;
			}
			//
			if (!confirm("수정하시겠습니까?")) {
				return;
			}
			//
			$.ajax({
				url: "intrTaskProc3020.do",
				type: "POST",
				dataType: "text",
				data: $("#taskEdit :input").serialize(),
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						listCall($("#form"));
						
					} else {
						alert("<spring:message code='PROC.ERROR'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 일일 업무보고 수정 처리 : ", error.message);
		}
	}

	// 일일 업무보고 삭제 처리
	function delProc(btn) {
		try {
			//
			if (!confirm("삭제하시겠습니까?")) {
				return;
			}
			//
			$.ajax({
				url: "intrTaskProc3030.do",
				type: "POST",
				dataType: "text",
				data: {tdyId: $(btn).attr("tdyId"), tdySno: $(btn).attr("tdySno")},
				success: function(data) {
					var json = JSON.parse(data.replace(/'/g, '"'));
					if (json[0].res === "YES") {
						alert("<spring:message code='PROC.SUCCESS'/>");
						listCall($("#form"));
						
					} else {
						alert("<spring:message code='PROC.ERROR'/>");
					}
				},
				error: function() {
					alert("<spring:message code='PROC.ERROR'/>");
				}
			});
		} catch (error) {
			console.error("[Error] 일일 업무보고 삭제 처리 : ", error.message);
		}
	}

</script>
<body id="main">
<form id="form" name="form" method="POST" onsubmit="return false;">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>

	<!-- 프로젝트 팝업 -->
	<div id="projArea" class="popupArea hide">
		<c:import url="/WEB-INF/views/intr/comm/popup/intr_popup_inqy_1030.jsp"></c:import>
	</div>

	<div class="main_wrap">
		<!-- 좌측 메뉴 -->
		<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1031.jsp" %>

		<div class="content_wrap">
			<div class="content_area">
				<article class="sub_article">
					<div class="content">
						<div id="sub_content">
							<div class="form_area">
								<div class="post_wrap role_workspace task_workspace">
									<input type="hidden" id="menuUrl" name="menuUrl" value="intrTaskInqy3010.do">
									<input type="hidden" id="calendarDt" name="calendarDt" value="${Encode.forHtmlAttribute(param.calendarDt)}">
									<h2 class="content_heading">일일 업무보고
										<span class="float_right">
											<input type="button" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
										</span>
									</h2>

									<div class="srch_wrap" id="taskSearch">
										<div class="right_srch_area">
											<div class="srch_area">
												<label class="srch_label">프로젝트</label>
												<div class="select_wrap">
													<div id="projList" class="sList select_box choice_value">
														${empty param.srchProjNm ? '전체' : Encode.forHtml(param.srchProjNm)}
													</div>
													<input type="hidden" id="srchProjId" name="srchProjId" value="${Encode.forHtmlAttribute(param.srchProjId)}">
													<input type="hidden" id="srchProjNm" name="srchProjNm" value="${Encode.forHtmlAttribute(param.srchProjNm)}">
													<ul class="sUl select_ul scroll_wrap choice_options">
														<li class="choice_item" setNm="전체" setCd="">전체</li>
														<c:forEach var="list" items="${projList}">
															<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.projTitle)}" setCd="${Encode.forHtmlAttribute(list.projId)}">
																${Encode.forHtml(list.projTitle)}
															</li>
														</c:forEach>
													</ul>
												</div>
											</div>
											<div class="srch_area">
												<label class="srch_label" for="srchCont">업무내용</label>
												<input type="text" id="srchCont" name="srchCont" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchCont)}" onkeydown="enterCall(this.form);">
												<input type="button" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
												<input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
											</div>
										</div>
									</div>

									<!-- 일일 업무보고 달력 및 상세 -->
									<div class="tree_wrap tree_workspace">
										<div class="tree_navigation role_list_panel" id="calendar"></div>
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
