.class public Lcn/hutool/http/useragent/Engine;
.super Lcn/hutool/http/useragent/UserAgentInfo;
.source "Engine.java"


# static fields
.field public static final Unknown:Lcn/hutool/http/useragent/Engine;

.field public static final engines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/hutool/http/useragent/Engine;",
            ">;"
        }
    .end annotation
.end field

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final versionPattern:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcn/hutool/http/useragent/Engine;

    const v1, 0xa68

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcn/hutool/http/useragent/Engine;->Unknown:Lcn/hutool/http/useragent/Engine;

    new-instance v3, Lcn/hutool/http/useragent/Engine;

    const v0, 0xabf

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xac0

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v0, v1}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lcn/hutool/http/useragent/Engine;

    const v0, 0xac1

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xac2

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v0, v1}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lcn/hutool/http/useragent/Engine;

    const v0, 0xa8b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xac3

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v0, v1}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Lcn/hutool/http/useragent/Engine;

    const v0, 0xa95

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xa96

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v0, v1}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v7, Lcn/hutool/http/useragent/Engine;

    const v0, 0xac4

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xac5

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v0, v1}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v8, Lcn/hutool/http/useragent/Engine;

    const v0, 0xac6

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xac7

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v0, v1}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, Lcn/hutool/http/useragent/Engine;

    const v0, 0xac8

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xac9

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v9, v0, v1}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v10, Lcn/hutool/http/useragent/Engine;

    const v0, 0xa97

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xa98

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v10, v0, v1}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lcn/hutool/http/useragent/Engine;

    const v0, 0xaca

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v11, v0, v0}, Lcn/hutool/http/useragent/Engine;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array/range {v3 .. v11}, [Lcn/hutool/http/useragent/Engine;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/collection/CollUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/useragent/Engine;->engines:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/hutool/http/useragent/UserAgentInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const p2, 0xacb

    invoke-static {p2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    invoke-static {p1, p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p1

    iput-object p1, p0, Lcn/hutool/http/useragent/Engine;->versionPattern:Ljava/util/regex/Pattern;

    return-void
.end method


# virtual methods
.method public getVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/useragent/Engine;->isUnknown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/useragent/Engine;->versionPattern:Ljava/util/regex/Pattern;

    invoke-static {v0, p1}, Lcn/hutool/core/util/ReUtil;->getGroup1(Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
