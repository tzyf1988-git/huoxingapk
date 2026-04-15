.class public Lcn/hutool/core/date/Zodiac;
.super Ljava/lang/Object;
.source "Zodiac.java"


# static fields
.field private static final CHINESE_ZODIACS:[Ljava/lang/String;

.field private static final DAY_ARR:[I

.field private static final ZODIACS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/16 v0, 0xc

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcn/hutool/core/date/Zodiac;->DAY_ARR:[I

    const/16 v1, 0xd

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const v3, 0x1e9

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const v4, 0x1ea

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v1, v5

    const v4, 0x1eb

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x2

    aput-object v4, v1, v6

    const v4, 0x1ec

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x3

    aput-object v4, v1, v7

    const v4, 0x1ed

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x4

    aput-object v4, v1, v8

    const v4, 0x1ee

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x5

    aput-object v4, v1, v9

    const v4, 0x1ef

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v10, 0x6

    aput-object v4, v1, v10

    const v4, 0x1f0

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x7

    aput-object v4, v1, v11

    const v4, 0x1f1

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/16 v12, 0x8

    aput-object v4, v1, v12

    const v4, 0x1f2

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/16 v13, 0x9

    aput-object v4, v1, v13

    const v4, 0x1f3

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/16 v14, 0xa

    aput-object v4, v1, v14

    const v4, 0x1f4

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/16 v15, 0xb

    aput-object v4, v1, v15

    aput-object v3, v1, v0

    sput-object v1, Lcn/hutool/core/date/Zodiac;->ZODIACS:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const v1, 0x1f5

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const v1, 0x1f6

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    const v1, 0x1f7

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v6

    const v1, 0x1f8

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    const v1, 0x1f9

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v8

    const v1, 0x1fa

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v9

    const v1, 0x1fb

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v10

    const v1, 0x1fc

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v11

    const v1, 0x1fd

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v12

    const v1, 0x1fe

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v13

    const v1, 0x1ff

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v14

    const v1, 0x200

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v15

    sput-object v0, Lcn/hutool/core/date/Zodiac;->CHINESE_ZODIACS:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x14
        0x13
        0x15
        0x14
        0x15
        0x16
        0x17
        0x17
        0x17
        0x18
        0x17
        0x16
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getChineseZodiac(I)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x76c

    if-ge p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    sget-object v1, Lcn/hutool/core/date/Zodiac;->CHINESE_ZODIACS:[Ljava/lang/String;

    sub-int/2addr p0, v0

    array-length v0, v1

    rem-int/2addr p0, v0

    aget-object p0, v1, p0

    return-object p0
.end method

.method public static getChineseZodiac(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-static {p0}, Lcn/hutool/core/date/Zodiac;->getChineseZodiac(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getChineseZodiac(Ljava/util/Date;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/hutool/core/date/DateUtil;->calendar(Ljava/util/Date;)Ljava/util/Calendar;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/core/date/Zodiac;->getChineseZodiac(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getZodiac(II)Ljava/lang/String;
    .locals 4

    sget-object v0, Lcn/hutool/core/date/Month;->JANUARY:Lcn/hutool/core/date/Month;

    invoke-virtual {v0}, Lcn/hutool/core/date/Month;->getValue()I

    move-result v0

    sget-object v1, Lcn/hutool/core/date/Month;->DECEMBER:Lcn/hutool/core/date/Month;

    invoke-virtual {v1}, Lcn/hutool/core/date/Month;->getValue()I

    move-result v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const v3, 0x201

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v0, v1, v3, v2}, Lcn/hutool/core/lang/Assert;->checkBetween(IIILjava/lang/String;[Ljava/lang/Object;)I

    sget-object v0, Lcn/hutool/core/date/Zodiac;->DAY_ARR:[I

    aget v0, v0, p0

    if-ge p1, v0, :cond_0

    sget-object p1, Lcn/hutool/core/date/Zodiac;->ZODIACS:[Ljava/lang/String;

    aget-object p0, p1, p0

    return-object p0

    :cond_0
    sget-object p1, Lcn/hutool/core/date/Zodiac;->ZODIACS:[Ljava/lang/String;

    add-int/lit8 p0, p0, 0x1

    aget-object p0, p1, p0

    return-object p0
.end method

.method public static getZodiac(Lcn/hutool/core/date/Month;I)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcn/hutool/core/date/Month;->getValue()I

    move-result p0

    invoke-static {p0, p1}, Lcn/hutool/core/date/Zodiac;->getZodiac(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getZodiac(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-static {v0, p0}, Lcn/hutool/core/date/Zodiac;->getZodiac(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getZodiac(Ljava/util/Date;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/hutool/core/date/DateUtil;->calendar(Ljava/util/Date;)Ljava/util/Calendar;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/core/date/Zodiac;->getZodiac(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
