package org.zhiger.hw50.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.zhiger.hw50.model.Manufacturer;
import org.zhiger.hw50.service.ManufacturerService;

@Controller
public class ManufacturerController {
    private ManufacturerService manufacturerService;

    public ManufacturerController(ManufacturerService manufacturerService) {
        this.manufacturerService = manufacturerService;
    }

    @GetMapping("/manufacturers")
    public String getManufacturers(Model model) {
        model.addAttribute("manufacturers", manufacturerService.getAll());
        return "manufacturers";
    }

    @GetMapping("/manufacturers/create")
    public String showCreateForm() {
        return "manufacturer-create";
    }

    @GetMapping("/manufacturers/delete")
    public String showDeleteForm(Model model, @RequestParam String id) {
        model.addAttribute("manufacturer", manufacturerService.findById(id));
        return "manufacturer-delete";
    }

    @PostMapping("/manufacturers/create")
    public String createManufacturer(@RequestParam String name, @RequestParam String description) {
        manufacturerService.save(new Manufacturer(name, description));
        return "redirect:/manufacturers";
    }

    @PostMapping("/manufacturers/delete")
    public String deleteManufacturer(@RequestParam String id) {
        manufacturerService.deleteById(id);
        return "redirect:/manufacturers";

    }

    @GetMapping("/manufacturers/edit")
    public String showEditManufacturer(Model model, @RequestParam String id) {
        model.addAttribute("manufacturer", manufacturerService.findById(id));
        return "manufacturer-edit";
    }

    @PostMapping("/manufacturers/edit")
    public String editManufacturer(
            @RequestParam String id,
            @RequestParam String name,
            @RequestParam String description
    ) {
        Manufacturer manufacturer = manufacturerService.findById(id);
        manufacturer.setName(name);
        manufacturer.setDescription(description);
        manufacturerService.save(manufacturer);

        return "redirect:/manufacturers";

    }

    @GetMapping("manufacturers/view")
    public String viewManufacturer(Model model, @RequestParam String id) {
        model.addAttribute("manufacturer", manufacturerService.findById(id));
        return "manufacturers-view";
    }
}
