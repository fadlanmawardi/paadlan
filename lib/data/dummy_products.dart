// import 'package:smk_product_app/models/product.dart';

// List<Product> dummyProducts = [
//   Product(
//     id: "p1",
//     name: "Keyboard Mechanical Aurora",
//     category: "Aksesoris",
//     price: 349000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1756694938596-11bfcba02584?q=80&w=1974&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.6,
//     description:
//         "Keyboard mechanical dengan switch empuk, backlight RGB, dan build quality kokoh. Cocok untuk coding dan gaming, nyaman dipakai lama.",
//   ),
//   Product(
//     id: "p2",
//     name: "Mouse Wireless Pro",
//     category: "Aksesoris",
//     price: 179000,
//     imageUrl:
//         "https://media.istockphoto.com/id/146066331/id/foto/raton.webp?a=1&b=1&s=612x612&w=0&k=20&c=FdxXJpxRPwdW1isKdbZ3wxTpLomSsg3i1Hk3FOICqyE=",
//     rating: 4.4,
//     description:
//         "Mouse wireless responsif dengan baterai awet, nyaman digenggam, dan sensor stabil. Pas untuk tugas sekolah dan editing ringan.",
//   ),
//   Product(
//     id: "p3",
//     name: "Headset Studio Mic",
//     category: "Audio",
//     price: 399000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1766052631095-c16328022120?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.5,
//     description:
//         "Headset dengan mikrofon jernih untuk meeting dan presentasi. Suara detail, bantalan nyaman untuk pemakaian panjang.",
//   ),
//   Product(
//     id: "p4",
//     name: "Laptop ASUS TUF Gaming",
//     category: "Storage",
//     price: 11590000,
//     imageUrl:
//         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUtJUisXweqMC7IMmruej4NfnqfiGdhrTRiQ&s",
//     rating: 4.2,
//     description:
//         "Laptop ASUS TUF Gaming dengan performa tinggi untuk gaming dan produktivitasd.",
//   ),
//   Product(
//     id: "p5",
//     name: "Monitor 24\" IPS Coding",
//     category: "Komputer",
//     price: 1599000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1593640408182-31c70c8268f5?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8bW9uaXRvcnxlbnwwfHwwfHx8MA%3D%3D",
//     rating: 4.7,
//     description:
//         "Monitor IPS 24 inci dengan warna akurat dan sudut pandang luas. Nyaman untuk coding dan belajar berjam-jam.",
//   ),
//   Product(
//     id: "p6",
//     name: "Laptop Stand Aluminum",
//     category: "Komputer",
//     price: 129000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1531297484001-80022131f5a1?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGxhcHRvcHxlbnwwfHwwfHx8MA%3D%3D",
//     rating: 4.3,
//     description:
//         "Stand laptop berbahan aluminum yang kuat dan stabil. Membantu posisi layar sejajar mata, membuat duduk lebih nyaman.",
//   ),
//   Product(
//     id: "p7",
//     name: "Nike Air Jordan High",
//     category: "Sepatu",
//     price: 2500000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1726200336724-d5b42ab4927b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.8,
//     description: "Sepatu Nike Air Jordan premium dengan desain klasik.",
//   ),
//   Product(
//     id: "p8",
//     name: "Adidas Ultraboost 22",
//     category: "Sepatu",
//     price: 2200000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1620794341491-76be6eeb6946?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8YWRpZGFzfGVufDB8fDB8fHww",
//     rating: 4.5,
//     description:
//         "Sepatu lari Adidas Ultraboost dengan bantalan responsif dan desain stylish.",
//   ),
//   Product(
//     id: "p9",
//     name: "Stone Island",
//     category: "Jaket",
//     price: 2200000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1657981190914-e7bc1cba612e?q=80&w=928&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.2,
//     description:
//         "jaket stone island dengan bantalan responsif dan desain stylish.",
//   ),
//   Product(
//     id: "p10",
//     name: "Legion",
//     category: "computer",
//     price: 1000000000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1745595820691-595a31dbae87?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fGxhcHRvcCUyMGxlZ2lvbnxlbnwwfHwwfHx8MA%3D%3D",
//     rating: 5.0,
//     description:
//         "Laptop Legion dengan performa tinggi untuk gaming dan produktivitas.",
//   ),
// ];
