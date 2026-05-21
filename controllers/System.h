#ifndef SYSTEM_H
#define SYSTEM_H

#include <QObject>
#include <QTimer>

class System : public QObject
{
    Q_OBJECT

    Q_PROPERTY(bool carLocked READ carLocked WRITE setCarLocked NOTIFY carLockedChanged)
    Q_PROPERTY(int outDoorTemp READ outDoorTemp WRITE setOutDoorTemp NOTIFY outDoorTempChanged)
    Q_PROPERTY(QString userName READ userName WRITE setUserName NOTIFY userNameChanged)
    Q_PROPERTY(QString currentTime READ currentTime WRITE setCurrentTime NOTIFY currentTimChanged)

public:
    explicit System(QObject *parent = nullptr);

    Q_INVOKABLE bool carLocked() const;

    Q_INVOKABLE void setCarLocked(bool newCarLocked);

    Q_INVOKABLE int outDoorTemp() const;
    Q_INVOKABLE void setOutDoorTemp(int newOutDoorTemp);

    Q_INVOKABLE QString userName() const;
    Q_INVOKABLE void setUserName(const QString &newUserName);

    Q_INVOKABLE QString currentTime() const;
    Q_INVOKABLE void setCurrentTime(const QString &newCurrentTime);

    Q_INVOKABLE void currentTimeTimerTimeout();

signals:
    void carLockedChanged();

    void outDoorTempChanged();

    void userNameChanged();

    void currentTimChanged();

private:
    bool m_carLocked;
    int m_outDoorTemp;
    QString m_userName;
    QString m_currentTime;

    QTimer *m_currenTimeTimer;
};

#endif // SYSTEM_H
