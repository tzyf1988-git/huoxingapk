.class public Lcom/huoxingbox/app/km/DomainManager;
.super Ljava/lang/Object;
.source "DomainManager.java"


# static fields
.field private static final DOMAIN_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String;

.field public static final TIMEOUT_MS:I = 0x1388


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const v0, 0xd0f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/km/DomainManager;->TAG:Ljava/lang/String;

    const v0, 0x754

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const v2, 0xd0d

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const v2, 0xd0e

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/km/DomainManager;->DOMAIN_LIST:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native buildApiUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native cacheBestDomain(Ljava/lang/String;)V
.end method

.method public static native clearCachedDomain()V
.end method

.method public static native getCachedDomain()Ljava/lang/String;
.end method

.method public static native getDomainList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method
