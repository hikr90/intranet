<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<sec:authentication property="principal" var="loginInfo"/>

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
</script>

<div class="approval_document role_list_panel">
	<div class="role_list_heading approval_editor">
		<label for="aprvlineNm">결재선 제목</label>
		<input type="text" id="aprvlineNm" class="approval_title form_input" placeholder="결재선 제목을 입력하세요">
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
						<tr class="setListTr" empIdx="${Encode.forHtmlAttribute(loginInfo.empIdx)}">
							<td class="table_cell approval_step"></td>
	                        <td class="table_cell">
	                            ${Encode.forHtml(loginInfo.orgNm)}
	                        </td>
	                        <td class="table_cell">
	                            ${Encode.forHtml(loginInfo.empNm)} ${Encode.forHtml(loginInfo.rankNm)}
	                        </td>
	                        <td class="table_cell">기안
								<input type="hidden" id="aprvtypeCd" name="aprvtypeCd" value="${Const.TYPE_0010}">
								<input type="hidden" id="aprvIdx" name="aprvIdx" value="${Encode.forHtmlAttribute(loginInfo.empIdx)}">
							</td>
	                        <td class="table_cell"></td>
						</tr>
					</tbody>
				</table>
			</div>
		</div><!-- End post_wrap -->
	</div>
	
	<div class="approval_actions form_actions">
		<button type="button" class="btn_blue_thin btn_action action_compact" onclick="initCall('');">새로고침</button>
		<button type="button" class="btn_navy_thin btn_action action_compact" onclick="saveProc('');">저장</button>
	</div>
</div><!-- End approval_document -->
