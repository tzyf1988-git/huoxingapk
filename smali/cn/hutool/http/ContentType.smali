.class public final enum Lcn/hutool/http/ContentType;
.super Ljava/lang/Enum;
.source "ContentType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/http/ContentType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/http/ContentType;

.field public static final enum EVENT_STREAM:Lcn/hutool/http/ContentType;

.field public static final enum FORM_URLENCODED:Lcn/hutool/http/ContentType;

.field public static final enum JSON:Lcn/hutool/http/ContentType;

.field public static final enum MULTIPART:Lcn/hutool/http/ContentType;

.field public static final enum OCTET_STREAM:Lcn/hutool/http/ContentType;

.field public static final enum TEXT_HTML:Lcn/hutool/http/ContentType;

.field public static final enum TEXT_PLAIN:Lcn/hutool/http/ContentType;

.field public static final enum TEXT_XML:Lcn/hutool/http/ContentType;

.field public static final enum XML:Lcn/hutool/http/ContentType;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcn/hutool/http/ContentType;

    const/4 v1, 0x0

    const v2, 0x97a

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x97b

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v1, v2}, Lcn/hutool/http/ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/hutool/http/ContentType;->FORM_URLENCODED:Lcn/hutool/http/ContentType;

    new-instance v1, Lcn/hutool/http/ContentType;

    const/4 v2, 0x1

    const v3, 0x97c

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x97d

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4, v2, v3}, Lcn/hutool/http/ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/hutool/http/ContentType;->MULTIPART:Lcn/hutool/http/ContentType;

    new-instance v2, Lcn/hutool/http/ContentType;

    const/4 v3, 0x2

    const v4, 0x97e

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x97f

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5, v3, v4}, Lcn/hutool/http/ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcn/hutool/http/ContentType;->JSON:Lcn/hutool/http/ContentType;

    new-instance v3, Lcn/hutool/http/ContentType;

    const/4 v4, 0x3

    const v5, 0x980

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const v6, 0x981

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6, v4, v5}, Lcn/hutool/http/ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcn/hutool/http/ContentType;->XML:Lcn/hutool/http/ContentType;

    new-instance v4, Lcn/hutool/http/ContentType;

    const/4 v5, 0x4

    const v6, 0x982

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const v7, 0x983

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7, v5, v6}, Lcn/hutool/http/ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcn/hutool/http/ContentType;->TEXT_PLAIN:Lcn/hutool/http/ContentType;

    new-instance v5, Lcn/hutool/http/ContentType;

    const/4 v6, 0x5

    const v7, 0x984

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const v8, 0x985

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8, v6, v7}, Lcn/hutool/http/ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lcn/hutool/http/ContentType;->TEXT_XML:Lcn/hutool/http/ContentType;

    new-instance v6, Lcn/hutool/http/ContentType;

    const/4 v7, 0x6

    const v8, 0x986

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    const v9, 0x987

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v9, v7, v8}, Lcn/hutool/http/ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcn/hutool/http/ContentType;->TEXT_HTML:Lcn/hutool/http/ContentType;

    new-instance v7, Lcn/hutool/http/ContentType;

    const/4 v8, 0x7

    const v9, 0x988

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    const v10, 0x989

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v10, v8, v9}, Lcn/hutool/http/ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Lcn/hutool/http/ContentType;->OCTET_STREAM:Lcn/hutool/http/ContentType;

    new-instance v8, Lcn/hutool/http/ContentType;

    const/16 v9, 0x8

    const v10, 0x98a

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    const v11, 0x98b

    invoke-static {v11}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v8, v11, v9, v10}, Lcn/hutool/http/ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lcn/hutool/http/ContentType;->EVENT_STREAM:Lcn/hutool/http/ContentType;

    filled-new-array/range {v0 .. v8}, [Lcn/hutool/http/ContentType;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/ContentType;->$VALUES:[Lcn/hutool/http/ContentType;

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

    iput-object p3, p0, Lcn/hutool/http/ContentType;->value:Ljava/lang/String;

    return-void
.end method

.method public static build(Lcn/hutool/http/ContentType;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcn/hutool/http/ContentType;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcn/hutool/http/ContentType;->build(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static build(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const p1, 0x98c

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcn/hutool/core/util/StrUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static get(Ljava/lang/String;)Lcn/hutool/http/ContentType;
    .locals 1

    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->isNotBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x3c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x5b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x7b

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lcn/hutool/http/ContentType;->JSON:Lcn/hutool/http/ContentType;

    return-object p0

    :cond_1
    sget-object p0, Lcn/hutool/http/ContentType;->XML:Lcn/hutool/http/ContentType;

    return-object p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isDefault(Ljava/lang/String;)Z
    .locals 0

    if-eqz p0, :cond_1

    invoke-static {p0}, Lcn/hutool/http/ContentType;->isFormUrlEncode(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isFormUrlEncode(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcn/hutool/http/ContentType;->FORM_URLENCODED:Lcn/hutool/http/ContentType;

    invoke-virtual {v0}, Lcn/hutool/http/ContentType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/hutool/core/util/StrUtil;->startWithIgnoreCase(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/http/ContentType;
    .locals 1

    const-class v0, Lcn/hutool/http/ContentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/http/ContentType;

    return-object p0
.end method

.method public static values()[Lcn/hutool/http/ContentType;
    .locals 3

    sget-object v0, Lcn/hutool/http/ContentType;->$VALUES:[Lcn/hutool/http/ContentType;

    invoke-virtual {v0}, [Lcn/hutool/http/ContentType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/http/ContentType;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/ContentType;->value:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/ContentType;->getValue()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/ContentType;->value:Ljava/lang/String;

    invoke-static {v0, p1}, Lcn/hutool/http/ContentType;->build(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
