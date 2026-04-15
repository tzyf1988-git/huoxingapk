.class public final Lcom/huoxingbox/app/utils/DeviceIdManager;
.super Ljava/lang/Object;
.source "DeviceIdManager.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static volatile cache:Ljava/lang/String;

.field private static volatile file:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/huoxingbox/app/utils/DeviceIdManager;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clear()V
    .locals 4

    sget-object v0, Lcom/huoxingbox/app/utils/DeviceIdManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    sput-object v1, Lcom/huoxingbox/app/utils/DeviceIdManager;->cache:Ljava/lang/String;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static exists()Z
    .locals 2

    invoke-static {}, Lcom/huoxingbox/app/utils/DeviceIdManager;->get()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static get()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/huoxingbox/app/utils/DeviceIdManager;->cache:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/huoxingbox/app/utils/DeviceIdManager;->cache:Ljava/lang/String;

    return-object v0

    :cond_0
    sget-object v0, Lcom/huoxingbox/app/utils/DeviceIdManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/huoxingbox/app/utils/DeviceIdManager;->cache:Ljava/lang/String;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/huoxingbox/app/utils/DeviceIdManager;->cache:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :cond_1
    invoke-static {}, Lcom/huoxingbox/app/utils/DeviceIdManager;->load()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/huoxingbox/app/utils/DeviceIdManager;->cache:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static getFile()Ljava/io/File;
    .locals 5

    sget-object v0, Lcom/huoxingbox/app/utils/DeviceIdManager;->file:Ljava/io/File;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/huoxingbox/app/utils/DeviceIdManager;->file:Ljava/io/File;

    return-object v0

    :cond_0
    sget-object v0, Lcom/huoxingbox/app/utils/DeviceIdManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/huoxingbox/app/utils/DeviceIdManager;->file:Ljava/io/File;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/huoxingbox/app/utils/DeviceIdManager;->file:Ljava/io/File;

    monitor-exit v0

    return-object v1

    :cond_1
    sget-object v1, Lcom/rong862/utils/XposedUtil;->appDataDir:Ljava/lang/String;

    if-eqz v1, :cond_2

    new-instance v2, Ljava/io/File;

    const-string v3, "3390"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/huoxingbox/app/utils/DeviceIdManager;->file:Ljava/io/File;

    :cond_2
    sget-object v1, Lcom/huoxingbox/app/utils/DeviceIdManager;->file:Ljava/io/File;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static load()Ljava/lang/String;
    .locals 6

    sget-object v0, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    const v1, 0xd3f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/rong862/utils/ConfigUtil;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/huoxingbox/app/km/Login$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/huoxingbox/app/utils/DeviceIdManager;->getFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int v0, v3

    new-array v0, v0, [B

    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    new-instance v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5, v3}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huoxingbox/app/km/Login$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    sget-object v3, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    invoke-virtual {v3, v1, v0}, Lcom/rong862/utils/ConfigUtil;->setString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-object v0

    :cond_1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_2
    :goto_1
    const-string v0, ""

    return-object v0
.end method

.method private static saveToFile(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/huoxingbox/app/utils/DeviceIdManager;->getFile()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method public static set(Ljava/lang/String;)V
    .locals 3

    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/huoxingbox/app/km/Login$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/huoxingbox/app/utils/DeviceIdManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/huoxingbox/app/utils/DeviceIdManager;->cache:Ljava/lang/String;

    sget-object v1, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    const-string v2, "3391"

    invoke-static {v2}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p0}, Lcom/rong862/utils/ConfigUtil;->setString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huoxingbox/app/utils/DeviceIdManager;->saveToFile(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method
