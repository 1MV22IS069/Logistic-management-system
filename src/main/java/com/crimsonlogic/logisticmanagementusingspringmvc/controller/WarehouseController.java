package com.crimsonlogic.logisticmanagementusingspringmvc.controller;

import com.crimsonlogic.logisticmanagementusingspringmvc.model.Warehouse;
import com.crimsonlogic.logisticmanagementusingspringmvc.service.IWarehouseService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/warehouse")
public class WarehouseController {

	private final IWarehouseService warehouseService;

	public WarehouseController(IWarehouseService warehouseService) {

		this.warehouseService = warehouseService;
	}

	@GetMapping
	public String listWarehouses(Model model) {

		model.addAttribute("warehouseList", warehouseService.getAll());

		return "admin/warehouse-list";
	}

	@GetMapping("/receive")
	public String showReceiveForm(Model model) {

		model.addAttribute("warehouse", new Warehouse());

		return "admin/warehouse-receive";
	}

	@PostMapping("/receive")
	public String receiveCargo(@ModelAttribute("warehouse") Warehouse warehouse) {

		warehouseService.receiveCargo(warehouse);

		return "redirect:/admin/warehouse";
	}
}