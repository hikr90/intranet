<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.owasp.encoder.Encode" %>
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
		var bannerTrack = $("#userMainBanners .user_banner_track");
		var bannerCount = $("#userMainBanners .user_banner_count");

		// 배너 링크 설정
		$("#userMainBanners .user_banner_link").each(function(){
			try {
				var link = $(this).attr("url").trim();
				if (!link) return;
				if (/^www\./i.test(link)) link = "https://" + link;
				var url = new URL(link, window.location.href);
				if (url.protocol != "http:" && url.protocol != "https:") return;
				$(this).attr("href", url.href);
			} catch (error) {
				console.error("[Error] 배너 링크 : ", error.message);
			}
		});
		//
		if (banners.length < 2) return;

		// 배너 이동
		function moveBanner(step){
			bannerIndex = (bannerIndex + step + banners.length) % banners.length;
			//
			bannerTrack.css("transform", "translateX(" + (-bannerIndex * 100) + "%)");
			bannerCount.text((bannerIndex + 1) + " / " + banners.length);
		}

		// 10초마다 다음 배너 표시
		function nextBanner(){
			moveBanner(1);
		}

		// 이전·다음 버튼
		var bannerTimer = setInterval(nextBanner, 10000);
		$("#userMainBanners .user_banner_nav button").on("click", function(){
			moveBanner(Number($(this).attr("step")));
			clearInterval(bannerTimer);
			bannerTimer = setInterval(nextBanner, 10000);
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
									<header class="area_title">
										<h3 class="dashboard_heading">
										<img src="resources/images/icon/icon_banr.png" width="20" height="20" alt="">배너 안내</h3>
									</header>
									<div class="user_banner_view">
										<div class="user_banner_track">
											<c:forEach var="list" items="${banrList}">
												<div class="user_banner_slide">
													<c:choose>
														<c:when test="${not empty list.banrUrl}">
															<a class="user_banner_link" url="${Encode.forHtmlAttribute(list.banrUrl)}" target="_blank" rel="noopener">
																<img src="intrBanrInqy1099.do?fileId=${Encode.forHtmlAttribute(Encode.forUriComponent(list.fileId))}" alt="${Encode.forHtmlAttribute(list.banrNm)}">
															</a>
														</c:when>
														<c:otherwise>
															<img src="intrBanrInqy1099.do?fileId=${Encode.forHtmlAttribute(Encode.forUriComponent(list.fileId))}" alt="${Encode.forHtmlAttribute(list.banrNm)}">
														</c:otherwise>
													</c:choose>
												</div>
											</c:forEach>
											<c:if test="${empty banrList}">
												<div class="user_banner_slide">
													<img src="resources/images/banner/default_banner.jpg" alt="현재 게시 중인 배너가 없습니다.">
												</div>
											</c:if>
										</div>
									</div>
									<c:if test="${empty banrList or banrList.size() gt 1}">
										<div class="user_banner_nav">
											<button type="button" step="-1" <c:if test="${empty banrList}">disabled</c:if>>이전</button>
											<span class="user_banner_count" aria-live="polite">1 / ${Encode.forHtml(empty banrList ? 1 : banrList.size())}</span>
											<button type="button" step="1" <c:if test="${empty banrList}">disabled</c:if>>다음</button>
										</div>
									</c:if>
								</section>
								<section class="dashboard_card dashboard_primary user_profile">
									<header class="area_title">
									<h3 class="dashboard_heading">
										<img src="resources/images/icon/icon_user.png" width="20" height="20" alt="">사용자 정보</h3>
									</header>
									<div class="user_profile_identity">
										<c:choose>
											<c:when test="${empInfo.profileYn eq 'Y'}">
												<img class="user_profile_photo" src="intrEmpInqy1099.do?fileId=${Encode.forHtmlAttribute(Encode.forUriComponent(empInfo.fileId))}" alt="프로필 사진">
											</c:when>
											<c:otherwise>
												<img class="user_profile_photo" src="resources/images/icon/icon_profile.png" alt="기본 프로필 사진">
											</c:otherwise>
										</c:choose>
										<h2>
											${Encode.forHtml(loginInfo.empNm)}
										</h2>
									</div>
									<dl class="user_profile_info">
										<div><dt>부서</dt><dd>${Encode.forHtml(loginInfo.orgNm)}<c:if test="${not empty loginInfo.rankNm}"> · ${Encode.forHtml(loginInfo.rankNm)}</c:if></dd></div>
										<div><dt>담당업무</dt><dd>${Encode.forHtml(not empty empInfo.dutyTitle ? empInfo.dutyTitle : '등록된 담당업무가 없습니다.')}</dd></div>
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
                                        </h3><a href="intrBoardInqy2010.do?menuUrl=intrBoardInqy2010.do" class="dashboard_heading_action">전체보기</a>
									</div>
									
									<div class="area_content">
                                        <ul class="dashboard_feed">
											<c:forEach var="list" items="${boardList}" begin="0" end="2">
                                                <li class="pl20 dashboard_item">
                                                    <a class="dashboard_link" href="intrBoardInqy2020.do?brdId=${Encode.forHtmlAttribute(Encode.forUriComponent(list.brdId))}&menuUrl=intrBoardInqy2010.do">
														<c:if test="${list.isNew eq 'Y'}">
															<span class="new_badge">[신규]</span>
														</c:if>
														${Encode.forHtml(list.brdTitle)}
													</a>
													<span class="date dashboard_date">
														<fmt:parseDate value="${list.regDt}" var="parseDt" pattern="yyyyMMdd"/>
														<fmt:formatDate value="${parseDt}" var="formatDt" pattern="yyyy-MM-dd"/>
														${Encode.forHtml(formatDt)}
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
                                        </h3><a href="intrAprvInqy2010.do?menuUrl=intrAprvInqy2010.do" class="dashboard_heading_action">전체보기</a>
									</div>

									<div class="area_content">
                                        <ul class="dashboard_feed">
											<c:forEach var="list" items="${aprvList}" begin="0" end="2">
                                                <li class="pl20 dashboard_item">
                                                    <a class="dashboard_link" href="intrAprvInqy2020.do?aprvId=${Encode.forHtmlAttribute(Encode.forUriComponent(list.aprvId))}&menuUrl=intrAprvInqy2010.do">
														<c:if test="${list.isNew eq 'Y'}">
															<span class="new_badge">[신규]</span>
														</c:if>
														${Encode.forHtml(list.aprvTitle)}
													</a>
													<span class="date dashboard_date">
														<fmt:parseDate value="${list.regDt}" var="parseDt" pattern="yyyyMMdd"/>
														<fmt:formatDate value="${parseDt}" var="formatDt" pattern="yyyy-MM-dd"/>
														${Encode.forHtml(formatDt)}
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
</form>

<%@ include file="/WEB-INF/views/intr/comm/include/intr_include_1020.jsp" %>
</body>
</html>
    
