// Run: mvn spring-boot:run
// Packages and imports
package ie.tcd.scss.namelist.controller;
import ie.tcd.scss.namelist.dto.NameDto;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

//Indicates class is a Spring MVC controller with RESTful API capabilities
@RestController
public class NamelistController {

    private final List<String> names = new ArrayList<>();    // List will hold all names

    // This endpoint resets (clears) the list of names
    @GetMapping("/reset")
    public ResponseEntity<String> resetNames() {
        names.clear();      // Clear the list
        return ResponseEntity.ok("List has been reset.");
    }

    // This endpoint allows for adding a name to list of names
    // Sent as JSON in request body (e.g. {"name": "Robin"})
    @PostMapping("/names")
    public ResponseEntity<String> addName(@RequestBody NameDto nameDto) {
        String name = nameDto.getName();        // Get name from request body
        if (name == null || name.trim().isEmpty()) { // Check if the name is null or empty
            return ResponseEntity.status(403).body("Empty names are not allowed.");
        }
        if (!names.contains(name)) {   // Check if the name doesn't already exist in the list
            names.add(name);           // Add the name to the list
            Collections.sort(names);   // Sort the list alphabetically
            return ResponseEntity.status(201).body("Name added.");
        }
        return ResponseEntity.status(200).body("Name already exists."); // If the name already exists in the list
    } 

    // This endpoint returns list of names
    @GetMapping("/names")
    public ResponseEntity<String> getNames() {
        if (names.isEmpty()) {
            return ResponseEntity.ok("(List of names is empty)");
        }
        return ResponseEntity.ok(String.join(", ", names));  // Join names with commas and return the result
    }
}
