.class public Lcn/hutool/json/serialize/JSONWriter;
.super Ljava/io/Writer;
.source "JSONWriter.java"


# instance fields
.field private arrayMode:Z

.field private final config:Lcn/hutool/json/JSONConfig;

.field private final indent:I

.field private final indentFactor:I

.field private needSeparator:Z

.field private final writer:Ljava/io/Writer;


# direct methods
.method public constructor <init>(Ljava/io/Writer;IILcn/hutool/json/JSONConfig;)V
    .locals 0

    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    iput-object p1, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    iput p2, p0, Lcn/hutool/json/serialize/JSONWriter;->indentFactor:I

    iput p3, p0, Lcn/hutool/json/serialize/JSONWriter;->indent:I

    iput-object p4, p0, Lcn/hutool/json/serialize/JSONWriter;->config:Lcn/hutool/json/JSONConfig;

    return-void
.end method

.method private static formatDate(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-static {p1}, Lcn/hutool/core/util/StrUtil;->isNotBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    instance-of v0, p0, Ljava/time/temporal/TemporalAccessor;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/time/temporal/TemporalAccessor;

    invoke-static {p0, p1}, Lcn/hutool/core/date/TemporalAccessorUtil;->format(Ljava/time/temporal/TemporalAccessor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcn/hutool/core/convert/Convert;->toDate(Ljava/lang/Object;)Ljava/util/Date;

    move-result-object p0

    invoke-static {p0, p1}, Lcn/hutool/core/date/DateUtil;->format(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    const v0, 0x118

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const v0, 0x2c2

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_2
    :goto_1
    return-object p0

    :cond_3
    instance-of p1, p0, Ljava/time/temporal/TemporalAccessor;

    if-eqz p1, :cond_4

    check-cast p0, Ljava/time/temporal/TemporalAccessor;

    invoke-static {p0}, Lcn/hutool/core/date/TemporalAccessorUtil;->toEpochMilli(Ljava/time/temporal/TemporalAccessor;)J

    move-result-wide p0

    goto :goto_2

    :cond_4
    instance-of p1, p0, Ljava/util/Date;

    if-eqz p1, :cond_5

    check-cast p0, Ljava/util/Date;

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide p0

    goto :goto_2

    :cond_5
    instance-of p1, p0, Ljava/util/Calendar;

    if-eqz p1, :cond_6

    check-cast p0, Ljava/util/Calendar;

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    :goto_2
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xb53

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static of(Ljava/io/Writer;IILcn/hutool/json/JSONConfig;)Lcn/hutool/json/serialize/JSONWriter;
    .locals 1

    new-instance v0, Lcn/hutool/json/serialize/JSONWriter;

    invoke-direct {v0, p0, p1, p2, p3}, Lcn/hutool/json/serialize/JSONWriter;-><init>(Ljava/io/Writer;IILcn/hutool/json/JSONConfig;)V

    return-object v0
.end method

.method private writeBooleanValue(Ljava/lang/Boolean;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;

    return-void
.end method

.method private writeJSONStringValue(Lcn/hutool/json/JSONString;)V
    .locals 1

    :try_start_0
    invoke-interface {p1}, Lcn/hutool/json/JSONString;->toJSONString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeStrValue(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception p1

    new-instance v0, Lcn/hutool/json/JSONException;

    invoke-direct {v0, p1}, Lcn/hutool/json/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private writeLF()Lcn/hutool/json/serialize/JSONWriter;
    .locals 1

    iget v0, p0, Lcn/hutool/json/serialize/JSONWriter;->indentFactor:I

    if-lez v0, :cond_0

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(C)Lcn/hutool/json/serialize/JSONWriter;

    :cond_0
    return-object p0
.end method

.method private writeNumberValue(Ljava/lang/Number;)V
    .locals 1

    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->config:Lcn/hutool/json/JSONConfig;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcn/hutool/json/JSONConfig;->isStripTrailingZeros()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    invoke-static {p1, v0}, Lcn/hutool/core/util/NumberUtil;->toStr(Ljava/lang/Number;Z)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;

    return-void
.end method

.method private writeObjValue(Ljava/lang/Object;Lcn/hutool/core/lang/Filter;)Lcn/hutool/json/serialize/JSONWriter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lcn/hutool/core/lang/Filter<",
            "Lcn/hutool/core/lang/mutable/MutablePair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;>;)",
            "Lcn/hutool/json/serialize/JSONWriter;"
        }
    .end annotation

    iget v0, p0, Lcn/hutool/json/serialize/JSONWriter;->indentFactor:I

    iget v1, p0, Lcn/hutool/json/serialize/JSONWriter;->indent:I

    add-int/2addr v1, v0

    if-eqz p1, :cond_f

    instance-of v2, p1, Lcn/hutool/json/JSONNull;

    if-eqz v2, :cond_0

    goto/16 :goto_4

    :cond_0
    instance-of v2, p1, Lcn/hutool/json/JSON;

    if-eqz v2, :cond_3

    instance-of v2, p1, Lcn/hutool/json/JSONObject;

    if-eqz v2, :cond_1

    check-cast p1, Lcn/hutool/json/JSONObject;

    iget-object v2, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p1, v2, v0, v1, p2}, Lcn/hutool/json/JSONObject;->write(Ljava/io/Writer;IILcn/hutool/core/lang/Filter;)Ljava/io/Writer;

    return-object p0

    :cond_1
    instance-of v2, p1, Lcn/hutool/json/JSONArray;

    if-eqz v2, :cond_2

    check-cast p1, Lcn/hutool/json/JSONArray;

    iget-object v2, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p1, v2, v0, v1, p2}, Lcn/hutool/json/JSONArray;->write(Ljava/io/Writer;IILcn/hutool/core/lang/Filter;)Ljava/io/Writer;

    :cond_2
    return-object p0

    :cond_3
    instance-of p2, p1, Ljava/util/Map;

    if-nez p2, :cond_e

    instance-of p2, p1, Ljava/util/Map$Entry;

    if-eqz p2, :cond_4

    goto/16 :goto_3

    :cond_4
    instance-of p2, p1, Ljava/lang/Iterable;

    if-nez p2, :cond_d

    instance-of p2, p1, Ljava/util/Iterator;

    if-nez p2, :cond_d

    invoke-static {p1}, Lcn/hutool/core/util/ArrayUtil;->isArray(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_2

    :cond_5
    instance-of p2, p1, Ljava/lang/Number;

    if-eqz p2, :cond_6

    check-cast p1, Ljava/lang/Number;

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeNumberValue(Ljava/lang/Number;)V

    return-object p0

    :cond_6
    instance-of p2, p1, Ljava/util/Date;

    if-nez p2, :cond_a

    instance-of p2, p1, Ljava/util/Calendar;

    if-nez p2, :cond_a

    instance-of p2, p1, Ljava/time/temporal/TemporalAccessor;

    if-eqz p2, :cond_7

    goto :goto_0

    :cond_7
    instance-of p2, p1, Ljava/lang/Boolean;

    if-eqz p2, :cond_8

    check-cast p1, Ljava/lang/Boolean;

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeBooleanValue(Ljava/lang/Boolean;)V

    return-object p0

    :cond_8
    instance-of p2, p1, Lcn/hutool/json/JSONString;

    if-eqz p2, :cond_9

    check-cast p1, Lcn/hutool/json/JSONString;

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeJSONStringValue(Lcn/hutool/json/JSONString;)V

    return-object p0

    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeStrValue(Ljava/lang/String;)V

    return-object p0

    :cond_a
    :goto_0
    instance-of p2, p1, Ljava/time/MonthDay;

    if-eqz p2, :cond_b

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeStrValue(Ljava/lang/String;)V

    return-object p0

    :cond_b
    iget-object p2, p0, Lcn/hutool/json/serialize/JSONWriter;->config:Lcn/hutool/json/JSONConfig;

    if-nez p2, :cond_c

    const/4 p2, 0x0

    goto :goto_1

    :cond_c
    invoke-virtual {p2}, Lcn/hutool/json/JSONConfig;->getDateFormat()Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-static {p1, p2}, Lcn/hutool/json/serialize/JSONWriter;->formatDate(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;

    return-object p0

    :cond_d
    :goto_2
    new-instance p2, Lcn/hutool/json/JSONArray;

    invoke-direct {p2, p1}, Lcn/hutool/json/JSONArray;-><init>(Ljava/lang/Object;)V

    iget-object p1, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    iget v0, p0, Lcn/hutool/json/serialize/JSONWriter;->indentFactor:I

    invoke-virtual {p2, p1, v0, v1}, Lcn/hutool/json/JSONArray;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    return-object p0

    :cond_e
    :goto_3
    new-instance p2, Lcn/hutool/json/JSONObject;

    invoke-direct {p2, p1}, Lcn/hutool/json/JSONObject;-><init>(Ljava/lang/Object;)V

    iget-object p1, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    iget v0, p0, Lcn/hutool/json/serialize/JSONWriter;->indentFactor:I

    invoke-virtual {p2, p1, v0, v1}, Lcn/hutool/json/JSONObject;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    return-object p0

    :cond_f
    :goto_4
    sget-object p1, Lcn/hutool/json/JSONNull;->NULL:Lcn/hutool/json/JSONNull;

    invoke-virtual {p1}, Lcn/hutool/json/JSONNull;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;

    return-object p0
.end method

.method private writeRaw(C)Lcn/hutool/json/serialize/JSONWriter;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    new-instance v0, Lcn/hutool/core/io/IORuntimeException;

    invoke-direct {v0, p1}, Lcn/hutool/core/io/IORuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private writeRaw(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    new-instance v0, Lcn/hutool/core/io/IORuntimeException;

    invoke-direct {v0, p1}, Lcn/hutool/core/io/IORuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private writeSpace(I)V
    .locals 2

    iget v0, p0, Lcn/hutool/json/serialize/JSONWriter;->indentFactor:I

    if-lez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    const/16 v1, 0x20

    invoke-direct {p0, v1}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(C)Lcn/hutool/json/serialize/JSONWriter;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeStrValue(Ljava/lang/String;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    invoke-static {p1, v0}, Lcn/hutool/json/JSONUtil;->quote(Ljava/lang/String;Ljava/io/Writer;)Ljava/io/Writer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    new-instance v0, Lcn/hutool/core/io/IORuntimeException;

    invoke-direct {v0, p1}, Lcn/hutool/core/io/IORuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private writeValueDirect(Ljava/lang/Object;Lcn/hutool/core/lang/Filter;)Lcn/hutool/json/serialize/JSONWriter;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lcn/hutool/core/lang/Filter<",
            "Lcn/hutool/core/lang/mutable/MutablePair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;>;)",
            "Lcn/hutool/json/serialize/JSONWriter;"
        }
    .end annotation

    iget-boolean v0, p0, Lcn/hutool/json/serialize/JSONWriter;->arrayMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcn/hutool/json/serialize/JSONWriter;->needSeparator:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    invoke-direct {p0, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(C)Lcn/hutool/json/serialize/JSONWriter;

    :cond_0
    invoke-direct {p0}, Lcn/hutool/json/serialize/JSONWriter;->writeLF()Lcn/hutool/json/serialize/JSONWriter;

    move-result-object v0

    iget v2, p0, Lcn/hutool/json/serialize/JSONWriter;->indentFactor:I

    iget v3, p0, Lcn/hutool/json/serialize/JSONWriter;->indent:I

    add-int/2addr v2, v3

    invoke-direct {v0, v2}, Lcn/hutool/json/serialize/JSONWriter;->writeSpace(I)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x3a

    invoke-direct {p0, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(C)Lcn/hutool/json/serialize/JSONWriter;

    move-result-object v0

    invoke-direct {v0, v1}, Lcn/hutool/json/serialize/JSONWriter;->writeSpace(I)V

    :goto_0
    iput-boolean v1, p0, Lcn/hutool/json/serialize/JSONWriter;->needSeparator:Z

    invoke-direct {p0, p1, p2}, Lcn/hutool/json/serialize/JSONWriter;->writeObjValue(Ljava/lang/Object;Lcn/hutool/core/lang/Filter;)Lcn/hutool/json/serialize/JSONWriter;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public beginArray()Lcn/hutool/json/serialize/JSONWriter;
    .locals 1

    const/16 v0, 0x5b

    invoke-direct {p0, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(C)Lcn/hutool/json/serialize/JSONWriter;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/hutool/json/serialize/JSONWriter;->arrayMode:Z

    return-object p0
.end method

.method public beginObj()Lcn/hutool/json/serialize/JSONWriter;
    .locals 1

    const/16 v0, 0x7b

    invoke-direct {p0, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(C)Lcn/hutool/json/serialize/JSONWriter;

    return-object p0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    return-void
.end method

.method public end()Lcn/hutool/json/serialize/JSONWriter;
    .locals 2

    invoke-direct {p0}, Lcn/hutool/json/serialize/JSONWriter;->writeLF()Lcn/hutool/json/serialize/JSONWriter;

    move-result-object v0

    iget v1, p0, Lcn/hutool/json/serialize/JSONWriter;->indent:I

    invoke-direct {v0, v1}, Lcn/hutool/json/serialize/JSONWriter;->writeSpace(I)V

    iget-boolean v0, p0, Lcn/hutool/json/serialize/JSONWriter;->arrayMode:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x5d

    goto :goto_0

    :cond_0
    const/16 v0, 0x7d

    :goto_0
    invoke-direct {p0, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(C)Lcn/hutool/json/serialize/JSONWriter;

    invoke-virtual {p0}, Lcn/hutool/json/serialize/JSONWriter;->flush()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcn/hutool/json/serialize/JSONWriter;->arrayMode:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/hutool/json/serialize/JSONWriter;->needSeparator:Z

    return-object p0
.end method

.method public flush()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    new-instance v1, Lcn/hutool/core/io/IORuntimeException;

    invoke-direct {v1, v0}, Lcn/hutool/core/io/IORuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public write([CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    return-void
.end method

.method public writeField(Lcn/hutool/core/lang/mutable/MutablePair;Lcn/hutool/core/lang/Filter;)Lcn/hutool/json/serialize/JSONWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/hutool/core/lang/mutable/MutablePair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;",
            "Lcn/hutool/core/lang/Filter<",
            "Lcn/hutool/core/lang/mutable/MutablePair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;>;)",
            "Lcn/hutool/json/serialize/JSONWriter;"
        }
    .end annotation

    invoke-virtual {p1}, Lcn/hutool/core/lang/mutable/MutablePair;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/json/JSONUtil;->isNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->config:Lcn/hutool/json/JSONConfig;

    invoke-virtual {v0}, Lcn/hutool/json/JSONConfig;->isIgnoreNullValue()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_2

    invoke-interface {p2, p1}, Lcn/hutool/core/lang/Filter;->accept(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    return-object p0

    :cond_2
    :goto_1
    iget-boolean v0, p0, Lcn/hutool/json/serialize/JSONWriter;->arrayMode:Z

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcn/hutool/core/lang/mutable/MutablePair;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/util/StrUtil;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeKey(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;

    :cond_3
    invoke-virtual {p1}, Lcn/hutool/core/lang/mutable/MutablePair;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcn/hutool/json/serialize/JSONWriter;->writeValueDirect(Ljava/lang/Object;Lcn/hutool/core/lang/Filter;)Lcn/hutool/json/serialize/JSONWriter;

    move-result-object p1

    return-object p1
.end method

.method public writeField(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/json/serialize/JSONWriter;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p2}, Lcn/hutool/json/JSONUtil;->isNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->config:Lcn/hutool/json/JSONConfig;

    invoke-virtual {v0}, Lcn/hutool/json/JSONConfig;->isIgnoreNullValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeKey(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeValueDirect(Ljava/lang/Object;Lcn/hutool/core/lang/Filter;)Lcn/hutool/json/serialize/JSONWriter;

    move-result-object p1

    return-object p1
.end method

.method public writeKey(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;
    .locals 3

    iget-boolean v0, p0, Lcn/hutool/json/serialize/JSONWriter;->needSeparator:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    invoke-direct {p0, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(C)Lcn/hutool/json/serialize/JSONWriter;

    :cond_0
    invoke-direct {p0}, Lcn/hutool/json/serialize/JSONWriter;->writeLF()Lcn/hutool/json/serialize/JSONWriter;

    move-result-object v0

    iget v1, p0, Lcn/hutool/json/serialize/JSONWriter;->indentFactor:I

    iget v2, p0, Lcn/hutool/json/serialize/JSONWriter;->indent:I

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Lcn/hutool/json/serialize/JSONWriter;->writeSpace(I)V

    invoke-static {p1}, Lcn/hutool/json/JSONUtil;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/json/serialize/JSONWriter;->writeRaw(Ljava/lang/String;)Lcn/hutool/json/serialize/JSONWriter;

    move-result-object p1

    return-object p1
.end method

.method public writeValue(Ljava/lang/Object;)Lcn/hutool/json/serialize/JSONWriter;
    .locals 1

    invoke-static {p1}, Lcn/hutool/json/JSONUtil;->isNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/hutool/json/serialize/JSONWriter;->config:Lcn/hutool/json/JSONConfig;

    invoke-virtual {v0}, Lcn/hutool/json/JSONConfig;->isIgnoreNullValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcn/hutool/json/serialize/JSONWriter;->writeValueDirect(Ljava/lang/Object;Lcn/hutool/core/lang/Filter;)Lcn/hutool/json/serialize/JSONWriter;

    move-result-object p1

    return-object p1
.end method
