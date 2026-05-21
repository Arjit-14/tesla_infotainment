#ifndef TEMPERATUREHANDLER_H
#define TEMPERATUREHANDLER_H

#include <QObject>


class TemperatureHandler : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int targetTemperature READ targetTemperature WRITE setTargetTemperature NOTIFY targetTemperatureChanged)


public:
    explicit TemperatureHandler(QObject *parent = nullptr);

    Q_INVOKABLE int targetTemperature() const;
    Q_INVOKABLE void setTargetTemperature(int newTargetTemperature);

    Q_INVOKABLE void incrementTargetTemperature(const int &val);

signals:
    void targetTemperatureChanged();

private:
    int m_TargetTemperature;
};

#endif // TEMPERATUREHANDLER_H
