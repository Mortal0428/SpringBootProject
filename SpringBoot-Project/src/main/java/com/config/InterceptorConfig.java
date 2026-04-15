package com.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurationSupport;

import com.interceptor.AuthorizationInterceptor;

@Configuration
public class InterceptorConfig extends WebMvcConfigurationSupport{
	
	@Bean
    public AuthorizationInterceptor getAuthorizationInterceptor() {
        return new AuthorizationInterceptor();
    }
	
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(getAuthorizationInterceptor()).addPathPatterns("/**")
        	.excludePathPatterns("/static/**")
        	.excludePathPatterns("/upload/**")
        	.excludePathPatterns("/admin/**")
        	.excludePathPatterns("/front/**")
        	// 前台公开接口直接放行，避免商品详情等页面被误拦截
        	.excludePathPatterns("/shangpinxinxi/detail/**")
        	.excludePathPatterns("/shangpinxinxi/list")
        	.excludePathPatterns("/news/detail/**")
        	.excludePathPatterns("/news/list")
        	.excludePathPatterns("/config/detail/**")
        	.excludePathPatterns("/config/list")
        	.excludePathPatterns("/discussshangpinxinxi/list");
        super.addInterceptors(registry);
	}
	
	/**
	 * springboot 2.0配置WebMvcConfigurationSupport之后，会导致默认配置被覆盖，要访问静态资源需要重写addResourceHandlers方法
	 */
	@Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
		// 配置上传文件的访问路径（映射到项目根目录的 upload 文件夹）
		String rootPath = System.getProperty("user.dir");
		registry.addResourceHandler("/upload/**")
        .addResourceLocations("file:" + rootPath + "/upload/")
        .addResourceLocations("classpath:/static/upload/");

		// 配置管理后台静态资源
		registry.addResourceHandler("/admin/**")
        .addResourceLocations("classpath:/admin/");

		// 配置前台静态资源
		registry.addResourceHandler("/front/**")
        .addResourceLocations("classpath:/front/");

		// 配置其他静态资源
		registry.addResourceHandler("/**")
        .addResourceLocations("classpath:/resources/")
        .addResourceLocations("classpath:/static/")
        .addResourceLocations("classpath:/public/");
		super.addResourceHandlers(registry);
    }
}
