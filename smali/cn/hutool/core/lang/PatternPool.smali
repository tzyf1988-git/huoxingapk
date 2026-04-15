.class public Lcn/hutool/core/lang/PatternPool;
.super Ljava/lang/Object;
.source "PatternPool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/hutool/core/lang/PatternPool$RegexWithFlag;
    }
.end annotation


# static fields
.field public static final BIRTHDAY:Ljava/util/regex/Pattern;

.field public static final CAR_DRIVING_LICENCE:Ljava/util/regex/Pattern;

.field public static final CAR_VIN:Ljava/util/regex/Pattern;

.field public static final CHINESE:Ljava/util/regex/Pattern;

.field public static final CHINESES:Ljava/util/regex/Pattern;

.field public static final CHINESE_NAME:Ljava/util/regex/Pattern;

.field public static final CITIZEN_ID:Ljava/util/regex/Pattern;

.field public static final CREDIT_CODE:Ljava/util/regex/Pattern;

.field public static final EMAIL:Ljava/util/regex/Pattern;

.field public static final EMAIL_WITH_CHINESE:Ljava/util/regex/Pattern;

.field public static final GENERAL:Ljava/util/regex/Pattern;

.field public static final GENERAL_WITH_CHINESE:Ljava/util/regex/Pattern;

.field public static final GROUP_VAR:Ljava/util/regex/Pattern;

.field public static final HEX:Ljava/util/regex/Pattern;

.field public static final IPV4:Ljava/util/regex/Pattern;

.field public static final IPV6:Ljava/util/regex/Pattern;

.field public static final MAC_ADDRESS:Ljava/util/regex/Pattern;

.field public static final MOBILE:Ljava/util/regex/Pattern;

.field public static final MOBILE_HK:Ljava/util/regex/Pattern;

.field public static final MOBILE_MO:Ljava/util/regex/Pattern;

.field public static final MOBILE_TW:Ljava/util/regex/Pattern;

.field public static final MONEY:Ljava/util/regex/Pattern;

.field public static final NUMBERS:Ljava/util/regex/Pattern;

.field public static final PLATE_NUMBER:Ljava/util/regex/Pattern;

.field private static final POOL:Lcn/hutool/core/map/WeakConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcn/hutool/core/map/WeakConcurrentMap<",
            "Lcn/hutool/core/lang/PatternPool$RegexWithFlag;",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field

.field public static final TEL:Ljava/util/regex/Pattern;

.field public static final TEL_400_800:Ljava/util/regex/Pattern;

.field public static final TIME:Ljava/util/regex/Pattern;

.field public static final URL:Ljava/util/regex/Pattern;

.field public static final URL_HTTP:Ljava/util/regex/Pattern;

.field public static final UUID:Ljava/util/regex/Pattern;

.field public static final UUID_SIMPLE:Ljava/util/regex/Pattern;

.field public static final WORD:Ljava/util/regex/Pattern;

