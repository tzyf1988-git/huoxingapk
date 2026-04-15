.class public final enum Lcn/hutool/core/io/file/LineSeparator;
.super Ljava/lang/Enum;
.source "LineSeparator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/core/io/file/LineSeparator;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/core/io/file/LineSeparator;

.field public static final enum LINUX:Lcn/hutool/core/io/file/LineSeparator;

.field public static final enum MAC:Lcn/hutool/core/io/file/LineSeparator;

.field public static final enum WINDOWS:Lcn/hutool/core/io/file/LineSeparator;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcn/hutool/core/io/file/LineSeparator;

    const/4 v1, 0x0

    const v2, 0x455

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x456

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v1, v2}, Lcn/hutool/core/io/file/LineSeparator;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/core/io/file/LineSeparator;->MAC:Lcn/hutool/core/io/file/LineSeparator;

    new-instance v1, Lcn/hutool/core/io/file/LineSeparator;

    const/4 v2, 0x1

    const v3, 0x457

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x458

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4, v2, v3}, Lcn/hutool/core/io/file/LineSeparator;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/core/io/file/LineSeparator;->LINUX:Lcn/hutool/core/io/file/LineSeparator;

    new-instance v2, Lcn/hutool/core/io/file/LineSeparator;

    const/4 v3, 0x2

    const v4, 0x459

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x45a

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5, v3, v4}, Lcn/hutool/core/io/file/LineSeparator;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcn/hutool/core/io/file/LineSeparator;->WINDOWS:Lcn/hutool/core/io/file/LineSeparator;

    filled-new-array {v0, v1, v2}, [Lcn/hutool/core/io/file/LineSeparator;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/io/file/LineSeparator;->$VALUES:[Lcn/hutool/core/io/file/LineSeparator;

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

    iput-object p3, p0, Lcn/hutool/core/io/file/LineSeparator;->value:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/core/io/file/LineSeparator;
    .locals 1

    const-class v0, Lcn/hutool/core/io/file/LineSeparator;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/core/io/file/LineSeparator;

    return-object p0
.end method

.method public static values()[Lcn/hutool/core/io/file/LineSeparator;
    .locals 3

    sget-object v0, Lcn/hutool/core/io/file/LineSeparator;->$VALUES:[Lcn/hutool/core/io/file/LineSeparator;

    invoke-virtual {v0}, [Lcn/hutool/core/io/file/LineSeparator;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/core/io/file/LineSeparator;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/io/file/LineSeparator;->value:Ljava/lang/String;

    return-object v0
.end method
