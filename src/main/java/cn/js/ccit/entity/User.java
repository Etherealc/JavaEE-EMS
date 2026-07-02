package cn.js.ccit.entity;

import lombok.Data;

@Data
public class User {
    private Integer id;
    private String username;
    private String password;
    private String realName;
    private String avatar;
    private String role;
    private String createTime;
    private String updateTime;
}
