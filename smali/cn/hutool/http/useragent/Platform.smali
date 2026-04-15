.class public Lcn/hutool/http/useragent/Platform;
.super Lcn/hutool/http/useragent/UserAgentInfo;
.source "Platform.java"


# static fields
.field public static final ANDROID:Lcn/hutool/http/useragent/Platform;

.field public static final GOOGLE_TV:Lcn/hutool/http/useragent/Platform;

.field public static final IPAD:Lcn/hutool/http/useragent/Platform;

.field public static final IPHONE:Lcn/hutool/http/useragent/Platform;

.field public static final IPOD:Lcn/hutool/http/useragent/Platform;

.field public static final Unknown:Lcn/hutool/http/useragent/Platform;

.field public static final WINDOWS_PHONE:Lcn/hutool/http/useragent/Platform;

.field public static final desktopPlatforms:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/hutool/http/useragent/Platform;",
            ">;"
        }
    .end annotation
.end field

.field public static final mobilePlatforms:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/hutool/http/useragent/Platform;",
            ">;"
        }
    .end annotation
.end field

.field public static final platforms:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/hutool/http/useragent/Platform;",
            ">;"
        }
    .end annotation
.end field

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lcn/hutool/http/useragent/Platform;

    const v1, 0xa68

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcn/hutool/http/useragent/Platform;->Unknown:Lcn/hutool/http/useragent/Platform;

    new-instance v6, Lcn/hutool/http/useragent/Platform;

    const v0, 0xafc

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xb0e

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v0, v1}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lcn/hutool/http/useragent/Platform;->IPHONE:Lcn/hutool/http/useragent/Platform;

    new-instance v5, Lcn/hutool/http/useragent/Platform;

    const v0, 0xb0f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xb10

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v0, v1}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lcn/hutool/http/useragent/Platform;->IPOD:Lcn/hutool/http/useragent/Platform;

    new-instance v4, Lcn/hutool/http/useragent/Platform;

    const v0, 0xaf9

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xb11

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v0, v1}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v4, Lcn/hutool/http/useragent/Platform;->IPAD:Lcn/hutool/http/useragent/Platform;

    new-instance v8, Lcn/hutool/http/useragent/Platform;

    const v0, 0xa91

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xaed

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v1, v0}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v8, Lcn/hutool/http/useragent/Platform;->ANDROID:Lcn/hutool/http/useragent/Platform;

    new-instance v9, Lcn/hutool/http/useragent/Platform;

    const v0, 0xb12

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v2, 0xb13

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v0, v2}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v9, Lcn/hutool/http/useragent/Platform;->GOOGLE_TV:Lcn/hutool/http/useragent/Platform;

    new-instance v3, Lcn/hutool/http/useragent/Platform;

    const v0, 0xae6

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v2, 0xae4

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v0, v2}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lcn/hutool/http/useragent/Platform;->WINDOWS_PHONE:Lcn/hutool/http/useragent/Platform;

    new-instance v7, Lcn/hutool/http/useragent/Platform;

    const v0, 0xaee

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v1, v0}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v10, Lcn/hutool/http/useragent/Platform;

    const v0, 0xb14

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xb15

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v10, v0, v1}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lcn/hutool/http/useragent/Platform;

    const v0, 0xb06

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xb07

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v11, v0, v1}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Lcn/hutool/http/useragent/Platform;

    const v0, 0xb16

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xb17

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v12, v0, v1}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array/range {v3 .. v12}, [Lcn/hutool/http/useragent/Platform;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/collection/CollUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/useragent/Platform;->mobilePlatforms:Ljava/util/List;

    new-instance v1, Lcn/hutool/http/useragent/Platform;

    const v2, 0xae7

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0xae8

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcn/hutool/http/useragent/Platform;

    const v3, 0xb18

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0xb19

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcn/hutool/http/useragent/Platform;

    const v4, 0xaf0

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0xaf1

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lcn/hutool/http/useragent/Platform;

    const v5, 0xaf4

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const v6, 0xaf2

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lcn/hutool/http/useragent/Platform;

    const v6, 0xb1a

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const v7, 0xb1b

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Lcn/hutool/http/useragent/Platform;

    const v7, 0xb0c

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const v8, 0xbc

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Lcn/hutool/http/useragent/Platform;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array/range {v1 .. v6}, [Lcn/hutool/http/useragent/Platform;

    move-result-object v1

    invoke-static {v1}, Lcn/hutool/core/collection/CollUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    sput-object v1, Lcn/hutool/http/useragent/Platform;->desktopPlatforms:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xd

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v2, Lcn/hutool/http/useragent/Platform;->platforms:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/hutool/http/useragent/UserAgentInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public isAndroid()Z
    .locals 1

    sget-object v0, Lcn/hutool/http/useragent/Platform;->ANDROID:Lcn/hutool/http/useragent/Platform;

    invoke-virtual {p0, v0}, Lcn/hutool/http/useragent/Platform;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcn/hutool/http/useragent/Platform;->GOOGLE_TV:Lcn/hutool/http/useragent/Platform;

    invoke-virtual {p0, v0}, Lcn/hutool/http/useragent/Platform;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isIPad()Z
    .locals 1

    sget-object v0, Lcn/hutool/http/useragent/Platform;->IPAD:Lcn/hutool/http/useragent/Platform;

    invoke-virtual {p0, v0}, Lcn/hutool/http/useragent/Platform;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isIPhoneOrIPod()Z
    .locals 1

    sget-object v0, Lcn/hutool/http/useragent/Platform;->IPHONE:Lcn/hutool/http/useragent/Platform;

    invoke-virtual {p0, v0}, Lcn/hutool/http/useragent/Platform;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcn/hutool/http/useragent/Platform;->IPOD:Lcn/hutool/http/useragent/Platform;

    invoke-virtual {p0, v0}, Lcn/hutool/http/useragent/Platform;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isIos()Z
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/useragent/Platform;->isIPhoneOrIPod()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcn/hutool/http/useragent/Platform;->isIPad()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isMobile()Z
    .locals 1

    sget-object v0, Lcn/hutool/http/useragent/Platform;->mobilePlatforms:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
