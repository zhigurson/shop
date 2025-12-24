package org.zhiger.hw50.util;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.zhiger.hw50.model.Client;
import org.zhiger.hw50.model.Manufacturer;
import org.zhiger.hw50.model.Product;
import org.zhiger.hw50.repository.ClientRepository;
import org.zhiger.hw50.repository.ManufacturerRepository;
import org.zhiger.hw50.repository.ProductRepository;

import java.util.stream.Stream;


@Configuration
public class PreloadDatabaseWithData {
    @Bean
    CommandLineRunner initDatabase(
            ManufacturerRepository manufacturerRepository,
            ProductRepository productRepository,
            ClientRepository clientRepository
    ) {
        manufacturerRepository.deleteAll();
        productRepository.deleteAll();
        clientRepository.deleteAll();
        return args -> {
            Manufacturer apple = new Manufacturer(
                    "Apple",
                    "Manufaturer of iPad, iPhone, MacBook, AirPods and so on"
            );
            manufacturerRepository.save(apple);

            Product iphone17 = new Product(
                    "iphone 17",
                    1800,
                    "iphone",
                    apple);
            productRepository.save(iphone17);

            Stream.of(clients()).forEach(clientRepository::save);
        };

    }

    private Client[] clients() {
        return new Client[]{
                new Client("Markus Sillman", "client1@gmail.com"),
                new Client("Nikita Culler", "client2@gmail.com"),
                new Client("Tawanna Melanson", "client3@gmail.com"),
                new Client("Brunilda Mikels", "client4@gmail.com"),
                new Client("Hubert Takahashi", "client5@gmail.com"),
                new Client("Hershel Caffrey", "client6@gmail.com"),
                new Client("Hershel выв", "client7@gmail.com")};
    }

}
