package org.zhiger.hw50.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.zhiger.hw50.model.Category;
import org.zhiger.hw50.service.CategoryService;

@Controller
public class CategoryController {

    private final CategoryService categoryService;

    public CategoryController(CategoryService categoryService) {
        this.categoryService = categoryService;
    }

    @GetMapping("/categories")
    public String getCategories(Model model) {
        model.addAttribute("categories", categoryService.getAll());
        return "categories";
    }

    @GetMapping("/categories/create")
    public String showCreateForm() {
        return "category-create";
    }

    @PostMapping("/categories/create")
    public String createCategory(
            @RequestParam String name,
            @RequestParam String description
    ) {
        categoryService.save(new Category(name, description));
        return "redirect:/categories";
    }

    @GetMapping("/categories/edit")
    public String showEditForm(
            @RequestParam String id,
            Model model
    ) {
        model.addAttribute("category", categoryService.findById(id));
        return "category-edit";
    }

    @PostMapping("/categories/edit")
    public String editCategory(
            @RequestParam String id,
            @RequestParam String name,
            @RequestParam String description
    ) {
        Category category = categoryService.findById(id);
        category.setName(name);
        category.setDescription(description);
        categoryService.save(category);

        return "redirect:/categories";
    }

    @PostMapping("/categories/delete")
    public String deleteCategory(@RequestParam String id) {
        categoryService.deleteById(id);
        return "redirect:/categories";
    }

    @GetMapping("/categories/view")
    public String viewCategory(Model model, @RequestParam String id){
        model.addAttribute("category",categoryService.findById(id));
        return "category-view";
    }
    @GetMapping("/categories/delete")
    public String showDeleteCategory(Model model, @RequestParam String id){
        model.addAttribute("category",categoryService.findById(id));
        return "category-delete";
    }
}
