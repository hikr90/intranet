<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script type="text/javascript">
	$(document).ready(function() {
		// 결재선 UI 초기화
		AprvLineUI.init();
		
		// 첫 결재선 선택
		$("#lineTree").find("ul li:first-child").find('.a_btn').trigger('click');
	});
	
	// 결재선 선택
	$(document).on('click','.a_btn',function() {
		$(".a_btn").each(function() {
			$(this).removeClass('list_bg');
		});
		$(this).addClass('list_bg');
	});	

	// 부서 하위 항목 펼침 및 접기
	$(document).ready(function() {
		$("#empInfo").on("click", "button.role_employee_department", function() {
			this.setAttribute("aria-expanded", String(this.getAttribute("aria-expanded") !== "true"));
			//
			var collapsedLevel = Infinity;
			$("#empInfo .role_employee_item").each(function() {
				var level = Number($(this).attr("level"));
				this.hidden = level > collapsedLevel;
				if (!this.hidden) {
					collapsedLevel = $(this).find('[aria-expanded="false"]').length ? level : Infinity;
				}
			});
		});
	});

	// 선택한 사원 표시
	$(document).on("change", "#empInfo input[name='radioIdx']", function() {
		$("#empInfo .role_employee_row").removeClass("list_bg");
		$(this).closest(".role_employee_row").addClass("list_bg");
	});

	// 결재선 조회
	function listCall(f){
		try {
			var param = $("#form").serialize();
			//
			$.ajax({
	    		type : 'post',
	        	url : 'intrAprvInqy3011.do',
	            data : param,
	            dataType : 'html',
	            success : function(data){
	            	$("#lineTree").html(data);
	            	$("#empArea").css("display", "none");
	            },
	            error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
	            }
	      	});
			
		} catch (error) {
	        console.error("[Error] 결재선 조회 : ", error.message);
		}
	}

	// 결재선 등록
	function regCall(){
		try {
			//
			$(".a_btn").removeClass('list_bg');
			var param = $("#form").serialize();
			//
			$.ajax({
	    		type : 'post',
	        	url : 'intrAprvInqy3012.do',
	            data : param,
	            dataType : 'html',
	            success : function(data){
	            	    $("#aprvlineTb").html(data);
	            	    $("#empArea").css("display","inline-flex");
	            },
	            error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
	            }
	      	});
			
		} catch (error) {
	        console.error("[Error] 결재선 등록 : ", error.message);
		}
	}
	
	// 결재선 상세
	function detCall(aprvlineId){
		try {
			// 결재선 지정
			$("#aprvlineId").val(aprvlineId);
			var param = $("#form").serialize();
			//
			$.ajax({
	    		type : 'post',
	        	url : 'intrAprvInqy3013.do',
	            data : param,
	            dataType : 'html',
	            success : function(data){
	            	    $("#aprvlineTb").html(data);
	            	    $("#empArea").css("display","inline-flex");
	            },
	            error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
	            }
	      	});
			
		} catch (error) {
	        console.error("[Error] 결재선 상세 : ", error.message);
		}
	}
	
	// 결재선 추가
	function moveBtn(f){
		try {
			//
			var cIdx = $("#empInfo input[name='radioIdx']:checked");
			if(cIdx.length == 0){
				alert("<spring:message code="CHECK.NONE"/>");
				return;
			}
			//
			var obj = new Object();
			obj["aprvIdx"] = cIdx.val();
			obj["empNm"] = cIdx.attr("empNm");
			obj["orgNm"] = cIdx.attr("orgNm");
			obj["rankNm"] = cIdx.attr("rankNm");
			//
			addLine(obj);
			
		} catch (error) {
	        console.error("[Error] 결재선 추가 : ", error.message);
		}
	}
	
	// 화면 상 제거
	function delCall(t){
		try {
			//
			$(t).closest("tr").remove();
			
		} catch (error) {
	        console.error("[Error] 화면 상 제거 : ", error.message);
		}
	}
	
	// 유효성 검증
	function isAprvLine(){
		var isLine = true;		// 검증 여부
		var aprvCnt = 0;		// 결재자 수
		
		// 결재선 명칭이 없는 경우
		if($("#aprvlineNm").val() == ''){
			alert("<spring:message code="APRV.LINE.NM.NONE"/>");
			isLine = false;
			return;
		}
		//
		$(".setListTr").each(function(idx){
			// 결재자 확인
			var aprvtypeCd = $(this).find("[name='aprvtypeCd']").val();
			
			if(aprvtypeCd == '${Encode.forJavaScript(Const.TYPE_0020)}'){		// 결재
				aprvCnt++;
			}
			
			// 결재 유형이 선택되지 않음
			if(idx != 0 && (aprvtypeCd == '' || aprvtypeCd == null || aprvtypeCd == 'undefined')){
				alert((idx + 1) + "번째 항목의 결재 유형이 선택되지 않았습니다.");
				isLine = false;
				return false;
			}
		});
		
		// 결재자가 없는 경우
		if(aprvCnt<1){
			alert("<spring:message code="APRV.LINE.ONE"/>");
			isLine = false;
			return;
		};
		//
		return isLine;
	}
	
	
	// 결재선 저장 처리
	function saveProc(aprvlineId){
		try {
			// 유효성 검증
			if(!isAprvLine()) return;
			
			// 결재선 저장
			if(confirm("<spring:message code="APRV.LINE.SAVE"/>")){
				//
				let  aprvlineList = [];
				
				$(".setListTr").each(function(idx){
						let aprvtypeCd = $(this).find("[name='aprvtypeCd']").val();
		   			let aprvIdx = $(this).find("input[name='aprvIdx']").val();
					//		   			
		   			aprvlineList.push({
		   				"aprvtypeCd": aprvtypeCd,
		   				"aprvIdx": aprvIdx
		   			})
				});
				//
				$.ajax({
		    		type : 'post',
		        	url : 'intrAprvProc2010.do',
		            data : {
		            	aprvlineId: aprvlineId,
		            	aprvlineNm: $("#aprvlineNm").val(),
		            	aprvlineList: JSON.stringify(aprvlineList)
		            },
		            success : function(data){
						alert("<spring:message code="PROC.SUCCESS"/>");
		            	$("#srchLine").trigger('click');
		            },
		            error : function(data){
						alert("<spring:message code="PROC.ERROR"/>");
		            }
		      	});
			}
			
		} catch (error) {
	        console.error("[Error] 결재선 저장 처리 : ", error.message);
		}
	}
	
	// 새로고침
	function initCall(aprvlineId){
		try {
			//
			if(aprvlineId != ''){
				$("#" + aprvlineId).trigger("click");
			} else {
				$("#regBtn").trigger("click");
			}
			
		} catch (error) {
	        console.error("[Error] 결재선 새로고침 : ", error.message);
		}
	}
