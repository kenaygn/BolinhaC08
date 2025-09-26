//
//  GameViewController.swift
//  BolinhaC08
//
//  Created by Kenay on 25/09/25.
//


import UIKit
import SpriteKit
import GameplayKit
import Grupo05

class GameViewController: UIViewController {
    
    var skView: SKView! { view as? SKView }
    var scene: GameScene!
    private var arVC: ARViewController!
    private let label = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        scene = GameScene(size: view.bounds.size)
        scene.scaleMode = .resizeFill
        skView?.presentScene(scene)

        setupControls()
        
        // Configura o UILabel
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        label.textColor = .black
        view.addSubview(label)
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50)
        ])
        
        // Instancia o ARViewController
        arVC = ARViewController(
            cameraFrame: CGRect(x: 0, y: 0, width: 100, height: 100),
            isCameraVisible: true
        )
        
        // Define o callback para atualizar o UILabel
        arVC.onLabelUpdate = { [weak self] newText in
            guard let self else { return }
            
            DispatchQueue.main.async {
                print("mudando a strind\(newText)")
                self.label.text = newText
                
                if newText == "aberta" {
                    self.leftButtonUp()
                    self.rightButtonDown()
                    print("botao aberto")
                }else if newText == "fechada" {
                    self.rightButtonUp()
                    self.leftButtonDown()
                    print("botao fechado")
                }else{
                    print("nenhum dos dois")
                    self.rightButtonUp()
                    self.leftButtonUp()
                }
            }
        }
        
        // Adiciona o ARViewController como child
        addChild(arVC)
        view.insertSubview(arVC.view, at: 0) // atrás do label
        arVC.didMove(toParent: self)
        
    }

    private func setupControls() {
        // Botão pular
        let jumpButton = UIButton(type: .system)
        jumpButton.setTitle("⬆️", for: .normal)
        jumpButton.titleLabel?.font = UIFont.systemFont(ofSize: 36)
        jumpButton.addTarget(self, action: #selector(jumpPressed), for: .touchDown)
        jumpButton.frame = CGRect(x: view.bounds.maxX - 80, y: view.bounds.maxY - 100, width: 60, height: 60)
        jumpButton.backgroundColor = .systemBlue
        jumpButton.layer.cornerRadius = 30
        view.addSubview(jumpButton)

        // Botão esquerda
        let leftButton = UIButton(type: .system)
        leftButton.setTitle("⬅️", for: .normal)
        leftButton.titleLabel?.font = UIFont.systemFont(ofSize: 36)
        leftButton.addTarget(self, action: #selector(leftButtonDown), for: .touchDown)
        leftButton.addTarget(self, action: #selector(leftButtonUp), for: .touchUpInside)
        leftButton.addTarget(self, action: #selector(leftButtonUp), for: .touchUpOutside)
        leftButton.frame = CGRect(x: 20, y: view.bounds.maxY - 100, width: 60, height: 60)
        leftButton.backgroundColor = .systemGray
        leftButton.layer.cornerRadius = 30
        view.addSubview(leftButton)

        // Botão direita
        let rightButton = UIButton(type: .system)
        rightButton.setTitle("➡️", for: .normal)
        rightButton.titleLabel?.font = UIFont.systemFont(ofSize: 36)
        rightButton.addTarget(self, action: #selector(rightButtonDown), for: .touchDown)
        rightButton.addTarget(self, action: #selector(rightButtonUp), for: .touchUpInside)
        rightButton.addTarget(self, action: #selector(rightButtonUp), for: .touchUpOutside)
        rightButton.frame = CGRect(x: 100, y: view.bounds.maxY - 100, width: 60, height: 60)
        rightButton.backgroundColor = .systemGray
        rightButton.layer.cornerRadius = 30
        view.addSubview(rightButton)
    }

    @objc func jumpPressed() {
        scene.jump()
    }

    // Ações do botão esquerdo
    @objc func leftButtonDown() {

        scene.isMovingLeft = true
    }

    @objc func leftButtonUp() {
        scene.isMovingLeft = false
    }

    // Ações do botão direito
    @objc func rightButtonDown() {
        scene.isMovingRight = true
    }

    @objc func rightButtonUp() {
        scene.isMovingRight = false
    }
}
