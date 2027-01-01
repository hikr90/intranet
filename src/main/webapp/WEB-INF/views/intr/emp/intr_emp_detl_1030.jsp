<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<script src="https://t1.kakaocdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script type="text/javascript">
	// 취소
	function detCall() {
		//
		formSubmit('intrEmpInqy1030.do');
	}

	// 수정 처리
	function modProc(){
		try {
			// 유효성 검증
			if(!requiredProc()){return;};
			
			// 부서
			if($("#setOrgCd").val()==""){
				alert("<spring:message code="EMP.ORG.NONE"/>");
				return;
			}
			// 직급
			if($("#setRankCd").val()==""){
				alert("<spring:message code="EMP.RANK.NONE"/>");
				return;
			}
			// 연락처
			var regex = /^010-\d{4}-\d{4}$/;
			
			if(!regex.test($("#mobNo").val())){
				alert("<spring:message code="EMP.MOB.FAIL"/>");
				return;
			}
			// 계정
			if($("#empPwd").val()!=$("#chqPwd").val()){
				alert("<spring:message code="EMP.PWD.DIFF"/>");
				return;
			}
			//
			if(confirm("수정하시겠습니까?")){
				var fileList = setFormData();
				//
	   			$.ajax({
					url:"intrEmpProc1020.do",
					processData : false,
					contentType : false,
					data: fileList,
					type : 'POST',
	   				success : function(data){
	   						var json = eval(data);
	   						
	   						if(json[0].res=='YES'){
	   							alert("<spring:message code="PROC.SUCCESS"/>");
								location.href = "intrEmpInqy1010.do?menuUrl=intrEmpInqy1010.do";
		   						
	   						}else{
	   							alert("<spring:message code="PROC.FAIL"/>");
								return;	   							
	   						}
	   				},
	   				error : function(res, status, error){
	   					//
	   					alert("<spring:message code="PROC.ERROR"/>");
	   				}
	   			});
			}
			
		} catch (error) {
	        console.error("[Error] 수정 처리 : ", error.message);
		}
	}	
