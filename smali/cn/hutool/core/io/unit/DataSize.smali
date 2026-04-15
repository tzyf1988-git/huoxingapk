.class public final Lcn/hutool/core/io/unit/DataSize;
.super Ljava/lang/Object;
.source "DataSize.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcn/hutool/core/io/unit/DataSize;",
        ">;"
    }
.end annotation


# static fields
.field private static final BYTES_PER_GB:J = 0x40000000L

.field private static final BYTES_PER_KB:J = 0x400L

.field private static final BYTES_PER_MB:J = 0x100000L

.field private static final BYTES_PER_TB:J = 0x10000000000L

.field private static final PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private final bytes:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const v0, 0x475

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/io/unit/DataSize;->PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    return-void
.end method

.method private static determineDataUnit(Ljava/lang/String;Lcn/hutool/core/io/unit/DataUnit;)Lcn/hutool/core/io/unit/DataUnit;
    .locals 1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lcn/hutool/core/io/unit/DataUnit;->BYTES:Lcn/hutool/core/io/unit/DataUnit;

    :goto_0
    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->isNotEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcn/hutool/core/io/unit/DataUnit;->fromSuffix(Ljava/lang/String;)Lcn/hutool/core/io/unit/DataUnit;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1
.end method

.method public static of(JLcn/hutool/core/io/unit/DataUnit;)Lcn/hutool/core/io/unit/DataSize;
    .locals 3

    if-nez p2, :cond_0

    sget-object p2, Lcn/hutool/core/io/unit/DataUnit;->BYTES:Lcn/hutool/core/io/unit/DataUnit;

    :cond_0
    new-instance v0, Lcn/hutool/core/io/unit/DataSize;

    invoke-virtual {p2}, Lcn/hutool/core/io/unit/DataUnit;->size()Lcn/hutool/core/io/unit/DataSize;

    move-result-object p2

    invoke-virtual {p2}, Lcn/hutool/core/io/unit/DataSize;->toBytes()J

    move-result-wide v1

    invoke-static {p0, p1, v1, v2}, Ljava/lang/Math;->multiplyExact(JJ)J

    move-result-wide p0

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/io/unit/DataSize;-><init>(J)V

    return-object v0
.end method

.method public static of(Ljava/math/BigDecimal;Lcn/hutool/core/io/unit/DataUnit;)Lcn/hutool/core/io/unit/DataSize;
    .locals 4

    if-nez p1, :cond_0

    sget-object p1, Lcn/hutool/core/io/unit/DataUnit;->BYTES:Lcn/hutool/core/io/unit/DataUnit;

    :cond_0
    new-instance v0, Lcn/hutool/core/io/unit/DataSize;

    new-instance v1, Ljava/math/BigDecimal;

    invoke-virtual {p1}, Lcn/hutool/core/io/unit/DataUnit;->size()Lcn/hutool/core/io/unit/DataSize;

    move-result-object p1

    invoke-virtual {p1}, Lcn/hutool/core/io/unit/DataSize;->toBytes()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/math/BigDecimal;-><init>(J)V

    invoke-virtual {p0, v1}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->longValue()J

    move-result-wide p0

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/io/unit/DataSize;-><init>(J)V

    return-object v0
.end method

.method public static ofBytes(J)Lcn/hutool/core/io/unit/DataSize;
    .locals 1

    new-instance v0, Lcn/hutool/core/io/unit/DataSize;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/io/unit/DataSize;-><init>(J)V

    return-object v0
.end method

.method public static ofGigabytes(J)Lcn/hutool/core/io/unit/DataSize;
    .locals 3

    new-instance v0, Lcn/hutool/core/io/unit/DataSize;

    const-wide/32 v1, 0x40000000

    invoke-static {p0, p1, v1, v2}, Ljava/lang/Math;->multiplyExact(JJ)J

    move-result-wide p0

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/io/unit/DataSize;-><init>(J)V

    return-object v0
