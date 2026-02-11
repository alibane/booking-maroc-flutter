import '../models/hotel.dart';

// Note: Les URLs ont été mises à jour selon votre demande,
// utilisant des placeholders génériques de Google.
final List<Hotel> hotelsData = [
  // --- Marrakech ---
  Hotel(
    id: "1",
    name: "La Mamounia",
    city: "Marrakech",
    imageUrl: "https://lh3.googleusercontent.com/p/AF1QipOx-dYgZBUW4ZkeV0RXGXGeFlLu9bwrVeHZlIc7=s1360-w1360-h1020-rw",
    price: 4500,
    rating: 4.9,
    description: "Un palace légendaire offrant une vue imprenable sur les montagnes de l'Atlas et des jardins centenaires.",
    isFavorite: true,
  ),
  Hotel(
    id: "2",
    name: "Riad Kasbah Marrakech",
    city: "Marrakech",
    imageUrl: "https://lh3.googleusercontent.com/p/AF1QipNC-Osi2dOhHXxJ6k8768JAAL7OtcwU2a9xQMso=s1360-w1360-h1020-rw",
    price: 650,
    rating: 4.7,
    description: "Un riad authentique au cœur de la médina avec un patio traditionnel et une piscine rafraîchissante.",
    isFavorite: false,
  ),
  Hotel(
    id: "3",
    name: "Royal Mansour",
    city: "Marrakech",
    imageUrl: "https://lh3.googleusercontent.com/p/AF1QipOQtlf7Vv__K4EiQWwDwqC_VL8pRjlxD6RS6rEO=s1360-w1360-h1020-rw",
    price: 12000,
    rating: 5.0,
    description: "L'excellence du luxe marocain, où chaque chambre est un riad privé. Service exceptionnel.",
    isFavorite: false,
  ),

  // --- Rabat ---
  Hotel(
    id: "4",
    name: "La Tour Hassan Palace",
    city: "Rabat",
    imageUrl: "https://lh3.googleusercontent.com/proxy/D5Ft8VP6_QoR1w-h5J7gkO2_j4eOIHIh-6K6Uku9EJoeW2FCDH265BJeJS1gBq1D2mSbE_jVUezMGOk4I87Jbb8BAcP61J6em8i5nLc-pQjS20VnktWeTF1mDnsagTowus7evzbLX1B8Rc62ReHwuQI0uzpY0g=s1360-w1360-h1020-rw",
    price: 1800,
    rating: 4.8,
    description: "Un hommage à l'art de vivre marocain, alliant architecture andalouse et confort moderne.",
    isFavorite: true,
  ),
  Hotel(
    id: "5",
    name: "Sofitel Jardin des Roses",
    city: "Rabat",
    imageUrl: "https://lh3.googleusercontent.com/proxy/SYH3h1Ww44ryH0cStrKfF3RCHYmJnzHa-VJTEqhBqyTfSZrvgUeeqieOVH34IAF074jDbIxwslh52wNBdiuvYuvK1qvFZz7pnOptcKaEK0dnrXvAdiqsULcYL1sriFBZfE1e9A3C9M0qilP4DXb9s9D4FUsvUA=s1360-w1360-h1020-rw",
    price: 2200,
    rating: 4.6,
    description: "Un sanctuaire urbain entouré de jardins andalous, idéal pour la détente et les affaires.",
    isFavorite: false,
  ),

  // --- Casablanca ---
  Hotel(
    id: "6",
    name: "Four Seasons Casablanca",
    city: "Casablanca",
    imageUrl: "https://lh3.googleusercontent.com/p/AF1QipPrynmEgLK5c1g2dJ3Xa-JoHBlbKC4r3S7wLwtR=s1360-w1360-h1020-rw",
    price: 3200,
    rating: 4.7,
    description: "Un resort en bord de mer à quelques minutes du centre-ville et de la mosquée Hassan II.",
    isFavorite: false,
  ),
  Hotel(
    id: "7",
    name: "Hyatt Regency",
    city: "Casablanca",
    imageUrl: "https://lh3.googleusercontent.com/p/AF1QipPwOdnmahXi2beyCvRoygMwxA2VsfITwHDPvnH-=s1360-w1360-h1020-rw",
    price: 1500,
    rating: 4.5,
    description: "Situé au centre de Casablanca, cet hôtel emblématique offre une vue spectaculaire sur la ville.",
    isFavorite: false,
  ),

  // --- Fès ---
  Hotel(
    id: "8",
    name: "Hotel Sahrai",
    city: "Fès",
    imageUrl: "https://lh3.googleusercontent.com/p/AF1QipOjyw7dADPWRx8QSDfAwcgH9p3KNj2NmvQA3eBV=s1360-w1360-h1020-rw",
    price: 2100,
    rating: 4.8,
    description: "Une architecture contemporaine surplombant la médina de Fès, avec une piscine à débordement incroyable.",
    isFavorite: true,
  ),
  Hotel(
    id: "9",
    name: "Palais Faraj Suites",
    city: "Fès",
    imageUrl: "https://lh3.googleusercontent.com/p/AF1QipNVdEqfJGYLczi0yfOgXKxrvL87KdMl_VEn3ZXX=s1360-w1360-h1020-rw",
    price: 1900,
    rating: 4.9,
    description: "Un palais du XIXe siècle restauré avec soin, offrant une vue panoramique sur la vieille ville.",
    isFavorite: false,
  ),

  // --- Chefchaouen ---
  Hotel(
    id: "10",
    name: "Lina Ryad & Spa",
    city: "Chefchaouen",
    imageUrl: "https://lh3.googleusercontent.com/gps-cs-s/AG0ilSx77KRBcvix0WI9KqiTZxQBoJNuIP71xvzqGb6pzBRha0EoF_bTaX8vYsYf7or0_emkRuobeiBwbEpkHmYxS23GqvX0ChPql9bHF_LUqpiFidqjda0gcVGNWqJyLvTmjPYpJh7b=s1360-w1360-h1020-rw",
    price: 950,
    rating: 4.6,
    description: "Au cœur de la ville bleue, ce ryad offre calme, spa traditionnel et terrasse avec vue sur les montagnes.",
    isFavorite: true,
  ),
  
  // --- Tanger ---
  Hotel(
    id: "11",
    name: "El Minzah Hotel",
    city: "Tanger",
    imageUrl: "https://cf.bstatic.com/xdata/images/hotel/max1024x768/223929205.jpg?k=d078e72eea7a90a7bba14dac4da7ba6f113e022ac65aa58cb1a6e27c35994cda&o=",
    price: 1300,
    rating: 4.5,
    description: "Un joyau historique de Tanger, fréquenté par les artistes et écrivains du monde entier.",
    isFavorite: false,
  ),
  Hotel(
    id: "12",
    name: "Hilton Tangier Al Houara",
    city: "Tanger",
    imageUrl: "https://lh3.googleusercontent.com/p/AF1QipNwUs-uXrsWPtyfg_4s0kVl6F16HvFsny6Lonwb=s1360-w1360-h1020-rw",
    price: 1800,
    rating: 4.7,
    description: "Un complexe balnéaire luxueux avec accès direct à la plage et parcours de golf.",
    isFavorite: false,
  ),

  // --- Agadir & Sud ---
  Hotel(
    id: "13",
    name: "Sofitel Agadir Thalassa",
    city: "Agadir",
    imageUrl: "https://m.ahstatic.com/is/image/accorhotels/HCM_P_7664877:11by5?fmt=webp&op_usm=1.75,0.3,2,0&resMode=sharp2&iccEmbed=true&icc=sRGB&dpr=on,1&wid=1459&hei=663&qlt=80",
    price: 2400,
    rating: 4.6,
    description: "Le temple de la thalassothérapie face à l'océan Atlantique, pour une relaxation totale.",
    isFavorite: false,
  ),
  Hotel(
    id: "14",
    name: "Mazagan Beach Resort",
    city: "El Jadida",
    imageUrl: "https://lh3.googleusercontent.com/p/AF1QipOWRNs6TqXXy0TrVLxuz_irjJFR409RPyINh46c=s1360-w1360-h1020-rw",
    price: 2800,
    rating: 4.9,
    description: "Un resort destination complet avec casino, golf, et 7 km de plage privée.",
    isFavorite: true,
  ),
   Hotel(
    id: "15",
    name: "Paradis Plage Surf Yoga & Spa",
    city: "Taghazout",
    imageUrl: "https://cf.bstatic.com/xdata/images/hotel/max1024x768/452698095.jpg?k=83a8bff73aa5254b037a28a55ebbf45608289a088243e986c163d83f63c4158c&o=",
    price: 1100,
    rating: 4.5,
    description: "Le spot idéal pour les amateurs de surf et de yoga, les pieds dans l'eau.",
    isFavorite: false,
  ),
];