</script>
</head>
<body id="main">
<form id="form" name="form" method="POST">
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
								<div class="post_wrap">
									<input type="hidden" id="empIdx" name="empIdx" value="${Encode.forHtmlAttribute(param.empIdx)}">
									<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
									<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
									<input type="hidden" id="srchHireCd" name="srchHireCd" value="${Encode.forHtmlAttribute(param.srchHireCd)}">
									<input type="hidden" id="srchHireNm" name="srchHireNm" value="${Encode.forHtmlAttribute(param.srchHireNm)}">
									<input type="hidden" id="filetypeCd" name="filetypeCd" value="EMP">
								
                                    <h2 class="content_heading">사원 수정</h2>
                                    <div class="post_view form_panel">
                                        <dl class="form_row">
                                            <dt class="form_label"><label>사원명 <span class="required_mark">*</span></label></dt>
                                            <dd class="form_value form_pair">
                                                <input class="form_input" type="text" title="사원명" id="empNm" name="empNm" value="${Encode.forHtmlAttribute(defaultInfo.empNm)}" isRequired="Y">
                                            </dd>

                                            <dt class="form_label"><label>성별</label></dt>
                                            <dd class="form_value form_pair">
                                                <div class="radio_box enter-check_box">
                                                    <span class="radio-area">
                                                        <input class="radio_input" type="radio" id="chk-yes" name="isMale" value="Y" <c:if test="${defaultInfo.isMale eq 'Y'}">checked="checked"</c:if>>
                                                        <label class="radio_label_lead radio_label" for="chk-yes">남자<span class="radio_mark"></span></label>
                                                    </span>
                                                    <span class="radio-area">
                                                        <input class="radio_input" type="radio" id="chk-no" name="isMale" value="N" <c:if test="${defaultInfo.isMale eq 'N'}">checked="checked"</c:if>>
                                                        <label class="radio_label" for="chk-no">여자<span class="radio_mark"></span></label>
                                                    </span>
                                                </div>
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label"><label>부서 <span class="required_mark">*</span></label></dt>
                                            <dd class="form_value form_pair form_select">
                                                <div class="select_wrap">
													<div id="orgList" class="sList select_box choice_value">
														${Encode.forHtml(defaultInfo.orgNm)}
													</div>
													<input type="hidden" id="setOrgCd" name="setOrgCd" value="${Encode.forHtmlAttribute(defaultInfo.orgCd)}">
													<input type="hidden" id="setOrgNm" name="setOrgNm" value="${Encode.forHtmlAttribute(defaultInfo.orgNm)}">

													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="list" items="${orgList}">
															<c:if test="${not empty list.orgCd}">
																<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.orgNm)}" setCd="${Encode.forHtmlAttribute(list.orgCd)}">
																	${Encode.forHtml(list.orgNm)}
																</li>
															</c:if>
														</c:forEach>
													</ul>
                                                </div>
                                            </dd>

                                            <dt class="form_label"><label>직급 <span class="required_mark">*</span></label></dt>
                                            <dd class="form_value form_pair form_select">
                                                <div class="select_wrap">
													<div id="rankList" class="sList select_box choice_value">
														${Encode.forHtml(defaultInfo.rankNm)}
													</div>
													<input type="hidden" id="setRankCd" name="setRankCd" value="${Encode.forHtmlAttribute(defaultInfo.rankCd)}">
													<input type="hidden" id="setRankNm" name="setRankNm" value="${Encode.forHtmlAttribute(defaultInfo.rankNm)}">

													<ul class="sUl select_ul scroll_wrap choice_options">
														<c:forEach var="list" items="${rankList}">
															<c:if test="${not empty list.rankCd}">
																<li class="choice_item" setNm="${Encode.forHtmlAttribute(list.rankNm)}" setCd="${Encode.forHtmlAttribute(list.rankCd)}">
																	${Encode.forHtml(list.rankNm)}
																</li>
															</c:if>
														</c:forEach>
													</ul>
                                                </div>
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label"><label>연락처 <span class="required_mark">*</span></label></dt>
                                            <dd class="form_value form_pair">
                                                <input class="form_input" type="text" title="연락처" id="mobNo" name="mobNo" value="${Encode.forHtmlAttribute(defaultInfo.mobNo)}" maxlength="13" onkeyup="mobProc(this);" isRequired="Y" >
                                            </dd>

                                            <dt class="form_label"><label>이메일 <span class="required_mark">*</span></label></dt>
                                            <dd class="form_value form_pair">
                                                <input class="form_input" type="text" title="이메일" id="email" name="email" value="${Encode.forHtmlAttribute(defaultInfo.email)}" isRequired="Y">
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label"><label>주소 <span class="required_mark">*</span></label></dt>
                                            <dd class="form_value form_pair">
                                                <input class="form_input" type="text" title="주소" readonly="readonly" id="addr" name="addr" value="${Encode.forHtmlAttribute(defaultInfo.addr)}" isRequired="Y">
                                                <input type="button" class="btn_blue btn_action" value="주소 검색" onclick="addrProc();">
                                            </dd>

                                            <dt class="form_label"><label>상세 주소 <span class="required_mark">*</span></label></dt>
                                            <dd class="form_value form_pair">
                                                <input class="form_input" type="text" title="상세주소" id="addrInfo" name="addrInfo" value="${Encode.forHtmlAttribute(defaultInfo.addrInfo)}" isRequired="Y">
                                            </dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label"><label>아이디 <span class="required_mark">*</span></label></dt>
                                            <dd class="form_value form_pair">
                                                <input class="form_input" type="text" title="아이디" name="empId" value="${Encode.forHtmlAttribute(defaultInfo.empId)}" id="empId" readonly="readonly" isRequired="Y">
                                            </dd>

                                            <dd class="form_value"></dd>
                                        </dl>
                                        <dl class="form_row">
                                            <dt class="form_label">프로필 사진</dt>
                                            <dd class="form_value">
                                                <div class="employee_photo">
                                                    <c:choose>
                                                        <c:when test="${defaultInfo.profileYn eq 'Y'}">
                                                            <img class="emp_img" id="empImg" width="56" height="56" src="intrEmpInqy1099.do?fileId=${Encode.forHtmlAttribute(Encode.forUriComponent(defaultInfo.fileId))}" alt="프로필 사진">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <img class="emp_img" id="empImg" width="56" height="56" src="resources/images/icon/icon_profile.png" alt="">
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <div>
                                                        <span id="profText" aria-live="polite">
                                                            <c:choose>
                                                                <c:when test="${not empty fileList}">
                                                                    ${Encode.forHtml(fileList[0].fileNm)}
                                                                </c:when>
                                                                <c:when test="${defaultInfo.profileYn eq 'Y'}">등록된 사진</c:when>
                                                                <c:otherwise>사진을 등록해주세요.</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                        <div class="employee_photo_actions">
                                                            <input class="upload_input" type="file" id="profBtn" accept=".png,.jpg,.jpeg">
                                                            <label for="profBtn" class="upload_label btn_blue btn_action">사진 선택</label>
                                                            <input type="hidden" id="isUploadImg" name="isUploadImg" value="">
                                                            <button type="button" class="btn_outline btn_action" id="profDel">삭제</button>
                                                        </div>
                                                    </div>
                                                </div>
                                            </dd>
                                        </dl>
									</div><!-- End post_write -->

                                    <div class="btn_right btn_wrap">
										<div class="float_right">
                                            <button type="button" class="btn_blue_thin btn_action action_compact" onclick="modProc()">수정완료</button>
                                            <button type="button" class="btn_outline btn_action action_compact" onclick="detCall();">취소</button>
										</div>
									</div>
		                            </div><!-- End post_wrap -->
		                        </div>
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