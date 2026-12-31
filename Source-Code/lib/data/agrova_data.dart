import 'package:material_ui/material_ui.dart';

import '../models/tradition.dart';

class AgrovaData {
  static const List<String> categories = [
    'All',
    'Water',
    'Soil',
    'Crops',
    'Seeds',
  ];

  static const List<TraditionItem> traditions = [
    TraditionItem(
      id: 'zabo',
      title: 'Zabo Water Harvesting',
      region: 'Nagaland',
      category: 'Water',
      season: 'Monsoon',
      summary:
          'An integrated farming system that combines forest protection, rainwater ponds, livestock care, and terraced paddy fields.',
      practices: [
        'Preserve forested hilltops to collect clean rainwater runoff.',
        'Channel water into mid-slope storage ponds lined with silt traps.',
        'Pass pond water through cattle yards so natural nutrients enrich it.',
        'Release the nutrient-rich water into terraced rice fields below.',
      ],
      culturalSignificance:
          'Maintained cooperatively by village elders and families, Zabo reflects a shared ethic of stewarding water for the entire hillside community.',
      icon: Icons.water_drop_outlined,
      accentColor: Color(0xFF2D6A7C),
      imagePath: 'assets/images/hero_terraces.jpg',
    ),
    TraditionItem(
      id: 'apatani',
      title: 'Apatani Rice-Fish Farming',
      region: 'Arunachal Pradesh',
      category: 'Crops',
      season: 'Spring – Autumn',
      summary:
          'A chemical-free wet rice cultivation system where fish swim among paddy stalks, fertilizing the soil and controlling pests.',
      practices: [
        'Build shallow trenches along terraced paddy plots for fish shelter.',
        'Stock native fish fingerlings once rice seedlings are established.',
        'Use woven bamboo gates to regulate water depth between plots.',
        'Harvest both nutrient-dense rice and fresh fish from the same plot.',
      ],
      culturalSignificance:
          'Passed down across generations, the Apatani valley landscape is celebrated as a living example of harmonious, zero-machine ecology.',
      icon: Icons.grass_outlined,
      accentColor: Color(0xFF3E7B4F),
      imagePath: 'assets/images/hero_terraces.jpg',
    ),
    TraditionItem(
      id: 'bamboo_drip',
      title: 'Bamboo Drip Irrigation',
      region: 'Meghalaya',
      category: 'Water',
      season: 'Winter – Dry Months',
      summary:
          'A 200-year-old gravity-fed network crafted entirely from split bamboo pipes that delivers precise water droplets to crop roots.',
      practices: [
        'Tap hilltop springs using large hollow bamboo intake channels.',
        'Carve half-split bamboo segments to bridge rocky slopes and streams.',
        'Gradually reduce pipe diameter to control flow speed and direction.',
        'Position final nozzles directly over betel leaf and black pepper roots.',
      ],
      culturalSignificance:
          'Built with local materials and zero electricity, bamboo drip systems showcase indigenous engineering tailored to steep mountain terrain.',
      icon: Icons.park_outlined,
      accentColor: Color(0xFF6A8738),
      imagePath: 'assets/images/bamboo_irrigation.jpg',
    ),
    TraditionItem(
      id: 'terrace',
      title: 'Hillside Terrace Farming',
      region: 'Himalayan Foothills & Western Ghats',
      category: 'Soil',
      season: 'Year-round',
      summary:
          'Stepped earthen beds carved along contours to slow down rainwater runoff, prevent soil erosion, and retain precious moisture.',
      practices: [
        'Shape flat planting benches perpendicular to the hill slope.',
        'Reinforce terrace edges with dry-stacked stone walls or grasses.',
        'Rotate millets, pulses, and vegetables across seasonal terraces.',
        'Mulch exposed soil with crop residue before heavy rains arrive.',
      ],
      culturalSignificance:
          'Terrace construction and annual wall repair are community events accompanied by folk songs, shared meals, and seasonal blessings.',
      icon: Icons.landscape_outlined,
      accentColor: Color(0xFFB5693A),
      imagePath: 'assets/images/hero_terraces.jpg',
    ),
    TraditionItem(
      id: 'natural_soil',
      title: 'Living Soil & Composting',
      region: 'Deccan & Gangetic Plains',
      category: 'Soil',
      season: 'Pre-Sowing',
      summary:
          'Traditional soil enrichment using cow dung slurry, leaf mulch, wood ash, and green manure crops to nurture soil microbes.',
      practices: [
        'Grow nitrogen-fixing legumes like sunn hemp and cowpea before plowing.',
        'Prepare fermented organic tonics using local manure, jaggery, and soil.',
        'Spread dry straw mulch to keep soil cool and reduce evaporation.',
        'Avoid deep inversion plowing so beneficial earthworms remain active.',
      ],
      culturalSignificance:
          'Many farming calendars begin with rituals honoring the earth as a living parent, linking soil health directly to family wellbeing.',
      icon: Icons.eco_outlined,
      accentColor: Color(0xFF5D7A41),
      imagePath: 'assets/images/harvest_festival.jpg',
    ),
    TraditionItem(
      id: 'seed_saving',
      title: 'Community Seed Saving',
      region: 'Rural Villages Worldwide',
      category: 'Seeds',
      season: 'Post-Harvest',
      summary:
          'Selecting, drying, and storing heirloom seeds in clay pots, ash, and neem leaves to preserve drought resilience and local flavors.',
      practices: [
        'Select seeds from the healthiest, most resilient plants in the field.',
        'Sun-dry seeds thoroughly on woven mats to prevent fungal spoilage.',
        'Coat grains with dried neem leaves and wood ash against storage pests.',
        'Exchange saved varieties at village fairs before the next sowing season.',
      ],
      culturalSignificance:
          'Seed exchanges are led largely by women farmers, preserving biodiversity, culinary heritage, and independence from single-variety crops.',
      icon: Icons.spa_outlined,
      accentColor: Color(0xFF8C6239),
      imagePath: 'assets/images/harvest_festival.jpg',
    ),
  ];

