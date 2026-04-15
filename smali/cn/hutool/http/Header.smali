.class public final enum Lcn/hutool/http/Header;
.super Ljava/lang/Enum;
.source "Header.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/http/Header;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/http/Header;

.field public static final enum ACCEPT:Lcn/hutool/http/Header;

.field public static final enum ACCEPT_CHARSET:Lcn/hutool/http/Header;

.field public static final enum ACCEPT_ENCODING:Lcn/hutool/http/Header;

.field public static final enum ACCEPT_LANGUAGE:Lcn/hutool/http/Header;

.field public static final enum AUTHORIZATION:Lcn/hutool/http/Header;

.field public static final enum CACHE_CONTROL:Lcn/hutool/http/Header;

.field public static final enum CONNECTION:Lcn/hutool/http/Header;

.field public static final enum CONTENT_DISPOSITION:Lcn/hutool/http/Header;

.field public static final enum CONTENT_ENCODING:Lcn/hutool/http/Header;

.field public static final enum CONTENT_LENGTH:Lcn/hutool/http/Header;

.field public static final enum CONTENT_TYPE:Lcn/hutool/http/Header;

.field public static final enum COOKIE:Lcn/hutool/http/Header;

.field public static final enum DATE:Lcn/hutool/http/Header;

.field public static final enum ETAG:Lcn/hutool/http/Header;

.field public static final enum HOST:Lcn/hutool/http/Header;

.field public static final enum LOCATION:Lcn/hutool/http/Header;

.field public static final enum MIME_VERSION:Lcn/hutool/http/Header;

.field public static final enum ORIGIN:Lcn/hutool/http/Header;

.field public static final enum PRAGMA:Lcn/hutool/http/Header;

.field public static final enum PROXY_AUTHORIZATION:Lcn/hutool/http/Header;

.field public static final enum REFERER:Lcn/hutool/http/Header;

.field public static final enum SET_COOKIE:Lcn/hutool/http/Header;

.field public static final enum TRAILER:Lcn/hutool/http/Header;

.field public static final enum TRANSFER_ENCODING:Lcn/hutool/http/Header;

.field public static final enum UPGRADE:Lcn/hutool/http/Header;

.field public static final enum USER_AGENT:Lcn/hutool/http/Header;

.field public static final enum VIA:Lcn/hutool/http/Header;

