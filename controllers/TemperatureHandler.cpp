#include "TemperatureHandler.h"

TemperatureHandler::TemperatureHandler(QObject *parent) : QObject(parent), m_TargetTemperature(25)
{

}

int TemperatureHandler::targetTemperature() const
{
    return m_TargetTemperature;
}

void TemperatureHandler::setTargetTemperature(int newTargetTemperature)
{
    if (m_TargetTemperature == newTargetTemperature)
        return;

    m_TargetTemperature = newTargetTemperature;

    emit targetTemperatureChanged();
}

void TemperatureHandler::incrementTargetTemperature(const int &val)
{
    int newTargetTemp = m_TargetTemperature + val;

    setTargetTemperature(newTargetTemp);
}
