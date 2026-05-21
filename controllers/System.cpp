#include "System.h"
#include <QDateTime>
#include <QDebug>

System::System(QObject *parent) : QObject(parent), m_carLocked(true), m_outDoorTemp(37), m_userName("Ram")
{
    m_currenTimeTimer = new QTimer(this);
    m_currenTimeTimer->setInterval(500);

    // m_currenTimeTimer->setSingleShot(false);

    connect(m_currenTimeTimer, &QTimer::timeout, this, &System::currentTimeTimerTimeout);

    currentTimeTimerTimeout();

    m_currenTimeTimer->start();
}

bool System::carLocked() const
{
    return m_carLocked;
}

void System::setCarLocked(bool newCarLocked)
{
    if (m_carLocked == newCarLocked)
        return;

    m_carLocked = newCarLocked;

    emit carLockedChanged();
}

int System::outDoorTemp() const
{
    return m_outDoorTemp;
}

void System::setOutDoorTemp(int newOutDoorTemp)
{
    if (m_outDoorTemp == newOutDoorTemp)
        return;

    m_outDoorTemp = newOutDoorTemp;
    emit outDoorTempChanged();
}

QString System::userName() const
{
    return m_userName;
}

void System::setUserName(const QString &newUserName)
{
    if (m_userName == newUserName)
        return;

    m_userName = newUserName;
    emit userNameChanged();
}

QString System::currentTime() const
{
    return m_currentTime;
}

void System::setCurrentTime(const QString &newCurrentTime)
{
    if (m_currentTime == newCurrentTime)
        return;

    m_currentTime = newCurrentTime;

    emit currentTimChanged();
}

void System::currentTimeTimerTimeout()
{
    QDateTime dateTime;
    QString currentTime = dateTime.currentDateTime().toString("hh:mm ap");

    // qDebug() << currentTime;

    setCurrentTime(currentTime);

    // m_currenTimeTimer->start();
}
