package com.shringar.filter;

import java.io.IOException;

import com.shringar.utils.AuthUtil;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebFilter(urlPatterns = { "/admin/*" })
public class AdminFilter implements Filter {

    @Override
    public void doFilter(jakarta.servlet.ServletRequest request, jakarta.servlet.ServletResponse response,
            FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        if (!AuthUtil.isAdmin(httpRequest)) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/user/dashboard?message=Admin+access+only");
            return;
        }

        chain.doFilter(request, response);
    }
}
