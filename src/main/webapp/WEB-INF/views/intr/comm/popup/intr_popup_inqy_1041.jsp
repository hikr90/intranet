<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<sec:authentication property="principal" var="loginInfo"/>

<!-- 결재선 트리 -->
<script>
	$(document).ready(function(){
		// 페이지 로드 후 탭 오버플로우 체크
	    isTabOverlow();
	    
	    // 윈도우 크기가 변경될 때도 체크 (반응형 대응)
	    $(window).resize(function() {
	    	isTabOverlow();
	    });
		
		// 결재선 UI 초기화
		AprvLineUI.init();
	});
	
	// 결재선 초기화
	function initAprvLine(){
		try {
			// 목록 추가	
			var cIdx = $("input[name=radioIdx]:checked");
			var obj = new Object();
			
			if(cIdx.length==0){
				alert("<spring:message code="CHECK.NONE"/>");
				return;
			}
			
			// 결재선 정보
			obj['aprvIdx']	 = cIdx.val();							// 사번
			obj['empNm'] 	= cIdx.attr('empNm');			// 이름
			obj['orgNm'] 	= cIdx.attr('orgNm');			// 부서
			obj['rankNm'] 	= cIdx.attr('rankNm');			// 직급
			
			// 목록 생성
			addLine(obj);
			
		} catch (error) {
	        console.error("[Error] 결재선 초기화 : ", error.message);
		}
	}

	// 결재선 생성
	function addLine(obj){
		try {
			// 결재선 배열 생성
			var arrLine = [
		    <c:forEach var="list" items="${typeList}" varStatus="status">
		    	<c:if test="${status.index > 1}">
			      {
			        name: '${Encode.forJavaScript(list.codeNm)}',
			        code: '${Encode.forJavaScript(list.codeCd)}'
			      }<c:if test="${!status.last}">,</c:if>
		      	</c:if>
		    </c:forEach>
		 	];
			//
			var table = $("#custom .aprvTbl tbody");
			var str = "";
			//
			str += "<tr class='setListTr'>";
			str +=     "<td class='table_cell approval_order'>" + (table.children().length + 1) + "</td>";
			str +=     "<td class='table_cell approval_person'><strong></strong><span></span></td>";
			str +=     "<td class='table_cell'>";
			str +=         "<div class='approval_type'>";
			str +=             "<button type='button' class='pop_sbox choice_value'>선택</button>";
			str +=             "<input type='hidden' name='aprvtypeCd' value=''>";
			str +=             "<input type='hidden' name='aprvIdx'>";
			str +=             "<ul class='pop_sul scroll_wrap choice_options'>";
			arrLine.forEach(function() {
				str +=             "<li class='choice_item'></li>";
			});
			str +=             "</ul>";
			str +=         "</div>";
			str +=     "</td>";
			str +=     "<td class='table_cell'><button type='button' class='btn_gray approval_remove'>삭제</button></td>";
			str += "</tr>";
			//
			var row = $(str);
			row.attr("empIdx", obj.aprvIdx);
			row.find(".approval_person strong").text(obj.empNm + " " + obj.rankNm);
			row.find(".approval_person span").text(obj.orgNm);
			row.find("input[name='aprvIdx']").val(obj.aprvIdx);
			row.find(".choice_item").each(function(index) {
				var item = arrLine[index];
				$(this).attr({setNm: item.name, setCd: item.code, setIdx: obj.aprvIdx}).text(item.name);
			});
			//
			row.find(".approval_remove").on("click", function() {
				delCall(this);
			});
			//
			table.append(row);
			
		} catch (error) {
	        console.error("[Error] 결재선 생성 : ", error.message);
		}
	}
	
	// 화면 상 제거
	function delCall(t){
		try {
			//
			var list = $(t).closest("tbody");
			$(t).closest("tr").remove();
			list.find(".approval_order").each(function(index) {
				$(this).text(index + 1);
			});
			
		} catch (error) {
	        console.error("[Error] 화면 상 제거 : ", error.message);
		}
	}
	
	// 결재선 상세
	function detCall(aprvlineId){
		try {
			var link = $("#lineTree a").filter(function() { return this.id === aprvlineId; });
			$("#lineTree a").removeClass("list_bg");
			link.addClass("list_bg");
			$("#aprvlineTb").empty();
			//
			$.ajax({
	    		type : 'post',
	        	url : 'intrPopupInqy1043.do',
	            data : {
	            	'aprvlineId':aprvlineId
	            },
	            dataType : 'html',
	            success : function(data){
					if (link.hasClass("list_bg") && link.closest(document.documentElement).length) {
						$("#aprvlineTb").html(data);
					}
	            },
	            error : function(data){
					alert("<spring:message code="PROC.ERROR"/>");
	            }
	      	});
			
		} catch (error) {
	        console.error("[Error] 결재선 상세 : ", error.message);
		}
	}
