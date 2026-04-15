.class public Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;
.super Ljava/lang/Object;
.source "ApkMetaTranslator.java"

# interfaces
.implements Lnet/dongliu/apk/parser/parser/XmlStreamer;


# instance fields
.field private apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

.field private depth:I

.field private iconPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/IconPath;",
            ">;"
        }
    .end annotation
.end field

.field private locale:Ljava/util/Locale;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation
.end field

.field private tagStack:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)V
    .locals 1
    .param p1    # Lnet/dongliu/apk/parser/struct/resource/ResourceTable;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .param p2    # Ljava/util/Locale;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->tagStack:[Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    new-instance v0, Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/bean/ApkMeta;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->iconPaths:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iput-object p2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->locale:Ljava/util/Locale;

    return-void
.end method

.method private matchLastTag(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->tagStack:[Ljava/lang/String;

    iget v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private varargs matchTagPath([Ljava/lang/String;)Z
    .locals 5

    iget v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    array-length v1, p1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    return v3

    :cond_0
    move v0, v2

    :goto_0
    iget v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->tagStack:[Ljava/lang/String;

    aget-object v1, v1, v0

    add-int/lit8 v4, v0, -0x1

    aget-object v4, p1, v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method


# virtual methods
.method public getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    return-object v0
.end method

.method public getIconPaths()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/IconPath;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->iconPaths:Ljava/util/List;

    return-object v0
.end method

.method public onCData(Lnet/dongliu/apk/parser/struct/xml/XmlCData;)V
    .locals 0

    return-void
.end method

.method public onEndTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;)V
    .locals 0

    iget p1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    return-void
.end method

.method public onNamespaceEnd(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;)V
    .locals 0

    return-void
.end method

.method public onNamespaceStart(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;)V
    .locals 0

    return-void
.end method

.method public onStartTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)V
    .locals 9

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getAttributes()Lnet/dongliu/apk/parser/struct/xml/Attributes;

    move-result-object v0

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const v2, 0xe03

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x6

    goto :goto_0

    :sswitch_1
    const v2, 0xe04

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x5

    goto :goto_0

    :sswitch_2
    const v2, 0xe05

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x4

    goto :goto_0

    :sswitch_3
    const v2, 0xe06

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v5, 0x3

    goto :goto_0

    :sswitch_4
    const v2, 0xe07

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_5
    const v2, 0xe08

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    move v5, v3

    goto :goto_0

    :sswitch_6
    const v2, 0xe09

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    move v5, v4

    :goto_0
    const v1, 0xe0a

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xe0b

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v6, 0x50f

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    packed-switch v5, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    invoke-virtual {v0, v6}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0xe0c

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v1, :cond_7

    new-instance v0, Lnet/dongliu/apk/parser/bean/UseFeature;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/bean/UseFeature;-><init>()V

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/bean/UseFeature;->setName(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/bean/UseFeature;->setRequired(Z)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta;->addUseFeatures(Lnet/dongliu/apk/parser/bean/UseFeature;)V

    goto/16 :goto_2

    :cond_7
    const v1, 0xe0d

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    new-instance v1, Lnet/dongliu/apk/parser/bean/GlEsVersion;

    invoke-direct {v1}, Lnet/dongliu/apk/parser/bean/GlEsVersion;-><init>()V

    shr-int/lit8 v3, v0, 0x10

    invoke-virtual {v1, v3}, Lnet/dongliu/apk/parser/bean/GlEsVersion;->setMajor(I)V

    const v3, 0xffff

    and-int/2addr v0, v3

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/GlEsVersion;->setMinor(I)V

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/GlEsVersion;->setRequired(Z)V

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setGlEsVersion(Lnet/dongliu/apk/parser/bean/GlEsVersion;)V

    goto/16 :goto_2

    :pswitch_1
    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8

    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-virtual {v5, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setLabel(Ljava/lang/String;)V

    :cond_8
    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->get(Ljava/lang/String;)Lnet/dongliu/apk/parser/struct/xml/Attribute;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getTypedValue()Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object v1

    if-eqz v1, :cond_c

    instance-of v2, v1, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;

    if-eqz v2, :cond_c

    check-cast v1, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;->getReferenceResourceId()J

    move-result-wide v0

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-virtual {v2, v0, v1}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->getResourcesById(J)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v4

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;

    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getType()Lnet/dongliu/apk/parser/struct/resource/Type;

    move-result-object v6

    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getResourceEntry()Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

    move-result-object v5

    iget-object v7, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iget-object v8, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->locale:Ljava/util/Locale;

    invoke-virtual {v5, v7, v8}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6}, Lnet/dongliu/apk/parser/struct/resource/Type;->getDensity()I

    move-result v7

    if-nez v7, :cond_9

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setIcon(Ljava/lang/String;)V

    move v2, v3

    :cond_9
    new-instance v7, Lnet/dongliu/apk/parser/bean/IconPath;

    invoke-virtual {v6}, Lnet/dongliu/apk/parser/struct/resource/Type;->getDensity()I

    move-result v6

    invoke-direct {v7, v5, v6}, Lnet/dongliu/apk/parser/bean/IconPath;-><init>(Ljava/lang/String;I)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_a
    if-nez v2, :cond_b

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/bean/IconPath;

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setIcon(Ljava/lang/String;)V

    :cond_b
    iput-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->iconPaths:Ljava/util/List;

    goto/16 :goto_2

    :cond_c
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setIcon(Ljava/lang/String;)V

    new-instance v1, Lnet/dongliu/apk/parser/bean/IconPath;

    invoke-direct {v1, v0, v4}, Lnet/dongliu/apk/parser/bean/IconPath;-><init>(Ljava/lang/String;I)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->iconPaths:Ljava/util/List;

    goto/16 :goto_2

    :pswitch_2
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe0e

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setAnyDensity(Z)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe0f

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setSmallScreens(Z)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe10

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setNormalScreens(Z)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe11

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setLargeScreens(Z)V

    goto/16 :goto_2

    :pswitch_3
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-virtual {v0, v6}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta;->addUsesPermission(Ljava/lang/String;)V

    goto/16 :goto_2

    :pswitch_4
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe12

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setPackageName(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe13

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setVersionName(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe14

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setVersionCode(Ljava/lang/Long;)V

    const v1, 0xe15

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setInstallLocation(Ljava/lang/String;)V

    goto :goto_2

    :pswitch_5
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe16

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setMinSdkVersion(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe17

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setTargetSdkVersion(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const v2, 0xe18

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta;->setMaxSdkVersion(Ljava/lang/String;)V

    goto :goto_2

    :pswitch_6
    new-instance v3, Lnet/dongliu/apk/parser/bean/Permission;

    invoke-direct {v3}, Lnet/dongliu/apk/parser/bean/Permission;-><init>()V

    invoke-virtual {v0, v6}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lnet/dongliu/apk/parser/bean/Permission;->setName(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lnet/dongliu/apk/parser/bean/Permission;->setLabel(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lnet/dongliu/apk/parser/bean/Permission;->setIcon(Ljava/lang/String;)V

    const v1, 0xe19

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lnet/dongliu/apk/parser/bean/Permission;->setGroup(Ljava/lang/String;)V

    const v1, 0xe1a

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lnet/dongliu/apk/parser/bean/Permission;->setDescription(Ljava/lang/String;)V

    const v1, 0xe1b

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/bean/Permission;->setProtectionLevel(Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-virtual {v0, v3}, Lnet/dongliu/apk/parser/bean/ApkMeta;->addPermission(Lnet/dongliu/apk/parser/bean/Permission;)V

    :cond_e
    :goto_2
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->tagStack:[Ljava/lang/String;

    iget v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x1eda3a31 -> :sswitch_6
        -0xfe5a947 -> :sswitch_5
        0x7c92e2f -> :sswitch_4
        0x23c12e70 -> :sswitch_3
        0x3573e73e -> :sswitch_2
        0x5ca40550 -> :sswitch_1
        0x6adbbdf5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