.field public static final ZIP_CODE:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const v0, 0x4ae

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->GENERAL:Ljava/util/regex/Pattern;

    const v0, 0x4af

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->NUMBERS:Ljava/util/regex/Pattern;

    const v0, 0x4b0

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->WORD:Ljava/util/regex/Pattern;

    const v0, 0x4b1

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->CHINESE:Ljava/util/regex/Pattern;

    const v0, 0x4b2

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->CHINESES:Ljava/util/regex/Pattern;

    const v0, 0x4b3

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->GROUP_VAR:Ljava/util/regex/Pattern;

    const v0, 0x4b4

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->IPV4:Ljava/util/regex/Pattern;

    const v0, 0x4b5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->IPV6:Ljava/util/regex/Pattern;

    const v0, 0x4b6

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->MONEY:Ljava/util/regex/Pattern;

    const v0, 0x4b7

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->EMAIL:Ljava/util/regex/Pattern;

    const v0, 0x4b8

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->EMAIL_WITH_CHINESE:Ljava/util/regex/Pattern;

    const v0, 0x4b9

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->MOBILE:Ljava/util/regex/Pattern;

    const v0, 0x4ba

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->MOBILE_HK:Ljava/util/regex/Pattern;

    const v0, 0x4bb

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->MOBILE_TW:Ljava/util/regex/Pattern;

    const v0, 0x4bc

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->MOBILE_MO:Ljava/util/regex/Pattern;

    const v0, 0x4bd

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->TEL:Ljava/util/regex/Pattern;

    const v0, 0x4be

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->TEL_400_800:Ljava/util/regex/Pattern;

    const v0, 0x4bf

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->CITIZEN_ID:Ljava/util/regex/Pattern;

    const v0, 0x4c0

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->ZIP_CODE:Ljava/util/regex/Pattern;

    const v0, 0x4c1

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->BIRTHDAY:Ljava/util/regex/Pattern;

    const v0, 0x4c2

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->URL:Ljava/util/regex/Pattern;

    const v0, 0x4c3

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->URL_HTTP:Ljava/util/regex/Pattern;

    const v0, 0x4c4

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->GENERAL_WITH_CHINESE:Ljava/util/regex/Pattern;

    const v0, 0x4c5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->UUID:Ljava/util/regex/Pattern;

    const v0, 0x4c6

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->UUID_SIMPLE:Ljava/util/regex/Pattern;

    const v0, 0x4c7

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->MAC_ADDRESS:Ljava/util/regex/Pattern;

    const v0, 0x4c8

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->HEX:Ljava/util/regex/Pattern;

    const v0, 0x4c9

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->TIME:Ljava/util/regex/Pattern;

    const v0, 0x4ca

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->PLATE_NUMBER:Ljava/util/regex/Pattern;

    const v0, 0x4cb

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->CREDIT_CODE:Ljava/util/regex/Pattern;

    const v0, 0x4cc

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->CAR_VIN:Ljava/util/regex/Pattern;

    const v0, 0x4cd

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->CAR_DRIVING_LICENCE:Ljava/util/regex/Pattern;

    const v0, 0x4ce

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->CHINESE_NAME:Ljava/util/regex/Pattern;

    new-instance v0, Lcn/hutool/core/map/WeakConcurrentMap;

    invoke-direct {v0}, Lcn/hutool/core/map/WeakConcurrentMap;-><init>()V

    sput-object v0, Lcn/hutool/core/lang/PatternPool;->POOL:Lcn/hutool/core/map/WeakConcurrentMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clear()V
    .locals 2

    sget-object v0, Lcn/hutool/core/lang/PatternPool;->POOL:Lcn/hutool/core/map/WeakConcurrentMap;

    invoke-virtual {v0}, Lcn/hutool/core/map/WeakConcurrentMap;->clear()V

    return-void
.end method

.method public static get(Ljava/lang/String;)Ljava/util/regex/Pattern;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcn/hutool/core/lang/PatternPool;->get(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p0

    return-object p0
.end method

.method public static get(Ljava/lang/String;I)Ljava/util/regex/Pattern;
    .locals 3

    new-instance v0, Lcn/hutool/core/lang/PatternPool$RegexWithFlag;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/lang/PatternPool$RegexWithFlag;-><init>(Ljava/lang/String;I)V

    sget-object v1, Lcn/hutool/core/lang/PatternPool;->POOL:Lcn/hutool/core/map/WeakConcurrentMap;

    new-instance v2, Lcn/hutool/core/lang/PatternPool$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcn/hutool/core/lang/PatternPool$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1, v0, v2}, Lcn/hutool/core/map/WeakConcurrentMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/regex/Pattern;

    return-object p0
.end method

.method static synthetic lambda$get$0(Ljava/lang/String;ILcn/hutool/core/lang/PatternPool$RegexWithFlag;)Ljava/util/regex/Pattern;
    .locals 0

    invoke-static {p0, p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p0

    return-object p0
.end method

.method public static remove(Ljava/lang/String;I)Ljava/util/regex/Pattern;
    .locals 2

    sget-object v0, Lcn/hutool/core/lang/PatternPool;->POOL:Lcn/hutool/core/map/WeakConcurrentMap;

    new-instance v1, Lcn/hutool/core/lang/PatternPool$RegexWithFlag;

    invoke-direct {v1, p0, p1}, Lcn/hutool/core/lang/PatternPool$RegexWithFlag;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lcn/hutool/core/map/WeakConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/regex/Pattern;

    return-object p0
.end method
