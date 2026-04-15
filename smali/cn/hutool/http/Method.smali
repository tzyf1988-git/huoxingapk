.class public final enum Lcn/hutool/http/Method;
.super Ljava/lang/Enum;
.source "Method.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/http/Method;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/http/Method;

.field public static final enum CONNECT:Lcn/hutool/http/Method;

.field public static final enum DELETE:Lcn/hutool/http/Method;

.field public static final enum GET:Lcn/hutool/http/Method;

.field public static final enum HEAD:Lcn/hutool/http/Method;

.field public static final enum OPTIONS:Lcn/hutool/http/Method;

.field public static final enum PATCH:Lcn/hutool/http/Method;

.field public static final enum POST:Lcn/hutool/http/Method;

.field public static final enum PUT:Lcn/hutool/http/Method;

.field public static final enum TRACE:Lcn/hutool/http/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcn/hutool/http/Method;

    const v1, 0xa26

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/hutool/http/Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/hutool/http/Method;->GET:Lcn/hutool/http/Method;

    new-instance v1, Lcn/hutool/http/Method;

    const v2, 0xa27

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcn/hutool/http/Method;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/hutool/http/Method;->POST:Lcn/hutool/http/Method;

    new-instance v2, Lcn/hutool/http/Method;

    const v3, 0x8c4

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcn/hutool/http/Method;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcn/hutool/http/Method;->HEAD:Lcn/hutool/http/Method;

    new-instance v3, Lcn/hutool/http/Method;

    const v4, 0xa28

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcn/hutool/http/Method;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/hutool/http/Method;->OPTIONS:Lcn/hutool/http/Method;

    new-instance v4, Lcn/hutool/http/Method;

    const v5, 0xa29

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcn/hutool/http/Method;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcn/hutool/http/Method;->PUT:Lcn/hutool/http/Method;

    new-instance v5, Lcn/hutool/http/Method;

    const v6, 0x48b

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcn/hutool/http/Method;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcn/hutool/http/Method;->DELETE:Lcn/hutool/http/Method;

    new-instance v6, Lcn/hutool/http/Method;

    const v7, 0xa2a

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcn/hutool/http/Method;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcn/hutool/http/Method;->TRACE:Lcn/hutool/http/Method;

    new-instance v7, Lcn/hutool/http/Method;

    const v8, 0xa4e

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lcn/hutool/http/Method;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcn/hutool/http/Method;->CONNECT:Lcn/hutool/http/Method;

    new-instance v8, Lcn/hutool/http/Method;

    const v9, 0xa2b

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Lcn/hutool/http/Method;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcn/hutool/http/Method;->PATCH:Lcn/hutool/http/Method;

    filled-new-array/range {v0 .. v8}, [Lcn/hutool/http/Method;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/Method;->$VALUES:[Lcn/hutool/http/Method;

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

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/http/Method;
    .locals 1

    const-class v0, Lcn/hutool/http/Method;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/http/Method;

    return-object p0
.end method

.method public static values()[Lcn/hutool/http/Method;
    .locals 2

    sget-object v0, Lcn/hutool/http/Method;->$VALUES:[Lcn/hutool/http/Method;

    invoke-virtual {v0}, [Lcn/hutool/http/Method;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/http/Method;

    return-object v0
.end method
