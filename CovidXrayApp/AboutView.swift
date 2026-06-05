//
//  AboutView.swift
//  CovidXrayApp
//
//  Created by Yiğithan Özdemir on 23.05.2026.
//
import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Proje Hakkında")
                        .font(.title.bold())

                    card("Amaç", "Bu uygulamanın amacı, göğüs röntgeni görüntüsünü analiz ederek COVID veya NORMAL sınıfı için tahmin sonucu üretmektir.")

                    card("Problem Tanımı", "Çalışma, iki sınıflı görüntü sınıflandırma problemi olarak ele alınmıştır.")

                    card("Önem", "Hızlı ön değerlendirme sistemleri, sağlık alanında karar destek mekanizmalarına yardımcı olabilir.")

                    card("Uyarı", "Bu uygulama tıbbi tanı amacıyla kullanılmamalıdır. Sonuçlar yalnızca akademik proje kapsamında değerlendirilmelidir.")
                }
                .padding()
            }
            .navigationTitle("Hakkında")
        }
    }

    private func card(_ title: String, _ text: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline)
            Text(text).foregroundStyle(.secondary)
        }
        .padding()
        .background(Color.gray.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}
