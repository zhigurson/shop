package org.zhiger.hw50.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.zhiger.hw50.service.ClientService;

@Controller
public class ClientController{
    private final ClientService clientService;

    public ClientController(ClientService clientService) {
        this.clientService = clientService;
    }

    @GetMapping("/clients")
    public String getClients(Model model){
        model.addAttribute("clients",clientService.getAll());
        return "clients";

    }

}
