.class public final enum Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;
.super Ljava/lang/Enum;
.source "SymmetricAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

.field public static final enum AES:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

.field public static final enum ARCFOUR:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

.field public static final enum Blowfish:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

.field public static final enum DES:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

.field public static final enum DESede:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

.field public static final enum PBEWithMD5AndDES:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

.field public static final enum PBEWithSHA1AndDESede:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

.field public static final enum PBEWithSHA1AndRC2_40:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

.field public static final enum RC2:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    const v1, 0x96b

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->AES:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    new-instance v1, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    const v2, 0x96c

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v2}, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->ARCFOUR:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    new-instance v2, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    const v3, 0x96d

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4, v3}, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->Blowfish:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    new-instance v3, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    const v4, 0x8f1

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5, v4}, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->DES:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    new-instance v4, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    const v5, 0x8f2

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6, v5}, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->DESede:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    new-instance v5, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    const v6, 0x96e

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7, v6}, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->RC2:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    new-instance v6, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    const v7, 0x96f

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8, v7}, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->PBEWithMD5AndDES:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    new-instance v7, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    const v8, 0x970

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9, v8}, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->PBEWithSHA1AndDESede:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    new-instance v8, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    const v9, 0x971

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10, v9}, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->PBEWithSHA1AndRC2_40:Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    filled-new-array/range {v0 .. v8}, [Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    move-result-object v0

    sput-object v0, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->$VALUES:[Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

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

    iput-object p3, p0, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->value:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;
    .locals 1

    const-class v0, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    return-object p0
.end method

.method public static values()[Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;
    .locals 1

    sget-object v0, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->$VALUES:[Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    invoke-virtual {v0}, [Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/crypto/symmetric/SymmetricAlgorithm;->value:Ljava/lang/String;

    return-object v0
.end method
