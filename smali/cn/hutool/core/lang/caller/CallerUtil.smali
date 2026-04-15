.class public Lcn/hutool/core/lang/caller/CallerUtil;
.super Ljava/lang/Object;
.source "CallerUtil.java"


# static fields
.field private static final INSTANCE:Lcn/hutool/core/lang/caller/Caller;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcn/hutool/core/lang/caller/CallerUtil;->tryCreateCaller()Lcn/hutool/core/lang/caller/Caller;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/caller/CallerUtil;->INSTANCE:Lcn/hutool/core/lang/caller/Caller;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCaller()Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    sget-object v0, Lcn/hutool/core/lang/caller/CallerUtil;->INSTANCE:Lcn/hutool/core/lang/caller/Caller;

    invoke-interface {v0}, Lcn/hutool/core/lang/caller/Caller;->getCaller()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public static getCaller(I)Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    sget-object v0, Lcn/hutool/core/lang/caller/CallerUtil;->INSTANCE:Lcn/hutool/core/lang/caller/Caller;

    invoke-interface {v0, p0}, Lcn/hutool/core/lang/caller/Caller;->getCaller(I)Ljava/lang/Class;

    move-result-object p0

    return-object p0
.end method

.method public static getCallerCaller()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    sget-object v0, Lcn/hutool/core/lang/caller/CallerUtil;->INSTANCE:Lcn/hutool/core/lang/caller/Caller;

    invoke-interface {v0}, Lcn/hutool/core/lang/caller/Caller;->getCallerCaller()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public static getCallerMethodName(Z)Ljava/lang/String;
    .locals 2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v1

    if-nez p0, :cond_0

    return-object v1

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const v0, 0x10c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isCalledBy(Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    sget-object v0, Lcn/hutool/core/lang/caller/CallerUtil;->INSTANCE:Lcn/hutool/core/lang/caller/Caller;

    invoke-interface {v0, p0}, Lcn/hutool/core/lang/caller/Caller;->isCalledBy(Ljava/lang/Class;)Z

    move-result p0

    return p0
.end method

.method private static tryCreateCaller()Lcn/hutool/core/lang/caller/Caller;
    .locals 4

    :try_start_0
    new-instance v0, Lcn/hutool/core/lang/caller/SecurityManagerCaller;

    invoke-direct {v0}, Lcn/hutool/core/lang/caller/SecurityManagerCaller;-><init>()V

    invoke-interface {v0}, Lcn/hutool/core/lang/caller/Caller;->getCaller()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lcn/hutool/core/lang/caller/Caller;->getCallerCaller()Ljava/lang/Class;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    return-object v0

    :catchall_0
    :cond_0
    new-instance v0, Lcn/hutool/core/lang/caller/StackTraceCaller;

    invoke-direct {v0}, Lcn/hutool/core/lang/caller/StackTraceCaller;-><init>()V

    return-object v0
.end method