</script>

<div id="custom" class="approval_picker" style="display: inline-flex;">
	<!-- 부서 사용자 트리 -->
	<div class="tree_wrap tree_workspace">
		<div class="scroll_wrap tree_area tree_navigation" id="tree_area" style="width: 300px; height: 445px;">
			<h4 class="role_list_heading">사용자 목록</h4>
			<ul class="role_employee_tree popup_employee_tree">
				<c:forEach var="list" items="${empList}" varStatus="status">
					<li class="role_employee_item" level="${list.lv}" style="--employee-level: ${list.lv}">
						<c:choose>
							<c:when test="${list.isleaf eq 'Y'}">
								<label class="role_employee_row">
									<img src="resources/images/icon/icon_arrow.png" width="13" height="13" alt="">
									<img src="resources/images/icon/icon_file.png" width="16" height="16" alt="">
									<input class="tree_radio tree_input" type="radio" id="radio${status.index}" name="radioIdx" value="${Encode.forHtmlAttribute(list.empIdx)}" orgNm="${Encode.forHtmlAttribute(list.orgNm)}" empNm="${Encode.forHtmlAttribute(list.empNm)}" rankNm="${Encode.forHtmlAttribute(list.rankNm)}">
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
	</div>
	
	<!-- 이동 화살표 -->
	<button type="button" id="treeArrow" class="btn_blue_thin btn_action action_compact popup_transfer" onclick="initAprvLine();">추가 →</button>
	
	<!-- 결재선 목록 -->
    <div id="tree_info" class="tree_info approval_members">
		<h4 class="role_list_heading">결재선</h4>
		<div class="list_panel approval_selection_list">
			<div class="scroll_wrap list_body">
				<table class="post_table data_table aprvTbl approval_roster">
					<caption>결재선 목록</caption>
					<colgroup>
						<col class="approval_order_col">
						<col>
						<col class="approval_type_col">
						<col class="approval_remove_col">
					</colgroup>
					<thead>
						<tr>
                            <th class="table_header" scope="col">순서</th>
                            <th class="table_header approval_person" scope="col">이름 · 부서</th>
                            <th class="table_header" scope="col">결재 유형</th>
                            <th class="table_header" scope="col">삭제</th>
						</tr>
					</thead>
					<tbody>
						<!-- 결재선 추가 -->
						<tr class="setListTr" empIdx="${Encode.forHtmlAttribute(loginInfo.empIdx)}">
                            <td class="table_cell approval_order">1</td>
                            <td class="table_cell approval_person">
								<strong>
									${Encode.forHtml(loginInfo.empNm)} ${Encode.forHtml(loginInfo.rankNm)}
								</strong>
								<span>
									${Encode.forHtml(loginInfo.orgNm)}
								</span>
							</td>
                            <td class="table_cell">기안
								<input type="hidden" id="aprvtypeCd" name="aprvtypeCd" value="${Const.TYPE_0010}">
								<input type="hidden" id="aprvNm" name="aprvNm" value="기안">
								<input type="hidden" id="aprvIdx" name="aprvIdx" value="${Encode.forHtmlAttribute(loginInfo.empIdx)}">
								<input type="hidden" id="empNm" name="empNm" value="${Encode.forHtmlAttribute(loginInfo.empNm)}">
							</td>
                            <td class="table_cell"></td>
						</tr>
					</tbody>
				</table>
			</div>
		</div><!-- End post_wrap -->
	</div>
</div>

<div id="selected" class="tree_wrap tree_workspace approval_picker" style="display: none;">
	<div id="treeArea" class="scroll_wrap tree_area tree_navigation">
		<h4 class="role_list_heading">결재선 목록</h4>
		<div id="lineTree" class="tree">
			<c:if test="${not empty defaultList}">
				<ul class="ul_1">
					<c:forEach var="list" items="${defaultList}">
						<li class="role_card_item">
							<a class="a_btn role_card approval_saved_link" id="${Encode.forHtmlAttribute(list.aprvlineId)}" href="javascript:void(0);" onclick="detCall(this.id);">
								<strong class="role_card_name">
									${Encode.forHtml(list.aprvlineNm)}
								</strong>
							</a>
						</li>
					</c:forEach>
				</ul>
			</c:if>
			<c:if test="${empty defaultList}">
				<ul class="ul_1">
                    <li class="tree_item li_1">
						등록된 결재선이 없습니다.
					</li>
				</ul>
			</c:if>
		</div>	
	</div>
	
	<div class="tree_info ml25 approval_members">
		<h4 class="role_list_heading">결재선 상세</h4>
		<div id="aprvlineTb"></div>
	</div>
</div>
