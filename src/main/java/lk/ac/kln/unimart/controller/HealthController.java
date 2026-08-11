package lk.ac.kln.unimart.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api/v1")
public class HealthController {

    @GetMapping({"/ping", "/health"})
    public ResponseEntity<Map<String, String>> checkHealth() {
        Map<String, String> response = Map.of(
            "status", "UP",
            "message", "UniMart Backend is running smoothly!"
        );
        return ResponseEntity.ok(response);
    }
}
