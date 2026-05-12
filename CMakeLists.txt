cmake_minimum_required(VERSION 3.16)

project(OpenDash VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick QuickControls2 SerialBus Xml)

qt_standard_project_setup()

qt_add_executable(appOpenDash
    src/main.cpp
    src/VehicleDataManager.cpp
    src/VehicleDataManager.h
    src/CanBusManager.cpp
    src/CanBusManager.h
    src/EcuManager.cpp
    src/EcuManager.h
)

set_source_files_properties(qml/Style.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(appOpenDash
    URI OpenDash
    VERSION 1.0
    QML_FILES 
        qml/BatteryGauge.qml
        qml/CenterReadout.qml
        qml/Gauge.qml
        qml/Lamp.qml
        qml/Main.qml
        qml/MockViewer.qml
        qml/NavCallout.qml
        qml/Pill.qml
        qml/Speedometer.qml
        qml/StatusBar.qml
        qml/Style.qml
        qml/Tachometer.qml
        qml/Telltale.qml
        qml/TripData.qml
        qml/TurnIndicator.qml
        qml/WarningRow.qml
)

# Qt for Android Automotive would go here if we were using it
# find_package(Qt6 REQUIRED COMPONENTS AndroidAutomotiveVehicle)

target_link_libraries(appOpenDash
    PRIVATE Qt6::Quick Qt6::QuickControls2 Qt6::SerialBus Qt6::Xml
)

install(TARGETS appOpenDash
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

install(DIRECTORY ecu DESTINATION ${CMAKE_INSTALL_BINDIR})
