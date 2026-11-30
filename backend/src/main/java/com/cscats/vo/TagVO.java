package com.cscats.vo;

import lombok.Data;

/**
 * 标签展示对象
 */
@Data
public class TagVO {

    private Long id;

    private String type;

    private String name;

    private Integer sort;
}
