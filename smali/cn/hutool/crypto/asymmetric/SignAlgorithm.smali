.class public final enum Lcn/hutool/crypto/asymmetric/SignAlgorithm;
.super Ljava/lang/Enum;
.source "SignAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/crypto/asymmetric/SignAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum MD2withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum MD5withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum NONEwithDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum NONEwithECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum NONEwithRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA1withDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA1withECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA1withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA256withECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA256withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA256withRSA_PSS:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA384withECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA384withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA384withRSA_PSS:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA512withECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA512withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

.field public static final enum SHA512withRSA_PSS:Lcn/hutool/crypto/asymmetric/SignAlgorithm;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 20

    new-instance v1, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x931

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->NONEwithRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v2, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x932

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->MD2withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v3, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x933

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    invoke-direct {v3, v0, v4, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->MD5withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v4, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x934

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x3

    invoke-direct {v4, v0, v5, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA1withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v5, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x935

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x4

    invoke-direct {v5, v0, v6, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA256withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v6, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x936

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x5

    invoke-direct {v6, v0, v7, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA384withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v7, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x937

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x6

    invoke-direct {v7, v0, v8, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA512withRSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v8, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x938

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x7

    invoke-direct {v8, v0, v9, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->NONEwithDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v9, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x939

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/16 v10, 0x8

    invoke-direct {v9, v0, v10, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v9, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA1withDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v10, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x93a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/16 v11, 0x9

    invoke-direct {v10, v0, v11, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v10, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->NONEwithECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v11, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x93b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/16 v12, 0xa

    invoke-direct {v11, v0, v12, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v11, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA1withECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v12, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x93c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/16 v13, 0xb

    invoke-direct {v12, v0, v13, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v12, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA256withECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v13, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x93d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/16 v14, 0xc

    invoke-direct {v13, v0, v14, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v13, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA384withECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v14, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const v0, 0x93e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/16 v15, 0xd

    invoke-direct {v14, v0, v15, v0}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v14, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA512withECDSA:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v15, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const/16 v0, 0xe

    move-object/from16 v16, v1

    const v1, 0x93f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v17, v2

    const v2, 0x940

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v2, v0, v1}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v15, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA256withRSA_PSS:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v0, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const/16 v1, 0xf

    const v2, 0x941

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v18, v3

    const v3, 0x942

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v1, v2}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA384withRSA_PSS:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    new-instance v1, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    const/16 v2, 0x10

    const v3, 0x943

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v19, v0

    const v0, 0x944

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/crypto/asymmetric/SignAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->SHA512withRSA_PSS:Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v17, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v19

    filled-new-array/range {v1 .. v17}, [Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    move-result-object v0

    sput-object v0, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->$VALUES:[Lcn/hutool/crypto/asymmetric/SignAlgorithm;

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

    iput-object p3, p0, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->value:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/crypto/asymmetric/SignAlgorithm;
    .locals 1

    const-class v0, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    return-object p0
.end method

.method public static values()[Lcn/hutool/crypto/asymmetric/SignAlgorithm;
    .locals 3

    sget-object v0, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->$VALUES:[Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    invoke-virtual {v0}, [Lcn/hutool/crypto/asymmetric/SignAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/crypto/asymmetric/SignAlgorithm;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/crypto/asymmetric/SignAlgorithm;->value:Ljava/lang/String;

    return-object v0
.end method
