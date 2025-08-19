//
//  StateObject.swift
//  PropertyWrappers
//
//  Created by Mac on 19/08/25.
//

import SwiftUI

struct StateObjectProperty: View {
    
    @StateObject var stateuser = stateObjectUser()
    
    var body: some View {
        Text("StateObject: \(stateuser.counter)")
        Button("State Increse") {
            stateuser.counter += 5
        }
        ObservedObjectProperty(stateUser:stateuser)
    }
}

struct StateObject_Previews: PreviewProvider {
    static var previews: some View {
        StateObjectProperty()
    }
}
