#include "TripController.h"

#include <QRandomGenerator>

TripController::TripController(QObject *parent) : QObject(parent)
{
    m_outsideTemperature = 37;
    m_etaMinutes = 28;
    m_remainingDistance = 12.5;
    m_currentSpeed = 72;
    m_trafficStatus = "Smooth";

    m_timer = new QTimer(this);

    connect(m_timer, &QTimer::timeout, this, &TripController::simulateTrip);

    m_timer->start(1000);
}

int TripController::outsideTemperature() const
{
    return m_outsideTemperature;
}

int TripController::etaMinutes() const
{
    return m_etaMinutes;
}

double TripController::remainingDistance() const
{
    return m_remainingDistance;
}

int TripController::currentSpeed() const
{
    return m_currentSpeed;
}

QString TripController::trafficStatus() const
{
    return m_trafficStatus;
}

void TripController::simulateTrip()
{
    if(m_remainingDistance > 0)
    {
        m_remainingDistance -= 0.2;
    }

    if(m_etaMinutes > 0)
    {
        m_etaMinutes--;
    }

    m_currentSpeed = QRandomGenerator::global()->bounded(55,100);

    m_outsideTemperature = QRandomGenerator::global()->bounded(30, 34);

    QStringList trafficStates = {"Smooth", "Moderate", "Heavy"};

    m_trafficStatus = trafficStates[QRandomGenerator::global()->bounded(3)];

    emit tripDataChanged();
}
