//
//  TechnologyView.swift
//  CovidXrayApp
//
//  Created by Yiğithan Özdemir on 23.05.2026.
//

import SwiftUI

struct TechnologyView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Veri Seti Detayları") {
                    row("Veri Seti", "COVID-19 Radiography Dataset")
                    row("Sınıflar", "COVID ve NORMAL")
                    row("COVID", "3616 görüntü")
                    row("NORMAL", "10192 görüntü")
                    row("Görüntü Tipi", "Göğüs röntgeni")
                }

                Section("Veri Ön İşleme") {
                    row("Gri Tonlama", "Görüntüler grayscale formatına çevrildi.")
                    row("Boyutlandırma", "Tüm görüntüler 64x64 boyutuna getirildi.")
                    row("Normalizasyon", "Piksel değerleri 0-1 aralığına indirildi.")
                }

                Section("Kaynakça") {
                    row("Veri Seti", "Kaggle COVID-19 Radiography Dataset")
                    row("Kütüphaneler", "TensorFlow, Keras, NumPy, Pillow, Flask")
                    row("Mobil", "SwiftUI, URLSession, PhotosUI")
                    row("Dağıtım", "Google Cloud Run")
                    row("Designed by", "Yiğithan Özdemir")
                }
            }
            .navigationTitle("Teknoloji")
        }
    }

    private func row(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).bold()
            Text(value).foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}
