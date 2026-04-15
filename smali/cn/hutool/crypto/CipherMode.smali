.class public final enum Lcn/hutool/crypto/CipherMode;
.super Ljava/lang/Enum;
.source "CipherMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/crypto/CipherMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/crypto/CipherMode;

.field public static final enum decrypt:Lcn/hutool/crypto/CipherMode;

.field public static final enum encrypt:Lcn/hutool/crypto/CipherMode;

.field public static final enum unwrap:Lcn/hutool/crypto/CipherMode;

.field public static final enum wrap:Lcn/hutool/crypto/CipherMode;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcn/hutool/crypto/CipherMode;

    const v1, 0x8eb

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/crypto/CipherMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcn/hutool/crypto/CipherMode;->encrypt:Lcn/hutool/crypto/CipherMode;

    new-instance v1, Lcn/hutool/crypto/CipherMode;

    const v2, 0x8ec

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Lcn/hutool/crypto/CipherMode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcn/hutool/crypto/CipherMode;->decrypt:Lcn/hutool/crypto/CipherMode;

    new-instance v2, Lcn/hutool/crypto/CipherMode;

    const v3, 0x8ed

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    invoke-direct {v2, v3, v4, v5}, Lcn/hutool/crypto/CipherMode;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcn/hutool/crypto/CipherMode;->wrap:Lcn/hutool/crypto/CipherMode;

    new-instance v3, Lcn/hutool/crypto/CipherMode;

    const v4, 0x8ee

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    invoke-direct {v3, v4, v5, v6}, Lcn/hutool/crypto/CipherMode;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcn/hutool/crypto/CipherMode;->unwrap:Lcn/hutool/crypto/CipherMode;

    filled-new-array {v0, v1, v2, v3}, [Lcn/hutool/crypto/CipherMode;

    move-result-object v0

    sput-object v0, Lcn/hutool/crypto/CipherMode;->$VALUES:[Lcn/hutool/crypto/CipherMode;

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

    iput p3, p0, Lcn/hutool/crypto/CipherMode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/crypto/CipherMode;
    .locals 1

    const-class v0, Lcn/hutool/crypto/CipherMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/crypto/CipherMode;

    return-object p0
.end method

.method public static values()[Lcn/hutool/crypto/CipherMode;
    .locals 2

    sget-object v0, Lcn/hutool/crypto/CipherMode;->$VALUES:[Lcn/hutool/crypto/CipherMode;

    invoke-virtual {v0}, [Lcn/hutool/crypto/CipherMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/crypto/CipherMode;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcn/hutool/crypto/CipherMode;->value:I

    return v0
.end method
