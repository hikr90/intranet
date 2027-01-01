<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">

<c:set var="projectCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
<table class="post_table data_table">
	<caption>프로젝트 목록 조회</caption>
	<colgroup>
		<col class="w5per">
		<col class="w5per">
		<col class="w10per">
		<col class="w10per">
		<col class="auto">
		<col class="w15per">
		<col class="w15per">
	</colgroup>
	<thead>
		<tr>
            <th class="table_header" scope="col">
				<span class="check_box">
                    <input type="checkbox" class="checkbox_input check_box everyChk">
                    <label class="checkbox_label" for="check_label"><span class="checkbox_mark check_label"></span></label>
				</span>
			</th>
            <th class="table_header" scope="col">번호</th>
            <th class="table_header" scope="col">유형</th>
            <th class="table_header" scope="col">진행상태</th>
            <th class="table_header" scope="col">프로젝트명</th>
            <th class="table_header" scope="col">기간</th>
            <th class="table_header" scope="col">담당자</th>
		</tr>
	</thead>
	<tbody>
    	<c:forEach var="list" items="${defaultList}" varStatus="status">
			<tr>
                <td class="table_cell">
                   <span class="check_box">
                        <input type="checkbox"  name="checkBox" class="checkbox_input check_box deleteIdx" id="deleteIdx${status.index}" value="${Encode.forHtmlAttribute(list.projId)}">
                        <label class="checkbox_label" for="check_label"><span class="checkbox_mark"></span></label>
					</span>
				</td>
                <td class="table_cell">
                    ${list.listCnt - list.num + 1}
                </td>
                <td class="table_cell">
                    ${Encode.forHtml(list.projtypeNm)}
                </td>
                <td class="table_cell">
                    ${Encode.forHtml(list.statusNm)}
                </td>
                <td class="_title table_cell">
					<a class="show_view a_title" onclick="detCall('${Encode.forJavaScript(list.projId)}');">
						${Encode.forHtml(list.projTitle)}
					</a>
				</td>
                <td class="table_cell">
					<span class="date">
						<fmt:parseDate value="${list.projSdt}" var="projectStartDate" pattern="yyyyMMdd"/>
						<fmt:parseDate value="${list.projEdt}" var="projectEndDate" pattern="yyyyMMdd"/>
						<fmt:formatDate value="${projectStartDate}" pattern="yyyy-MM-dd"/>
						<c:if test="${not empty projectStartDate and not empty projectEndDate}"> ~ </c:if>
						<fmt:formatDate value="${projectEndDate}" pattern="yyyy-MM-dd"/>
					</span>
				</td>
                <td class="table_cell">
                    ${Encode.forHtml(list.orgNm)} ${Encode.forHtml(list.ownerNm)} ${Encode.forHtml(list.rankNm)}
                </td>
            </tr>
        </c:forEach>

        <!-- 글이 없는 경우 -->
        <c:if test="${empty defaultList}">
            <tr>
                <td class="table_cell" align="center" colspan="7">
              	      등록된 글이 없습니다.
                </td>
            </tr>
        </c:if>
	</tbody>
</table>

<c:if test="${projectCount gt Const.BLOCKLIST}">
<div class="paging_area">
	<ul class="paging">
		<li class="">
			${pageMenu}
		</li>
	</ul>
</div><!-- End paging_wrap -->
</c:if>
