//Ejercicio 1
// Clase base
class Drone {
  late String id;
  late double capacidadCargaKg;
  late int autonomiaMin;

  // Constructor básico
  Drone(String id, double capacidadCargaKg, int autonomiaMin) {
    this.id = id;
    this.capacidadCargaKg = capacidadCargaKg;
    this.autonomiaMin = autonomiaMin;
  }

  // Método que muestra la ficha del dron
  void mostrarFicha() {
    print("Drone $id | Carga: ${capacidadCargaKg}kg | Autonomía: ${autonomiaMin}min");
  }
}

// Subclase que hereda de Drone
class DroneMaritimo extends Drone {
  late double resistenciaCorrosion;

  // Constructor básico
  DroneMaritimo(String id, double capacidadCargaKg, int autonomiaMin, double resistenciaCorrosion)
      : super(id, capacidadCargaKg, autonomiaMin) {
    this.resistenciaCorrosion = resistenciaCorrosion;
  }

  // Sobrescribimos mostrarFicha()
  @override
  void mostrarFicha() {
    print("Drone $id | Carga: ${capacidadCargaKg}kg | Autonomía: ${autonomiaMin}min | "
          "Resistencia corrosión: ${resistenciaCorrosion} años");
  }
}

void main() {
  Drone d1 = Drone("D-001", 15.5, 120);
  d1.mostrarFicha();

  DroneMaritimo dm1 = DroneMaritimo("M-007", 20.0, 150, 5.0);
  dm1.mostrarFicha();
}

//Ejercicio 2
//Clase base
class BicicletaSmart {
  String marca;
  String modelo;
  int anio;
  bool tieneGPS;
  bool tieneMonitorRitmo;

  // Constructor principal
  BicicletaSmart(this.marca, this.modelo, this.anio, this.tieneGPS, this.tieneMonitorRitmo);

  // Constructor con nombre: versión básica
  BicicletaSmart.basica(this.marca, this.modelo, this.anio)
      : tieneGPS = false,
        tieneMonitorRitmo = false;

  // Constructor con nombre: versión premium
  BicicletaSmart.premium(this.marca, this.modelo, this.anio)
      : tieneGPS = true,
        tieneMonitorRitmo = true;

  // Método para mostrar la descripción
  void descripcion() {
    print("Bicicleta $marca $modelo ($anio) | GPS: $tieneGPS | Monitor de ritmo: $tieneMonitorRitmo");
  }
}

void main() {
  // Instancia básica
  BicicletaSmart bici1 = BicicletaSmart.basica("Trek", "X100", 2023);
  bici1.descripcion();

  // Instancia premium
  BicicletaSmart bici2 = BicicletaSmart.premium("Specialized", "Turbo Vado", 2024);
  bici2.descripcion();
}

//Ejercicio 3
// Clase abstracta
abstract class Trabajador {
  String nombre;
  double salarioMensual;

  Trabajador(this.nombre, this.salarioMensual);

  // Método abstracto
  double calcularBonificacion();

  // Método común para mostrar datos
  void mostrarDatos() {
    print("Empleado: $nombre | Salario: \$${salarioMensual.toStringAsFixed(2)}");
  }
}

// Subclase: Administrador de Sistemas
class AdministradorSistemas extends Trabajador {
  AdministradorSistemas(String nombre, double salarioMensual)
      : super(nombre, salarioMensual);

  @override
  double calcularBonificacion() {
    return salarioMensual * 0.18;
  }
}

// Subclase: Técnico de Soporte
class TecnicoSoporte extends Trabajador {
  TecnicoSoporte(String nombre, double salarioMensual)
      : super(nombre, salarioMensual);

  @override
  double calcularBonificacion() {
    return salarioMensual * 0.10;
  }
}

void main() {
  // Lista polimórfica
  List<Trabajador> empleados = [
    AdministradorSistemas("Ana", 4000),
    TecnicoSoporte("Luis", 2500)
  ];

  // Iteramos aplicando polimorfismo
  for (var empleado in empleados) {
    empleado.mostrarDatos();
    print("Bonificación: \$${empleado.calcularBonificacion().toStringAsFixed(2)}\n");
  }
}



