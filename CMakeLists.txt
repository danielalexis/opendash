cmake_minimum_required(VERSION 3.16)

project(OpenDash VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup()

qt_add_executable(appOpenDash
    src/main.cpp
    src/VehicleDataManager.cpp
    src/VehicleDataManager.h
)

set_source_files_properties(qml/Style.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(appOpenDash
    URI OpenDash
    VERSION 1.0
    QML_FILES 
        qml/Main.qml
        qml/Style.qml
        qml/Speedometer.qml
        qml/Tachometer.qml
        qml/Telltale.qml
        qml/TurnIndicator.qml
        qml/MockViewer.qml
)

# Qt for Android Automotive would go here if we were using it
# find_package(Qt6 REQUIRED COMPONENTS AndroidAutomotiveVehicle)

target_link_libraries(appOpenDash
    PRIVATE Qt6::Quick Qt6::QuickControls2
)

install(TARGETS appOpenDash
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
