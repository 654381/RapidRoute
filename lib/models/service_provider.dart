import '../images/app_images.dart';
import '../l10n/app_l10n.dart';

class ServiceProvider {
  final String id;
  final String name;
  final String profession;
  final String categoryId;
  final String image;
  final double rating;
  final int reviewCount;
  final int experience; // years
  final double pricePerHour;
  final bool isAvailable;
  final List<String> skills;
  final String location;

  ServiceProvider({
    required this.id,
    required this.name,
    required this.profession,
    required this.categoryId,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.experience,
    required this.pricePerHour,
    this.isAvailable = true,
    required this.skills,
    required this.location,
  });
}

// Mock Service Providers Data — getter so profession/skills are always in the
// currently selected language.
List<ServiceProvider> get mockServiceProviders => [
  // Electricians
  ServiceProvider(
    id: 's1',
    name: 'Rajesh Kumar',
    profession: AppL10n.current.profElectrician,
    categoryId: '5',
    image: AppImages.providerRajeshKumar,
    rating: 4.8,
    reviewCount: 156,
    experience: 8,
    pricePerHour: 300,
    skills: [
      AppL10n.current.skillWiring,
      AppL10n.current.skillAcRepair,
      AppL10n.current.skillFanInstallation,
      AppL10n.current.skillSwitchboardRepair,
    ],
    location: 'Andheri',
  ),
  ServiceProvider(
    id: 's2',
    name: 'Suresh Sharma',
    profession: AppL10n.current.profElectrician,
    categoryId: '5',
    image: AppImages.providerSureshSharma,
    rating: 4.5,
    reviewCount: 89,
    experience: 5,
    pricePerHour: 250,
    skills: [
      AppL10n.current.skillWiring,
      AppL10n.current.skillLightInstallation,
      AppL10n.current.skillMcbRepair,
    ],
    location: 'Indiranagar',
  ),
  ServiceProvider(
    id: 's3',
    name: 'Amit Verma',
    profession: AppL10n.current.profElectrician,
    categoryId: '5',
    image: AppImages.providerAmitVerma,
    rating: 4.7,
    reviewCount: 234,
    experience: 10,
    pricePerHour: 350,
    skills: [
      AppL10n.current.skillCompleteHouseWiring,
      AppL10n.current.skillAcRepair,
      AppL10n.current.skillInverterInstallation,
    ],
    location: 'HSR Layout',
  ),

  // Plumbers
  ServiceProvider(
    id: 's4',
    name: 'Mohammad Ali',
    profession: AppL10n.current.profPlumber,
    categoryId: '6',
    image: AppImages.providerMohammadAli,
    rating: 4.6,
    reviewCount: 178,
    experience: 12,
    pricePerHour: 280,
    skills: [
      AppL10n.current.skillPipeFitting,
      AppL10n.current.skillLeakRepair,
      AppL10n.current.skillBathroomFitting,
      AppL10n.current.skillWaterTank,
    ],
    location: 'Whitefield',
  ),
  ServiceProvider(
    id: 's5',
    name: 'Ravi Teja',
    profession: AppL10n.current.profPlumber,
    categoryId: '6',
    image: AppImages.providerRaviTeja,
    rating: 4.4,
    reviewCount: 67,
    experience: 4,
    pricePerHour: 220,
    skills: [
      AppL10n.current.skillTapRepair,
      AppL10n.current.skillPipeFitting,
      AppL10n.current.skillDrainCleaning,
    ],
    location: 'Electronic City',
  ),

  // Carpenters
  ServiceProvider(
    id: 's6',
    name: 'Venkatesh Rao',
    profession: AppL10n.current.profCarpenter,
    categoryId: '7',
    image: AppImages.providerVenkateshRao,
    rating: 4.9,
    reviewCount: 312,
    experience: 15,
    pricePerHour: 400,
    skills: [
      AppL10n.current.skillFurnitureMaking,
      AppL10n.current.skillWardrobe,
      AppL10n.current.skillKitchenCabinet,
      AppL10n.current.skillDoorRepair,
    ],
    location: 'Jayanagar',
  ),
  ServiceProvider(
    id: 's7',
    name: 'Krishna Murthy',
    profession: AppL10n.current.profCarpenter,
    categoryId: '7',
    image: AppImages.providerKrishnaMurthy,
    rating: 4.5,
    reviewCount: 145,
    experience: 7,
    pricePerHour: 320,
    skills: [
      AppL10n.current.skillFurnitureRepair,
      AppL10n.current.skillBedMaking,
      AppL10n.current.skillTableAndChair,
    ],
    location: 'BTM Layout',
  ),

  // Cleaning
  ServiceProvider(
    id: 's8',
    name: 'Lakshmi Devi',
    profession: AppL10n.current.profCleaningExpert,
    categoryId: '8',
    image: AppImages.providerLakshmiDevi,
    rating: 4.7,
    reviewCount: 456,
    experience: 6,
    pricePerHour: 200,
    skills: [
      AppL10n.current.skillDeepCleaning,
      AppL10n.current.skillKitchenCleaning,
      AppL10n.current.skillBathroomCleaning,
      AppL10n.current.skillSofaCleaning,
    ],
    location: 'Marathahalli',
  ),
  ServiceProvider(
    id: 's9',
    name: 'Sunita Kumari',
    profession: AppL10n.current.profCleaningExpert,
    categoryId: '8',
    image: AppImages.providerSunitaKumari,
    rating: 4.8,
    reviewCount: 289,
    experience: 8,
    pricePerHour: 250,
    skills: [
      AppL10n.current.skillFullHouseCleaning,
      AppL10n.current.skillOfficeCleaning,
      AppL10n.current.skillPostConstructionCleaning,
    ],
    location: 'Bellandur',
  ),
];

List<ServiceProvider> getProvidersByCategory(String categoryId) {
  return mockServiceProviders.where((s) => s.categoryId == categoryId).toList();
}
