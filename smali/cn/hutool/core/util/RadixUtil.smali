.class public Lcn/hutool/core/util/RadixUtil;
.super Ljava/lang/Object;
.source "RadixUtil.java"


# static fields
.field public static final RADIXS_34:Ljava/lang/String;

.field public static final RADIXS_59:Ljava/lang/String;

.field public static final RADIXS_SHUFFLE_34:Ljava/lang/String;

.field public static final RADIXS_SHUFFLE_59:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x89b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/util/RadixUtil;->RADIXS_34:Ljava/lang/String;

    const v0, 0x89c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/util/RadixUtil;->RADIXS_59:Ljava/lang/String;

    const v0, 0x89d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/util/RadixUtil;->RADIXS_SHUFFLE_34:Ljava/lang/String;

    const v0, 0x89e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/util/RadixUtil;->RADIXS_SHUFFLE_59:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode(Ljava/lang/String;Ljava/lang/String;)J
    .locals 8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    array-length v1, p1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    aget-char v5, p1, v4

    int-to-long v6, v0

    mul-long/2addr v2, v6

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    int-to-long v5, v5

    add-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-wide v2
.end method

.method public static decodeToInt(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lcn/hutool/core/util/RadixUtil;->decode(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method public static encode(Ljava/lang/String;I)Ljava/lang/String;
    .locals 4

    if-ltz p1, :cond_0

    int-to-long v0, p1

    goto :goto_0

    :cond_0
    not-int p1, p1

    add-int/lit8 p1, p1, 0x1

    int-to-long v0, p1

    const-wide v2, 0x100000000L

    sub-long v0, v2, v0

    :goto_0
    const/16 p1, 0x20

    invoke-static {p0, v0, v1, p1}, Lcn/hutool/core/util/RadixUtil;->encode(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encode(Ljava/lang/String;J)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    const/16 v0, 0x40

    invoke-static {p0, p1, p2, v0}, Lcn/hutool/core/util/RadixUtil;->encode(Ljava/lang/String;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const p1, 0x899

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static encode(Ljava/lang/String;JI)Ljava/lang/String;
    .locals 7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    new-array v1, p3, [C

    move v2, p3

    :cond_0
    add-int/lit8 v2, v2, -0x1

    int-to-long v3, v0

    rem-long v5, p1, v3

    long-to-int v5, v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    aput-char v5, v1, v2

    div-long/2addr p1, v3

    const-wide/16 v3, 0x0

    cmp-long v3, p1, v3

    if-gtz v3, :cond_0

    new-instance p0, Ljava/lang/String;

    sub-int/2addr p3, v2

    invoke-direct {p0, v1, v2, p3}, Ljava/lang/String;-><init>([CII)V

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const p1, 0x89a

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