  static const List<HarvestFestival> festivals = [
    HarvestFestival(
      id: 'pongal',
      name: 'Pongal',
      region: 'Tamil Nadu',
      month: 'January',
      featuredCrop: 'Rice & Sugarcane',
      description:
          'A four-day thanksgiving festival dedicated to the Sun God, cattle, and farmers celebrating the winter rice harvest.',
      traditions: [
        'Boiling freshly harvested rice and milk until it overflows as a sign of abundance.',
        'Drawing colorful rice-flour kolams outside homes every morning.',
        'Honoring bulls and cows with painted horns, garlands, and sweet treats.',
      ],
      accentColor: Color(0xFFC66B3D),
    ),
    HarvestFestival(
      id: 'bihu',
      name: 'Magh & Bohag Bihu',
      region: 'Assam',
      month: 'January & April',
      featuredCrop: 'Paddy & Sesame',
      description:
          'Seasonal celebrations marking both the end of the harvest with communal feasts and the arrival of spring sowing.',
      traditions: [
        'Building temporary bamboo huts for shared village bonfires and feasts.',
        'Preparing pitha rice cakes, roasted sesame sweets, and curd.',
        'Performing joyful folk dances echoing the rhythm of planting seasons.',
      ],
      accentColor: Color(0xFF3E7B4F),
    ),
    HarvestFestival(
      id: 'onam',
      name: 'Onam',
      region: 'Kerala',
      month: 'August – September',
      featuredCrop: 'Bananas, Coconut & Rice',
      description:
          'A vibrant harvest celebration welcoming prosperity with flower carpets, boat races, and a multi-course vegetarian feast.',
      traditions: [
        'Arranging concentric pookkalam patterns with fresh marigold and jasmine petals.',
        'Serving the traditional Sadya feast on freshly cut banana leaves.',
        'Holding spirited snake boat races across backwaters.',
      ],
      accentColor: Color(0xFFD19A2E),
    ),
    HarvestFestival(
      id: 'lohri',
      name: 'Lohri & Makar Sankranti',
      region: 'North & Central India',
      month: 'January',
      featuredCrop: 'Wheat, Mustard & Sesame',
      description:
          'Mid-winter festivals celebrating longer days, golden mustard fields, and the sharing of warm harvest foods.',
      traditions: [
        'Gathering around evening bonfires with folk songs and dancing.',
        'Sharing sesame, jaggery, peanuts, and puffed rice with neighbors.',
        'Flying bright kites to welcome clearer skies and warming sunlight.',
      ],
      accentColor: Color(0xFF9C5A3C),
    ),
    HarvestFestival(
      id: 'nuakhai',
      name: 'Nuakhai',
      region: 'Western Odisha',
      month: 'August – September',
      featuredCrop: 'New Season Rice',
      description:
          'A joyful agricultural festival where families offer the very first grains of the new harvest before sharing a meal together.',
      traditions: [
        'Preparing nabanna, a sweet dish made from newly harvested rice.',
        'Offering gratitude to village elders and strengthening family bonds.',
        'Celebrating with traditional folk music and community gatherings.',
      ],
      accentColor: Color(0xFF2D6A7C),
    ),
  ];

  static const List<Map<String, String>> farmingMethods = [
    {
      'title': 'Ploughing',
      'summary':
          'Farmers loosen hard soil with wooden ploughs pulled by oxen. This lets air, water, and roots move deep into the ground.',
    },
    {
      'title': 'Sowing',
      'summary':
          'Healthy saved seeds are placed in neat rows by hand or using a simple bamboo funnel seed drill so plants have space to grow.',
    },
    {
      'title': 'Watering',
      'summary':
          'Crops receive rainwater stored in village ponds, stepwells, earthen canals, or gravity-fed bamboo drip pipes.',
    },
    {
      'title': 'Harvesting',
      'summary':
          'Farmers cut ripe crops by hand, separate golden grains, dry them in the sun, and store them safely with neem leaves.',
    },
  ];

