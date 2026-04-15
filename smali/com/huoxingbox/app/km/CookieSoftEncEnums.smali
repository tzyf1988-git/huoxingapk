.class public final enum Lcom/huoxingbox/app/km/CookieSoftEncEnums;
.super Ljava/lang/Enum;
.source "CookieSoftEncEnums.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huoxingbox/app/km/CookieSoftEncEnums;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/huoxingbox/app/km/CookieSoftEncEnums;

.field public static final enum LOW:Lcom/huoxingbox/app/km/CookieSoftEncEnums;

.field public static final enum MAX:Lcom/huoxingbox/app/km/CookieSoftEncEnums;


# direct methods
.method private static native synthetic $values()[Lcom/huoxingbox/app/km/CookieSoftEncEnums;
.end method

.method static constructor <clinit>()V
    .locals 3

    const v0, 0x753

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    new-instance v0, Lcom/huoxingbox/app/km/CookieSoftEncEnums;

    const v1, 0xd0b

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huoxingbox/app/km/CookieSoftEncEnums;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huoxingbox/app/km/CookieSoftEncEnums;->LOW:Lcom/huoxingbox/app/km/CookieSoftEncEnums;

    new-instance v0, Lcom/huoxingbox/app/km/CookieSoftEncEnums;

    const v1, 0xd0c

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/huoxingbox/app/km/CookieSoftEncEnums;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huoxingbox/app/km/CookieSoftEncEnums;->MAX:Lcom/huoxingbox/app/km/CookieSoftEncEnums;

    invoke-static {}, Lcom/huoxingbox/app/km/CookieSoftEncEnums;->$values()[Lcom/huoxingbox/app/km/CookieSoftEncEnums;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/km/CookieSoftEncEnums;->$VALUES:[Lcom/huoxingbox/app/km/CookieSoftEncEnums;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static native valueOf(Ljava/lang/String;)Lcom/huoxingbox/app/km/CookieSoftEncEnums;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation
.end method

.method public static native values()[Lcom/huoxingbox/app/km/CookieSoftEncEnums;
.end method
