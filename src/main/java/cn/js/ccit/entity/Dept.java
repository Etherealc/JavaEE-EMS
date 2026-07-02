package cn.js.ccit.entity;

import lombok.Data;

import java.util.Date;

@Data
public class Dept {
    private Integer id;
    private String deptName;
    private String manager;
    private Date createTime;
    private Date updateTime;

    public Dept() {}

}
