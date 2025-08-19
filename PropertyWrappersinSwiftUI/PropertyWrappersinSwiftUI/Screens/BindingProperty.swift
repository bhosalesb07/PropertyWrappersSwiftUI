//
//  BindingProperty.swift
//  PropertyWrappers
//
//  Created by Mac on 18/08/25.
//

import SwiftUI


//Parent View
struct BindingProperty: View {
    @State private var counterParent:Int = 0
    @EnvironmentObject var counterModel:CounterModel

    var body: some View {
        VStack{
            Text("Counter in Parent \(counterParent)")
            childView(counter: $counterParent)
            Text("EnvironmentObject \(counterModel.count)")
        }
    }
}

struct BindingProperty_Previews: PreviewProvider {
    static var previews: some View {
        BindingProperty()
    }
}



//Child View


struct childView:View{
    @Binding var counter:Int
    var body: some View{
        VStack{
            
          Text("Counter in Child:  \(counter) ")
            Button("Increse Counter"){
               counter += 1
            }
        }
    }
}
