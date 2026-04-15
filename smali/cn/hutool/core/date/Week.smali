.class public final enum Lcn/hutool/core/date/Week;
.super Ljava/lang/Enum;
.source "Week.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/core/date/Week;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/core/date/Week;

.field private static final ALIASES:[Ljava/lang/String;

.field private static final ENUMS:[Lcn/hutool/core/date/Week;

.field public static final enum FRIDAY:Lcn/hutool/core/date/Week;

.field public static final enum MONDAY:Lcn/hutool/core/date/Week;

.field public static final enum SATURDAY:Lcn/hutool/core/date/Week;

.field public static final enum SUNDAY:Lcn/hutool/core/date/Week;

.field public static final enum THURSDAY:Lcn/hutool/core/date/Week;

.field public static final enum TUESDAY:Lcn/hutool/core/date/Week;

.field public static final enum WEDNESDAY:Lcn/hutool/core/date/Week;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcn/hutool/core/date/Week;

    const v1, 0x1db

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-direct {v0, v1, v7, v8}, Lcn/hutool/core/date/Week;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcn/hutool/core/date/Week;->SUNDAY:Lcn/hutool/core/date/Week;

    new-instance v1, Lcn/hutool/core/date/Week;

    const v2, 0x1dc

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x2

    invoke-direct {v1, v2, v8, v9}, Lcn/hutool/core/date/Week;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcn/hutool/core/date/Week;->MONDAY:Lcn/hutool/core/date/Week;

    new-instance v2, Lcn/hutool/core/date/Week;

    const v3, 0x1dd

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x3

    invoke-direct {v2, v3, v9, v10}, Lcn/hutool/core/date/Week;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcn/hutool/core/date/Week;->TUESDAY:Lcn/hutool/core/date/Week;

    new-instance v3, Lcn/hutool/core/date/Week;

    const v4, 0x1de

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x4

    invoke-direct {v3, v4, v10, v11}, Lcn/hutool/core/date/Week;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcn/hutool/core/date/Week;->WEDNESDAY:Lcn/hutool/core/date/Week;

    new-instance v4, Lcn/hutool/core/date/Week;

    const v5, 0x1df

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const/4 v12, 0x5

    invoke-direct {v4, v5, v11, v12}, Lcn/hutool/core/date/Week;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcn/hutool/core/date/Week;->THURSDAY:Lcn/hutool/core/date/Week;

    new-instance v5, Lcn/hutool/core/date/Week;

    const v6, 0x1e0

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const/4 v13, 0x6

    invoke-direct {v5, v6, v12, v13}, Lcn/hutool/core/date/Week;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcn/hutool/core/date/Week;->FRIDAY:Lcn/hutool/core/date/Week;

    new-instance v6, Lcn/hutool/core/date/Week;

    const v14, 0x1e1

    invoke-static {v14}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x7

    invoke-direct {v6, v14, v13, v15}, Lcn/hutool/core/date/Week;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcn/hutool/core/date/Week;->SATURDAY:Lcn/hutool/core/date/Week;

    filled-new-array/range {v0 .. v6}, [Lcn/hutool/core/date/Week;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/Week;->$VALUES:[Lcn/hutool/core/date/Week;

    new-array v0, v15, [Ljava/lang/String;

    const v1, 0x17d

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    const v1, 0x17e

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v8

    const v1, 0x17f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v9

    const v1, 0x180

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v10

    const v1, 0x181

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v11

    const v1, 0x182

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v12

    const v1, 0x183

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v13

    sput-object v0, Lcn/hutool/core/date/Week;->ALIASES:[Ljava/lang/String;

    invoke-static {}, Lcn/hutool/core/date/Week;->values()[Lcn/hutool/core/date/Week;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/Week;->ENUMS:[Lcn/hutool/core/date/Week;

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

    iput p3, p0, Lcn/hutool/core/date/Week;->value:I

    return-void
.end method

.method public static of(I)Lcn/hutool/core/date/Week;
    .locals 2

    sget-object v0, Lcn/hutool/core/date/Week;->ENUMS:[Lcn/hutool/core/date/Week;

    array-length v1, v0

    if-gt p0, v1, :cond_1

    const/4 v1, 0x1

    if-ge p0, v1, :cond_0

    goto :goto_0

    :cond_0
    sub-int/2addr p0, v1

    aget-object p0, v0, p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static of(Ljava/lang/String;)Lcn/hutool/core/date/Week;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-static {p0}, Lcn/hutool/core/lang/Assert;->notBlank(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    sget-object v0, Lcn/hutool/core/date/Week;->ALIASES:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcn/hutool/core/util/ArrayUtil;->indexOfIgnoreCase([Ljava/lang/CharSequence;Ljava/lang/CharSequence;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcn/hutool/core/date/Week;->of(I)Lcn/hutool/core/date/Week;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/core/date/Week;->valueOf(Ljava/lang/String;)Lcn/hutool/core/date/Week;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public static of(Ljava/time/DayOfWeek;)Lcn/hutool/core/date/Week;
    .locals 2

    invoke-static {p0}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/time/DayOfWeek;->getValue()I

    move-result p0

    const/4 v0, 0x1

    add-int/2addr p0, v0

    const/16 v1, 0x8

    if-ne v1, p0, :cond_0

    goto :goto_0

    :cond_0
    move v0, p0

    :goto_0
    invoke-static {v0}, Lcn/hutool/core/date/Week;->of(I)Lcn/hutool/core/date/Week;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/core/date/Week;
    .locals 1

    const-class v0, Lcn/hutool/core/date/Week;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/core/date/Week;

    return-object p0
.end method

.method public static values()[Lcn/hutool/core/date/Week;
    .locals 1

    sget-object v0, Lcn/hutool/core/date/Week;->$VALUES:[Lcn/hutool/core/date/Week;

    invoke-virtual {v0}, [Lcn/hutool/core/date/Week;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/core/date/Week;

    return-object v0
.end method


# virtual methods
.method public getIso8601Value()I
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/core/date/Week;->getValue()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-nez v0, :cond_0

    const/4 v0, 0x7

    :cond_0
    return v0
.end method

.method public getValue()I
    .locals 1

    iget v0, p0, Lcn/hutool/core/date/Week;->value:I

    return v0
.end method

.method public toChinese()Ljava/lang/String;
    .locals 1

    const v0, 0x1e2

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/hutool/core/date/Week;->toChinese(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toChinese(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcn/hutool/core/date/Week$1;->$SwitchMap$cn$hutool$core$date$Week:[I

    invoke-virtual {p0}, Lcn/hutool/core/date/Week;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const/4 p1, 0x0

    return-object p1

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v0, 0x1e3

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v0, 0x1e4

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v0, 0x1e5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v0, 0x1e6

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v0, 0x1e7

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v0, 0x1e8

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v0, 0x1a4

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public toJdkDayOfWeek()Ljava/time/DayOfWeek;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/core/date/Week;->getIso8601Value()I

    move-result v0

    invoke-static {v0}, Ljava/time/DayOfWeek;->of(I)Ljava/time/DayOfWeek;

    move-result-object v0

    return-object v0
.end method
