//
//  State.swift
//  PropertyWrappers
//
//  Created by Mac on 18/08/25.
//

import SwiftUI

struct StateProperty: View {
    @State private var counter: Int = 0
    @EnvironmentObject var counterModel:CounterModel
    var body: some View {

        VStack {
            Text("additon")
            Spacer().frame(height:10)
            Text("Counter: \(counter)")
            Button("Increase"){
                self.counter += 1
            }
            Text("EnvironmentObject: \(counterModel.count)")
        }
    }
}

struct State_Previews: PreviewProvider {
    static var previews: some View {
        StateProperty()
    }
}
