.class public final enum Lcn/hutool/core/io/unit/DataUnit;
.super Ljava/lang/Enum;
.source "DataUnit.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/core/io/unit/DataUnit;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/core/io/unit/DataUnit;

.field public static final enum BYTES:Lcn/hutool/core/io/unit/DataUnit;

.field public static final enum GIGABYTES:Lcn/hutool/core/io/unit/DataUnit;

.field public static final enum KILOBYTES:Lcn/hutool/core/io/unit/DataUnit;

.field public static final enum MEGABYTES:Lcn/hutool/core/io/unit/DataUnit;

.field public static final enum TERABYTES:Lcn/hutool/core/io/unit/DataUnit;

.field public static final UNIT_NAMES:[Ljava/lang/String;


# instance fields
.field private final size:Lcn/hutool/core/io/unit/DataSize;

.field private final suffix:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    new-instance v0, Lcn/hutool/core/io/unit/DataUnit;

    const-wide/16 v1, 0x1

    invoke-static {v1, v2}, Lcn/hutool/core/io/unit/DataSize;->ofBytes(J)Lcn/hutool/core/io/unit/DataSize;

    move-result-object v3

    const v4, 0x47c

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const v6, 0x47d

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v4, v5, v6, v3}, Lcn/hutool/core/io/unit/DataUnit;-><init>(Ljava/lang/String;ILjava/lang/String;Lcn/hutool/core/io/unit/DataSize;)V

    sput-object v0, Lcn/hutool/core/io/unit/DataUnit;->BYTES:Lcn/hutool/core/io/unit/DataUnit;

    new-instance v3, Lcn/hutool/core/io/unit/DataUnit;

    invoke-static {v1, v2}, Lcn/hutool/core/io/unit/DataSize;->ofKilobytes(J)Lcn/hutool/core/io/unit/DataSize;

    move-result-object v4

    const v7, 0x47e

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    const v9, 0x47f

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v7, v8, v9, v4}, Lcn/hutool/core/io/unit/DataUnit;-><init>(Ljava/lang/String;ILjava/lang/String;Lcn/hutool/core/io/unit/DataSize;)V

    sput-object v3, Lcn/hutool/core/io/unit/DataUnit;->KILOBYTES:Lcn/hutool/core/io/unit/DataUnit;

    new-instance v4, Lcn/hutool/core/io/unit/DataUnit;

    invoke-static {v1, v2}, Lcn/hutool/core/io/unit/DataSize;->ofMegabytes(J)Lcn/hutool/core/io/unit/DataSize;

    move-result-object v7

    const v10, 0x480

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    const v12, 0x481

    invoke-static {v12}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v4, v10, v11, v12, v7}, Lcn/hutool/core/io/unit/DataUnit;-><init>(Ljava/lang/String;ILjava/lang/String;Lcn/hutool/core/io/unit/DataSize;)V

    sput-object v4, Lcn/hutool/core/io/unit/DataUnit;->MEGABYTES:Lcn/hutool/core/io/unit/DataUnit;

    new-instance v7, Lcn/hutool/core/io/unit/DataUnit;

    invoke-static {v1, v2}, Lcn/hutool/core/io/unit/DataSize;->ofGigabytes(J)Lcn/hutool/core/io/unit/DataSize;

    move-result-object v10

    const v13, 0x482

    invoke-static {v13}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x3

    const v15, 0x483

    invoke-static {v15}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v7, v13, v14, v15, v10}, Lcn/hutool/core/io/unit/DataUnit;-><init>(Ljava/lang/String;ILjava/lang/String;Lcn/hutool/core/io/unit/DataSize;)V

    sput-object v7, Lcn/hutool/core/io/unit/DataUnit;->GIGABYTES:Lcn/hutool/core/io/unit/DataUnit;

    new-instance v10, Lcn/hutool/core/io/unit/DataUnit;

    invoke-static {v1, v2}, Lcn/hutool/core/io/unit/DataSize;->ofTerabytes(J)Lcn/hutool/core/io/unit/DataSize;

    move-result-object v1

    const v2, 0x484

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v13, 0x4

    move/from16 v16, v5

    const v5, 0x485

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v10, v2, v13, v5, v1}, Lcn/hutool/core/io/unit/DataUnit;-><init>(Ljava/lang/String;ILjava/lang/String;Lcn/hutool/core/io/unit/DataSize;)V

    sput-object v10, Lcn/hutool/core/io/unit/DataUnit;->TERABYTES:Lcn/hutool/core/io/unit/DataUnit;

    filled-new-array {v0, v3, v4, v7, v10}, [Lcn/hutool/core/io/unit/DataUnit;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/io/unit/DataUnit;->$VALUES:[Lcn/hutool/core/io/unit/DataUnit;

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    aput-object v6, v0, v16

    aput-object v9, v0, v8

    aput-object v12, v0, v11

    aput-object v15, v0, v14

    aput-object v5, v0, v13

    const/4 v1, 0x5

    const v2, 0x486

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const v2, 0x487

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    sput-object v0, Lcn/hutool/core/io/unit/DataUnit;->UNIT_NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Lcn/hutool/core/io/unit/DataSize;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/hutool/core/io/unit/DataSize;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcn/hutool/core/io/unit/DataUnit;->suffix:Ljava/lang/String;

    iput-object p4, p0, Lcn/hutool/core/io/unit/DataUnit;->size:Lcn/hutool/core/io/unit/DataSize;

    return-void
.end method

.method public static fromSuffix(Ljava/lang/String;)Lcn/hutool/core/io/unit/DataUnit;
    .locals 5

    invoke-static {}, Lcn/hutool/core/io/unit/DataUnit;->values()[Lcn/hutool/core/io/unit/DataUnit;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget-object v4, v3, Lcn/hutool/core/io/unit/DataUnit;->suffix:Ljava/lang/String;

    invoke-static {v4, p0}, Lcn/hutool/core/util/StrUtil;->startWithIgnoreCase(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const v2, 0x488

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const v1, 0x478

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/core/io/unit/DataUnit;
    .locals 1

    const-class v0, Lcn/hutool/core/io/unit/DataUnit;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/core/io/unit/DataUnit;

    return-object p0
.end method

.method public static values()[Lcn/hutool/core/io/unit/DataUnit;
    .locals 3

    sget-object v0, Lcn/hutool/core/io/unit/DataUnit;->$VALUES:[Lcn/hutool/core/io/unit/DataUnit;

    invoke-virtual {v0}, [Lcn/hutool/core/io/unit/DataUnit;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/core/io/unit/DataUnit;

    return-object v0
.end method


# virtual methods
.method size()Lcn/hutool/core/io/unit/DataSize;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/io/unit/DataUnit;->size:Lcn/hutool/core/io/unit/DataSize;

    return-object v0
.end method
