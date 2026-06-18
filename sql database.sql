use mydb

CREATE TABLE IF NOT EXISTS `mydb`.`area` (
  `id` INT NOT NULL,
  `name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id`))

CREATE TABLE IF NOT EXISTS `mydb`.`state` (
  `id` INT NOT NULL,
  `name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB

CREATE TABLE IF NOT EXISTS `mydb`.`city` (
  `id` INT NOT NULL,
  `name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB

CREATE TABLE IF NOT EXISTS `mydb`.`doctors` (
  `id` INT NOT NULL,
  `name` VARCHAR(45) NOT NULL,
  `specialization` VARCHAR(45) NOT NULL,
  `contact` VARCHAR(45) NOT NULL,
  `experience` DECIMAL NULL,
  `state_id` INT NOT NULL,
  `city_id` INT NOT NULL,
  `area_id` INT NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `contact_UNIQUE` (`contact` ASC) VISIBLE,
  INDEX `fk_doctors_state_idx` (`state_id` ASC) VISIBLE,
  INDEX `fk_doctors_city1_idx` (`city_id` ASC) VISIBLE,
  INDEX `fk_doctors_area1_idx` (`area_id` ASC) VISIBLE,
  CONSTRAINT `fk_doctors_state`
    FOREIGN KEY (`state_id`)
    REFERENCES `mydb`.`state` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_doctors_city1`
    FOREIGN KEY (`city_id`)
    REFERENCES `mydb`.`city` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_doctors_area1`
    FOREIGN KEY (`area_id`)
    REFERENCES `mydb`.`area` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB

CREATE TABLE IF NOT EXISTS `mydb`.`doctor_appointment_schedule` (
  `id` INT NOT NULL,
  `date` DATE NOT NULL,
  `doctors_id` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_doctor_appointment_schedule_doctors1_idx` (`doctors_id` ASC) VISIBLE,
  CONSTRAINT `fk_doctor_appointment_schedule_doctors1`
    FOREIGN KEY (`doctors_id`)
    REFERENCES `mydb`.`doctors` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB

CREATE TABLE IF NOT EXISTS `mydb`.`time_slot` (
  `id` INT NOT NULL,
  `time` TIME NOT NULL,
  `doctor_appointment_schedule_id` INT NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `fk_time_slot_doctor_appointment_schedule1_idx` (`doctor_appointment_schedule_id` ASC) VISIBLE,
  CONSTRAINT `fk_time_slot_doctor_appointment_schedule1`
    FOREIGN KEY (`doctor_appointment_schedule_id`)
    REFERENCES `mydb`.`doctor_appointment_schedule` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB