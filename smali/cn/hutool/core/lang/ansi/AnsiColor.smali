.class public final enum Lcn/hutool/core/lang/ansi/AnsiColor;
.super Ljava/lang/Enum;
.source "AnsiColor.java"

# interfaces
.implements Lcn/hutool/core/lang/ansi/AnsiElement;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/core/lang/ansi/AnsiColor;",
        ">;",
        "Lcn/hutool/core/lang/ansi/AnsiElement;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BLACK:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BLUE:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BRIGHT_BLACK:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BRIGHT_BLUE:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BRIGHT_CYAN:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BRIGHT_GREEN:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BRIGHT_MAGENTA:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BRIGHT_RED:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BRIGHT_WHITE:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum BRIGHT_YELLOW:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum CYAN:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum DEFAULT:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum GREEN:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum MAGENTA:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum RED:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum WHITE:Lcn/hutool/core/lang/ansi/AnsiColor;

.field public static final enum YELLOW:Lcn/hutool/core/lang/ansi/AnsiColor;


# instance fields
.field private final code:I


# direct methods
.method static constructor <clinit>()V
    .locals 20

    new-instance v1, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/4 v0, 0x0

    const/16 v2, 0x27

    const v3, 0x2f7

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v0, v2}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcn/hutool/core/lang/ansi/AnsiColor;->DEFAULT:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v2, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/4 v0, 0x1

    const/16 v3, 0x1e

    const v4, 0x2cd

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4, v0, v3}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcn/hutool/core/lang/ansi/AnsiColor;->BLACK:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v3, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/4 v0, 0x2

    const/16 v4, 0x1f

    const v5, 0x2d4

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5, v0, v4}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcn/hutool/core/lang/ansi/AnsiColor;->RED:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v4, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/4 v0, 0x3

    const/16 v5, 0x20

    const v6, 0x2d8

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6, v0, v5}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcn/hutool/core/lang/ansi/AnsiColor;->GREEN:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v5, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/4 v0, 0x4

    const/16 v6, 0x21

    const v7, 0x2d7

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7, v0, v6}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcn/hutool/core/lang/ansi/AnsiColor;->YELLOW:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v6, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/4 v0, 0x5

    const/16 v7, 0x22

    const v8, 0x2db

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v8, v0, v7}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcn/hutool/core/lang/ansi/AnsiColor;->BLUE:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v7, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/4 v0, 0x6

    const/16 v8, 0x23

    const v9, 0x2d9

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v9, v0, v8}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcn/hutool/core/lang/ansi/AnsiColor;->MAGENTA:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v8, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/4 v0, 0x7

    const/16 v9, 0x24

    const v10, 0x2da

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v10, v0, v9}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcn/hutool/core/lang/ansi/AnsiColor;->CYAN:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v9, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/16 v0, 0x8

    const/16 v10, 0x25

    const v11, 0x2ce

    invoke-static {v11}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11, v0, v10}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcn/hutool/core/lang/ansi/AnsiColor;->WHITE:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v10, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/16 v0, 0x9

    const/16 v11, 0x5a

    const v12, 0x4e3

    invoke-static {v12}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v12, v0, v11}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcn/hutool/core/lang/ansi/AnsiColor;->BRIGHT_BLACK:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v11, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/16 v0, 0xa

    const/16 v12, 0x5b

    const v13, 0x4e4

    invoke-static {v13}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v13, v0, v12}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcn/hutool/core/lang/ansi/AnsiColor;->BRIGHT_RED:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v12, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/16 v0, 0xb

    const/16 v13, 0x5c

    const v14, 0x4e5

    invoke-static {v14}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v14, v0, v13}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcn/hutool/core/lang/ansi/AnsiColor;->BRIGHT_GREEN:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v13, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/16 v0, 0xc

    const/16 v14, 0x5d

    const v15, 0x4e6

    invoke-static {v15}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v13, v15, v0, v14}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcn/hutool/core/lang/ansi/AnsiColor;->BRIGHT_YELLOW:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v14, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/16 v0, 0xd

    const/16 v15, 0x5e

    move-object/from16 v16, v1

    const v1, 0x4e7

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v14, v1, v0, v15}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lcn/hutool/core/lang/ansi/AnsiColor;->BRIGHT_BLUE:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v15, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/16 v0, 0xe

    const/16 v1, 0x5f

    move-object/from16 v17, v2

    const v2, 0x4e8

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v2, v0, v1}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lcn/hutool/core/lang/ansi/AnsiColor;->BRIGHT_MAGENTA:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v0, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/16 v1, 0xf

    const/16 v2, 0x60

    move-object/from16 v18, v3

    const v3, 0x4e9

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v1, v2}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcn/hutool/core/lang/ansi/AnsiColor;->BRIGHT_CYAN:Lcn/hutool/core/lang/ansi/AnsiColor;

    new-instance v1, Lcn/hutool/core/lang/ansi/AnsiColor;

    const/16 v2, 0x10

    const/16 v3, 0x61

    move-object/from16 v19, v0

    const v0, 0x4ea

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/core/lang/ansi/AnsiColor;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcn/hutool/core/lang/ansi/AnsiColor;->BRIGHT_WHITE:Lcn/hutool/core/lang/ansi/AnsiColor;

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v17, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v19

    filled-new-array/range {v1 .. v17}, [Lcn/hutool/core/lang/ansi/AnsiColor;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/lang/ansi/AnsiColor;->$VALUES:[Lcn/hutool/core/lang/ansi/AnsiColor;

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

    iput p3, p0, Lcn/hutool/core/lang/ansi/AnsiColor;->code:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/core/lang/ansi/AnsiColor;
    .locals 1

    const-class v0, Lcn/hutool/core/lang/ansi/AnsiColor;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/core/lang/ansi/AnsiColor;

    return-object p0
.end method

.method public static values()[Lcn/hutool/core/lang/ansi/AnsiColor;
    .locals 1

    sget-object v0, Lcn/hutool/core/lang/ansi/AnsiColor;->$VALUES:[Lcn/hutool/core/lang/ansi/AnsiColor;

    invoke-virtual {v0}, [Lcn/hutool/core/lang/ansi/AnsiColor;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/core/lang/ansi/AnsiColor;

    return-object v0
.end method


# virtual methods
.method public getCode()I
    .locals 1

    iget v0, p0, Lcn/hutool/core/lang/ansi/AnsiColor;->code:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lcn/hutool/core/lang/ansi/AnsiColor;->code:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/util/StrUtil;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
