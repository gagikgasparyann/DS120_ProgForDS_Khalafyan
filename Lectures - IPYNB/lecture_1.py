class Car:
    # Shared class attributes
    num_of_wheels = 4
    counter = 0

    def show_num_wheels():
        print(f"All cars have {Car.num_of_wheels} wheels")

    def __init__(self, model, year, tank_size, fuel_consumption_rate):
        # Instance state
        self.model = model
        self.year = year
        self.distance_traveled = 0
        self.current_fuel = 0
        self.tank_size = tank_size
        self.fuel_consumption_rate = fuel_consumption_rate

        # Track how many Car objects were created
        Car.counter += 1

    def start(self):
        print(f"{self.model} of {self.year} started!")

    def show_distance(self):
        print(f"The car has traveled {self.distance_traveled} km.")

    def show_fuel_level(self):
        print(f"The car has {self.current_fuel} liters of fuel left.")

    def refuel(self, amount):
        # Add fuel without exceeding the tank size
        if self.current_fuel + amount <= self.tank_size:
            self.current_fuel += amount
            print("Refuel successful!")
        else:
            print("Trying to add too much!")

    def drive(self, distance):
        # Drive only if enough fuel is available
        if self.current_fuel >= distance * self.fuel_consumption_rate:
            self.distance_traveled += distance
            self.current_fuel -= distance * self.fuel_consumption_rate
            print("Travel was successful!")
        else:
            print("Not enough fuel!")


# Tests
c = Car("Camry", 2020, 100, 10)
c.show_distance()
c.show_fuel_level()

print("----")

c.refuel(100)
c.show_fuel_level()

print("----")

c.drive(4)
c.show_distance()
c.show_fuel_level()