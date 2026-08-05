# BolinhaC08 — Jogo simples para teste de ML de hand gestures

![iOS](https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white)
![Swift](https://img.shields.io/badge/Swift-FA7343?style=for-the-badge&logo=swift&logoColor=white)
![SpriteKit](https://img.shields.io/badge/SpriteKit-66CCFF?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Estudo%20%2F%20Demo-success?style=for-the-badge)

Projeto criado como um jogo simples em SpriteKit para testar reconhecimento de gestos manuais (hand gestures) no contexto do Challenge 08 da Apple Developer Academy.

---

## Visão geral
O app é um pequeno jogo de plataforma/sprite em que uma bola (SKShapeNode) se move horizontalmente e pula, com um "target/door" como objetivo. O movimento pode ser controlado por botões na tela e também por um componente de reconhecimento de gestos (via um controller importado do módulo `Grupo05`) que atualiza um label e dispara ações conforme o gesto detectado (ex.: "aberta" / "fechada").

As peças principais observadas no repositório:
- GameScene.swift — cena SpriteKit com física, bola, chão e lógica de pulo/movimento.
- GameViewController.swift — configura a SKView, botões de controle (esquerda/direita/pular) e integra um ARViewController (do módulo Grupo05) que fornece atualizações via callback onLabelUpdate.
- AppDelegate.swift — ponto de entrada do app.
- GameScene.sks / Actions.sks — recursos de cena do SpriteKit.
- Assets.xcassets e Base.lproj — assets e localizações.

---

## Comportamento detectado (do código)
- A cena usa física (categories para ball e ground), permite pular ao tocar o chão e aplica velocidade horizontal quando os botões are acionados.
- GameViewController adiciona três botões na UI: esquerda, direita e pular.
- Há integração com um ARViewController (importado do módulo `Grupo05`) que chama um closure onLabelUpdate com uma string; o código responde a "aberta" e "fechada" para simular pressionamento dos botões de direção.

---

## Dependências e observações importantes
- O projeto referencia o módulo `Grupo05` (import Grupo05). Certifique-se de que esse framework/package está disponível (por exemplo como submodule, framework local ou SPM/CocoaPod) antes de compilar.
- O reconhecimento de gestos e a integração AR vêm desse módulo externo — verifique a origem/instalação do `Grupo05` para que o AR/ML funcione.
- Se for usar a câmera/AR, confirme permissões (NSCameraUsageDescription) no Info.plist ao testar em dispositivo físico.

---

## Requisitos e execução
- Abrir o projeto no Xcode (versão compatível com o código presente).
- Resolver/instalar a dependência do módulo `Grupo05`.
- Selecionar o target/scheme e executar em simulador ou dispositivo.
  - Observação: funcionalidades de AR/ML normalmente requerem dispositivo físico com câmera para testes reais.

---

## Estrutura (arquivos principais)
- AppDelegate.swift
- GameViewController.swift
- GameScene.swift
- GameScene.sks
- Actions.sks
- Assets.xcassets
- Base.lproj
- README.md (este)

---

Status: Rascunho / material de estudo e demonstração.  

---
