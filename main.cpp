#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include "controllers/System.h"

#include "controllers/TemperatureHandler.h"

#include "controllers/AudioController.h"

#include "controllers/TripController.h"

#include <QQmlContext>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    System m_systemHandler;

    TemperatureHandler m_driverTempHandler;
    TemperatureHandler m_passengerTempHandler;

    AudioController m_audioController;

    TripController m_tripController;

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("teslaui", "Main");

    QQmlContext *context( engine.rootContext() );

    context->setContextProperty("systemHandler", &m_systemHandler);

    context->setContextProperty("drivertemp", &m_driverTempHandler);
    context->setContextProperty("passengertemp", &m_passengerTempHandler);

    context->setContextProperty("audiocontroller", &m_audioController);

    context->setContextProperty("tripcontroller", &m_tripController);

    return QCoreApplication::exec();
}
