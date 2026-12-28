<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>


<script type="text/javascript">
	// 업무 상세 조회
	function detCall(tdyId){
		try {
			//
			$("#tdyId").val(tdyId);
			formSubmit("intrTaskInqy1030.do");

		} catch (error) {
	        console.error("[Error] 업무 상세 조회 : ", error.message);
		}
	}
</script>
<input type="hidden" id="tdyId" name="tdyId" value="" >

<table class="post_table data_table">
	<caption>일일 업무보고 조회</caption>
	<colgroup>
		<col class="w5per">
		<col class="auto">
		<col class="w10per">
		<col class="w10per">
	</colgroup>
	<thead>
		<tr>
            <th class="table_header" scope="col">+/-</th>
            <th class="table_header" scope="col">프로젝트명</th>
            <th class="table_header" scope="col">등록 시간</th>
            <th class="table_header" scope="col">등록자</th>
		</tr>
	</thead>
	<tbody>
		<c:forEach var="list" items="${defaultList}" varStatus="status">
	<c:set var="none" value="none${status.index}" />
			<tr id="<c:out value='${list.rowNum eq 1 ? list.tdyId : none}' />" class="<c:out value="${list.rowNum eq 1 ? '' : list.tdyId}" /> ${list.rowNum eq 1 ? 'show' : 'hide'}" spreadType="${list.rowNum eq 1 ? 'Y' : 'N'}">
		        <c:if test="${list.rowNum eq 1}">
                    <td class="table_cell" rowspan="<c:out value='${list.rowCnt}' />">
		                <a class="spread" onclick="spreadProc('${Encode.forJavaScript(list.tdyId)}');">+</a>
		            </td>
		        </c:if>

                <td class="_title table_cell">
                    <a href="javascript:void(0);" class="show_view a_title c_214b97" onclick="detCall('${Encode.forJavaScript(list.tdyId)}');">${list.projTitle}</a>
		    </td>

		        <c:if test="${list.rowNum eq 1}">
                    <td class="table_cell" rowspan="<c:out value='${list.rowCnt}' />">
		                <span class="date">
		                    <fmt:parseDate value="${list.tdyDt}" var="parseDt" pattern="yyyyMMdd"/>
		                    <fmt:formatDate value="${parseDt}" var="formatDt" pattern="yyyy-MM-dd"/>

		                    <c:out value="${formatDt}" />
		                </span>
		            </td>
                    <td class="table_cell" rowspan="<c:out value='${list.rowCnt}' />"><c:out value="${list.orgNm}" /> <c:out value="${list.empNm}" /></td>
		        </c:if>
		</tr>
	</c:forEach>

		<!-- 글이 없는 경우 -->
		<c:if test="${empty defaultList}">
		<tr>
                <td class="table_cell" align="center" colspan="4">등록된 글이 없습니다.</td>
			</tr>
		</c:if>
	</tbody>
</table>

<c:if test="${not empty defaultList}">
	<div class="paging_area">
		<ul class="paging">
			<li class=""><c:out value="${pageMenu}" /></li>
		</ul>
	</div><!-- End paging_wrap -->
</c:if>
