package cn.js.ccit.controller;

import cn.js.ccit.entity.Dept;
import cn.js.ccit.service.DeptService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/dept")
public class DeptController {

    @Autowired
    private DeptService deptService;

    @GetMapping("/list")
    public String list(Model model) {
        List<Dept> list = deptService.findAll();
        model.addAttribute("list", list);
        return "dept-list";
    }

    @GetMapping("/add")
    public String add() {
        return "dept-add";
    }

    @PostMapping("/add")
    public String add(Dept dept) {
        deptService.add(dept);
        return "redirect:/dept/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, Model model) {
        Dept dept = deptService.findById(id);
        model.addAttribute("dept", dept);
        return "dept-edit";
    }

    @PostMapping("/edit")
    public String edit(Dept dept) {
        deptService.update(dept);
        return "redirect:/dept/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        deptService.delete(id);
        return "redirect:/dept/list";
    }
}
