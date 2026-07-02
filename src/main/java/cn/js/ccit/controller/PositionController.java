package cn.js.ccit.controller;

import cn.js.ccit.entity.Dept;
import cn.js.ccit.entity.Position;
import cn.js.ccit.service.DeptService;
import cn.js.ccit.service.PositionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/position")
public class PositionController {

    @Autowired
    private PositionService positionService;

    @Autowired
    private DeptService deptService;

    @GetMapping("/list")
    public String list(Model model) {
        List<Position> list = positionService.findAll();
        model.addAttribute("list", list);
        return "position-list";
    }

    @GetMapping("/add")
    public String add(Model model) {
        List<Dept> deptList = deptService.findAll();
        model.addAttribute("deptList", deptList);
        return "position-add";
    }

    @PostMapping("/add")
    public String add(Position position) {
        positionService.add(position);
        return "redirect:/position/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Integer id, Model model) {
        Position position = positionService.findById(id);
        List<Dept> deptList = deptService.findAll();
        model.addAttribute("position", position);
        model.addAttribute("deptList", deptList);
        return "position-edit";
    }

    @PostMapping("/edit")
    public String edit(Position position) {
        positionService.update(position);
        return "redirect:/position/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        positionService.delete(id);
        return "redirect:/position/list";
    }
}
