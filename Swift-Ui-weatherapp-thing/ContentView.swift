//
//  ContentView.swift
//  Swift-Ui-weatherapp-thing
//
//  Created by Abdu Gad on 19/03/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var isNight = false
    
    var body: some View {
        ZStack {
            BackgroundView(isNight: isNight)
            VStack{
                CityTextView(cityName: "Cairo, Egypt")
                
                MainWeatherStatusView(imageName: isNight ? "moon.stars.fill" : "cloud.sun.fill", temp: 20)
             
                
                HStack(spacing: 20){
                    WeatherDayView(dayOfWeek: "Sun", imageName: "cloud.sun.fill", temp: 28)
                    WeatherDayView(dayOfWeek: "Mon", imageName: "cloud.sun.rain.fill", temp: 19)
                    WeatherDayView(dayOfWeek: "Tue", imageName: "cloud.sun.bolt.fill", temp: 20)
                    WeatherDayView(dayOfWeek: "Wed", imageName: "tornado", temp: 22)
                    WeatherDayView(dayOfWeek: "Thu", imageName: "thermometer.sun.fill", temp: 40)
                }
                    Spacer()
                Button{
                    isNight.toggle()
                }label:{
                    weatherButton(title: "Change day time", backgroundColor: .white, textColor: .blue)
                }
                Spacer()
            }
        }
    }
}




#Preview {
    ContentView()
}

struct WeatherDayView: View {
    var dayOfWeek: String
    var imageName: String
    var temp: Int
    var body: some View {
        VStack{
            Text(dayOfWeek)
                .font(.system(size: 16, weight: .medium, design: .default))
                .foregroundColor(.white)
            Image(systemName: imageName)
                .symbolRenderingMode(.palette)
                .resizable()
                .foregroundStyle(.link,.yellow,Color("reddish"))
                .aspectRatio(contentMode: .fit)
                .frame(width:40, height: 40)
            Text("\(temp)°")
                .font(.system(size:28, weight: .medium))
                .foregroundColor(.white)
        }
    }
}

struct BackgroundView: View {
    
   var isNight: Bool //he said no need for binding here
    
    var body: some View {
        LinearGradient(gradient: Gradient(colors: [isNight ? .black: .blue,isNight ? .gray : Color("evening")]),
        startPoint: .topLeading, endPoint: .bottomTrailing) //used custom color instead of lightblue because it looks nice
            .ignoresSafeArea(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
    }
}

struct CityTextView: View{
    var cityName: String
    
    var body: some View{
        Text(cityName)
            .font(.system(size: 32, weight: .medium, design: .default))
            .foregroundColor(.white)
            .padding()
    }
    
}

struct MainWeatherStatusView: View{
    
    var imageName: String
    var temp: Int
    
    var body: some View{
        VStack(spacing: 8){
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width:180, height: 180)
            
            Text("\(temp)°")
                .font(.system(size: 70, weight: .medium))
                .foregroundColor(.white)
        }
        .padding(.bottom, 40)
    }
}

