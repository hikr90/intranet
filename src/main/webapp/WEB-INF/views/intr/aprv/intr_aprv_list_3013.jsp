<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<script>
	// 결재선 생성
	function addLine(obj){
		try {
			// 결재선 배열 생성
			var str = "";
			var arrLine = [
				<c:forEach var="type" items="${aprvtypeList}" varStatus="status">
					{ name: '${Encode.forJavaScript(type.aprvtypeNm)}', code: '${Encode.forJavaScript(type.aprvtypeCd)}' }<c:if test="${!status.last}">,</c:if>
				</c:forEach>
			];
			
			str += "<tr class='setListTr'>";
			str += "		<td class='table_cell approval_step'></td>";
            str += "		<td class='table_cell'>" + obj["orgNm"] + "</td>";
            str += "		<td class='table_cell'>" + obj["empNm"] + " " + obj["rankNm"] + "</td>";
            str += "		<td class='table_cell table_select_cell'>";
			str += "			<input type='hidden' name='aprvIdx' value='" + obj["aprvIdx"] + "'>";
			str += "			<select class='approval_type' name='aprvtypeCd' aria-label='결재유형'>";
			str += "				<option value=''>선택</option>";
			arrLine.forEach(item => {
				str += "			<option value='" + item.code + "'>" + item.name + "</option>";
			});
			str += "			</select>";
			str += "		</td>";
            str += "		<td class='table_cell'><button type='button' class='btn_action btn_outline approval_remove' onclick=\"delCall(this);\">제거</button></td>";
			str += "</tr>";
			//
			$(".aprvTbl tbody").append(str);
			
		} catch (error) {
	        console.error("[Error] 결재선 생성 : ", error.message);
		}
	}
	
	// 결재선 삭제
	function delProc(aprvlineId) {
		try {
			//
			if(confirm("<spring:message code="APRV.LINE.DELETE"/>")){
				//
				$.ajax({
		    		type : 'post',
		        	url : 'intrAprvProc2020.do',
		            data : {
		            	aprvlineId: aprvlineId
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
	        console.error("[Error] 결재선 삭제 : ", error.message);
		}
	}
</script>

<div class="approval_document role_list_panel">
	<div class="role_list_heading approval_editor">
		<label for="aprvlineNm">결재선 제목</label>
		<input type="text" id="aprvlineNm" class="approval_title form_input" placeholder="결재선 제목을 입력하세요" value="${Encode.forHtmlAttribute(aprvlineList[0].aprvlineNm)}">
	</div>

	<!-- 결재선 목록 -->
	<div id="tree_info" class="tree_info approval_members">
		<div class="list_panel list_panel_fill">
			<div class="scroll_wrap list_body">
				<table class="post_table data_table aprvTbl">
					<caption>결재선 목록</caption>
					<colgroup>
						<col class="approval_step_col">
						<col class="w30per">
						<col class="w30per">
						<col class="w20per">
						<col class="w15per">
					</colgroup>
					<thead>
						<tr>
							<th class="table_header" scope="col">순서</th>
	                        <th class="table_header" scope="col">부서</th>
	                        <th class="table_header" scope="col">이름</th>
	                        <th class="table_header" scope="col">결재유형</th>
	                        <th class="table_header" scope="col">제거</th>
						</tr>
					</thead>
					<tbody>
						<!-- 결재선 추가 -->
						<c:forEach var="list" items="${aprvlineList}" varStatus="status">
							<tr class="setListTr">
								<td class="table_cell approval_step"></td>
	                            <td class="table_cell">
	                                ${Encode.forHtml(list.orgNm)}
	                            </td>
	                            <td class="table_cell">
	                                ${Encode.forHtml(list.aprvNm)} ${Encode.forHtml(list.rankNm)}
	                            </td>
	                            <td class="table_cell table_select_cell">
									<input type="hidden" name="aprvIdx" value="${Encode.forHtmlAttribute(list.aprvIdx)}">
									<c:choose>
										<c:when test="${status.first}">
											<input type="hidden" name="aprvtypeCd" value="${Encode.forHtmlAttribute(list.aprvtypeCd)}">
											${Encode.forHtml(list.aprvtypeNm)}
										</c:when>
										<c:otherwise>
											<select class="approval_type" name="aprvtypeCd" aria-label="결재유형">
												<c:forEach var="type" items="${aprvtypeList}">
													<option value="${Encode.forHtmlAttribute(type.aprvtypeCd)}" ${type.aprvtypeCd eq list.aprvtypeCd ? 'selected' : ''}>
														${Encode.forHtml(type.aprvtypeNm)}
													</option>
												</c:forEach>
											</select>
										</c:otherwise>
									</c:choose>
								</td>
	                            <td class="table_cell">
									<c:if test="${status.index ne 0}">
										<button type='button' class='btn_action btn_outline approval_remove' onclick="delCall(this);">제거</button>
									</c:if>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>
			</div>
		</div><!-- End post_wrap -->
	</div>
	
	<div class="approval_actions form_actions">
		<button type="button" class="btn_gray_thin btn_action action_compact" onclick="delProc('${Encode.forJavaScript(aprvlineList[0].aprvlineId)}');">결재선 삭제</button>
		<button type="button" class="btn_blue_thin btn_action action_compact" onclick="initCall('${Encode.forJavaScript(aprvlineList[0].aprvlineId)}');">새로고침</button>
		<button type="button" class="btn_navy_thin btn_action action_compact" onclick="saveProc('${Encode.forJavaScript(aprvlineList[0].aprvlineId)}');">저장</button>
	</div>
</div><!-- End approval_document -->
