import '../models/gunpla.dart';


final List<Gunpla> gunplaList = [


  Gunpla(

    id:1,

    name:"Moving Out 2",

    grade:"MG",

    imagePaths:[
      "assets/images/gp01/cover01.jpg"
    ],

    status:"Assembled",

    price:900,

    purchaseDate:DateTime(2023,1,15),

    assembledDate:DateTime(2023,2,10),

  ),



  Gunpla(

    id:2,

    name:"VALORANT",

    grade:"MG",

    imagePaths:[
      "assets/images/gp02/cover02.jpg"
    ],

    status:"Unassembled",

    price:0,

    purchaseDate:DateTime(2023,1,15),

    assembledDate:null,

  ),




  Gunpla(

    id:3,

    name:"Pubg/Minecraft",

    grade:"MG",

    imagePaths:[

      "assets/images/gp03/cover03.jpg",

      "assets/images/gp03/cover031.jpg"

    ],

    status:"Assembled",

    price:0,

    purchaseDate:DateTime(2023,1,15),

    assembledDate:DateTime(2023,2,10),

  ),


];