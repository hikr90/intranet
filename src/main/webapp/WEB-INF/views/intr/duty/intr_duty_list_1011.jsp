<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ page import="com.intr.utils.Const" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<input type="hidden" id="page" name="page" value="${Encode.forHtmlAttribute(param.page)}">

<c:set var="dutyCount" value="${empty defaultList ? 0 : defaultList[0].listCnt}" />
<table class="post_table data_table duty_table">
	<caption>담당업무 목록페이지 입니다.</caption>
	<colgroup>
		<col class="w5per">
		<col class="w20per">
		<col class="w10per">
		<col class="w15per">
		<col class="w35per">
		<col class="w15per">
	</colgroup>
	<thead>
		<tr>
            <th class="table_header" scope="col">보기</th>
            <th class="table_header" scope="col">담당자</th>
            <th class="table_header" scope="col">연락처</th>
            <th class="table_header" scope="col">담당업무</th>
            <th class="table_header" scope="col">업무 상세</th>
            <th class="table_header" scope="col">대직자</th>
		</tr>
	</thead>
	<tbody>
    	<c:forEach var="list" items="${defaultList}" varStatus="status">
			<tr>
                <td class="table_cell duty_toggle_cell">
                    <button type="button" class="duty_toggle" aria-expanded="false" aria-controls="dutyDetail${status.index}" aria-label="업무 상세 펼치기" onclick="toggleCall(this);" hidden></button>
                    <span class="duty_toggle_empty">-</span>
                </td>
                <td class="table_cell">
                    ${Encode.forHtml(list.empInfo)}
                </td>
                <td class="table_cell">
                    ${Encode.forHtml(list.mobNo)}
                </td>
                <td class="table_cell duty_title">
                    ${Encode.forHtml(list.dutyTitle)}
                </td>
                <td class="table_cell duty_detail"><div id="dutyDetail${status.index}" class="duty_detail_text">${Encode.forHtml(list.dutyCont)}</div></td>
                <td class="table_cell">
                    ${Encode.forHtml(list.tpicInfo)}
                </td>
            </tr>
        </c:forEach>

        <!-- 글이 없는 경우 -->
        <c:if test="${empty defaultList}">
            <tr>
                <td class="table_cell" align="center" colspan="6">
              	      등록된 사원이 없습니다.
                </td>
            </tr>
        </c:if>
	</tbody>
</table>

<c:if test="${dutyCount gt Const.BLOCKLIST}">
	<div class="paging_area">
		<ul class="paging">
			<li class="">
				${pageMenu}
			</li>
		</ul>
	</div><!-- End paging_wrap -->
</c:if>
