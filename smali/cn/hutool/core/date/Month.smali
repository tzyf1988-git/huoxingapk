.class public final enum Lcn/hutool/core/date/Month;
.super Ljava/lang/Enum;
.source "Month.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/core/date/Month;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/core/date/Month;

.field private static final ALIASES:[Ljava/lang/String;

.field public static final enum APRIL:Lcn/hutool/core/date/Month;

.field public static final enum AUGUST:Lcn/hutool/core/date/Month;

.field public static final enum DECEMBER:Lcn/hutool/core/date/Month;

.field private static final ENUMS:[Lcn/hutool/core/date/Month;

.field public static final enum FEBRUARY:Lcn/hutool/core/date/Month;

.field public static final enum JANUARY:Lcn/hutool/core/date/Month;

.field public static final enum JULY:Lcn/hutool/core/date/Month;

.field public static final enum JUNE:Lcn/hutool/core/date/Month;

.field public static final enum MARCH:Lcn/hutool/core/date/Month;

.field public static final enum MAY:Lcn/hutool/core/date/Month;

.field public static final enum NOVEMBER:Lcn/hutool/core/date/Month;

.field public static final enum OCTOBER:Lcn/hutool/core/date/Month;

.field public static final enum SEPTEMBER:Lcn/hutool/core/date/Month;

.field public static final enum UNDECIMBER:Lcn/hutool/core/date/Month;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 27

    new-instance v0, Lcn/hutool/core/date/Month;

    const v1, 0x1b1

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v13, 0x0

    invoke-direct {v0, v1, v13, v13}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcn/hutool/core/date/Month;->JANUARY:Lcn/hutool/core/date/Month;

    new-instance v1, Lcn/hutool/core/date/Month;

    const v2, 0x1b2

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v14, 0x1

    invoke-direct {v1, v2, v14, v14}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcn/hutool/core/date/Month;->FEBRUARY:Lcn/hutool/core/date/Month;

    new-instance v2, Lcn/hutool/core/date/Month;

    const v3, 0x1b3

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const/4 v15, 0x2

    invoke-direct {v2, v3, v15, v15}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcn/hutool/core/date/Month;->MARCH:Lcn/hutool/core/date/Month;

    new-instance v3, Lcn/hutool/core/date/Month;

    const v4, 0x1b4

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5, v5}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcn/hutool/core/date/Month;->APRIL:Lcn/hutool/core/date/Month;

    new-instance v4, Lcn/hutool/core/date/Month;

    const v6, 0x1b5

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x4

    invoke-direct {v4, v6, v7, v7}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcn/hutool/core/date/Month;->MAY:Lcn/hutool/core/date/Month;

    move v6, v5

    new-instance v5, Lcn/hutool/core/date/Month;

    const v8, 0x1b6

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x5

    invoke-direct {v5, v8, v9, v9}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcn/hutool/core/date/Month;->JUNE:Lcn/hutool/core/date/Month;

    move v8, v6

    new-instance v6, Lcn/hutool/core/date/Month;

    const v10, 0x1b7

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x6

    invoke-direct {v6, v10, v11, v11}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcn/hutool/core/date/Month;->JULY:Lcn/hutool/core/date/Month;

    move v10, v7

    new-instance v7, Lcn/hutool/core/date/Month;

    const v12, 0x1b8

    invoke-static {v12}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v12

    move/from16 v16, v13

    const/4 v13, 0x7

    invoke-direct {v7, v12, v13, v13}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcn/hutool/core/date/Month;->AUGUST:Lcn/hutool/core/date/Month;

    move v12, v8

    new-instance v8, Lcn/hutool/core/date/Month;

    const v9, 0x1b9

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    move/from16 v18, v13

    const/16 v13, 0x8

    invoke-direct {v8, v9, v13, v13}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcn/hutool/core/date/Month;->SEPTEMBER:Lcn/hutool/core/date/Month;

    new-instance v9, Lcn/hutool/core/date/Month;

    const v10, 0x1ba

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    move/from16 v20, v13

    const/16 v13, 0x9

    invoke-direct {v9, v10, v13, v13}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcn/hutool/core/date/Month;->OCTOBER:Lcn/hutool/core/date/Month;

    new-instance v10, Lcn/hutool/core/date/Month;

    const v11, 0x1bb

    invoke-static {v11}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v11

    move/from16 v22, v13

    const/16 v13, 0xa

    invoke-direct {v10, v11, v13, v13}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcn/hutool/core/date/Month;->NOVEMBER:Lcn/hutool/core/date/Month;

    new-instance v11, Lcn/hutool/core/date/Month;

    const v12, 0x1bc

    invoke-static {v12}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v12

    move/from16 v24, v13

    const/16 v13, 0xb

    invoke-direct {v11, v12, v13, v13}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcn/hutool/core/date/Month;->DECEMBER:Lcn/hutool/core/date/Month;

    new-instance v12, Lcn/hutool/core/date/Month;

    move/from16 v25, v13

    const v13, 0x1bd

    invoke-static {v13}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v13

    move/from16 v26, v14

    const/16 v14, 0xc

    invoke-direct {v12, v13, v14, v14}, Lcn/hutool/core/date/Month;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcn/hutool/core/date/Month;->UNDECIMBER:Lcn/hutool/core/date/Month;

    const/16 v17, 0x5

    const/16 v19, 0x4

    const/16 v21, 0x6

    const/16 v23, 0x3

    filled-new-array/range {v0 .. v12}, [Lcn/hutool/core/date/Month;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/Month;->$VALUES:[Lcn/hutool/core/date/Month;

    new-array v0, v14, [Ljava/lang/String;

    const v1, 0x184

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v16

    const v1, 0x185

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v26

    const v1, 0x186

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v15

    const v1, 0x187

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v23

    const v1, 0x188

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v19

    const v1, 0x189

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v17

    const v1, 0x18a

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v21

    const v1, 0x18b

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v18

    const v1, 0x18c

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v20

    const v1, 0x18d

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v22

    const v1, 0x18e

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v24

    const v1, 0x18f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v25

    sput-object v0, Lcn/hutool/core/date/Month;->ALIASES:[Ljava/lang/String;

    invoke-static {}, Lcn/hutool/core/date/Month;->values()[Lcn/hutool/core/date/Month;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/Month;->ENUMS:[Lcn/hutool/core/date/Month;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcn/hutool/core/date/Month;->value:I

    return-void
.end method

.method public static getLastDay(IZ)I
    .locals 3

    invoke-static {p0}, Lcn/hutool/core/date/Month;->of(I)Lcn/hutool/core/date/Month;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const v2, 0x1be

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, p0, v1}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, p1}, Lcn/hutool/core/date/Month;->getLastDay(Z)I

    move-result p0

    return p0
.end method

.method public static of(I)Lcn/hutool/core/date/Month;
    .locals 2

    sget-object v0, Lcn/hutool/core/date/Month;->ENUMS:[Lcn/hutool/core/date/Month;

    array-length v1, v0

    if-ge p0, v1, :cond_1

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    aget-object p0, v0, p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static of(Ljava/lang/String;)Lcn/hutool/core/date/Month;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-static {p0}, Lcn/hutool/core/lang/Assert;->notBlank(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    sget-object v0, Lcn/hutool/core/date/Month;->ALIASES:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcn/hutool/core/util/ArrayUtil;->indexOfIgnoreCase([Ljava/lang/CharSequence;Ljava/lang/CharSequence;)I

    move-result v0

    invoke-static {v0}, Lcn/hutool/core/date/Month;->of(I)Lcn/hutool/core/date/Month;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/core/date/Month;->valueOf(Ljava/lang/String;)Lcn/hutool/core/date/Month;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public static of(Ljava/time/Month;)Lcn/hutool/core/date/Month;
    .locals 0

    invoke-virtual {p0}, Ljava/time/Month;->ordinal()I

    move-result p0

    invoke-static {p0}, Lcn/hutool/core/date/Month;->of(I)Lcn/hutool/core/date/Month;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/core/date/Month;
    .locals 1

    const-class v0, Lcn/hutool/core/date/Month;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/core/date/Month;

    return-object p0
.end method

.method public static values()[Lcn/hutool/core/date/Month;
    .locals 1

    sget-object v0, Lcn/hutool/core/date/Month;->$VALUES:[Lcn/hutool/core/date/Month;

    invoke-virtual {v0}, [Lcn/hutool/core/date/Month;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/core/date/Month;

    return-object v0
.end method


# virtual methods
.method public getDisplayName(Ljava/time/format/TextStyle;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/hutool/core/date/Month;->getDisplayName(Ljava/time/format/TextStyle;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDisplayName(Ljava/time/format/TextStyle;Ljava/util/Locale;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/core/date/Month;->toJdkMonth()Ljava/time/Month;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/time/Month;->getDisplayName(Ljava/time/format/TextStyle;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getLastDay(Z)I
    .locals 2

    sget-object v0, Lcn/hutool/core/date/Month$1;->$SwitchMap$cn$hutool$core$date$Month:[I

    invoke-virtual {p0}, Lcn/hutool/core/date/Month;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 p1, 0x2

    if-eq v0, p1, :cond_0

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    const/4 p1, 0x4

    if-eq v0, p1, :cond_0

    const/4 p1, 0x5

    if-eq v0, p1, :cond_0

    const/16 p1, 0x1f

    return p1

    :cond_0
    const/16 p1, 0x1e

    return p1

    :cond_1
    if-eqz p1, :cond_2

    const/16 p1, 0x1d

    return p1

    :cond_2
    const/16 p1, 0x1c

    return p1
.end method

.method public getValue()I
    .locals 1

    iget v0, p0, Lcn/hutool/core/date/Month;->value:I

    return v0
.end method

.method public getValueBaseOne()I
    .locals 4

    sget-object v0, Lcn/hutool/core/date/Month;->UNDECIMBER:Lcn/hutool/core/date/Month;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p0, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const v3, 0x1bf

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v2}, Lcn/hutool/core/lang/Assert;->isFalse(ZLjava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcn/hutool/core/date/Month;->getValue()I

    move-result v0

    add-int/2addr v0, v1

    return v0
.end method

.method public toJdkMonth()Ljava/time/Month;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/core/date/Month;->getValueBaseOne()I

    move-result v0

    invoke-static {v0}, Ljava/time/Month;->of(I)Ljava/time/Month;

    move-result-object v0

    return-object v0
.end method
