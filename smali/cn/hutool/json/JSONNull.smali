.class public Lcn/hutool/json/JSONNull;
.super Ljava/lang/Object;
.source "JSONNull.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final NULL:Lcn/hutool/json/JSONNull;

.field private static final serialVersionUID:J = 0x248d30ee01b78f8aL


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcn/hutool/json/JSONNull;

    invoke-direct {v0}, Lcn/hutool/json/JSONNull;-><init>()V

    sput-object v0, Lcn/hutool/json/JSONNull;->NULL:Lcn/hutool/json/JSONNull;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-eqz p1, :cond_1

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const v0, 0x2c6

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
