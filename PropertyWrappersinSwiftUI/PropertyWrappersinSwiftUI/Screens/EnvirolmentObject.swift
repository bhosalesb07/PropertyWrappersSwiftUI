//
//  EnvirolmentObject.swift
//  PropertyWrappers
//
//  Created by Mac on 18/08/25.
//

import SwiftUI
// To pass envirolment object globally
struct EnvirolmentObjectProperty: View {
    
    @EnvironmentObject var counterModel:CounterModel
    var body: some View {
        VStack{
            Text("Counter Value: \(counterModel.count)")
            Button("Increase Counter"){
                counterModel.count += 1
            }
        }
    }
}

struct EnvirolmentObject_Previews: PreviewProvider {
    static var previews: some View {
        EnvirolmentObjectProperty()
    }
}
