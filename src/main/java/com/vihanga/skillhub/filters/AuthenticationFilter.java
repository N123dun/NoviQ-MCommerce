package com.vihanga.skillhub.filters;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Authentication Filter
 * Intercepts all requests and checks authentication status
 */
public class AuthenticationFilter implements Filter {

    @Override
    public void init(FilterConfig config) throws ServletException {
        System.out.println("AuthenticationFilter initialized");
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        String requestURI = httpRequest.getRequestURI();

        // Public URLs that don't require authentication
        if (isPublicURL(requestURI)) {
            chain.doFilter(request, response);
            return;
        }

        // Check session and authentication
        HttpSession session = httpRequest.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            // User not authenticated
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
            return;
        }

        // User is authenticated, continue with request
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        System.out.println("AuthenticationFilter destroyed");
    }

    /**
     * Determine if URL is public and doesn't require authentication
     */
    private boolean isPublicURL(String requestURI) {
        return requestURI.endsWith("/") ||
                requestURI.contains("/login") ||
                requestURI.contains("/register-student") ||
                requestURI.contains("/index.jsp") ||
                requestURI.contains(".css") ||
                requestURI.contains(".js") ||
                requestURI.contains(".png") ||
                requestURI.contains(".jpg") ||
                requestURI.contains(".jpeg") ||
                requestURI.contains(".gif");
    }
}
