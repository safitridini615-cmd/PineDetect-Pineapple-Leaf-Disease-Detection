class DataPistect {
  String name;
  String desks;
  String description;
  String imageAsset;
  List<String> ciri;
  List<String> solusi;

  DataPistect({
    required this.name,
    required this.desks,
    required this.description,
    required this.imageAsset,
    required this.ciri,
    required this.solusi,
  });
}

var dataPistectList = [
  DataPistect(
    name: 'Layu Mealybug',
    desks:
        'Disebabkan oleh virus Pineapple mealybug wilt-associated virus (PMWaV).',
    description:
        'Penyakit layu mealybug pada nanas disebabkan oleh virus Pineapple mealybug wilt-associated virus (PMWaV), yang ditularkan oleh kutu putih (mealybug) yang menyerang tanaman nanas. Kutu putih ini menghisap cairan tanaman dan mengeluarkan zat beracun yang menyebabkan tanaman layu dan mati. Gejala awal penyakit ini meliputi daun layu meskipun tanah lembab, berubah warna menjadi kuning atau coklat, pertumbuhan terhambat dan kerdil, daun baru tumbuh rapat dan abnormal, tanaman bisa mati dari pusatnya, dan terdapat kutu putih pada daun dan batang.',
    ciri: [
      'Daun nanas menjadi layu dan mengering, terutama pada bagian pangkal daun.',
      'Terdapat lapisan lilin putih atau kapas di sekitar batang dan daun yang terinfeksi.',
      'Pertumbuhan tanaman terhambat dan buah menjadi kerdil atau tidak berkembang dengan baik.',
      'Pada serangan berat, seluruh tanaman bisa mengering dan mati.'
    ],
    solusi: [
      'Gunakan bibit atau anakan nanas yang bebas dari kutu kerak.',
      'Lakukan pemantauan rutin dan segera lakukan pengendalian jika ditemukan serangan kutu kerak.',
      'Lakukan sanitasi kebun dengan membuang tanaman yang terinfeksi parah.',
      'Gunakan insektisida hayati atau insektisida kimia yang dianjurkan untuk mengendalikan kutu kerak.'
    ],
    imageAsset: 'assets/images/layu.jpeg',
  ),
  DataPistect(
    name: 'Bercak Daun',
    desks:
        'Disebabkan oleh berbagai jenis jamur, seperti Curvularia lunata, Colletotrichum musae, dan Pestalotiopsis sp..',
    description:
        'Penyakit bercak daun pada nanas disebabkan oleh berbagai jenis jamur, seperti Curvularia lunata, Colletotrichum musae, dan Pestalotiopsis sp.. Jamur ini menyerang daun nanas dan menyebabkan munculnya bercak daun berwarna coklat, kuning, atau abu-abu. Bercak daun dapat memiliki berbagai bentuk dan ukuran, dari kecil dan bulat hingga besar dan tidak beraturan. Pada kasus yang parah, penyakit ini dapat menyerang seluruh tanaman dan menyebabkan penurunan hasil panen.',
    imageAsset: 'assets/images/bercak.jpeg',
    ciri: [
      'Munculnya bercak-bercak coklat atau hitam pada daun nanas.',
      'Bercak bisa melebar dan menyatu, menyebabkan daun menjadi kering dan mati.',
      'Pada serangan berat, seluruh daun bisa mengering dan tanaman menjadi kerdil.',
      'Buah menjadi kecil dan kualitasnya menurun.'
    ],
    solusi: [
      'Gunakan bibit atau anakan nanas yang sehat dan bebas dari penyakit.',
      'Lakukan sanitasi kebun dengan membuang daun atau tanaman yang terinfeksi.',
      'Lakukan rotasi tanaman untuk memutus siklus hidup patogen.',
      'Aplikasikan fungisida yang dianjurkan secara berkala untuk mencegah penyebaran penyakit.'
    ],
  ),
];
