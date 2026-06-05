//
//  ModelView.swift
//  CovidXrayApp
//
//  Created by Yiğithan Özdemir on 23.05.2026.
//
import SwiftUI

struct ModelView: View {

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {

                    Text("Model ve Eğitim Yapısı")
                        .font(.title.bold())

                    section("Model Tipi", "Artificial Neural Network (ANN) yani Yapay Sinir Ağı kullanılmıştır.")

                    section("Model Doğruluğu", "Model test verileri üzerinde %83.61 doğruluk oranı elde etmiştir. Test sürecinde toplam 4143 görüntü kullanılmıştır.")

                    section("Epoch", "50")
                    section("Batch Size", "64")
                    section("Optimizer", "Adam")
                    Text("Sonuç Grafikleri")
                        .font(.title2.bold())
                        .padding(.top, 8)

                    graphImage(title: "Accuracy Grafiği", imageName: "accuracy")
                    graphImage(title: "Loss Grafiği", imageName: "loss")
                    graphImage(title: "Confusion Matrix", imageName: "confusion_matrix")
                    graphImage(title: "ROC Eğrisi", imageName: "roc_curve")
                }
                .padding()
            }
            .navigationTitle("Model")
        }
    }

    private func section(_ title: String, _ text: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)

            Text(text)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.gray.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private func graphImage(title: String, imageName: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)

            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .padding()
        .background(Color.gray.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}
