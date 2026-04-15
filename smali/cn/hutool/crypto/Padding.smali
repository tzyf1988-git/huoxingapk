.class public final enum Lcn/hutool/crypto/Padding;
.super Ljava/lang/Enum;
.source "Padding.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/crypto/Padding;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/crypto/Padding;

.field public static final enum ISO10126Padding:Lcn/hutool/crypto/Padding;

.field public static final enum NoPadding:Lcn/hutool/crypto/Padding;

.field public static final enum OAEPPadding:Lcn/hutool/crypto/Padding;

.field public static final enum PKCS1Padding:Lcn/hutool/crypto/Padding;

.field public static final enum PKCS5Padding:Lcn/hutool/crypto/Padding;

.field public static final enum SSL3Padding:Lcn/hutool/crypto/Padding;

.field public static final enum ZeroPadding:Lcn/hutool/crypto/Padding;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lcn/hutool/crypto/Padding;

    const v1, 0x90c

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/hutool/crypto/Padding;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/hutool/crypto/Padding;->NoPadding:Lcn/hutool/crypto/Padding;

    new-instance v1, Lcn/hutool/crypto/Padding;

    const v2, 0x90d

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcn/hutool/crypto/Padding;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/hutool/crypto/Padding;->ZeroPadding:Lcn/hutool/crypto/Padding;

    new-instance v2, Lcn/hutool/crypto/Padding;

    const v3, 0x90e

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcn/hutool/crypto/Padding;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcn/hutool/crypto/Padding;->ISO10126Padding:Lcn/hutool/crypto/Padding;

    new-instance v3, Lcn/hutool/crypto/Padding;

    const v4, 0x90f

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcn/hutool/crypto/Padding;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/hutool/crypto/Padding;->OAEPPadding:Lcn/hutool/crypto/Padding;

    new-instance v4, Lcn/hutool/crypto/Padding;

    const v5, 0x910

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcn/hutool/crypto/Padding;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcn/hutool/crypto/Padding;->PKCS1Padding:Lcn/hutool/crypto/Padding;

    new-instance v5, Lcn/hutool/crypto/Padding;

    const v6, 0x911

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcn/hutool/crypto/Padding;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcn/hutool/crypto/Padding;->PKCS5Padding:Lcn/hutool/crypto/Padding;

    new-instance v6, Lcn/hutool/crypto/Padding;

    const v7, 0x912

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcn/hutool/crypto/Padding;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcn/hutool/crypto/Padding;->SSL3Padding:Lcn/hutool/crypto/Padding;

    filled-new-array/range {v0 .. v6}, [Lcn/hutool/crypto/Padding;

    move-result-object v0

    sput-object v0, Lcn/hutool/crypto/Padding;->$VALUES:[Lcn/hutool/crypto/Padding;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/crypto/Padding;
    .locals 1

    const-class v0, Lcn/hutool/crypto/Padding;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/crypto/Padding;

    return-object p0
.end method

.method public static values()[Lcn/hutool/crypto/Padding;
    .locals 1

    sget-object v0, Lcn/hutool/crypto/Padding;->$VALUES:[Lcn/hutool/crypto/Padding;

    invoke-virtual {v0}, [Lcn/hutool/crypto/Padding;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/crypto/Padding;

    return-object v0
.end method
