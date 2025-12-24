package org.zhiger.hw50.service;

import org.zhiger.hw50.model.Client;

import java.util.List;

public interface ClientService {
    List<Client> getAll();
    Client findByEmail(String email);
    Client findById(String id);
}
