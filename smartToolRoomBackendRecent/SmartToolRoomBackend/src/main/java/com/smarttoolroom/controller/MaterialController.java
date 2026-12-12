package com.smarttoolroom.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.smarttoolroom.model.Material;
import com.smarttoolroom.service.MaterialService;

@RestController
@RequestMapping("/material")
@CrossOrigin(origins = "http://localhost:8080")
public class MaterialController {

    @Autowired
    private MaterialService materialService;


    // 1. Add Material
    @PostMapping("/add")
    public String addMaterial(@RequestBody Material material) {

        int result = materialService.addMaterial(material);

        if (result > 0) {
            return "Material added successfully";
        } else {
            return "Failed to add material";
        }
    }


    // 2. View All Materials
    @GetMapping("/all")
    public List<Material> getAllMaterials() {

        return materialService.getAllMaterials();
    }


    // 3. Update Material
    @PutMapping("/update")
    public String updateMaterial(@RequestBody Material material) {

        int result = materialService.updateMaterial(material);

        if (result > 0) {
            return "Material updated successfully";
        } else {
            return "Material not found";
        }
    }


    // 4. Check Material Stock
    @GetMapping("/stock/{materialId}")
    public Material getMaterialStock(@PathVariable int materialId) {

        return materialService.getMaterialById(materialId);
    }


    // 5. Allocate Material to Job
    @PostMapping("/allocate")
    public String allocateMaterial(
            @RequestParam int jobId,
            @RequestParam int materialId,
            @RequestParam int quantityUsed) {

        int stockResult =
                materialService.reduceMaterialStock(
                        materialId,
                        quantityUsed
                );

        if (stockResult > 0) {

            int jobResult =
                    materialService.addJobMaterial(
                            jobId,
                            materialId,
                            quantityUsed
                    );

            if (jobResult > 0) {
                return "Material allocated to job successfully";
            }
        }

        return "Insufficient material stock";
    }


    // 6. View Material Consumption
    @GetMapping("/consumption")
    public List<Map<String, Object>> getMaterialConsumption() {

        return materialService.getMaterialConsumption();
    }


    // 7. Delete Material
 // Delete Material
    @DeleteMapping("/delete/{materialId}")
    public String deleteMaterial(@PathVariable int materialId) {

        int result = materialService.deleteMaterial(materialId);

        if (result == -1) {
            return "Cannot delete material because it is allocated to a job.";
        }

        if (result > 0) {
            return "Material deleted successfully";
        }

        return "Material not found";
    }

}