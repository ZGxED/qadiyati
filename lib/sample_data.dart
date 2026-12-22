import 'models/product.dart';

/// Cities and towns in Gaza. Each one is a stamp in the heritage passport.
const gazaCities = [
  'Gaza City',
  'Jabalia',
  'Beit Lahia',
  'Deir al-Balah',
  'Khan Younis',
  'Rafah',
];

const sampleCategories = ['Clothing', 'Keffiyehs', 'Accessories', 'Bags', 'Art'];

/// Sample catalog. The admin uploads it to Firestore once; the app reads Firestore.
const sampleProducts = [
  Product(
    id: 'classic-keffiyeh',
    name: 'Classic Keffiyeh',
    price: 350,
    description: 'Soft black and white cotton scarf with tassels.',
    story:
        'Palestinian farmers wore the keffiyeh to protect themselves from sun and '
        'dust. During the 1936-1939 revolt it became a national symbol.',
    image: 'assets/products/keffiyeh.png',
    category: 'Keffiyehs',
    city: 'Gaza City',
  ),
  Product(
    id: 'red-keffiyeh',
    name: 'Red Keffiyeh',
    price: 350,
    description: 'Red and white cotton scarf with tassels.',
    story:
        'The keffiyeh is woven in more than one color. Whatever the color, many '
        'people wear it today to show solidarity with Palestinians.',
    image: 'assets/products/keffiyeh_red.png',
    category: 'Keffiyehs',
    city: 'Rafah',
  ),
  Product(
    id: 'gaza-tshirt',
    name: 'Gaza in My Heart T-Shirt',
    price: 300,
    description: 'Olive cotton T-shirt with a simple heart print.',
    story:
        'A simple message for the families of Gaza who lost homes and loved ones '
        'in the war: you are not forgotten.',
    image: 'assets/products/tshirt.png',
    category: 'Clothing',
    city: 'Jabalia',
  ),
  Product(
    id: 'tatreez-hoodie',
    name: 'Tatreez Hoodie',
    price: 650,
    description: 'Warm black hoodie with a red embroidery-style pattern.',
    story:
        'Tatreez is traditional Palestinian embroidery, passed down through '
        'families. UNESCO added it to its intangible heritage list in 2021.',
    image: 'assets/products/hoodie.png',
    category: 'Clothing',
    city: 'Khan Younis',
  ),
  Product(
    id: 'olive-bracelet',
    name: 'Olive Branch Bracelet',
    price: 120,
    description: 'Adjustable cord bracelet with an olive leaf charm.',
    story:
        'Olive trees live for generations. For Palestinians they stand for '
        'patience and a deep connection to the land.',
    image: 'assets/products/bracelet.png',
    category: 'Accessories',
    city: 'Deir al-Balah',
  ),
  Product(
    id: 'watermelon-pin',
    name: 'Watermelon Pin',
    price: 80,
    description: 'Small enamel pin for a bag or jacket.',
    story:
        'A cut watermelon shows red, green, black and white: the colors of the '
        'Palestinian flag. That made it a symbol of solidarity.',
    image: 'assets/products/pin.png',
    category: 'Accessories',
    city: 'Beit Lahia',
  ),
  Product(
    id: 'tatreez-tote',
    name: 'Tatreez Tote Bag',
    price: 220,
    description: 'Strong canvas bag with a red embroidery-style pattern.',
    story:
        'Embroidery patterns once differed from one area to another, so a dress '
        'could tell people where a woman came from.',
    image: 'assets/products/tote.png',
    category: 'Bags',
    city: 'Khan Younis',
  ),
  Product(
    id: 'woven-bag',
    name: 'Woven Stripe Bag',
    price: 280,
    description: 'Shoulder bag with colorful woven-style stripes.',
    story:
        'Inspired by Majdalawi weaving. Weavers displaced from al-Majdal in 1948 '
        'brought their craft with them to Gaza.',
    image: 'assets/products/woven_bag.png',
    category: 'Bags',
    city: 'Jabalia',
  ),
  Product(
    id: 'gaza-sea-print',
    name: 'Gaza Sea Print',
    price: 180,
    description: 'Art print of the sun setting over the sea.',
    story:
        'Gaza lies on the Mediterranean. For its people, the sea has long meant '
        'work, food and a place for families to rest.',
    image: 'assets/products/sea_print.png',
    category: 'Art',
    city: 'Gaza City',
  ),
  Product(
    id: 'date-palm-print',
    name: 'Date Palm Print',
    price: 180,
    description: 'Art print of palm trees in warm colors.',
    story:
        'Deir al-Balah is named after its date palms, which have grown around the '
        'town for centuries.',
    image: 'assets/products/palm_print.png',
    category: 'Art',
    city: 'Deir al-Balah',
  ),
];
