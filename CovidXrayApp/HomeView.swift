//
//  HomeView.swift
//  CovidXrayApp
//
//  Created by Yiğithan Özdemir on 23.05.2026.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    Image(systemName: "lungs.fill")
                        .font(.system(size: 72))
                        .foregroundStyle(.red)

                    Text("COVID X-Ray")
                        .font(.largeTitle.bold())

                    Text("Göğüs röntgeni görüntülerini analiz ederek COVID / NORMAL tahmini yapan yapay zeka destekli mobil uygulama.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    VStack(spacing: 14) {
                        infoCard(title: "Model Tipi", value: "ANN")
                        infoCard(title: "Sınıflar", value: "COVID / NORMAL")
                        infoCard(title: "Giriş Boyutu", value: "64 × 64")
                        infoCard(title: "Platform", value: "SwiftUI + Flask API")
                    }
                }
                .padding()
            }
            .navigationTitle("Ana Sayfa")
        }
    }

    private func infoCard(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .bold()
        }
        .padding()
        .background(Color.gray.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}
