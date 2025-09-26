//
//  GameScene.swift
//  BolinhaC08
//
//  Created by Kenay on 25/09/25.
//
//  BolinhaC08/GameScene.swift

import SpriteKit
import GameplayKit

// Estrutura para organizar as categorias de física
struct PhysicsCategory {
    static let none: UInt32 = 0
    static let ball: UInt32 = 0b1 // 1
    static let ground: UInt32 = 0b10 // 2
}

class GameScene: SKScene, SKPhysicsContactDelegate {
    private var ball: SKShapeNode!
    private var ground: SKNode!
    private var canJump = true
    private let moveSpeed: CGFloat = 200.0

    // Variáveis públicas para controlar o movimento a partir do GameViewController
    var isMovingLeft = false
    var isMovingRight = false

    override func didMove(to view: SKView) {
        backgroundColor = .white
        physicsWorld.gravity = CGVector(dx: 0, dy: -9.8)
        // Definir esta classe como o delegado para contatos de física
        physicsWorld.contactDelegate = self

        // ground
        ground = SKNode()
        ground.position = CGPoint(x: frame.midX, y: 50)
        let groundBody = SKPhysicsBody(rectangleOf: CGSize(width: frame.width, height: 100))
        groundBody.isDynamic = false
        ground.physicsBody = groundBody
        // Configurar a física do chão
        ground.physicsBody?.categoryBitMask = PhysicsCategory.ground
        addChild(ground)

        // ball
        let radius: CGFloat = 28
        ball = SKShapeNode(circleOfRadius: radius)
        ball.fillColor = .systemBlue
        ball.position = CGPoint(x: frame.midX, y: frame.midY)
        ball.physicsBody = SKPhysicsBody(circleOfRadius: radius)
        ball.physicsBody?.restitution = 0.0
        ball.physicsBody?.friction = 0.3
        ball.physicsBody?.linearDamping = 0.1
        ball.physicsBody?.allowsRotation = false
        // Configurar a física da bola
        ball.physicsBody?.categoryBitMask = PhysicsCategory.ball
        ball.physicsBody?.contactTestBitMask = PhysicsCategory.ground // Notificar quando tocar no chão
        addChild(ball)

        // door (target)
        let door = SKSpriteNode(color: .systemGreen, size: CGSize(width: 60, height: 120))
        door.position = CGPoint(x: frame.maxX - 80, y: 140)
        door.name = "door"
        addChild(door)
    }

    // O método update é chamado a cada quadro (frame)
    override func update(_ currentTime: TimeInterval) {
        // Verifica o estado das variáveis e aplica a velocidade
        if isMovingLeft {
            ball.physicsBody?.velocity.dx = -moveSpeed
        } else if isMovingRight {
            ball.physicsBody?.velocity.dx = moveSpeed
        } else {
            // Se nenhum botão de direção está pressionado, para o movimento horizontal
            ball.physicsBody?.velocity.dx = 0
        }
    }

    func jump() {
        guard canJump else { return }
        canJump = false
        ball.physicsBody?.applyImpulse(CGVector(dx: 0, dy: 100))
    }

    // Esta função agora será chamada corretamente
    func didBegin(_ contact: SKPhysicsContact) {
        // Organiza os corpos de contato para garantir a ordem
        let firstBody, secondBody: SKPhysicsBody
        if contact.bodyA.categoryBitMask < contact.bodyB.categoryBitMask {
            firstBody = contact.bodyA
            secondBody = contact.bodyB
        } else {
            firstBody = contact.bodyB
            secondBody = contact.bodyA
        }

        // Verifica se a bola (firstBody) colidiu com o chão (secondBody)
        if firstBody.categoryBitMask == PhysicsCategory.ball && secondBody.categoryBitMask == PhysicsCategory.ground {
            canJump = true
        }
    }
}
