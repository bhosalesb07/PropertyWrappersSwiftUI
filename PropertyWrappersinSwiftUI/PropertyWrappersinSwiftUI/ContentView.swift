//
//  ContentView.swift
//  PropertyWrappersinSwiftUI
//
//  Created by Mac on 19/08/25.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var counterModel:CounterModel = CounterModel()
    @State private var parentCounter:Int = 0
    var body: some View {
        
            VStack{
                StateProperty()
                Spacer()
                    .frame(height:20)
                BindingProperty()
                Spacer().frame(height:20)
                ObservedObjectProperty(stateUser: stateObjectUser())
                Spacer().frame(height:20)
                EnvirolmentObjectProperty()
                Spacer().frame(height:40)
                StateObjectProperty()
                
                Text("Parent View \(parentCounter)")
                    .onTapGesture {
                        parentCounter += 1
                    }
            }
            .environmentObject(counterModel)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
