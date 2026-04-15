.class public Lcn/hutool/core/codec/BCD;
.super Ljava/lang/Object;
.source "BCD.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ascToBcd(B)B
    .locals 2

    const/16 v0, 0x30

    if-lt p0, v0, :cond_1

    const/16 v1, 0x39

    if-gt p0, v1, :cond_1

    :cond_0
    sub-int/2addr p0, v0

    :goto_0
    int-to-byte p0, p0

    return p0

    :cond_1
    const/16 v1, 0x41

    if-lt p0, v1, :cond_2

    const/16 v1, 0x46

    if-gt p0, v1, :cond_2

    add-int/lit8 p0, p0, -0x37

    goto :goto_0

    :cond_2
    const/16 v1, 0x61

    if-lt p0, v1, :cond_0

    const/16 v1, 0x66

    if-gt p0, v1, :cond_0

    add-int/lit8 p0, p0, -0x57

    goto :goto_0
.end method

.method public static ascToBcd([B)[B
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const v1, 0x44

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    array-length v0, p0

    invoke-static {p0, v0}, Lcn/hutool/core/codec/BCD;->ascToBcd([BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static ascToBcd([BI)[B
    .locals 6

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const v2, 0x44

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v1}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    div-int/lit8 v1, p1, 0x2

    new-array v1, v1, [B

    move v2, v0

    move v3, v2

    :goto_0
    add-int/lit8 v4, p1, 0x1

    div-int/lit8 v4, v4, 0x2

    if-ge v2, v4, :cond_1

    add-int/lit8 v4, v3, 0x1

    aget-byte v5, p0, v3

    invoke-static {v5}, Lcn/hutool/core/codec/BCD;->ascToBcd(B)B

    move-result v5

    aput-byte v5, v1, v2

    if-lt v4, p1, :cond_0

    move v3, v4

    move v4, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x2

    aget-byte v4, p0, v4

    invoke-static {v4}, Lcn/hutool/core/codec/BCD;->ascToBcd(B)B

    move-result v4

    :goto_1
    aget-byte v5, v1, v2

    shl-int/lit8 v5, v5, 0x4

    add-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static bcdToStr([B)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const v2, 0x45

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v1}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [C

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_2

    aget-byte v2, p0, v0

    and-int/lit16 v3, v2, 0xf0

    shr-int/lit8 v3, v3, 0x4

    and-int/lit8 v3, v3, 0xf

    int-to-char v3, v3

    mul-int/lit8 v4, v0, 0x2

    const/16 v5, 0x9

    if-le v3, v5, :cond_0

    add-int/lit8 v3, v3, 0x37

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x30

    :goto_1
    int-to-char v3, v3

    aput-char v3, v1, v4

    and-int/lit8 v2, v2, 0xf

    int-to-char v2, v2

    add-int/lit8 v4, v4, 0x1

    if-le v2, v5, :cond_1

    add-int/lit8 v2, v2, 0x37

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x30

    :goto_2
    int-to-char v2, v2

    aput-char v2, v1, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static strToBcd(Ljava/lang/String;)[B
    .locals 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const v2, 0x46

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v1}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const v2, 0x47

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    :cond_0
    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    shr-int/lit8 v1, v1, 0x1

    :cond_1
    new-array v1, v1, [B

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    div-int/2addr v4, v2

    if-ge v0, v4, :cond_6

    mul-int/lit8 v4, v0, 0x2

    aget-byte v5, v3, v4

    const/16 v6, 0x7a

    const/16 v7, 0x39

    const/16 v8, 0x61

    const/16 v9, 0x30

    if-lt v5, v9, :cond_2

    if-gt v5, v7, :cond_2

    add-int/lit8 v5, v5, -0x30

    goto :goto_1

    :cond_2
    if-lt v5, v8, :cond_3

    if-gt v5, v6, :cond_3

    add-int/lit8 v5, v5, -0x57

    goto :goto_1

    :cond_3
    add-int/lit8 v5, v5, -0x37

    :goto_1
    add-int/lit8 v4, v4, 0x1

    aget-byte v4, v3, v4

    if-lt v4, v9, :cond_4

    if-gt v4, v7, :cond_4

    add-int/lit8 v4, v4, -0x30

    goto :goto_2

    :cond_4
    if-lt v4, v8, :cond_5

    if-gt v4, v6, :cond_5

    add-int/lit8 v4, v4, -0x57

    goto :goto_2

    :cond_5
    add-int/lit8 v4, v4, -0x37

    :goto_2
    shl-int/lit8 v5, v5, 0x4

    add-int/2addr v5, v4

    int-to-byte v4, v5

    aput-byte v4, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_6
    return-object v1
.end method
