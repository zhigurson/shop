package org.zhiger.hw50.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.zhiger.hw50.model.Cart;
import org.zhiger.hw50.model.CartItem;
import org.zhiger.hw50.model.Client;
import org.zhiger.hw50.model.Product;
import org.zhiger.hw50.service.CartService;
import org.zhiger.hw50.service.ClientService;
import org.zhiger.hw50.service.ProductService;

import java.util.ArrayList;

@Controller
public class CartController {
    private final CartService cartService;
    private final ProductService productService;
    private final ClientService clientService;


    public CartController(CartService cartService, ProductService productService, ClientService clientService) {
        this.cartService = cartService;
        this.productService = productService;
        this.clientService = clientService;
    }

    @PostMapping("/products/add")
    public String addProduct(Model model,@RequestParam String id, @RequestParam String email,@RequestParam int quantity){
        Product product = productService.findById(id);
        model.addAttribute("product",product);
        CartItem item = new CartItem(product,quantity);
        Client client = clientService.findByEmail(email);
        if (client==null){
            model.addAttribute("error",
                    "Клиент с таким email не найден. Пожалуйста, введите корректный email.");
            return "products-add";

        }
        Cart cart = cartService.findByEmail(email);
        if(cart==null){
            cart = new Cart();
            cart.setClient(client);
            cart.setItems(new ArrayList<>());
        }
        cart.getItems().add(new CartItem(product, quantity));
        cartService.save(cart);

        return "redirect:/products";

    }

    @GetMapping("/emailtocart")
    public String redirectToCart(){
        return "emailtocart";
    }
    @PostMapping("/cart")
    public String findUser(@RequestParam String email){
        Client client = clientService.findByEmail(email);

        return "redirect:/cart?id=" + client.getId();
    }

    @GetMapping("/cart")
    public String showCart(Model model,@RequestParam String id){
        Client client = clientService.findById(id);
        model.addAttribute("client", client);
        Cart cart = cartService.findByEmail(client.getEmail());

        if (cart==null){
            cart = new Cart(client,new ArrayList<>());
        }
        model.addAttribute("items", cart.getItems());
        model.addAttribute("cart",cart);
        return "cart";
    }
    @PostMapping("/cart/edit")
    public String editQuantity(@RequestParam int quantity,@RequestParam String id,@RequestParam String productId){
        Client client = clientService.findById(id);
        Cart cart = cartService.findByEmail(client.getEmail());
        cart.getItems().forEach(i->{
            if (i.getProduct().getId().equals(productId)){
                i.setQuantity(quantity);
            }
        });

        cartService.save(cart);
        return "redirect:/cart?id=" + id;


    }
    @PostMapping("/cart/delete")
    public String deleteProduct(@RequestParam String id,@RequestParam String productId){
        Client client = clientService.findById(id);
        Cart cart = cartService.findByEmail(client.getEmail());
        cart.getItems().removeIf(i-> i.getProduct().getId().equals(productId));

        cartService.save(cart);
        return "redirect:/cart?id=" + id;


    }

    @GetMapping("/cart/clean")
    public String showCleanCart(@RequestParam String id, Model model){
        model.addAttribute("cart",cartService.findById(id));
        return "cart-clean";
    }

    @PostMapping("/cart/clean")
    public String cleanCart(@RequestParam String id,Model model){
        Cart cart = cartService.findById(id);
        cart.getItems().clear();
        cartService.save(cart);
        Client client = cart.getClient();


        if (cart == null) {
            model.addAttribute("error", "Корзина с таким ID не найдена");
            return "cart-clean";
        }


        return "redirect:/";
    }
}
