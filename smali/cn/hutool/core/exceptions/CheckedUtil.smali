.class public Lcn/hutool/core/exceptions/CheckedUtil;
.super Ljava/lang/Object;
.source "CheckedUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc1Rt;,
        Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc0Rt;,
        Lcn/hutool/core/exceptions/CheckedUtil$VoidFuncRt;,
        Lcn/hutool/core/exceptions/CheckedUtil$Func1Rt;,
        Lcn/hutool/core/exceptions/CheckedUtil$Func0Rt;,
        Lcn/hutool/core/exceptions/CheckedUtil$FuncRt;
    }
.end annotation


# direct methods
.method public static synthetic $r8$lambda$sTFI7fgr8brJf6rGXrNHuzOxCCk(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    .locals 1

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$uncheck$2300d7df$1(Lcn/hutool/core/lang/func/VoidFunc0;Lcn/hutool/core/lang/func/Supplier1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    :try_start_0
    invoke-interface {p0}, Lcn/hutool/core/lang/func/VoidFunc0;->call()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_0
    invoke-interface {p1, p0}, Lcn/hutool/core/lang/func/Supplier1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/RuntimeException;

    throw p0
.end method

.method static synthetic lambda$uncheck$5732f3b9$1(Lcn/hutool/core/lang/func/Func1;Lcn/hutool/core/lang/func/Supplier1;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    :try_start_0
    invoke-interface {p0, p2}, Lcn/hutool/core/lang/func/Func1;->call(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_0
    invoke-interface {p1, p0}, Lcn/hutool/core/lang/func/Supplier1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/RuntimeException;

    throw p0
.end method

.method static synthetic lambda$uncheck$5b7ace8e$1(Lcn/hutool/core/lang/func/VoidFunc;Lcn/hutool/core/lang/func/Supplier1;[Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    :try_start_0
    invoke-interface {p0, p2}, Lcn/hutool/core/lang/func/VoidFunc;->call([Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_0
    invoke-interface {p1, p0}, Lcn/hutool/core/lang/func/Supplier1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/RuntimeException;

    throw p0
.end method

.method static synthetic lambda$uncheck$6c25eb8b$1(Lcn/hutool/core/lang/func/Func;Lcn/hutool/core/lang/func/Supplier1;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    :try_start_0
    invoke-interface {p0, p2}, Lcn/hutool/core/lang/func/Func;->call([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_0
    invoke-interface {p1, p0}, Lcn/hutool/core/lang/func/Supplier1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/RuntimeException;

    throw p0
.end method

.method static synthetic lambda$uncheck$a3c5d001$1(Lcn/hutool/core/lang/func/VoidFunc0;Ljava/lang/RuntimeException;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    :try_start_0
    invoke-interface {p0}, Lcn/hutool/core/lang/func/VoidFunc0;->call()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_0
    invoke-virtual {p1, p0}, Ljava/lang/RuntimeException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw p1
.end method

.method static synthetic lambda$uncheck$ad313ebc$1(Lcn/hutool/core/lang/func/VoidFunc1;Lcn/hutool/core/lang/func/Supplier1;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    :try_start_0
    invoke-interface {p0, p2}, Lcn/hutool/core/lang/func/VoidFunc1;->call(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_0
    invoke-interface {p1, p0}, Lcn/hutool/core/lang/func/Supplier1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/RuntimeException;

    throw p0
.end method

.method static synthetic lambda$uncheck$e9066ec4$1(Lcn/hutool/core/lang/func/Func0;Lcn/hutool/core/lang/func/Supplier1;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    :try_start_0
    invoke-interface {p0}, Lcn/hutool/core/lang/func/Func0;->call()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_0
    invoke-interface {p1, p0}, Lcn/hutool/core/lang/func/Supplier1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/RuntimeException;

    throw p0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/Func0;)Lcn/hutool/core/exceptions/CheckedUtil$Func0Rt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/Func0<",
            "TR;>;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$Func0Rt<",
            "TR;>;"
        }
    .end annotation

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcn/hutool/core/exceptions/CheckedUtil;->uncheck(Lcn/hutool/core/lang/func/Func0;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$Func0Rt;

    move-result-object p0

    return-object p0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/Func0;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$Func0Rt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/Func0<",
            "TR;>;",
            "Lcn/hutool/core/lang/func/Supplier1<",
            "Ljava/lang/RuntimeException;",
            "Ljava/lang/Exception;",
            ">;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$Func0Rt<",
            "TR;>;"
        }
    .end annotation

    const v0, 0x2c5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda4;-><init>(Lcn/hutool/core/lang/func/Func0;Lcn/hutool/core/lang/func/Supplier1;)V

    return-object v0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/Func1;)Lcn/hutool/core/exceptions/CheckedUtil$Func1Rt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/Func1<",
            "TP;TR;>;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$Func1Rt<",
            "TP;TR;>;"
        }
    .end annotation

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcn/hutool/core/exceptions/CheckedUtil;->uncheck(Lcn/hutool/core/lang/func/Func1;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$Func1Rt;

    move-result-object p0

    return-object p0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/Func1;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$Func1Rt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/Func1<",
            "TP;TR;>;",
            "Lcn/hutool/core/lang/func/Supplier1<",
            "Ljava/lang/RuntimeException;",
            "Ljava/lang/Exception;",
            ">;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$Func1Rt<",
            "TP;TR;>;"
        }
    .end annotation

    const v0, 0x2c5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda3;-><init>(Lcn/hutool/core/lang/func/Func1;Lcn/hutool/core/lang/func/Supplier1;)V

    return-object v0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/Func;)Lcn/hutool/core/exceptions/CheckedUtil$FuncRt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/Func<",
            "TP;TR;>;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$FuncRt<",
            "TP;TR;>;"
        }
    .end annotation

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcn/hutool/core/exceptions/CheckedUtil;->uncheck(Lcn/hutool/core/lang/func/Func;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$FuncRt;

    move-result-object p0

    return-object p0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/Func;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$FuncRt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/Func<",
            "TP;TR;>;",
            "Lcn/hutool/core/lang/func/Supplier1<",
            "Ljava/lang/RuntimeException;",
            "Ljava/lang/Exception;",
            ">;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$FuncRt<",
            "TP;TR;>;"
        }
    .end annotation

    const v0, 0x2c5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda5;-><init>(Lcn/hutool/core/lang/func/Func;Lcn/hutool/core/lang/func/Supplier1;)V

    return-object v0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/VoidFunc0;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc0Rt;
    .locals 1

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcn/hutool/core/exceptions/CheckedUtil;->uncheck(Lcn/hutool/core/lang/func/VoidFunc0;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc0Rt;

    move-result-object p0

    return-object p0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/VoidFunc0;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc0Rt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/hutool/core/lang/func/VoidFunc0;",
            "Lcn/hutool/core/lang/func/Supplier1<",
            "Ljava/lang/RuntimeException;",
            "Ljava/lang/Exception;",
            ">;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc0Rt;"
        }
    .end annotation

    const v0, 0x2c5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda1;-><init>(Lcn/hutool/core/lang/func/VoidFunc0;Lcn/hutool/core/lang/func/Supplier1;)V

    return-object v0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/VoidFunc0;Ljava/lang/RuntimeException;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc0Rt;
    .locals 1

    const v0, 0x2c5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda6;-><init>(Lcn/hutool/core/lang/func/VoidFunc0;Ljava/lang/RuntimeException;)V

    return-object v0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/VoidFunc1;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc1Rt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/VoidFunc1<",
            "TP;>;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc1Rt<",
            "TP;>;"
        }
    .end annotation

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcn/hutool/core/exceptions/CheckedUtil;->uncheck(Lcn/hutool/core/lang/func/VoidFunc1;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc1Rt;

    move-result-object p0

    return-object p0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/VoidFunc1;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc1Rt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/VoidFunc1<",
            "TP;>;",
            "Lcn/hutool/core/lang/func/Supplier1<",
            "Ljava/lang/RuntimeException;",
            "Ljava/lang/Exception;",
            ">;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$VoidFunc1Rt<",
            "TP;>;"
        }
    .end annotation

    const v0, 0x2c5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda7;-><init>(Lcn/hutool/core/lang/func/VoidFunc1;Lcn/hutool/core/lang/func/Supplier1;)V

    return-object v0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/VoidFunc;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFuncRt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/VoidFunc<",
            "TP;>;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$VoidFuncRt<",
            "TP;>;"
        }
    .end annotation

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcn/hutool/core/exceptions/CheckedUtil;->uncheck(Lcn/hutool/core/lang/func/VoidFunc;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFuncRt;

    move-result-object p0

    return-object p0
.end method

.method public static uncheck(Lcn/hutool/core/lang/func/VoidFunc;Lcn/hutool/core/lang/func/Supplier1;)Lcn/hutool/core/exceptions/CheckedUtil$VoidFuncRt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/core/lang/func/VoidFunc<",
            "TP;>;",
            "Lcn/hutool/core/lang/func/Supplier1<",
            "Ljava/lang/RuntimeException;",
            "Ljava/lang/Exception;",
            ">;)",
            "Lcn/hutool/core/exceptions/CheckedUtil$VoidFuncRt<",
            "TP;>;"
        }
    .end annotation

    const v0, 0x2c5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v0, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/exceptions/CheckedUtil$$ExternalSyntheticLambda2;-><init>(Lcn/hutool/core/lang/func/VoidFunc;Lcn/hutool/core/lang/func/Supplier1;)V

    return-object v0
.end method
