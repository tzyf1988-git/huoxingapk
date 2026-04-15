.class public final Lcom/github/gzuliyujiang/oaid/OAIDLog;
.super Ljava/lang/Object;
.source "OAIDLog.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static enable:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xb8b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/github/gzuliyujiang/oaid/OAIDLog;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enable()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/github/gzuliyujiang/oaid/OAIDLog;->enable:Z

    return-void
.end method

.method public static print(Ljava/lang/Object;)V
    .locals 1

    sget-boolean v0, Lcom/github/gzuliyujiang/oaid/OAIDLog;->enable:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p0, :cond_1

    const p0, 0x2be

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const v0, 0xb8b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
