package com.intr.security;

import java.io.IOException;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.support.MessageSourceAccessor;
import org.springframework.http.HttpMethod;
import org.springframework.security.authentication.AuthenticationServiceException;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.core.session.SessionRegistry;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.access.AccessDeniedHandlerImpl;
import org.springframework.security.web.csrf.CsrfException;
import org.springframework.security.web.servlet.util.matcher.PathPatternRequestMatcher;

@Configuration
@EnableWebSecurity
public class SecurityConfig {
	private static final String LOGIN_PAGE = "/intrMainInqy1010.do";
	private static final String LOGIN_URL = "/intrMainProc1010.do";
	private static final String LOGOUT_URL = "/intrMainProc1020.do";

	@Bean
	public SecurityFilterChain securityFilterChain(HttpSecurity http, SessionRegistry sessionRegistry, MessageSourceAccessor messageSourceAccessor) throws Exception {
		// 로그아웃 POST 요청
		var paths = PathPatternRequestMatcher.withDefaults();
		var logout = paths.matcher(HttpMethod.POST, LOGOUT_URL);

		//--------------------------------------------------------------------------------------------
		// 접근 권한
		//--------------------------------------------------------------------------------------------
		http.authorizeHttpRequests(auth -> {
			// 로그인 및 공통 리소스
			auth.requestMatchers("/", LOGIN_PAGE, "/resources/**").permitAll();

			// 아이디 및 비밀번호 찾기
			auth.requestMatchers("/intrPopupInqy1021.do", "/intrPopupInqy1022.do", "/intrPopupInqy1023.do").permitAll();

			// 인증 메일 발송 및 비밀번호 재설정
			auth.requestMatchers("/intrMailProc1010.do", "/intrEmpProc1050.do").permitAll();

			// 그 외 요청은 로그인 사용자만 허용
			auth.anyRequest().authenticated();
		});

		//--------------------------------------------------------------------------------------------
		// 로그인
		//--------------------------------------------------------------------------------------------
		// 로그인 전 요청을 저장하지 않고 메인 화면으로 이동
		http.requestCache(cache -> {
			cache.disable();
		});

		http.formLogin(form -> {
			form.loginPage(LOGIN_PAGE);
			form.loginProcessingUrl(LOGIN_URL);
			form.defaultSuccessUrl("/intrMainInqy1020.do", true);
			form.failureHandler((request, response, exception) -> {
				String messageCode = exception instanceof AuthenticationServiceException ? "PROC.ERROR" : "LOGIN.FAIL";
				request.getSession().setAttribute("alertMsg", messageSourceAccessor.getMessage(messageCode));
				response.sendRedirect(request.getContextPath() + LOGIN_PAGE);
			});
		});

		//--------------------------------------------------------------------------------------------
		// 로그아웃
		//--------------------------------------------------------------------------------------------
		http.logout(config -> {
			config.logoutRequestMatcher(logout);
			config.logoutSuccessUrl("/");
		});

		//--------------------------------------------------------------------------------------------
		// 중복 로그인 시 기존 세션 만료
		//--------------------------------------------------------------------------------------------
		http.sessionManagement(session -> {
			var concurrency = session.maximumSessions(1);
			concurrency.sessionRegistry(sessionRegistry);
			concurrency.expiredSessionStrategy(event -> {
				handleUnauthenticated(event.getRequest(), event.getResponse());
			});
		});

		//--------------------------------------------------------------------------------------------
		// 미인증 접근 및 세션 만료
		//--------------------------------------------------------------------------------------------
		http.exceptionHandling(config -> {
			config.authenticationEntryPoint((request, response, exception) -> {
				handleUnauthenticated(request, response);
			});

			// 이전 세션이 만료된 경우에만 로그인 화면으로 이동
			AccessDeniedHandlerImpl deniedHandler = new AccessDeniedHandlerImpl();
			config.accessDeniedHandler((request, response, exception) -> {
				if (exception instanceof CsrfException && request.getRequestedSessionId() != null && !request.isRequestedSessionIdValid()) {
					handleUnauthenticated(request, response);
				} else {
					deniedHandler.handle(request, response, exception);
				}
			});
		});

		return http.build();
	}

	// AJAX 요청은 401 응답, 일반 요청은 로그인 화면 이동
	private void handleUnauthenticated(HttpServletRequest request, HttpServletResponse response) throws IOException {
		if ("XMLHttpRequest".equals(request.getHeader("X-Requested-With"))) {
			response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
		} else {
			response.sendRedirect(request.getContextPath() + LOGIN_PAGE);
		}
	}
}
