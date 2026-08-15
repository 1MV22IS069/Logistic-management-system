package com.crimsonlogic.logisticmanagementusingspringmvc.validation;

import com.crimsonlogic.logisticmanagementusingspringmvc.exception.ValidationException;
import com.crimsonlogic.logisticmanagementusingspringmvc.model.DriverRegistration;

import org.springframework.stereotype.Component;

@Component
public class DriverValidator {

	private final CommonValidator commonValidator;

	public DriverValidator(CommonValidator commonValidator) {
		this.commonValidator = commonValidator;
	}

	public void validateRegistration(DriverRegistration registration) {

		if (registration == null) {
			throw new ValidationException("Driver registration details are required");
		}

		if (registration.getUsername() == null || registration.getUsername().trim().isEmpty()) {

			throw new ValidationException("Username is required");
		}

		commonValidator.validatePassword(registration.getPassword());

		commonValidator.validateName(registration.getDriverName());

		commonValidator.validatePhone(registration.getPhone());

		commonValidator.validateLicenseNumber(registration.getLicenseNumber());
	}
}