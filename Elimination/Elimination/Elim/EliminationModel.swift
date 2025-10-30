//
//  ViewController.swift
//  Elimination
//
//  Created by Zhao on 2025/10/22.
//

import UIKit

struct EliminationModel {
    var elimImage: UIImage
    var elimType: String?
    var elimInt: Int? //麻将的大小
}

//
let elimTypeAdd = "add"
let elimTypeZero = "up"


//选择该图片会一次增加两张麻将图片
let eliminaAdd = EliminationModel(elimImage: UIImage(named: "aa")!, elimType: elimTypeAdd)


//选择这两张图片会一次消除所有的图片
let eliminaZero0 = EliminationModel(elimImage: UIImage(named: "bb")!, elimType: elimTypeZero)
let eliminaZero1 = EliminationModel(elimImage: UIImage(named: "cc")!, elimType: elimTypeZero)

//麻将图片
let eliTongg1 = EliminationModel(elimImage: UIImage(named: "tooong 1")!,elimInt:1)
let eliTongg3 = EliminationModel(elimImage: UIImage(named: "tooong 3")!,elimInt:3)
let eliTongg4 = EliminationModel(elimImage: UIImage(named: "tooong 4")!,elimInt:4)
let eliTongg5 = EliminationModel(elimImage: UIImage(named: "tooong 5")!,elimInt:5)
let eliTongg6 = EliminationModel(elimImage: UIImage(named: "tooong 6")!,elimInt:6)
let eliTongg7 = EliminationModel(elimImage: UIImage(named: "tooong 7")!,elimInt:7)
let eliTongg8 = EliminationModel(elimImage: UIImage(named: "tooong 8")!,elimInt:8)
let eliTongg9 = EliminationModel(elimImage: UIImage(named: "tooong 9")!,elimInt:9)



let eliTiiao1 = EliminationModel(elimImage: UIImage(named: "tiiiao 1")!,elimInt:1)
let eliTiiao3 = EliminationModel(elimImage: UIImage(named: "tiiiao 3")!,elimInt:3)
let eliTiiao4 = EliminationModel(elimImage: UIImage(named: "tiiiao 4")!,elimInt:4)
let eliTiiao5 = EliminationModel(elimImage: UIImage(named: "tiiiao 5")!,elimInt:5)
let eliTiiao6 = EliminationModel(elimImage: UIImage(named: "tiiiao 6")!,elimInt:6)
let eliTiiao7 = EliminationModel(elimImage: UIImage(named: "tiiiao 7")!,elimInt:7)
let eliTiiao8 = EliminationModel(elimImage: UIImage(named: "tiiiao 8")!,elimInt:8)
let eliTiiao9 = EliminationModel(elimImage: UIImage(named: "tiiiao 9")!,elimInt:9)



let eliWaaan1 = EliminationModel(elimImage: UIImage(named: "waaan 1")!,elimInt:1)
let eliWaaan2 = EliminationModel(elimImage: UIImage(named: "waaan 2")!,elimInt:2)
let eliWaaan3 = EliminationModel(elimImage: UIImage(named: "waaan 3")!,elimInt:3)
let eliWaaan4 = EliminationModel(elimImage: UIImage(named: "waaan 4")!,elimInt:4)
let eliWaaan5 = EliminationModel(elimImage: UIImage(named: "waaan 5")!,elimInt:5)
let eliWaaan6 = EliminationModel(elimImage: UIImage(named: "waaan 6")!,elimInt:6)
let eliWaaan7 = EliminationModel(elimImage: UIImage(named: "waaan 7")!,elimInt:7)
let eliWaaan8 = EliminationModel(elimImage: UIImage(named: "waaan 8")!,elimInt:8)
let eliWaaan9 = EliminationModel(elimImage: UIImage(named: "waaan 9")!,elimInt:9)


