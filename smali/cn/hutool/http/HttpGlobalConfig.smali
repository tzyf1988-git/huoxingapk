.class public Lcn/hutool/http/HttpGlobalConfig;
.super Ljava/lang/Object;
.source "HttpGlobalConfig.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static boundary:Ljava/lang/String; = null

.field private static decodeUrl:Z = false

.field private static ignoreEOFError:Z = false

.field private static isAllowPatch:Z = false

.field private static maxRedirectCount:I = 0x0

.field private static final serialVersionUID:J = 0x1L

.field private static timeout:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xa24

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x10

    invoke-static {v1}, Lcn/hutool/core/util/RandomUtil;->randomString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/HttpGlobalConfig;->boundary:Ljava/lang/String;

    const/4 v0, 0x0

    sput v0, Lcn/hutool/http/HttpGlobalConfig;->maxRedirectCount:I

    const/4 v1, 0x1

    sput-boolean v1, Lcn/hutool/http/HttpGlobalConfig;->ignoreEOFError:Z

    sput-boolean v0, Lcn/hutool/http/HttpGlobalConfig;->decodeUrl:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized allowPatch()V
    .locals 8

    const-class v0, Lcn/hutool/http/HttpGlobalConfig;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcn/hutool/http/HttpGlobalConfig;->isAllowPatch:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    const-class v1, Ljava/net/HttpURLConnection;

    const-string v2, "2597"

    invoke-static {v2}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/hutool/core/util/ReflectUtil;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-static {v1}, Lcn/hutool/core/util/ReflectUtil;->removeFinalModify(Ljava/lang/reflect/Field;)V

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "2598"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "2599"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-string v3, "2244"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v2, v5

    const-string v3, "2600"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    aput-object v3, v2, v5

    const-string v3, "2601"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    aput-object v3, v2, v5

    const-string v3, "1163"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x5

    aput-object v3, v2, v5

    const-string v3, "2602"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x6

    aput-object v3, v2, v5

    const-string v3, "2603"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x7

    aput-object v3, v2, v5

    const/4 v3, 0x0

    invoke-static {v3, v1, v2}, Lcn/hutool/core/util/ReflectUtil;->setFieldValue(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/Object;)V

    invoke-static {v1}, Lcn/hutool/core/util/ReflectUtil;->getStaticFieldValue(Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcn/hutool/core/util/ArrayUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sput-boolean v4, Lcn/hutool/http/HttpGlobalConfig;->isAllowPatch:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    new-instance v1, Lcn/hutool/http/HttpException;

    const-string v2, "2604"

    invoke-static {v2}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcn/hutool/http/HttpException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    new-instance v1, Lcn/hutool/http/HttpException;

    const-string v2, "2605"

    invoke-static {v2}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "2606"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcn/hutool/http/HttpException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static declared-synchronized closeCookie()V
    .locals 4

    const-class v0, Lcn/hutool/http/HttpGlobalConfig;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v1}, Lcn/hutool/http/cookie/GlobalCookieManager;->setCookieManager(Ljava/net/CookieManager;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static getBoundary()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcn/hutool/http/HttpGlobalConfig;->boundary:Ljava/lang/String;

    return-object v0
.end method

.method public static getCookieManager()Ljava/net/CookieManager;
    .locals 3

    invoke-static {}, Lcn/hutool/http/cookie/GlobalCookieManager;->getCookieManager()Ljava/net/CookieManager;

    move-result-object v0

    return-object v0
.end method

.method public static getMaxRedirectCount()I
    .locals 1

    sget v0, Lcn/hutool/http/HttpGlobalConfig;->maxRedirectCount:I

    return v0
.end method

.method public static getTimeout()I
    .locals 1

    sget v0, Lcn/hutool/http/HttpGlobalConfig;->timeout:I

    return v0
.end method

.method public static isDecodeUrl()Z
    .locals 1

    sget-boolean v0, Lcn/hutool/http/HttpGlobalConfig;->decodeUrl:Z

    return v0
.end method

.method public static isIgnoreEOFError()Z
    .locals 3

    sget-boolean v0, Lcn/hutool/http/HttpGlobalConfig;->ignoreEOFError:Z

    return v0
.end method

.method public static declared-synchronized setBoundary(Ljava/lang/String;)V
    .locals 1

    const-class v0, Lcn/hutool/http/HttpGlobalConfig;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcn/hutool/http/HttpGlobalConfig;->boundary:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setCookieManager(Ljava/net/CookieManager;)V
    .locals 1

    const-class v0, Lcn/hutool/http/HttpGlobalConfig;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lcn/hutool/http/cookie/GlobalCookieManager;->setCookieManager(Ljava/net/CookieManager;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setDecodeUrl(Z)V
    .locals 1

    const-class v0, Lcn/hutool/http/HttpGlobalConfig;

    monitor-enter v0

    :try_start_0
    sput-boolean p0, Lcn/hutool/http/HttpGlobalConfig;->decodeUrl:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setIgnoreEOFError(Z)V
    .locals 1

    const-class v0, Lcn/hutool/http/HttpGlobalConfig;

    monitor-enter v0

    :try_start_0
    sput-boolean p0, Lcn/hutool/http/HttpGlobalConfig;->ignoreEOFError:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setMaxRedirectCount(I)V
    .locals 1

    const-class v0, Lcn/hutool/http/HttpGlobalConfig;

    monitor-enter v0

    :try_start_0
    sput p0, Lcn/hutool/http/HttpGlobalConfig;->maxRedirectCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setTimeout(I)V
    .locals 1

    const-class v0, Lcn/hutool/http/HttpGlobalConfig;

    monitor-enter v0

    :try_start_0
    sput p0, Lcn/hutool/http/HttpGlobalConfig;->timeout:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
