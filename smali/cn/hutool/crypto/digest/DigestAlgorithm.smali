.class public final enum Lcn/hutool/crypto/digest/DigestAlgorithm;
.super Ljava/lang/Enum;
.source "DigestAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/crypto/digest/DigestAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/crypto/digest/DigestAlgorithm;

.field public static final enum MD2:Lcn/hutool/crypto/digest/DigestAlgorithm;

.field public static final enum MD5:Lcn/hutool/crypto/digest/DigestAlgorithm;

.field public static final enum SHA1:Lcn/hutool/crypto/digest/DigestAlgorithm;

.field public static final enum SHA256:Lcn/hutool/crypto/digest/DigestAlgorithm;

.field public static final enum SHA384:Lcn/hutool/crypto/digest/DigestAlgorithm;

.field public static final enum SHA512:Lcn/hutool/crypto/digest/DigestAlgorithm;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcn/hutool/crypto/digest/DigestAlgorithm;

    const v1, 0x951

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcn/hutool/crypto/digest/DigestAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/crypto/digest/DigestAlgorithm;->MD2:Lcn/hutool/crypto/digest/DigestAlgorithm;

    new-instance v1, Lcn/hutool/crypto/digest/DigestAlgorithm;

    const v2, 0x4da

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v2}, Lcn/hutool/crypto/digest/DigestAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/crypto/digest/DigestAlgorithm;->MD5:Lcn/hutool/crypto/digest/DigestAlgorithm;

    new-instance v2, Lcn/hutool/crypto/digest/DigestAlgorithm;

    const/4 v3, 0x2

    const v4, 0x952

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x953

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5, v3, v4}, Lcn/hutool/crypto/digest/DigestAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcn/hutool/crypto/digest/DigestAlgorithm;->SHA1:Lcn/hutool/crypto/digest/DigestAlgorithm;

    new-instance v3, Lcn/hutool/crypto/digest/DigestAlgorithm;

    const/4 v4, 0x3

    const v5, 0x4f

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const v6, 0x954

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6, v4, v5}, Lcn/hutool/crypto/digest/DigestAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcn/hutool/crypto/digest/DigestAlgorithm;->SHA256:Lcn/hutool/crypto/digest/DigestAlgorithm;

    new-instance v4, Lcn/hutool/crypto/digest/DigestAlgorithm;

    const/4 v5, 0x4

    const v6, 0x955

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const v7, 0x956

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7, v5, v6}, Lcn/hutool/crypto/digest/DigestAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcn/hutool/crypto/digest/DigestAlgorithm;->SHA384:Lcn/hutool/crypto/digest/DigestAlgorithm;

    new-instance v5, Lcn/hutool/crypto/digest/DigestAlgorithm;

    const/4 v6, 0x5

    const v7, 0x957

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const v8, 0x958

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8, v6, v7}, Lcn/hutool/crypto/digest/DigestAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lcn/hutool/crypto/digest/DigestAlgorithm;->SHA512:Lcn/hutool/crypto/digest/DigestAlgorithm;

    filled-new-array/range {v0 .. v5}, [Lcn/hutool/crypto/digest/DigestAlgorithm;

    move-result-object v0

    sput-object v0, Lcn/hutool/crypto/digest/DigestAlgorithm;->$VALUES:[Lcn/hutool/crypto/digest/DigestAlgorithm;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcn/hutool/crypto/digest/DigestAlgorithm;->value:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/crypto/digest/DigestAlgorithm;
    .locals 1

    const-class v0, Lcn/hutool/crypto/digest/DigestAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/crypto/digest/DigestAlgorithm;

    return-object p0
.end method

.method public static values()[Lcn/hutool/crypto/digest/DigestAlgorithm;
    .locals 2

    sget-object v0, Lcn/hutool/crypto/digest/DigestAlgorithm;->$VALUES:[Lcn/hutool/crypto/digest/DigestAlgorithm;

    invoke-virtual {v0}, [Lcn/hutool/crypto/digest/DigestAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/crypto/digest/DigestAlgorithm;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/crypto/digest/DigestAlgorithm;->value:Ljava/lang/String;

    return-object v0
.end method
