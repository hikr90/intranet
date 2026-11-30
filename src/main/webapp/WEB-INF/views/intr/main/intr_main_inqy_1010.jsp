<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1010.jsp" %>


<!DOCTYPE html>
<html>
<head></head>
<script>
	$(document).ready(function(){
		// 메인 배너
		var bannerIndex = 0;
		var banners = $("#userMainBanners .user_banner_slide");
		//
		$("#userMainBanners .user_banner_nav button").on("click", function(){
			bannerIndex = (bannerIndex + Number($(this).attr("data-step")) + banners.length) % banners.length;
			//
			$("#userMainBanners .user_banner_track").toggleClass("show_second", bannerIndex == 1);
			$("#userMainBanners .user_banner_count").text((bannerIndex + 1) + " / " + banners.length);
		});
	});
</script>

<body id="main">
<form id="form" method="POST" onsubmit="return false;">
	<!-- 메뉴 -->
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1030.jsp" %>

	<div class="main_area user_dashboard">
		<div class="top_area">
			<article class="main_article">
				<div class="content">
					<input type="hidden" id="brdId" name="brdId" value="">
					<input type="hidden" id="aprvId" name="aprvId" value="">
				
					<div class="top_box">
						<div class="wrap dashboard_canvas">
                            <div class="top_wrap dashboard_row">
								<section id="userMainBanners" class="dashboard_card dashboard_primary user_banner">
									<header class="area_title"><h3 class="dashboard_heading"><img src="resources/images/icon/icon_banr.png" width="20" height="20" alt="">배너 안내</h3></header>
									<div class="user_banner_view">
										<div class="user_banner_track">
											<div class="user_banner_slide">
												<h2>업무 보고 안내</h2>
												<p>이번 주 업무 내용을 업무 관리에서 정리해 주세요.</p>
											</div>
											<div class="user_banner_slide">
												<h2>전자결재 이용 안내</h2>
												<p>결재 조회에서 제출한 문서의 진행 상태를 확인하세요.</p>
											</div>
										</div>
									</div>
									<div class="user_banner_nav">
										<button type="button" data-step="-1">이전</button>
										<span class="user_banner_count" aria-live="polite">1 / 2</span>
										<button type="button" data-step="1">다음</button>
									</div>
								</section>
								<section class="dashboard_card dashboard_primary user_profile">
									<header class="area_title"><h3 class="dashboard_heading"><img src="resources/images/icon/icon_user.png" width="20" height="20" alt="">사용자 정보</h3></header>
									<div class="user_profile_identity">
										<c:choose>
											<c:when test="${empInfo.profileYn eq 'Y'}">
												<img class="user_profile_photo" src="intrEmpInqy1099.do?fileId=${empInfo.fileId}" alt="프로필 사진">
											</c:when>
											<c:otherwise>
												<img class="user_profile_photo" src="resources/images/icon/icon_profile.png" alt="기본 프로필 사진">
											</c:otherwise>
										</c:choose>
										<h2>${empVO.empNm}</h2>
									</div>
									<dl class="user_profile_info">
										<div><dt>부서</dt><dd>${empVO.orgNm}<c:if test="${not empty empVO.rankNm}"> · ${empVO.rankNm}</c:if></dd></div>
										<div><dt>담당업무</dt><dd>${not empty empInfo.dutyTitle ? empInfo.dutyTitle : '등록된 담당업무가 없습니다.'}</dd></div>
									</dl>
								</section>
							</div>
						</div><!-- End wrap -->
					</div><!-- End widget_box -->
				</div><!-- End content -->
			</article>
		</div>
		
		<div class="bottom_area">
			<article class="main_article">
				<div class="content">
					<div class="bottom_box">
						<div class="wrap dashboard_canvas">
                            <div class="bottom_wrap dashboard_row">
								<!-- 공지사항 -->	
                                <div class="bottom_area dashboard_card dashboard_secondary">
							    	<div class="area_title">
                                        <h3 class="dashboard_heading">
							    			<img src='resources/images/icon/icon_fcheck.png' width="20" height="20"/>
							    			공지사항
                                        </h3><a href="intrBoardInqy2010.do?pageUrl=Board" class="dashboard_heading_action">전체보기</a>
									</div>
									
									<div class="area_content">
                                        <ul class="dashboard_feed">
											<c:forEach var="list" items="${boardList}" begin="0" end="2">
                                                <li class="pl20 dashboard_item">
                                                    <a class="dashboard_link" href="intrBoardInqy2020.do?brdId=${list.brdId}&pageUrl=Board">
														<script>document.write(isNew('${list.regDt}'))</script>
														${list.brdTitle}
													</a>
													<span class="date dashboard_date">
														<fmt:parseDate value="${list.regDt}" var="parseDt" pattern="yyyyMMdd"/>
														<fmt:formatDate value="${parseDt}" var="formatDt" pattern="yyyy-MM-dd"/>
														${formatDt} 
													</span>
												</li>
											</c:forEach>
											
											<c:if test="${empty boardList}">
                                                <li class="pl20 dashboard_item">
													등록된 글이 없습니다.
												</li>												
											</c:if>
										</ul>
									</div>
								</div>
								<!-- 공지사항 -->	
								
								<!-- 결재 조회 -->	
                                <div class="bottom_area dashboard_card dashboard_secondary">
						    		<div class="area_title">
                                        <h3 class="dashboard_heading">
							    			<img src='resources/images/icon/icon_auth.png' width="20" height="20"/>
							    			결재 조회
                                        </h3><a href="intrAprvInqy2010.do?pageUrl=Aprv" class="dashboard_heading_action">전체보기</a>
									</div>

									<div class="area_content">
                                        <ul class="dashboard_feed">
											<c:forEach var="list" items="${aprvList}" begin="0" end="2">
                                                <li class="pl20 dashboard_item">
                                                    <a class="dashboard_link" href="intrAprvInqy2020.do?aprvId=${list.aprvId}&temptypeCd=${list.temptypeCd}&returnUrl=${list.returnUrl}&pageUrl=Aprv">
														<script>document.write(isNew('${list.regDt}'))</script>	
														${list.aprvTitle}
													</a>
													<span class="date dashboard_date">
														<fmt:parseDate value="${list.regDt}" var="parseDt" pattern="yyyyMMdd"/>
														<fmt:formatDate value="${parseDt}" var="formatDt" pattern="yyyy-MM-dd"/>
														${formatDt} 
													</span>
												</li>
											</c:forEach>
											
											<c:if test="${empty aprvList}">
                                                <li class="pl20 dashboard_item">
													등록된 결재가 없습니다.
												</li>												
											</c:if>
										</ul>
									</div>
								</div>
								<!-- 결재 조회 -->
								
								<!-- 업무 현황 -->
								<div class="bottom_area dashboard_card dashboard_secondary">
									<div class="area_title">
										<h3 class="dashboard_heading">
											<img src="resources/images/icon/icon_note.png" width="25" height="25"/>
											업무 현황
										</h3>
										<a href="#" class="dashboard_heading_action">전체보기</a>
									</div>
								</div>
								<!-- 업무 현황 -->
							</div>
						</div>
					</div>
				</div><!-- End content -->
			</article>
		</div>
	</div>
	
	<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>
</form>	
</body>
</html>
    
