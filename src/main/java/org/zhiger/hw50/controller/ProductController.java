package org.zhiger.hw50.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.zhiger.hw50.service.ManufacturerService;
import org.zhiger.hw50.service.ProductService;

@Controller
public class ProductController {
    private ProductService productService;
    private ManufacturerService manufacturerService;


    public ProductController(
            ProductService productService,
            ManufacturerService manufacturerService
    ) {
        this.productService = productService;
        this.manufacturerService = manufacturerService;
    }

    @GetMapping("/products")
    public String getProducts(Model model){
        model.addAttribute("products", productService.getAll());
        return "products";
    }

    @GetMapping("/products/create")
    public String showProducts(Model model){
        model.addAttribute("manufaturers", manufacturerService.getAll());
        return "products-create";
    }
}
