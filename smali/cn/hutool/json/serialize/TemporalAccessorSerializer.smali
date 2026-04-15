.class public Lcn/hutool/json/serialize/TemporalAccessorSerializer;
.super Ljava/lang/Object;
.source "TemporalAccessorSerializer.java"

# interfaces
.implements Lcn/hutool/json/serialize/JSONObjectSerializer;
.implements Lcn/hutool/json/serialize/JSONDeserializer;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcn/hutool/json/serialize/JSONObjectSerializer<",
        "Ljava/time/temporal/TemporalAccessor;",
        ">;",
        "Lcn/hutool/json/serialize/JSONDeserializer<",
        "Ljava/time/temporal/TemporalAccessor;",
        ">;"
    }
.end annotation


# static fields
.field private static final DAY_KEY:Ljava/lang/String;

.field private static final HOUR_KEY:Ljava/lang/String;

.field private static final MINUTE_KEY:Ljava/lang/String;

.field private static final MONTH_KEY:Ljava/lang/String;

.field private static final NANO_KEY:Ljava/lang/String;

.field private static final SECOND_KEY:Ljava/lang/String;

.field private static final YEAR_KEY:Ljava/lang/String;


# instance fields
.field private final temporalAccessorClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Ljava/time/temporal/TemporalAccessor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x129

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->DAY_KEY:Ljava/lang/String;

    const v0, 0x12d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->HOUR_KEY:Ljava/lang/String;

    const v0, 0x12c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->MINUTE_KEY:Ljava/lang/String;

    const v0, 0x12a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->MONTH_KEY:Ljava/lang/String;

    const v0, 0x12f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->NANO_KEY:Ljava/lang/String;

    const v0, 0x12e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->SECOND_KEY:Ljava/lang/String;

    const v0, 0x12b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->YEAR_KEY:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Ljava/time/temporal/TemporalAccessor;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->temporalAccessorClass:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public bridge synthetic deserialize(Lcn/hutool/json/JSON;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1}, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->deserialize(Lcn/hutool/json/JSON;)Ljava/time/temporal/TemporalAccessor;

    move-result-object p1

    return-object p1
.end method

.method public deserialize(Lcn/hutool/json/JSON;)Ljava/time/temporal/TemporalAccessor;
    .locals 10

    check-cast p1, Lcn/hutool/json/JSONObject;

    const-class v0, Ljava/time/LocalDate;

    iget-object v1, p0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->temporalAccessorClass:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v1, 0x12f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x12e

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x12c

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x12d

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    if-nez v0, :cond_2

    const-class v0, Ljava/time/LocalDateTime;

    iget-object v5, p0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->temporalAccessorClass:Ljava/lang/Class;

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-class v0, Ljava/time/LocalTime;

    iget-object v5, p0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->temporalAccessorClass:Ljava/lang/Class;

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1, v4}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v3}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1, v2}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1, v1}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, v3, v2, p1}, Ljava/time/LocalTime;->of(IIII)Ljava/time/LocalTime;

    move-result-object p1

    return-object p1

    :cond_1
    new-instance p1, Lcn/hutool/json/JSONException;

    iget-object v0, p0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->temporalAccessorClass:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0xb54

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1, v0}, Lcn/hutool/json/JSONException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    :cond_2
    :goto_0
    const v0, 0x12b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v0

    const v5, 0xb55

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Object;

    invoke-static {v0, v5, v7}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const v5, 0x12a

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v7

    if-nez v7, :cond_3

    invoke-virtual {p1, v5}, Lcn/hutool/json/JSONObject;->getStr(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/time/Month;->valueOf(Ljava/lang/String;)Ljava/time/Month;

    move-result-object v5

    const v7, 0xb56

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    new-array v8, v6, [Ljava/lang/Object;

    invoke-static {v5, v7, v8}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/time/Month;->getValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :cond_3
    const v5, 0x129

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v5

    if-nez v5, :cond_4

    const v5, 0xb57

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v5

    const v8, 0xb58

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    invoke-static {v5, v8, v9}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v0, v7, v5}, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;

    move-result-object v0

    const-class v5, Ljava/time/LocalDate;

    iget-object v7, p0, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->temporalAccessorClass:Ljava/lang/Class;

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    return-object v0

    :cond_5
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1, v3, v5}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1, v2, v5}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1, v1, v5}, Lcn/hutool/json/JSONObject;->getInt(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v4, v3, v2, p1}, Ljava/time/LocalTime;->of(IIII)Ljava/time/LocalTime;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/time/LocalDateTime;->of(Ljava/time/LocalDate;Ljava/time/LocalTime;)Ljava/time/LocalDateTime;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic serialize(Lcn/hutool/json/JSON;Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcn/hutool/json/JSONObject;

    check-cast p2, Ljava/time/temporal/TemporalAccessor;

    invoke-virtual {p0, p1, p2}, Lcn/hutool/json/serialize/TemporalAccessorSerializer;->serialize(Lcn/hutool/json/JSONObject;Ljava/time/temporal/TemporalAccessor;)V

    return-void
.end method

.method public serialize(Lcn/hutool/json/JSONObject;Ljava/time/temporal/TemporalAccessor;)V
    .locals 8

    instance-of v0, p2, Ljava/time/LocalDate;

    const v1, 0x129

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x12a

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x12b

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v0, :cond_0

    check-cast p2, Ljava/time/LocalDate;

    invoke-virtual {p2}, Ljava/time/LocalDate;->getYear()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalDate;->getMonthValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalDate;->getDayOfMonth()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    return-void

    :cond_0
    instance-of v0, p2, Ljava/time/LocalDateTime;

    const v4, 0x12f

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x12e

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const v6, 0x12c

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const v7, 0x12d

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    if-eqz v0, :cond_1

    check-cast p2, Ljava/time/LocalDateTime;

    invoke-virtual {p2}, Ljava/time/LocalDateTime;->getYear()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalDateTime;->getMonthValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalDateTime;->getDayOfMonth()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalDateTime;->getHour()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v7, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalDateTime;->getMinute()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v6, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalDateTime;->getSecond()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v5, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalDateTime;->getNano()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, v4, p2}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    return-void

    :cond_1
    instance-of v0, p2, Ljava/time/LocalTime;

    if-eqz v0, :cond_2

    check-cast p2, Ljava/time/LocalTime;

    invoke-virtual {p2}, Ljava/time/LocalTime;->getHour()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v7, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalTime;->getMinute()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v6, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalTime;->getSecond()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v5, v0}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    invoke-virtual {p2}, Ljava/time/LocalTime;->getNano()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, v4, p2}, Lcn/hutool/json/JSONObject;->set(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/JSONObject;

    return-void

    :cond_2
    new-instance p1, Lcn/hutool/json/JSONException;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const v0, 0xb59

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, p2}, Lcn/hutool/json/JSONException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method