.field public static final enum WWW_AUTHENTICATE:Lcn/hutool/http/Header;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 31

    new-instance v1, Lcn/hutool/http/Header;

    const/4 v0, 0x0

    const v2, 0x9d4

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x9d5

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v0, v2}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/http/Header;->AUTHORIZATION:Lcn/hutool/http/Header;

    new-instance v2, Lcn/hutool/http/Header;

    const/4 v0, 0x1

    const v3, 0x9d6

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x9d7

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4, v0, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcn/hutool/http/Header;->PROXY_AUTHORIZATION:Lcn/hutool/http/Header;

    new-instance v3, Lcn/hutool/http/Header;

    const/4 v0, 0x2

    const v4, 0x9d8

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x9d9

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5, v0, v4}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcn/hutool/http/Header;->DATE:Lcn/hutool/http/Header;

    new-instance v4, Lcn/hutool/http/Header;

    const/4 v0, 0x3

    const v5, 0x9da

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const v6, 0x9db

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6, v0, v5}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcn/hutool/http/Header;->CONNECTION:Lcn/hutool/http/Header;

    new-instance v5, Lcn/hutool/http/Header;

    const/4 v0, 0x4

    const v6, 0x9dc

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const v7, 0x9dd

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7, v0, v6}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lcn/hutool/http/Header;->MIME_VERSION:Lcn/hutool/http/Header;

    new-instance v6, Lcn/hutool/http/Header;

    const/4 v0, 0x5

    const v7, 0x9de

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const v8, 0x9df

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v8, v0, v7}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcn/hutool/http/Header;->TRAILER:Lcn/hutool/http/Header;

    new-instance v7, Lcn/hutool/http/Header;

    const/4 v0, 0x6

    const v8, 0x9e0

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    const v9, 0x9e1

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v9, v0, v8}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Lcn/hutool/http/Header;->TRANSFER_ENCODING:Lcn/hutool/http/Header;

    new-instance v8, Lcn/hutool/http/Header;

    const/4 v0, 0x7

    const v9, 0x9e2

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    const v10, 0x9e3

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v10, v0, v9}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lcn/hutool/http/Header;->UPGRADE:Lcn/hutool/http/Header;

    new-instance v9, Lcn/hutool/http/Header;

    const/16 v0, 0x8

    const v10, 0x9e4

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    const v11, 0x9e5

    invoke-static {v11}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v11, v0, v10}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v9, Lcn/hutool/http/Header;->VIA:Lcn/hutool/http/Header;

    new-instance v10, Lcn/hutool/http/Header;

    const/16 v0, 0x9

    const v11, 0x9e6

    invoke-static {v11}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v11

    const v12, 0x9e7

    invoke-static {v12}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v12, v0, v11}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v10, Lcn/hutool/http/Header;->CACHE_CONTROL:Lcn/hutool/http/Header;

    new-instance v11, Lcn/hutool/http/Header;

    const/16 v0, 0xa

    const v12, 0x9e8

    invoke-static {v12}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v12

    const v13, 0x9e9

    invoke-static {v13}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v13, v0, v12}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v11, Lcn/hutool/http/Header;->PRAGMA:Lcn/hutool/http/Header;

    new-instance v12, Lcn/hutool/http/Header;

    const/16 v0, 0xb

    const v13, 0x9ea

    invoke-static {v13}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v13

    const v14, 0x9eb

    invoke-static {v14}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v14, v0, v13}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v12, Lcn/hutool/http/Header;->CONTENT_TYPE:Lcn/hutool/http/Header;

    new-instance v13, Lcn/hutool/http/Header;

    const/16 v0, 0xc

    const v14, 0x9ec

    invoke-static {v14}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v14

    const v15, 0x9ed

    invoke-static {v15}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v13, v15, v0, v14}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v13, Lcn/hutool/http/Header;->HOST:Lcn/hutool/http/Header;

    new-instance v14, Lcn/hutool/http/Header;

    const/16 v0, 0xd

    const v15, 0x9ee

    invoke-static {v15}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v1

    const v1, 0x9ef

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v14, v1, v0, v15}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v14, Lcn/hutool/http/Header;->REFERER:Lcn/hutool/http/Header;

    new-instance v15, Lcn/hutool/http/Header;

    const/16 v0, 0xe

    const v1, 0x9f0

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v17, v2

    const v2, 0x9f1

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v2, v0, v1}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v15, Lcn/hutool/http/Header;->ORIGIN:Lcn/hutool/http/Header;

    new-instance v0, Lcn/hutool/http/Header;

    const/16 v1, 0xf

    const v2, 0x9f2

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v18, v3

    const v3, 0x9f3

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v1, v2}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/http/Header;->USER_AGENT:Lcn/hutool/http/Header;

    new-instance v1, Lcn/hutool/http/Header;

    const/16 v2, 0x10

    const v3, 0x9f4

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v19, v0

    const v0, 0x9f5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/http/Header;->ACCEPT:Lcn/hutool/http/Header;

    new-instance v0, Lcn/hutool/http/Header;

    const/16 v2, 0x11

    const v3, 0x9f6

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v20, v1

    const v1, 0x9f7

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/http/Header;->ACCEPT_LANGUAGE:Lcn/hutool/http/Header;

    new-instance v1, Lcn/hutool/http/Header;

    const/16 v2, 0x12

    const v3, 0x9f8

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v21, v0

    const v0, 0x9f9

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/http/Header;->ACCEPT_ENCODING:Lcn/hutool/http/Header;

    new-instance v0, Lcn/hutool/http/Header;

    const/16 v2, 0x13

    const v3, 0x9fa

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v22, v1

    const v1, 0x9fb

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/http/Header;->ACCEPT_CHARSET:Lcn/hutool/http/Header;

    new-instance v1, Lcn/hutool/http/Header;

    const/16 v2, 0x14

    const v3, 0x9fc

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v23, v0

    const v0, 0x9fd

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/http/Header;->COOKIE:Lcn/hutool/http/Header;

    new-instance v0, Lcn/hutool/http/Header;

    const/16 v2, 0x15

    const v3, 0x9fe

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v24, v1

    const v1, 0x9ff

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/http/Header;->CONTENT_LENGTH:Lcn/hutool/http/Header;

    new-instance v1, Lcn/hutool/http/Header;

    const/16 v2, 0x16

    const v3, 0xa00

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v25, v0

    const v0, 0xa01

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/http/Header;->WWW_AUTHENTICATE:Lcn/hutool/http/Header;

    new-instance v0, Lcn/hutool/http/Header;

    const/16 v2, 0x17

    const v3, 0xa02

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v26, v1

    const v1, 0xa03

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/http/Header;->SET_COOKIE:Lcn/hutool/http/Header;

    new-instance v1, Lcn/hutool/http/Header;

    const/16 v2, 0x18

    const v3, 0xa04

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v27, v0

    const v0, 0xa05

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/http/Header;->CONTENT_ENCODING:Lcn/hutool/http/Header;

    new-instance v0, Lcn/hutool/http/Header;

    const/16 v2, 0x19

    const v3, 0xa06

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v28, v1

    const v1, 0xa07

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/http/Header;->CONTENT_DISPOSITION:Lcn/hutool/http/Header;

    new-instance v1, Lcn/hutool/http/Header;

    const/16 v2, 0x1a

    const v3, 0xa08

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v29, v0

    const v0, 0xa09

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/http/Header;->ETAG:Lcn/hutool/http/Header;

    new-instance v0, Lcn/hutool/http/Header;

    const/16 v2, 0x1b

    const v3, 0xa0a

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v30, v1

    const v1, 0xa0b

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/Header;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/http/Header;->LOCATION:Lcn/hutool/http/Header;

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v16, v19

    move-object/from16 v17, v20

    move-object/from16 v18, v21

    move-object/from16 v19, v22

    move-object/from16 v20, v23

    move-object/from16 v21, v24

    move-object/from16 v22, v25

    move-object/from16 v23, v26

    move-object/from16 v24, v27

    move-object/from16 v25, v28

    move-object/from16 v26, v29

    move-object/from16 v27, v30

    move-object/from16 v28, v0

    filled-new-array/range {v1 .. v28}, [Lcn/hutool/http/Header;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/Header;->$VALUES:[Lcn/hutool/http/Header;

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

    iput-object p3, p0, Lcn/hutool/http/Header;->value:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/http/Header;
    .locals 1

    const-class v0, Lcn/hutool/http/Header;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/http/Header;

    return-object p0
.end method

.method public static values()[Lcn/hutool/http/Header;
    .locals 2

    sget-object v0, Lcn/hutool/http/Header;->$VALUES:[Lcn/hutool/http/Header;

    invoke-virtual {v0}, [Lcn/hutool/http/Header;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/http/Header;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/Header;->value:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/Header;->getValue()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
