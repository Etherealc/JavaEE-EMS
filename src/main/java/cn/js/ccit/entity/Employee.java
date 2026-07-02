package cn.js.ccit.entity;

import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@Data
public class Employee {
    private Integer id;
    private String empName;
    private String gender;
    private Date birthday;
    private String phone;
    private String email;
    private String address;
    private Integer deptId;
    private Integer positionId;
    private Date hireDate;
    private BigDecimal salary;
    private Integer status;
    private Date createTime;
    private Date updateTime;
    private Dept dept;
    private Position position;

    public Employee() {
    }

}