.end method

.method public static ofKilobytes(J)Lcn/hutool/core/io/unit/DataSize;
    .locals 3

    new-instance v0, Lcn/hutool/core/io/unit/DataSize;

    const-wide/16 v1, 0x400

    invoke-static {p0, p1, v1, v2}, Ljava/lang/Math;->multiplyExact(JJ)J

    move-result-wide p0

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/io/unit/DataSize;-><init>(J)V

    return-object v0
.end method

.method public static ofMegabytes(J)Lcn/hutool/core/io/unit/DataSize;
    .locals 3

    new-instance v0, Lcn/hutool/core/io/unit/DataSize;

    const-wide/32 v1, 0x100000

    invoke-static {p0, p1, v1, v2}, Ljava/lang/Math;->multiplyExact(JJ)J

    move-result-wide p0

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/io/unit/DataSize;-><init>(J)V

    return-object v0
.end method

.method public static ofTerabytes(J)Lcn/hutool/core/io/unit/DataSize;
    .locals 3

    new-instance v0, Lcn/hutool/core/io/unit/DataSize;

    const-wide v1, 0x10000000000L

    invoke-static {p0, p1, v1, v2}, Ljava/lang/Math;->multiplyExact(JJ)J

    move-result-wide p0

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/io/unit/DataSize;-><init>(J)V

    return-object v0
.end method

.method public static parse(Ljava/lang/CharSequence;)Lcn/hutool/core/io/unit/DataSize;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcn/hutool/core/io/unit/DataSize;->parse(Ljava/lang/CharSequence;Lcn/hutool/core/io/unit/DataUnit;)Lcn/hutool/core/io/unit/DataSize;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/CharSequence;Lcn/hutool/core/io/unit/DataUnit;)Lcn/hutool/core/io/unit/DataSize;
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const v2, 0x476

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v1}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    sget-object v1, Lcn/hutool/core/io/unit/DataSize;->PATTERN:Ljava/util/regex/Pattern;

    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->cleanBlank(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    const-string v3, "1143"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v0}, Lcn/hutool/core/lang/Assert;->state(ZLjava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x3

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcn/hutool/core/io/unit/DataSize;->determineDataUnit(Ljava/lang/String;Lcn/hutool/core/io/unit/DataUnit;)Lcn/hutool/core/io/unit/DataUnit;

    move-result-object p1

    new-instance v0, Ljava/math/BigDecimal;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lcn/hutool/core/io/unit/DataSize;->of(Ljava/math/BigDecimal;Lcn/hutool/core/io/unit/DataUnit;)Lcn/hutool/core/io/unit/DataSize;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const v2, 0x478

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const v1, 0x479

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public compareTo(Lcn/hutool/core/io/unit/DataSize;)I
    .locals 4

    iget-wide v0, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    iget-wide v2, p1, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcn/hutool/core/io/unit/DataSize;

    invoke-virtual {p0, p1}, Lcn/hutool/core/io/unit/DataSize;->compareTo(Lcn/hutool/core/io/unit/DataSize;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    check-cast p1, Lcn/hutool/core/io/unit/DataSize;

    iget-wide v2, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    iget-wide v4, p1, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    return v0
.end method

.method public isNegative()Z
    .locals 4

    iget-wide v0, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public toBytes()J
    .locals 2

    iget-wide v0, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    return-wide v0
.end method

.method public toGigabytes()J
    .locals 4

    iget-wide v0, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    const-wide/32 v2, 0x40000000

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public toKilobytes()J
    .locals 4

    iget-wide v0, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    const-wide/16 v2, 0x400

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public toMegabytes()J
    .locals 4

    iget-wide v0, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-wide v0, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x47a

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toTerabytes()J
    .locals 4

    iget-wide v0, p0, Lcn/hutool/core/io/unit/DataSize;->bytes:J

    const-wide v2, 0x10000000000L

    div-long/2addr v0, v2

    return-wide v0
.end method
