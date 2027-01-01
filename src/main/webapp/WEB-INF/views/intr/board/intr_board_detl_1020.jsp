<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>

<head>
	<script type="text/javascript">
		$(function() {
			CKEDITOR.replace("brdCont", { height: 320 });
		});

		// 공지사항 등록 처리
		function regProc(f){
			try {
				if (CKEDITOR.instances.brdCont) CKEDITOR.instances.brdCont.updateElement();
	  			// 유효성 검증
				if(!requiredProc()){return;};
				
				if(confirm("등록하시겠습니까?")){
					var fileList = setFormData();
					//
		   			$.ajax({
						url:"intrBoardProc1010.do",
						processData : false,
						contentType : false,
						data: fileList,
						type : 'post',
		   				success : function(data){
	   						//
	   						var json = eval(data);
	   						if(json[0].res=='YES'){
	   	   						//
	   							alert("<spring:message code="PROC.SUCCESS"/>");
								location.href = "intrBoardInqy1010.do?menuUrl=intrBoardInqy1010.do";
		   						
	   						}else if(json[0].res=='NO'){
	   	   						//
	   							alert("<spring:message code="PROC.FAIL"/>");
								return;	   							
	   						}else{
	   	   						//
	   							alert("<spring:message code="PROC.EXISTS"/>");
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
		        console.error("[Error] 공지사항 등록 처리 : ", error.message);
			}
		}
		
		// 목록으로
		function backCall() {
			try {
				//
				formSubmit('intrBoardInqy1010.do');
				
			} catch (error) {
		        console.error("[Error] 목록으로 : ", error.message);
			}
		}
	</script>
</head>

<body id="main">
<form id="form" method="POST" enctype="multipart/form-data">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>
	
	<div class="main_wrap">
		<!-- 좌측 메뉴 -->
		<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1031.jsp" %>

		<div class="content_wrap">
			<div class="content_area">
			<article class="sub_article">
				<div class="content">
					<div class="sub_content">					
                        <div class="form_area">
							<input type="hidden" id="empIdx" name="empIdx"  value="${Encode.forHtmlAttribute(loginInfo.empIdx)}">
							<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">
							<input type="hidden" id="menuUrl" name="menuUrl" value="${Encode.forHtmlAttribute(param.menuUrl)}">
							<input type="hidden" id="srchNm" name="srchNm" value="${Encode.forHtmlAttribute(param.srchNm)}">
							<input type="hidden" id="srchSdt" name="srchSdt" value="${Encode.forHtmlAttribute(param.srchSdt)}">
							<input type="hidden" id="srchEdt" name="srchEdt" value="${Encode.forHtmlAttribute(param.srchEdt)}">
							<input type="hidden" id="srchIdx" name="srchIdx" value="${Encode.forHtmlAttribute(param.srchIdx)}">
							<input type="hidden" id="filetypeCd" name="filetypeCd" value="BOARD">
								
							<div class="post_wrap">
                                <h2 class="content_heading">공지사항 등록</h2>
                                <div class="post_view form_panel">
                                    <dl class="form_row">
                                        <dt class="form_label">
											<label for="post-title">제목 <span class="required_mark">*</span></label>
										</dt>
                                        <dd class="form_value">
                                            <input class="form_input" type="text" id="brdTitle" title="제목" name="brdTitle" isRequired="Y">
										</dd>
									</dl>
                                    <dl class="form_row">
                                        <dt class="form_label">상단 고정</dt>
                                        <dd class="form_value form_pair">
                                            <div class="radio_box enter-check_box">
                                                <span class="radio-area">
                                                    <input class="radio_input" type="radio" id="pin-yes" name="pinYn" value="Y">
                                                    <label class="radio_label_lead radio_label" for="pin-yes">예<span class="radio_mark"></span></label>
                                                </span>
                                                <span class="radio-area">
                                                    <input class="radio_input" type="radio" id="pin-no" name="pinYn" value="N" checked="checked">
                                                    <label class="radio_label" for="pin-no">아니오<span class="radio_mark"></span></label>
                                                </span>
                                            </div>
                                        </dd>
                                        <dt class="form_label">사용여부</dt>
                                        <dd class="form_value form_pair">
                                        	<div class="radio_box enter-check_box">
                                            	<span class="radio-area">
                                                    <input class="radio_input" type="radio" id="chk-yes" name="useYn" value="Y" checked="checked">
                                                    <label class="radio_label_lead radio_label" for="chk-yes">Y<span class="radio_mark"></span></label>
                                            	</span>
                                            	<span class="radio-area">
                                                    <input class="radio_input" type="radio" id="chk-no" name="useYn" value="N" >
                                                    <label class="radio_label" for="chk-no">N<span class="radio_mark"></span></label>
                                            	</span>
                                            </div>
                                        </dd>
                                    </dl>
                                    <dl class="form_row">
                                        <dt class="form_label">부서</dt>
                                        <dd class="form_value">
                                            ${Encode.forHtml(loginInfo.orgNm)}
                                        </dd>
                                        <dt class="form_label">작성자</dt>
                                        <dd class="form_value">
                                            ${Encode.forHtml(loginInfo.empNm)} ${Encode.forHtml(loginInfo.rankNm)}
                                        </dd>
									</dl>
                                    <dl class="form_row">
                                        <dt class="form_label"><label for="brdCont">내용 <span class="required_mark">*</span></label></dt>
                                        <dd class="post_text form_value form_content">
                                            <textarea class="form_textarea" id="brdCont" name="brdCont" title="내용" isRequired="Y"></textarea>
										</dd>
									</dl>
                                    <dl class="post_info form_row">
                                        <dt class="form_label">첨부 파일</dt>
                                        <dd class="form_value">
                                            <div class="file_box form_upload">
                                                <label class="upload_label btn_action btn_outline" for="fileUpd">업로드</label>
												<h4 class="file_text">업로드할 파일을 선택해주세요.</h4>
                                                <input type="file" id="fileUpd" name="fileUpd" class="btn_blue btn_action upload_input" multiple="multiple">
											</div>
										</dd>
									</dl>
                                    <dl class="post_info form_row">
                                        <dt class="form_label"></dt>
                                        <dd class="post_file form_value form_attachments">
											<div class="file_wrap">
												<!-- 파일 목록 -->
												<c:import url="/WEB-INF/views/intr/comm/include/intr_include_1040.jsp">
													<c:param name="attachmentEditable" value="true" />
												</c:import>
											</div>
										</dd>
									</dl>
								</div><!-- End post_write -->
                                <div class="btn_right btn_wrap">
                                    <button type="button" class="btn_blue_thin btn_action action_compact" onclick="regProc(this.form);">등록</button>
                                    <button type="button" class="btn_outline btn_action action_compact" onclick="backCall();">취소</button>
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
