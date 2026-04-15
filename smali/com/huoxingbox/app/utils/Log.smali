.class public Lcom/huoxingbox/app/utils/Log;
.super Ljava/lang/Object;
.source "Log.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huoxingbox/app/utils/Log$LogFunction;
    }
.end annotation


# static fields
.field private static final MAX_LOG_LENGTH:I = 0xbb8

.field public static TAG:Ljava/lang/String;

.field private static volatile handler:Landroid/os/Handler;

.field public static isDebug:Z

.field private static toast:Landroid/widget/Toast;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xd40

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/utils/Log;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/Object;)V
    .locals 2

    sget-boolean v0, Lcom/huoxingbox/app/utils/Log;->isDebug:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda4;-><init>()V

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/huoxingbox/app/utils/Log;->doLog(Lcom/huoxingbox/app/utils/Log$LogFunction;Ljava/lang/Object;Z)V

    return-void
.end method

.method private static doLog(Lcom/huoxingbox/app/utils/Log$LogFunction;Ljava/lang/Object;Z)V
    .locals 6

    instance-of v0, p1, Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0xa18

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xbb8

    if-le v0, v2, :cond_2

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_3

    add-int/lit16 v3, v2, 0xbb8

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/huoxingbox/app/utils/Log;->TAG:Ljava/lang/String;

    invoke-interface {p0, v4, v2}, Lcom/huoxingbox/app/utils/Log$LogFunction;->log(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/huoxingbox/app/utils/Log;->TAG:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :cond_1
    move v2, v3

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/huoxingbox/app/utils/Log;->TAG:Ljava/lang/String;

    invoke-interface {p0, v0, p1}, Lcom/huoxingbox/app/utils/Log$LogFunction;->log(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p2, Lcom/huoxingbox/app/utils/Log;->TAG:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public static e(Ljava/lang/Object;)V
    .locals 2

    new-instance v0, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda0;-><init>()V

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/huoxingbox/app/utils/Log;->doLog(Lcom/huoxingbox/app/utils/Log$LogFunction;Ljava/lang/Object;Z)V

    return-void
.end method

.method private static getHandler()Landroid/os/Handler;
    .locals 4

    sget-object v0, Lcom/huoxingbox/app/utils/Log;->handler:Landroid/os/Handler;

    if-nez v0, :cond_1

    const-class v0, Lcom/huoxingbox/app/utils/Log;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/huoxingbox/app/utils/Log;->handler:Landroid/os/Handler;

    if-nez v1, :cond_0

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/huoxingbox/app/utils/Log;->handler:Landroid/os/Handler;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/huoxingbox/app/utils/Log;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public static i(Ljava/lang/Object;)V
    .locals 2

    new-instance v0, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda5;-><init>()V

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/huoxingbox/app/utils/Log;->doLog(Lcom/huoxingbox/app/utils/Log$LogFunction;Ljava/lang/Object;Z)V

    return-void
.end method

.method static synthetic lambda$d$0(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$e$2(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$i$1(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$showToast$5(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 1

    sget-object v0, Lcom/huoxingbox/app/utils/Log;->toast:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    :cond_0
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lcom/huoxingbox/app/utils/Log;->toast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$v$3(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$w$4(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static showToast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/huoxingbox/app/utils/Log;->showToast(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public static showToast(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 2

    invoke-static {}, Lcom/huoxingbox/app/utils/Log;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static v(Ljava/lang/Object;)V
    .locals 2

    new-instance v0, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda2;-><init>()V

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/huoxingbox/app/utils/Log;->doLog(Lcom/huoxingbox/app/utils/Log$LogFunction;Ljava/lang/Object;Z)V

    return-void
.end method

.method public static w(Ljava/lang/Object;)V
    .locals 2

    new-instance v0, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/huoxingbox/app/utils/Log$$ExternalSyntheticLambda1;-><init>()V

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/huoxingbox/app/utils/Log;->doLog(Lcom/huoxingbox/app/utils/Log$LogFunction;Ljava/lang/Object;Z)V

    return-void
.end method
