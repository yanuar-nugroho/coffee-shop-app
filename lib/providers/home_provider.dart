import 'package:appshop/models/product_models.dart';
import 'package:flutter/foundation.dart';

class HomeProvider extends ChangeNotifier {
  List<Product> _products = [
    Product(
        code: "AYM123",
        description:
            "Nostrud cupidatat excepteur et qui incididunt nulla ea mollit. Cupidatat deserunt qui eu culpa esse elit duis. Nostrud ipsum nisi ut in laborum cillum nulla eu ut culpa pariatur. Non laboris sit consequat occaecat. Pariatur laborum ipsum eiusmod enim adipisicing enim nostrud ut reprehenderit eiusmod aliquip voluptate officia deserunt. Occaecat eu adipisicing eu reprehenderit occaecat nisi ut velit veniam dolore velit aute minim enim. In Lorem esse ad non culpa elit occaecat occaecat amet ut nostrud velit cillum velit.",
        img:
            "https://asset-a.grid.id/crop/0x0:0x0/700x465/photo/grid/original/145580_ayam.gif",
        name: "Daging Ayam Super",
        price: "13000"),
    Product(
        code: "BBQ123",
        description:
            "Nostrud cupidatat excepteur et qui incididunt nulla ea mollit. Cupidatat deserunt qui eu culpa esse elit duis. Nostrud ipsum nisi ut in laborum cillum nulla eu ut culpa pariatur. Non laboris sit consequat occaecat. Pariatur laborum ipsum eiusmod enim adipisicing enim nostrud ut reprehenderit eiusmod aliquip voluptate officia deserunt. Occaecat eu adipisicing eu reprehenderit occaecat nisi ut velit veniam dolore velit aute minim enim. In Lorem esse ad non culpa elit occaecat occaecat amet ut nostrud velit cillum velit.",
        img:
            "https://cdns.klimg.com/merdeka.com/i/w/news/2019/04/20/1073841/content_images/670x335/20200731225310-1-ilustrasi-saus-bbq-002-tantri-setyorini.jpg",
        name: "Saus Barbeque",
        price: "5000"),
    Product(
        code: "SAPI123",
        description:
            "Nostrud cupidatat excepteur et qui incididunt nulla ea mollit. Cupidatat deserunt qui eu culpa esse elit duis. Nostrud ipsum nisi ut in laborum cillum nulla eu ut culpa pariatur. Non laboris sit consequat occaecat. Pariatur laborum ipsum eiusmod enim adipisicing enim nostrud ut reprehenderit eiusmod aliquip voluptate officia deserunt. Occaecat eu adipisicing eu reprehenderit occaecat nisi ut velit veniam dolore velit aute minim enim. In Lorem esse ad non culpa elit occaecat occaecat amet ut nostrud velit cillum velit.",
        img:
            "https://cdn1-production-images-kly.akamaized.net/lA6qLu1irMjT2OPAYtqnW-nvIfQ=/640x360/smart/filters:quality(75):strip_icc():format(jpeg)/kly-media-production/medias/3133148/original/027517900_1589942784-Raw_Fresh_Meat_With_Rosemary.jpg",
        name: "Daging Sapi",
        price: "30000"),
    Product(
        code: "KMBNG123",
        description:
            "Nostrud cupidatat excepteur et qui incididunt nulla ea mollit. Cupidatat deserunt qui eu culpa esse elit duis. Nostrud ipsum nisi ut in laborum cillum nulla eu ut culpa pariatur. Non laboris sit consequat occaecat. Pariatur laborum ipsum eiusmod enim adipisicing enim nostrud ut reprehenderit eiusmod aliquip voluptate officia deserunt. Occaecat eu adipisicing eu reprehenderit occaecat nisi ut velit veniam dolore velit aute minim enim. In Lorem esse ad non culpa elit occaecat occaecat amet ut nostrud velit cillum velit.",
        img:
            "https://mmc.tirto.id/image/otf/500x0/2017/08/30/Ilustrasi-daging-kambing--ISTOCK_ratio-16x9.jpg",
        name: "Daging Kambing",
        price: "23000"),
    Product(
        code: "JMR123",
        description:
            "Nostrud cupidatat excepteur et qui incididunt nulla ea mollit. Cupidatat deserunt qui eu culpa esse elit duis. Nostrud ipsum nisi ut in laborum cillum nulla eu ut culpa pariatur. Non laboris sit consequat occaecat. Pariatur laborum ipsum eiusmod enim adipisicing enim nostrud ut reprehenderit eiusmod aliquip voluptate officia deserunt. Occaecat eu adipisicing eu reprehenderit occaecat nisi ut velit veniam dolore velit aute minim enim. In Lorem esse ad non culpa elit occaecat occaecat amet ut nostrud velit cillum velit.",
        img:
            "https://cdn.idntimes.com/content-images/community/2019/05/mushrooms-gettyimages-90d7aa13536de2cae696248ebce61dd1_600x400.jpg",
        name: "Aneka Macam Jamur",
        price: "10000"),
    Product(
        code: "KMBNG125",
        description:
            "Nostrud cupidatat excepteur et qui incididunt nulla ea mollit. Cupidatat deserunt qui eu culpa esse elit duis. Nostrud ipsum nisi ut in laborum cillum nulla eu ut culpa pariatur. Non laboris sit consequat occaecat. Pariatur laborum ipsum eiusmod enim adipisicing enim nostrud ut reprehenderit eiusmod aliquip voluptate officia deserunt. Occaecat eu adipisicing eu reprehenderit occaecat nisi ut velit veniam dolore velit aute minim enim. In Lorem esse ad non culpa elit occaecat occaecat amet ut nostrud velit cillum velit.",
        img:
            "https://s2.bukalapak.com/img/7738053331/large/IGA_KAMBING_SEGAR___FRESH_LAMB_RIBS.jpg",
        name: "Iga Kambing Segar",
        price: "40000"),
  ];
  List<Product> get product {
    return [..._products];
  }

  addProduct() {}
}