</script>
<body id="main">
<form id="form" onsubmit="return false;">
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
								<input type="hidden" id="aprvlineId" name="aprvlineId" value="">
								<input type="hidden" id="empIdx" name="empIdx" value="${Encode.forHtmlAttribute(loginInfo.empIdx)}">
							
								<div class="post_wrap">
                                    <h2 class="content_heading">결재선 관리
										<span class="float_right">
                                            <input type="button" id="regBtn" class="btn_blue_thin btn_action action_compact" value="등록" onclick="regCall();">
										</span>
									</h2>
	                                <div class="srch_wrap">
										<div class="right_srch_area">
											<!-- 제목 -->
											<div class="srch_area">
												<label class="srch_label">제목</label>		
												<input type="text" id="srchNm" name="srchNm" class="srch_cdt_text" value="${Encode.forHtmlAttribute(param.srchNm)}" onkeydown="enterListCall(this.form);">
											
                                                <input type="button" id="srchLine" class="btn_blue btn_action" value="조회" onclick="listCall(this.form);">
                                                <input type="button" class="btn_outline btn_action" value="초기화" onclick="initCall();">
											</div>
	                                	</div>
	                                </div>
	                                <!-- end Form srch_wrap  -->
										
									<div class="tree_wrap tree_workspace role_member_workspace approval_workspace">
										<div id="treeArea" class="tree_area tree_navigation role_list_panel">
											<h3 class="role_list_heading">결재선 목록</h3>
											<div id="lineTree" class="tree scroll_wrap">
												<jsp:include page="intr_aprv_list_3011.jsp"/>
											</div>
										</div>

										<div id="empArea" class="emp_area member_assignment">
											<!-- 사용자 목록 -->
											<div id="empInfo" class="scroll_wrap tree_area tree_navigation role_list_panel ml20">
												<h3 class="role_list_heading role_selection_heading">사용자 목록</h3>
													<ul class="role_employee_tree">
														<c:forEach var="list" items="${empList}" varStatus="status">
															<li class="role_employee_item" level="${list.lv}" style="--employee-level: ${list.lv}">
																<c:choose>
																	<c:when test="${list.isleaf eq 'Y'}">
																		<label class="role_employee_row">
																			<img src="resources/images/icon/icon_arrow.png" width="13" height="13" alt="">
																			<img src="resources/images/icon/icon_file.png" width="16" height="16" alt="">
																		<input type="radio" name="radioIdx" id="empIdx${status.index}" class="tree_radio tree_input" value="${Encode.forHtmlAttribute(list.empIdx)}" empNm="${Encode.forHtmlAttribute(list.empNm)}" orgNm="${Encode.forHtmlAttribute(list.orgNm)}" rankNm="${Encode.forHtmlAttribute(list.rankNm)}">
																			${Encode.forHtml(list.empNm)}
																		</label>
																	</c:when>
																	<c:when test="${empList[status.index + 1].lv gt list.lv}">
																		<button type="button" class="role_employee_department" aria-expanded="true">
																			<img src="resources/images/icon/icon_folder.png" width="18" height="18" alt="">
																			${Encode.forHtml(list.orgNm)}
																		</button>
																	</c:when>
																	<c:otherwise>
																		<span class="role_employee_department">
																			<img src="resources/images/icon/icon_folder.png" width="18" height="18" alt="">
																			${Encode.forHtml(list.orgNm)}
																		</span>
																	</c:otherwise>
																</c:choose>
															</li>
														</c:forEach>
											</ul>
											</div>

											<button type="button" id="treeArrow" class="btn_blue_thin btn_action action_compact role_member_add" onclick="moveBtn(this.form);">추가</button>
											<div id="aprvlineTb" class="tree_info tree_detail"></div>
										</div><!-- End emp_area -->
									</div><!-- End tree_wrap -->
								</div><!-- End post_wrap -->
							</div><!-- End content_area form_area -->
						</div><!-- End sub_content -->
					</div><!-- End content -->
				</article>
			</div>
		</div>
	</div>
</form>
</body>
	
<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>
