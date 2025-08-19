//
//  ObservedObject.swift
//  PropertyWrappers
//
//  Created by Mac on 18/08/25.
//

import SwiftUI
// we can not use with Struct beacuse it inehrit from AnyObject class


struct ObservedObjectProperty: View {
    
    @ObservedObject private var user : User = User()

    //passed as state object
    @ObservedObject var stateUser : stateObjectUser
    
    
    @EnvironmentObject var counterModel:CounterModel
    var body: some View {
        Text("Observed Object: hello \(user.name)")
        
        if  (stateUser.counter <= 6 ){
            TextField("Enter Name", text: $user.name)
                .textFieldStyle(.roundedBorder)
                .padding()
        }
        Text("EnvirolmentObject: \(counterModel.count)")

        Text("observedObject by stateObject \(stateUser.counter)")
    }
}

struct ObservedObject_Previews: PreviewProvider {
    static var previews: some View {
        ObservedObjectProperty(stateUser: stateObjectUser())
    }
}

