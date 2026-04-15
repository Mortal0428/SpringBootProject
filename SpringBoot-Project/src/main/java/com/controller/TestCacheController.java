package com.controller;

import com.annotation.IgnoreAuth;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.concurrent.TimeUnit;

@RestController
@RequestMapping("/test")   // 访问前缀，可根据需要调整
public class TestCacheController {

    // 不带缓存：每次请求都会执行方法体，休眠2秒模拟耗时操作
    @GetMapping("/no-cache")
    @IgnoreAuth
    public String testNoCache() throws InterruptedException {
        // 模拟耗时操作（如复杂计算、数据库查询）
        TimeUnit.SECONDS.sleep(2);
        return "No Cache, time: " + System.currentTimeMillis();
    }

    // 带缓存：第一次执行后会缓存结果，后续请求直接返回缓存值
    @GetMapping("/with-cache")
    @IgnoreAuth
    @Cacheable(value = "testCache", key = "'demo'")   // 缓存名 testCache，key 固定为 demo
    public String testWithCache() throws InterruptedException {
        // 同样模拟耗时操作
        TimeUnit.SECONDS.sleep(2);
        return "With Cache, time: " + System.currentTimeMillis();
    }
}