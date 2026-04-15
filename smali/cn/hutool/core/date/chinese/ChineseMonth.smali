.class public Lcn/hutool/core/date/chinese/ChineseMonth;
.super Ljava/lang/Object;
.source "ChineseMonth.java"


# static fields
.field private static final MONTH_NAME:[Ljava/lang/String;

.field private static final MONTH_NAME_TRADITIONAL:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 23

    const/16 v0, 0xc

    new-array v1, v0, [Ljava/lang/String;

    const v2, 0x1e8

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const v4, 0x1e7

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v5, 0x2

    const v6, 0x1e6

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v1, v5

    const/4 v7, 0x3

    const v8, 0x1e5

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v7

    const/4 v9, 0x4

    const v10, 0x1e4

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v1, v9

    const/4 v11, 0x5

    const v12, 0x1e3

    invoke-static {v12}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v1, v11

    const/4 v13, 0x6

    const v14, 0x202

    invoke-static {v14}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v1, v13

    const/4 v15, 0x7

    const v16, 0x203

    invoke-static/range {v16 .. v16}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v16

    aput-object v16, v1, v15

    const/16 v17, 0x8

    const v18, 0x204

    invoke-static/range {v18 .. v18}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v18

    aput-object v18, v1, v17

    const v19, 0x140

    invoke-static/range {v19 .. v19}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v19

    const/16 v20, 0x9

    aput-object v19, v1, v20

    const v19, 0x205

    invoke-static/range {v19 .. v19}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v19

    const/16 v21, 0xa

    aput-object v19, v1, v21

    const v19, 0x206

    invoke-static/range {v19 .. v19}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v19

    const/16 v22, 0xb

    aput-object v19, v1, v22

    sput-object v1, Lcn/hutool/core/date/chinese/ChineseMonth;->MONTH_NAME:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const v1, 0x207

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    aput-object v4, v0, v2

    aput-object v6, v0, v5

    aput-object v8, v0, v7

    aput-object v10, v0, v9

    aput-object v12, v0, v11

    aput-object v14, v0, v13

    aput-object v16, v0, v15

    aput-object v18, v0, v17

    const v1, 0x208

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v20

    const v1, 0x209

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v21

    const v1, 0x20a

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v22

    sput-object v0, Lcn/hutool/core/date/chinese/ChineseMonth;->MONTH_NAME_TRADITIONAL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getChineseMonthName(ZIZ)Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_0

    const p0, 0x20b

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz p2, :cond_1

    sget-object p2, Lcn/hutool/core/date/chinese/ChineseMonth;->MONTH_NAME_TRADITIONAL:[Ljava/lang/String;

    goto :goto_1

    :cond_1
    sget-object p2, Lcn/hutool/core/date/chinese/ChineseMonth;->MONTH_NAME:[Ljava/lang/String;

    :goto_1
    add-int/lit8 p1, p1, -0x1

    aget-object p1, p2, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const p1, 0x20c

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isLeapMonth(II)Z
    .locals 0

    invoke-static {p0}, Lcn/hutool/core/date/chinese/LunarInfo;->leapMonth(I)I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
