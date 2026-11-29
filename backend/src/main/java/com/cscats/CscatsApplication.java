package com.cscats;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

/**
 * 项目启动类
 */
@EnableScheduling
@MapperScan("com.cscats.mapper")
@SpringBootApplication
public class CscatsApplication {

    public static void main(String[] args) {
        SpringApplication.run(CscatsApplication.class, args);
    }
}
