//
//  DetailView.swift
//  Bookworm
//
//  Created by Juanjo on 10/06/2026.
//

import SwiftUI
import SwiftData

struct DetailView: View {
    
    var book: Book
    @State private var showingDeleteAlert = false
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            ZStack(alignment: .bottomTrailing) {
                Image(book.genre)
                    .resizable()
                    .scaledToFit()
                Text(book.genre.uppercased())
                    .fontWeight(.black)
                    .padding(8)
                    .foregroundStyle(.white)
                    .background(Color.black.opacity(0.75))
                    .clipShape(.capsule)
                    .offset(x: -5, y: -5)
                
            }
            Text(book.author)
                .font(.title)
                .foregroundStyle(.secondary)

            Text(book.review)
                .padding()

            RatingView(rating: .constant(book.rating))
                .font(.largeTitle)
            
            Text(book.date, style: .date)
        }
        .toolbar() {
            ToolbarItem(placement:.topBarTrailing) {
                Button(role:.destructive) {
                    showingDeleteAlert = true
                }
            }
        }
        .alert("Delete book", isPresented: $showingDeleteAlert) {
            Button("Delete", role:.destructive, action: deleteBook)
            Button("Cancel", role:.cancel) {}
        } message: {
            Text("Are you sure?")
        }
        .navigationTitle(book.title)
        .navigationBarTitleDisplayMode(.inline)
        .scrollBounceBehavior(.basedOnSize)
    }
    func deleteBook() {
        modelContext.delete(book)
        dismiss()
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Book.self, configurations: config)
        
        let example = Book(title: "Harry Potter", author: "J.K.Rawling", genre: "Fantasy", review: "No hay review", rating: 5)
         return DetailView(book: example)
            .modelContainer(container)
    } catch {
         return Text("Failed to create preview:  \(error.localizedDescription)")
    }
}
