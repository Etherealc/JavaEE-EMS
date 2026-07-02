package cn.js.ccit.entity;

import lombok.Data;

import java.util.Date;
@Data
public class Position {
    private Integer id;
    private String positionName;
    private Integer deptId;
    private Dept dept;
    private Date createTime;
    private Date updateTime;

    public Position() {}

}
