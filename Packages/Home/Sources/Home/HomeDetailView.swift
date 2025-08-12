import SwiftUI
import CommonUI

@MainActor
public struct HomeDetailView: View {
    
    @Environment(\.dismiss) private var dismiss

    let itemIndex: String
    
    public init(itemIndex: String) {
        self.itemIndex = itemIndex
    }
    
    public var body: some View {
        ScrollView {
            Image(systemName: "number.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            Text("Item \(itemIndex)")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Spacer()
            
            Button {
                dismiss()
            } label: {
                HStack {
                    Text("Back To Home")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding(.horizontal, 30)
            
        }
        .padding()
        .navigationTitle("Item \(itemIndex)")
        .navigationBarTitleDisplayMode(.large)
        .toolbar(.hidden, for: .tabBar)
    }
}
