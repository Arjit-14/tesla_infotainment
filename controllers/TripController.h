#ifndef TRIPCONTROLLER_H
#define TRIPCONTROLLER_H

#include <QObject>
#include <QTimer>

class TripController : public QObject
{
    Q_OBJECT

    Q_PROPERTY(int outsideTemperature READ outsideTemperature  NOTIFY tripDataChanged)

    Q_PROPERTY(int etaMinutes READ etaMinutes  NOTIFY tripDataChanged)

    Q_PROPERTY(double remainingDistance READ remainingDistance  NOTIFY tripDataChanged)

    Q_PROPERTY(int currentSpeed READ currentSpeed  NOTIFY tripDataChanged)

    Q_PROPERTY(QString trafficStatus READ trafficStatus  NOTIFY tripDataChanged)

public:
    explicit TripController(QObject *parent = nullptr);


    int outsideTemperature() const;

    int etaMinutes() const;

    double remainingDistance() const;

    int currentSpeed() const;

    QString trafficStatus() const;

    void simulateTrip();

signals:
    void tripDataChanged();

private:
    int m_outsideTemperature;
    int m_etaMinutes;
    double m_remainingDistance;
    int m_currentSpeed;
    QString m_trafficStatus;

    QTimer *m_timer;
};

#endif // TRIPCONTROLLER_H
