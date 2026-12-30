package com.intr.security;

import java.io.IOException;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.support.MessageSourceAccessor;
import org.springframework.http.HttpMethod;
import org.springframework.security.authentication.AuthenticationDetailsSource;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.AuthenticationServiceException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.config.ObjectPostProcessor;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.core.session.SessionRegistry;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.crypto.argon2.Argon2PasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.access.AccessDeniedHandlerImpl;
import org.springframework.security.web.authentication.AuthenticationFailureHandler;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.security.web.authentication.WebAuthenticationDetails;
import org.springframework.security.web.csrf.CsrfException;
import org.springframework.security.web.servlet.util.matcher.PathPatternRequestMatcher;

@Configuration
@EnableWebSecurity
public class SecurityConfig {
	private static final String LOGIN_PAGE = "/intrMainInqy1010.do";
	private static final String LOGIN_URL = "/intrMainProc1010.do";
	private static final String MAIN_URL = "/intrMainInqy1020.do";
	private static final String LOGOUT_URL = "/intrMainProc1020.do";

	// 비밀번호 해시 처리
	@Bean
	public PasswordEncoder passwordEncoder() {
		return new Argon2PasswordEncoder(
			16,						// Salt 길이 (Byte)
			32,						// Hash 길이 (Byte)
			1,							// 병렬 처리 수
			19 * 1024,			// 메모리 19MiB
			2							// 반복 횟수
		);
	}

	@Bean
	public SecurityFilterChain securityFilterChain(HttpSecurity http, SessionRegistry sessionRegistry,
			MessageSourceAccessor messageSourceAccessor, CustomUserDetailsService userDetailsService) throws Exception {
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
			// 로그인 화면 및 요청 URL
			form.loginPage(LOGIN_PAGE);
			form.loginProcessingUrl(LOGIN_URL);

			// 로그인 유형 구분 및 인증 처리
			form.authenticationDetailsSource(loginDetailsSource());
			form.withObjectPostProcessor(loginFilterProcessor(http, userDetailsService));

			// 로그인 성공 시 메인 화면 이동
			form.defaultSuccessUrl(MAIN_URL, true);

			// 로그인 실패 시 안내 메시지 처리
			form.failureHandler(loginFailureHandler(messageSourceAccessor));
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
				handleUnauthenticated(event.getRequest(), event.getResponse(), messageSourceAccessor);
			});
		});

		//--------------------------------------------------------------------------------------------
		// 미인증 접근 및 세션 만료
		//--------------------------------------------------------------------------------------------
		http.exceptionHandling(config -> {
			config.authenticationEntryPoint((request, response, exception) -> {
				handleUnauthenticated(request, response, messageSourceAccessor);
			});

			// 이전 세션이 만료된 경우에만 로그인 화면으로 이동
			AccessDeniedHandlerImpl deniedHandler = new AccessDeniedHandlerImpl();
			config.accessDeniedHandler((request, response, exception) -> {
				if (exception instanceof CsrfException && request.getRequestedSessionId() != null && !request.isRequestedSessionIdValid()) {
					handleUnauthenticated(request, response, messageSourceAccessor);
				} else {
					deniedHandler.handle(request, response, exception);
				}
			});
		});
		//
		return http.build();
	}

	//--------------------------------------------------------------------------------------------
	// 로그인 유형 구분
	//--------------------------------------------------------------------------------------------
	private AuthenticationDetailsSource<HttpServletRequest, Object> loginDetailsSource() {
		return request -> {
			String empId = request.getParameter("selectedEmpId");
			String username = request.getParameter("username");
			String password = request.getParameter("password");

			// 아이디와 비밀번호 입력 항목이 모두 생략된 경우에만 직원 선택으로 처리
			boolean employeeSelected = empId != null && username == null && password == null;
			if (employeeSelected) {
				return empId;
			}

			// 직접 입력한 경우 기본 요청 정보 전달
			return new WebAuthenticationDetails(request);
		};
	}

	//--------------------------------------------------------------------------------------------
	// 로그인 필터 설정
	//--------------------------------------------------------------------------------------------
	private ObjectPostProcessor<UsernamePasswordAuthenticationFilter> loginFilterProcessor(
			HttpSecurity http, CustomUserDetailsService userDetailsService) {
		return new ObjectPostProcessor<UsernamePasswordAuthenticationFilter>() {
			@Override
			public <T extends UsernamePasswordAuthenticationFilter> T postProcess(T filter) {
				// 필터 생성 시점에 기본 인증 관리자를 가져와 직접 입력 로그인에 사용
				AuthenticationManager manager = http.getSharedObject(AuthenticationManager.class);
				filter.setAuthenticationManager(loginAuthenticationManager(manager, userDetailsService));
				return filter;
			}
		};
	}

	//--------------------------------------------------------------------------------------------
	// 로그인 인증 처리
	//--------------------------------------------------------------------------------------------
	private AuthenticationManager loginAuthenticationManager(AuthenticationManager manager, CustomUserDetailsService userDetailsService) {
		return authentication -> {
			// 직원 선택 시 전달받은 직원 아이디로 조회하여 비밀번호 검증 없이 로그인
			if (authentication.getDetails() instanceof String empId) {
				UserDetails user = userDetailsService.loadUserByUsername(empId);
				UsernamePasswordAuthenticationToken result =
						UsernamePasswordAuthenticationToken.authenticated(user, null, user.getAuthorities());

				// 세션에 저장하기 전에 사용자 정보에서 비밀번호 제거
				result.eraseCredentials();
				return result;
			}

			// 직접 입력 시 기본 인증 관리자가 아이디와 비밀번호 검증
			return manager.authenticate(authentication);
		};
	}

	//--------------------------------------------------------------------------------------------
	// 로그인 실패 처리
	//--------------------------------------------------------------------------------------------
	private AuthenticationFailureHandler loginFailureHandler(MessageSourceAccessor messageSourceAccessor) {
		return (request, response, exception) -> {
			// 시스템 오류와 로그인 실패 메시지 구분
			String messageCode = "LOGIN.FAIL";
			if (exception instanceof AuthenticationServiceException) {
				messageCode = "PROC.ERROR";
			}

			// 공통 안내 메시지 저장 후 로그인 화면 이동
			request.getSession().setAttribute("alertMsg", messageSourceAccessor.getMessage(messageCode));
			response.sendRedirect(request.getContextPath() + LOGIN_PAGE);
		};
	}

	// AJAX 요청은 401 응답, 일반 요청은 로그인 화면 이동
	private void handleUnauthenticated(HttpServletRequest request, HttpServletResponse response, MessageSourceAccessor messageSourceAccessor) throws IOException {
		request.getSession().setAttribute("alertMsg", messageSourceAccessor.getMessage("SESSION.EXPIRED"));
		//
		if ("XMLHttpRequest".equals(request.getHeader("X-Requested-With"))) {
			response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
		} else {
			response.sendRedirect(request.getContextPath() + LOGIN_PAGE);
		}
	}
}
