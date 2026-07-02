package cn.js.ccit.controller;

import cn.js.ccit.entity.Dept;
import cn.js.ccit.entity.Employee;
import cn.js.ccit.entity.Position;
import cn.js.ccit.entity.dto.PageResult;
import cn.js.ccit.service.DeptService;
import cn.js.ccit.service.EmployeeService;
import cn.js.ccit.service.PositionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/employee")
public class EmployeeController {

    @Autowired
    private EmployeeService employeeService;
    @Autowired
    private DeptService deptService;
    @Autowired
    private PositionService positionService;

    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1") Integer page,
                       @RequestParam(defaultValue = "10") Integer pageSize,
                       String empName, Integer deptId, Integer positionId,
                       Model model) {
        PageResult<Employee> pageResult = employeeService.findPage(empName, deptId, positionId, page, pageSize);
        model.addAttribute("pageResult", pageResult);

        List<Dept> deptList = deptService.findAll();
        List<Position> positionList = positionService.findAll();
        model.addAttribute("deptList", deptList);
        model.addAttribute("positionList", positionList);

        // 回显搜索条件
        model.addAttribute("empName", empName);
        model.addAttribute("deptId", deptId);
        model.addAttribute("positionId", positionId);
        return "employee-list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        model.addAttribute("deptList", deptService.findAll());
        model.addAttribute("positionList", positionService.findAll());
        return "employee-add";
    }

    @PostMapping("/add")
    public String add(Employee employee) {
        employeeService.add(employee);
        return "redirect:/employee/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, Model model) {
        Employee employee = employeeService.findById(id);
        model.addAttribute("employee", employee);
        model.addAttribute("deptList", deptService.findAll());
        model.addAttribute("positionList", positionService.findAll());
        return "employee-edit";
    }

    @PostMapping("/edit")
    public String edit(Employee employee) {
        employeeService.update(employee);
        return "redirect:/employee/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        employeeService.delete(id);
        return "redirect:/employee/list";
    }

    @PostMapping("/batchDelete")
    public String batchDelete(@RequestParam("ids") List<Integer> ids) {
        if (ids != null && !ids.isEmpty()) {
            employeeService.batchDelete(ids);
        }
        return "redirect:/employee/list";
    }
}
