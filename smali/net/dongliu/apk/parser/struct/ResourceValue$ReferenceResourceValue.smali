.class public Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;
.super Lnet/dongliu/apk/parser/struct/ResourceValue;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResourceValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReferenceResourceValue"
.end annotation


# direct methods
.method private constructor <init>(I)V
    .locals 0

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;-><init>(I)V

    return-void
.end method

.method synthetic constructor <init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getReferenceResourceId()J
    .locals 4

    iget v0, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;->value:I

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 8

    invoke-virtual {p0}, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;->getReferenceResourceId()J

    move-result-wide v0

    const-wide/32 v2, 0x1030000

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    const-wide/32 v2, 0x1031000

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const p2, 0xe41

    invoke-static {p2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p2, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->sysStyle:Ljava/util/Map;

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const v3, 0xe42

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-nez p1, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p1, v0, v1}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->getResourcesById(J)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, -0x1

    move v4, v3

    move-object v3, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;

    invoke-virtual {v3}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getType()Lnet/dongliu/apk/parser/struct/resource/Type;

    move-result-object v5

    invoke-virtual {v3}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getTypeSpec()Lnet/dongliu/apk/parser/struct/resource/TypeSpec;

    move-result-object v6

    invoke-virtual {v3}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getResourceEntry()Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

    move-result-object v3

    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/Type;->getLocale()Ljava/util/Locale;

    move-result-object v5

    invoke-static {p2, v5}, Lnet/dongliu/apk/parser/bean/Locales;->match(Ljava/util/Locale;Ljava/util/Locale;)I

    move-result v5

    const/4 v7, 0x2

    if-ne v5, v7, :cond_2

    move-object v1, v3

    move-object v3, v6

    goto :goto_1

    :cond_2
    if-le v5, v4, :cond_3

    move-object v1, v3

    move v4, v5

    :cond_3
    move-object v3, v6

    goto :goto_0

    :cond_4
    :goto_1
    if-nez v1, :cond_5

    :goto_2
    return-object v2

    :cond_5
    if-nez p2, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    const p2, 0xe43

    invoke-static {p2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const p2, 0xc3

    invoke-static {p2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    invoke-virtual {v1, p1, p2}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