  static const List<Map<String, String>> indianFarmingSteps = [
    {
      'title': '1. Preparing the Soil',
      'detail':
          'Farmers loosen the soil using wooden plows pulled by oxen and mix in natural cow-dung manure and dry leaves so crops get healthy food.',
      'example': 'Example: Mixing fallen leaves into a garden bed turns them into rich black compost.',
    },
    {
      'title': '2. Sowing Local Seeds',
      'detail':
          'Families plant seeds saved from last year’s best harvest. Many grow two crops together—called mixed cropping—to protect the soil.',
      'example': 'Example: Growing beans beside maize lets beans feed the soil while maize gives shade.',
    },
    {
      'title': '3. Saving Rainwater',
      'detail':
          'Instead of wasting water, farmers collect monsoon rain in village ponds (tanks), stepwells, and bamboo channels to water dry fields.',
      'example': 'Example: Just like a bucket catches rainwater from a roof, village ponds store rain for summer.',
    },
    {
      'title': '4. Natural Pest Care & Harvest',
      'detail':
          'Farmers spray neem leaf water to keep insects away and harvest ripe crops by hand using sickles, then dry and share grains with neighbors.',
      'example': 'Example: Putting dried neem leaves inside a rice jar helps keep bugs out without chemicals.',
    },
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      id: 'q1',
      question: 'In Zabo water harvesting, why does pond water pass through cattle yards?',
      options: [
        'To cool the water during summer',
        'To absorb natural nutrients before irrigating rice fields',
        'To filter out small stones',
        'To generate electricity',
      ],
      correctIndex: 1,
      explanation:
          'Passing runoff through cattle yards enriches the water with natural organic manure, fertilizing the terraced rice plots below.',
    ),
    QuizQuestion(
      id: 'q2',
      question: 'Which natural material is used to build Meghalaya’s gravity-fed drip irrigation network?',
      options: ['Copper pipes', 'Split bamboo', 'PVC tubing', 'Clay bricks'],
      correctIndex: 1,
      explanation:
          'Split bamboo channels are lightweight, locally available, and easily shaped to carry spring water across steep rocky slopes.',
    ),
    QuizQuestion(
      id: 'q3',
      question: 'What is the main benefit of Apatani rice-fish cultivation?',
      options: [
        'It uses twice as much chemical fertilizer',
        'It requires heavy tractors',
        'Fish naturally fertilize the soil and help control pests',
        'It only works in dry deserts',
      ],
      correctIndex: 2,
      explanation:
          'Fish swimming among rice stalks recycle nutrients, eat insect larvae, and provide a second harvest from the same plot.',
    ),
    QuizQuestion(
      id: 'q4',
      question: 'Why do traditional seed savers coat stored grains with dried neem leaves and wood ash?',
      options: [
        'To change the seed color',
        'To protect seeds from storage pests without chemicals',
        'To make the seeds sprout inside the pot',
        'To increase seed weight',
      ],
      correctIndex: 1,
      explanation:
          'Dried neem leaves act as a natural insect repellent while wood ash keeps moisture low, helping seeds stay viable.',
    ),
    QuizQuestion(
      id: 'q5',
      question: 'Which harvest festival is known for boiling fresh rice until it overflows and drawing colorful kolams?',
      options: ['Onam', 'Pongal', 'Bihu', 'Nuakhai'],
      correctIndex: 1,
      explanation:
          'Pongal celebrates abundance and gratitude to the Sun God, cattle, and farmers in Tamil Nadu.',
    ),
    QuizQuestion(
      id: 'q6',
      question: 'Why do farmers plough the land before sowing seeds?',
      options: [
        'To make the soil harder',
        'To loosen the soil so air, water, and roots move deep',
        'To remove all earthworms',
        'To dry out the field completely',
      ],
      correctIndex: 1,
      explanation:
          'Traditional wooden ploughing gently loosens soil so roots can breathe and rainwater soaks in easily.',
    ),
    QuizQuestion(
      id: 'q7',
      question: 'Which day of Pongal is dedicated to honoring cows and bulls that help farmers?',
      options: ['Bhogi Pongal', 'Thai Pongal', 'Mattu Pongal', 'Kaanum Pongal'],
      correctIndex: 2,
      explanation:
          'Mattu Pongal celebrates cattle with baths, flower garlands, and sweet Pongal to thank them for their help.',
    ),
    QuizQuestion(
      id: 'q8',
      question: 'What is winnowing during traditional harvesting?',
      options: [
        'Planting seeds in wet soil',
        'Watering crops with bamboo pipes',
        'Using the wind to separate heavy grains from light husks',
        'Ploughing the land with oxen',
      ],
      correctIndex: 2,
      explanation:
          'When grain is poured in a light breeze, heavy seeds fall straight down while light husks blow away.',
    ),
  ];
}
