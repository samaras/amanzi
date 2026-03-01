import 'river_model.dart';

class RiverRepository {
  static List<River> loadRivers() {
    return [
      River(
        id: 'vaal',
        name: 'Vaal River',
        lengthKm: 1120,
        provinces: ['Gauteng', 'Free State'],
        healthStatus: HealthStatus.fair,
        flowRateM3s: 135.0,
        majorDams: ['Vaal Dam', 'Bloemhof Dam'],
        pollutionIndex: 55,
        description:
            'The Vaal River is a key water source for Gauteng but suffers from nutrient pollution.',
        tributaries: ['Wilge River', 'Tugela'],
      ),
      River(
        id: 'orange',
        name: 'Orange/Gariep River',
        lengthKm: 2200,
        provinces: ['Free State', 'Northern Cape'],
        healthStatus: HealthStatus.fair,
        flowRateM3s: 350.0,
        majorDams: ['Gariep Dam', 'Vanderkloof Dam'],
        pollutionIndex: 50,
        description: 'Longest river in South Africa, impacted by abstraction.',
        tributaries: ['Caledon River', 'Vaal River'],
      ),
      River(
        id: 'limpopo',
        name: 'Limpopo River',
        lengthKm: 1750,
        provinces: ['Limpopo', 'Mpumalanga'],
        healthStatus: HealthStatus.poor,
        flowRateM3s: 120.0,
        majorDams: [],
        pollutionIndex: 70,
        description:
            'Border river with high sediment load and pollution from agriculture.',
        tributaries: ['Olifants River'],
      ),
      River(
        id: 'olifants',
        name: 'Olifants River',
        lengthKm: 970,
        provinces: ['Mpumalanga', 'Limpopo'],
        healthStatus: HealthStatus.critical,
        flowRateM3s: 60.0,
        majorDams: ['Loskop Dam'],
        pollutionIndex: 85,
        description:
            'Suffers from acid mine drainage, very poor health status.',
        tributaries: ['Steelpoort River'],
      ),
      River(
        id: 'crocodile',
        name: 'Crocodile River',
        lengthKm: 320,
        provinces: ['North West', 'Gauteng'],
        healthStatus: HealthStatus.poor,
        flowRateM3s: 80.0,
        majorDams: ['Hartbeespoort Dam'],
        pollutionIndex: 65,
        description:
            'Impacted by urban runoff and wastewater from Johannesburg.',
        tributaries: ['Jukskei River'],
      ),
      River(
        id: 'tugela',
        name: 'Tugela River',
        lengthKm: 502,
        provinces: ['KwaZulu-Natal'],
        healthStatus: HealthStatus.good,
        flowRateM3s: 220.0,
        majorDams: [],
        pollutionIndex: 30,
        description: 'Flows from Drakensberg, relatively healthy ecosystem.',
        tributaries: ['Little Tugela'],
      ),
      River(
        id: 'breede',
        name: 'Breede River',
        lengthKm: 337,
        provinces: ['Western Cape'],
        healthStatus: HealthStatus.good,
        flowRateM3s: 95.0,
        majorDams: [],
        pollutionIndex: 25,
        description: 'Popular for rafting; good water quality.',
        tributaries: ['Tjololo River'],
      ),
      River(
        id: 'komati',
        name: 'Komati River',
        lengthKm: 480,
        provinces: ['Mpumalanga', 'Limpopo'],
        healthStatus: HealthStatus.fair,
        flowRateM3s: 150.0,
        majorDams: [],
        pollutionIndex: 45,
        description:
            'Originates in Swaziland; moderate health with agricultural impacts.',
        tributaries: ['Nkomati River'],
      ),
    ];
  }
}
