//
//  ViewController.swift
//  Дз29.10-First
//
//  Created by Анна Швайко on 29.10.25.
//
//... Функция Random - самостоятельно, найти и изучить применение
//• Игрушка для котиков - появление разноцветного кружочка, по тапу исчезает и появляется в новом месте (кодом)
//• По нажатию кнопки экран заполняется разноцветными квадратами с фиксированной стороной. Квадраты не пересекаются
//• На экране кружок по центру. Четыре кнопки - вверх, вниз, вправо, влево. При нажатии кнопки кружок перемещается на фиксированное расстояние. За края экрана не выходит, на кнопки не налезает


import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var mainButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        mainButton.frame = CGRect(x: 100, y: 100, width: 100, height: 100)
        mainButton.backgroundColor = UIColor.red
        mainButton.layer.cornerRadius = mainButton.frame.height / 2
       
    }

    @IBAction func mainButtonPressed(_ sender: UIButton) {
        let mainButtonWidth = mainButton.frame.width
        let mainButtonHeight = mainButton.frame.height
        let screenWidth = self.view.frame.width
        let screenHeight = self.view.frame.height
        
        let placeX = CGFloat.random(in: 0...(screenWidth - mainButtonWidth))
        let placeY = CGFloat.random(in: 0...(screenHeight - mainButtonHeight))
        
        self.mainButton.frame.origin.x = placeX
        self.mainButton.frame.origin.y = placeY
        
        let colors: [UIColor] = [.blue, .green, .red, .orange,.brown,.darkGray, .black, .yellow, .purple]
           mainButton.backgroundColor = colors.randomElement()
        
    }
    
}

