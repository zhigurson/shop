package org.zhiger.hw50.util;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.zhiger.hw50.model.Manufacturer;
import org.zhiger.hw50.model.Product;
import org.zhiger.hw50.repository.ManufacturerRepository;
import org.zhiger.hw50.repository.ProductRepository;


@Configuration
public class PreloadDatabaseWithData {
    @Bean
    CommandLineRunner initDatabase(
            ManufacturerRepository manufacturerRepository,
            ProductRepository productRepository
    ){
        manufacturerRepository.deleteAll();
        productRepository.deleteAll();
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
                    manufacturerRepository.find
            );
            productRepository.save(iphone17);
        };
    }

}
