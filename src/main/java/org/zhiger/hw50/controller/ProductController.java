package org.zhiger.hw50.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.zhiger.hw50.model.Manufacturer;
import org.zhiger.hw50.model.Product;
import org.zhiger.hw50.service.ClientService;
import org.zhiger.hw50.service.ManufacturerService;
import org.zhiger.hw50.service.ProductService;

@Controller
public class ProductController {
    private ProductService productService;
    private ManufacturerService manufacturerService;
    private ClientService clientService;


    public ProductController(
            ProductService productService,
            ManufacturerService manufacturerService,
            ClientService clientService
    ) {
        this.productService = productService;
        this.manufacturerService = manufacturerService;
    }

    @GetMapping("/products")
    public String getProducts(Model model) {
        model.addAttribute("products", productService.getAll());
        return "products";
    }

    @GetMapping("/products/create")
    public String showProducts(Model model) {
        model.addAttribute("manufacturers", manufacturerService.getAll());
        return "products-create";
    }

    @GetMapping("/products/delete")
    public String showDeleteProducts(Model model, @RequestParam String id) {
        model.addAttribute("product", productService.findById(id));
        return "products-delete";
    }

    @PostMapping("/products/create")
    public String createProduct(
            @RequestParam String name,
            @RequestParam String description,
            @RequestParam double price,
            @RequestParam String manufacturerId
    ) {
        productService.save(new Product(name, price, description, manufacturerService.findById(manufacturerId)));
        return "redirect:/products";
    }

    @PostMapping("/products/delete")
    public String deleteProduct(@RequestParam String id) {
        productService.deleteById(id);

        return "redirect:/products";
    }

    @GetMapping("products/edit")
    public String showEditProduct(@RequestParam String id, Model model) {
        model.addAttribute("product", productService.findById(id));
        model.addAttribute("manufacturers", manufacturerService.getAll());
        return "products-edit";
    }

    @PostMapping("products/edit")
    public String editProduct(
            @RequestParam String id,
            @RequestParam String name,
            @RequestParam String description,
            @RequestParam double price
    ) {
        Product product = productService.findById(id);
        product.setName(name);
        product.setDescription(description);
        product.setPrice(price);

        productService.save(product);

        return "redirect:/products";
    }

    @GetMapping("/products/view")
    public String viewProduct(Model model, @RequestParam String id) {
        Product product = productService.findById(id);
        Manufacturer manufacturer = manufacturerService.findById(product.getManufacturer().getId());
        model.addAttribute("product", product);
        model.addAttribute("manufacturer", manufacturer);

        return "products-view";
    }

    @GetMapping("/products/add")
    public String showAddProduct(Model model, @RequestParam String id){
        model.addAttribute("product",productService.findById(id));

        return "products-add";

    }
}
