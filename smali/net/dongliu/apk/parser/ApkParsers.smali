.class public Lnet/dongliu/apk/parser/ApkParsers;
.super Ljava/lang/Object;
.source "ApkParsers.java"


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p1}, Lcn/hutool/core/io/NioUtil$$ExternalSyntheticThrowIAE2;->m(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    return-void

    :cond_0
    invoke-static {p1}, Lcn/hutool/core/io/NioUtil$$ExternalSyntheticThrowIAE2;->m(Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getManifestXml(Ljava/io/File;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v1
.end method

.method public static getManifestXml(Ljava/io/File;Ljava/util/Locale;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    invoke-static {p1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw p1
.end method

.method public static getManifestXml(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v1
.end method

.method public static getManifestXml(Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    invoke-static {p1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw p1
.end method

.method public static getManifestXml([B)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ByteArrayApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;-><init>([B)V

    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v1
.end method

.method public static getManifestXml([BLjava/util/Locale;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ByteArrayApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;-><init>([B)V

    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    invoke-static {p1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw p1
.end method

.method public static getMetaInfo(Ljava/io/File;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v1
.end method

.method public static getMetaInfo(Ljava/io/File;Ljava/util/Locale;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    invoke-static {p1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw p1
.end method

.method public static getMetaInfo(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v1
.end method

.method public static getMetaInfo(Ljava/lang/String;Ljava/util/Locale;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    invoke-static {p1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw p1
.end method

.method public static getMetaInfo([B)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ByteArrayApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;-><init>([B)V

    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v1
.end method

.method public static getMetaInfo([BLjava/util/Locale;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/ByteArrayApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;-><init>([B)V

    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    invoke-static {p1, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/ApkParsers;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw p1
.end method
