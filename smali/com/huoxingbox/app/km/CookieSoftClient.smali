.class public Lcom/huoxingbox/app/km/CookieSoftClient;
.super Ljava/lang/Object;
.source "CookieSoftClient.java"


# static fields
.field private static final config:Lcom/huoxingbox/app/km/Config;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const v0, 0x752

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    const-class v0, Lcom/huoxingbox/app/km/Config;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcn/hutool/core/lang/Singleton;->get(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huoxingbox/app/km/Config;

    sput-object v0, Lcom/huoxingbox/app/km/CookieSoftClient;->config:Lcom/huoxingbox/app/km/Config;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native decryptResParams(Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native encodeMap2GetStr(Ljava/util/Map;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation
.end method

.method public static native encryptReqParams2Map(Ljava/util/HashMap;)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public static native encryptReqParams2Str(Ljava/util/HashMap;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation
.end method

.method public static native getApiUrl(Lcom/huoxingbox/app/km/CookieSoftApiEnums;)Ljava/lang/String;
.end method

.method public static native getBaseParamsFirst(Ljava/util/HashMap;)Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public static native getCookieSoftConfig()Lcom/huoxingbox/app/km/Config;
.end method

.method public static native getCurrentHost()Ljava/lang/String;
.end method

.method static native synthetic lambda$getBaseParamsFirst$0(Ljava/util/HashMap;Ljava/lang/StringBuilder;Ljava/lang/String;)V
.end method

.method static native synthetic lambda$validResSign$1(Lcn/hutool/json/JSONObject;Ljava/lang/StringBuilder;Ljava/lang/String;)V
.end method

.method public static native updateHost(Ljava/lang/String;)V
.end method

.method public static native validResSign(Lcn/hutool/json/JSONObject;Ljava/util/HashMap;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/hutool/json/JSONObject;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation
.end method
