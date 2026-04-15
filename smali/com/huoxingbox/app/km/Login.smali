.class public Lcom/huoxingbox/app/km/Login;
.super Ljava/lang/Object;
.source "Login.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huoxingbox/app/km/Login$BusinessException;
    }
.end annotation


# static fields
.field private static final CLEAR_LOGIN_STATE_CODES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String;

.field private static errorMsg:Ljava/lang/String;

.field private static final mainHandler:Landroid/os/Handler;

.field private static responseMsg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const v0, 0xd1e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/km/Login;->TAG:Ljava/lang/String;

    const v0, 0x75c

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    const/4 v0, -0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v0, -0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v0, -0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v0, -0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v0, -0x9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v0, -0xc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v0, -0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v0, -0x1d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v0, -0x1f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {v1 .. v9}, Lcom/huoxingbox/app/km/Login$$ExternalSyntheticBackport0;->m(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/km/Login;->CLEAR_LOGIN_STATE_CODES:Ljava/util/Set;

    const-string v0, ""

    sput-object v0, Lcom/huoxingbox/app/km/Login;->errorMsg:Ljava/lang/String;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/huoxingbox/app/km/Login;->mainHandler:Landroid/os/Handler;

    invoke-static {}, Lcom/huoxingbox/app/km/CookieSoftClient;->getCookieSoftConfig()Lcom/huoxingbox/app/km/Config;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/huoxingbox/app/km/Config;->setAppId(I)V

    const v2, 0xd12

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huoxingbox/app/km/Config;->setHost(Ljava/lang/String;)V

    const v2, 0xd13

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huoxingbox/app/km/Config;->setAppKey(Ljava/lang/String;)V

    const v2, 0xd14

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huoxingbox/app/km/Config;->setEncryptKey(Ljava/lang/String;)V

    const/4 v2, 0x6

    new-array v3, v2, [Ljava/lang/String;

    const v4, 0xd15

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v4, 0x1

    const v6, 0xd16

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v4

    const v7, 0xd17

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x2

    aput-object v7, v3, v8

    const v7, 0xd18

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x3

    aput-object v7, v3, v9

    const/4 v7, 0x4

    const v10, 0xd19

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v3, v7

    const v11, 0xd1a

    invoke-static {v11}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v3, v1

    invoke-virtual {v0, v3}, Lcom/huoxingbox/app/km/Config;->setReqRule([Ljava/lang/String;)V

    new-array v2, v2, [Ljava/lang/String;

    const v3, 0xd1b

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    const v3, 0xbe2

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    aput-object v6, v2, v8

    aput-object v10, v2, v9

    const v3, 0xd1c

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v7

    const v3, 0xd1d

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-virtual {v0, v2}, Lcom/huoxingbox/app/km/Config;->setResRule([Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native checkCard(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end method

.method private static native doRequestInternal(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;)Lcn/hutool/json/JSONObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/hutool/json/JSONObject;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method private static native executeSingleRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/HashMap;)Lcn/hutool/json/JSONObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/hutool/json/JSONObject;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public static native getErrorMsg()Ljava/lang/String;
.end method

.method public static native getNotice()Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public static native getResponseMsg()Ljava/lang/String;
.end method

.method private static native handleBusinessError(Landroid/content/Context;Ljava/lang/String;I)V
.end method

.method private static native handleException(Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/String;
.end method

.method static native synthetic lambda$checkCard$0()V
.end method

.method static native synthetic lambda$checkCard$1(Ljava/util/concurrent/CompletableFuture;Ljava/lang/String;Landroid/content/Context;)V
.end method

.method static native synthetic lambda$getNotice$2(Ljava/util/concurrent/CompletableFuture;)V
.end method

.method static native synthetic lambda$handleBusinessError$4(Landroid/content/Context;Ljava/lang/String;)V
.end method

.method static native synthetic lambda$handleException$3(Ljava/lang/String;)V
.end method

.method private static native runOnMain(Ljava/lang/Runnable;)V
.end method
