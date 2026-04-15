.class public Lcn/hutool/crypto/symmetric/ChaCha20;
.super Lcn/hutool/crypto/symmetric/SymmetricCrypto;
.source "ChaCha20.java"


# static fields
.field public static final ALGORITHM_NAME:Ljava/lang/String;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x964

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/crypto/symmetric/ChaCha20;->ALGORITHM_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>([B[B)V
    .locals 1

    const v0, 0x964

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcn/hutool/crypto/KeyUtil;->generateKey(Ljava/lang/String;[B)Ljavax/crypto/SecretKey;

    move-result-object p1

    invoke-static {p2}, Lcn/hutool/crypto/symmetric/ChaCha20;->generateIvParam([B)Ljavax/crypto/spec/IvParameterSpec;

    move-result-object p2

    invoke-direct {p0, v0, p1, p2}, Lcn/hutool/crypto/symmetric/SymmetricCrypto;-><init>(Ljava/lang/String;Ljavax/crypto/SecretKey;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-void
.end method

.method private static generateIvParam([B)Ljavax/crypto/spec/IvParameterSpec;
    .locals 1

    if-nez p0, :cond_0

    const/16 p0, 0xc

    invoke-static {p0}, Lcn/hutool/core/util/RandomUtil;->randomBytes(I)[B

    move-result-object p0

    :cond_0
    new-instance v0, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v0, p0}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    return-object v0
.end method
