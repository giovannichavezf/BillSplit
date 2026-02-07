//
//  ContentView.swift
//  SplitBill
//
//  Created by Giovanni Chávez Flores on 06/02/26.
//

import SwiftUI

struct ContentView: View {
    
    
    let tipOptions = [0, 10, 15, 20]
    
    
    @State private var billText: String = ""
    @State private var selectedTip = 10
    @State private var numberOfPeople = 1
    
    
    
    var billAmount: Double {
        Double(billText) ?? 0
    }
    
    var tipAmount: Double {
        billAmount * Double(selectedTip) / 100
    }
    
    var totalWithTip: Double {
        billAmount + tipAmount
    }
    
    var billPerPerson: Double {
        billAmount / Double(numberOfPeople)
    }
    
    var tipPerPerson: Double {
        tipAmount / Double(numberOfPeople)
    }
    
    var totalPerPerson: Double {
        totalWithTip / Double(numberOfPeople)
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Bill Total")
                        .font(.headline)
                    
                    TextField("Enter bill total", text: $billText)
                        .keyboardType(.decimalPad)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                }
                
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Tip Percentage")
                        .font(.headline)
                    
                    Picker("Tip", selection: $selectedTip) {
                        ForEach(tipOptions, id: \.self) { tip in
                            Text("\(tip)%")
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                
                VStack(alignment: .leading, spacing: 8) {
                        Text("Number of People")
                            .font(.headline)
                        
                    HStack {
                        Spacer()
                        Stepper(value: $numberOfPeople,
                                in: 1...10) {
                            Text("\(numberOfPeople)")
                                .fontWeight(.bold)
                        }
                    }
                }
                Spacer()
                
                
                VStack(spacing: 16) {
                    ForEach(0..<numberOfPeople, id: \.self) { index in
                        PersonCard(
                            personNumber: index + 1,
                            total: totalPerPerson,
                            bill: billPerPerson,
                            tip: tipPerPerson
                        )
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
