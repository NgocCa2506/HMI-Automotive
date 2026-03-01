#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QTranslator>
#include <QDebug>

#include "translatormanager.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // Set application properties
    app.setApplicationName("IVI Interface");
    app.setOrganizationName("YourCompany");

    // Create translator manager
    TranslatorManager translatorManager(&app);

    QQmlApplicationEngine engine;

    // Register translator manager to QML
    engine.rootContext()->setContextProperty("translatorMgr", &translatorManager);

    // Load QML
    const QUrl url(QStringLiteral("qrc:/main.qml"));

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);

    engine.load(url);

    if (engine.rootObjects().isEmpty()) {
        qDebug() << "Failed to load QML!";
        return -1;
    }

    qDebug() << "Application started successfully";

    return app.exec();
}
