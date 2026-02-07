//
//  PersonCard.swift
//  SplitBill
//
//  Created by Giovanni Chávez Flores on 06/02/26.
//

import SwiftUI

struct PersonCard: View {
    
    let personNumber: Int
    let total: Double
    let bill: Double
    let tip: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            Text("Person \(personNumber)")
                .font(.headline)
                
            HStack {
                Text("Bill: $\(String(format: "%.2f", bill))")
                Spacer()
                Text("Tip: $\(String(format: "%.2f", tip))")
            }
            .font(.subheadline)
            
            
            Text("Total: $\(String(format: "%.2f", total))")
                .font(.title3)
                .fontWeight(.bold)
            
            
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.blue))
        .cornerRadius(12)
        .shadow(radius: 2)
        .foregroundStyle(.white)
    }
}
