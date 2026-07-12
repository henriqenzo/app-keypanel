//
//  LoopingVideoPlayerView.swift
//  Aquiles
//
//  Created by Késia Silva Viana on 12/07/26.
//
//

import SwiftUI
import AVFoundation
import AVKit

struct LoopingVideoPlayerView: NSViewRepresentable {

    /// Nome do arquivo de vídeo no bundle, sem extensão
    let videoName: String
    let videoExtension: String = "mov"

    func makeNSView(context: Context) -> LoopingPlayerNSView {
        LoopingPlayerNSView(videoName: videoName, videoExtension: videoExtension)
    }

    func updateNSView(_ nsView: LoopingPlayerNSView, context: Context) {
        // Nada a atualizar aqui: a troca de vídeo acontece recriando a view (via .id na SwiftUI),
        // não reaproveitando a mesma instância.
    }
}

/// NSView que hospeda o AVPlayerLayer e mantém o AVPlayerLooper vivo.
final class LoopingPlayerNSView: NSView {

    private var queuePlayer: AVQueuePlayer?
    private var playerLooper: AVPlayerLooper?
    private var playerLayer: AVPlayerLayer?

    init(videoName: String, videoExtension: String) {
        super.init(frame: .zero)
        wantsLayer = true
        setupPlayer(videoName: videoName, videoExtension: videoExtension)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    private func setupPlayer(videoName: String, videoExtension: String) {
        guard let url = Bundle.main.url(forResource: videoName, withExtension: videoExtension) else {
            #if DEBUG
            print("⚠️ Vídeo '\(videoName).\(videoExtension)' não encontrado no bundle.")
            #endif
            return
        }

        let item = AVPlayerItem(url: url)
        let player = AVQueuePlayer()
        player.isMuted = true
        player.actionAtItemEnd = .none

        let looper = AVPlayerLooper(player: player, templateItem: item)

        let layer = AVPlayerLayer(player: player)
        layer.videoGravity = .resizeAspectFill
        layer.frame = bounds
        self.layer?.addSublayer(layer)

        self.queuePlayer = player
        self.playerLooper = looper
        self.playerLayer = layer

        player.play()
    }

    override func layout() {
        super.layout()
        playerLayer?.frame = bounds
    }

    deinit {
        queuePlayer?.pause()
        playerLooper?.disableLooping()
    }
}
