.class public Lcn/hutool/core/annotation/MirrorLinkAnnotationPostProcessor;
.super Lcn/hutool/core/annotation/AbstractLinkAnnotationPostProcessor;
.source "MirrorLinkAnnotationPostProcessor.java"


# static fields
.field private static final PROCESSED_RELATION_TYPES:[Lcn/hutool/core/annotation/RelationType;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Lcn/hutool/core/annotation/RelationType;

    const/4 v1, 0x0

    sget-object v2, Lcn/hutool/core/annotation/RelationType;->MIRROR_FOR:Lcn/hutool/core/annotation/RelationType;

    aput-object v2, v0, v1

    sput-object v0, Lcn/hutool/core/annotation/MirrorLinkAnnotationPostProcessor;->PROCESSED_RELATION_TYPES:[Lcn/hutool/core/annotation/RelationType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcn/hutool/core/annotation/AbstractLinkAnnotationPostProcessor;-><init>()V

    return-void
.end method

.method private checkMirrorRelation(Lcn/hutool/core/annotation/Link;Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/AnnotationAttribute;)V
    .locals 3

    invoke-virtual {p0, p2, p3, p1}, Lcn/hutool/core/annotation/MirrorLinkAnnotationPostProcessor;->checkLinkedAttributeNotNull(Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/Link;)V

    invoke-virtual {p0, p2, p3}, Lcn/hutool/core/annotation/MirrorLinkAnnotationPostProcessor;->checkAttributeType(Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/AnnotationAttribute;)V

    const/4 p1, 0x1

    new-array v0, p1, [Lcn/hutool/core/annotation/RelationType;

    sget-object v1, Lcn/hutool/core/annotation/RelationType;->MIRROR_FOR:Lcn/hutool/core/annotation/RelationType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0, p3, v0}, Lcn/hutool/core/annotation/MirrorLinkAnnotationPostProcessor;->getLinkAnnotation(Lcn/hutool/core/annotation/AnnotationAttribute;[Lcn/hutool/core/annotation/RelationType;)Lcn/hutool/core/annotation/Link;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/util/ObjectUtil;->isNotNull(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcn/hutool/core/annotation/RelationType;->MIRROR_FOR:Lcn/hutool/core/annotation/RelationType;

    invoke-interface {v0}, Lcn/hutool/core/annotation/Link;->type()Lcn/hutool/core/annotation/RelationType;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcn/hutool/core/annotation/RelationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    invoke-interface {p3}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-interface {p2}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v2, Lcn/hutool/core/annotation/RelationType;->MIRROR_FOR:Lcn/hutool/core/annotation/RelationType;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x18

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Lcn/hutool/core/lang/Assert;->isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p3}, Lcn/hutool/core/annotation/MirrorLinkAnnotationPostProcessor;->checkLinkedSelf(Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/AnnotationAttribute;)V

    return-void
.end method

.method private checkMirrored(Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/AnnotationAttribute;)V
    .locals 6

    instance-of v0, p1, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    instance-of v1, p2, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    move-object v2, p1

    check-cast v2, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    invoke-virtual {v2}, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;->getLinked()Lcn/hutool/core/annotation/AnnotationAttribute;

    move-result-object v2

    move-object v3, p2

    check-cast v3, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    invoke-virtual {v3}, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;->getOriginal()Lcn/hutool/core/annotation/AnnotationAttribute;

    move-result-object v3

    invoke-static {v2, v3}, Lcn/hutool/core/util/ObjectUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const v2, 0x19

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_2

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-interface {p2}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object p2

    check-cast p1, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    invoke-virtual {p1}, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;->getLinked()Lcn/hutool/core/annotation/AnnotationAttribute;

    move-result-object p1

    filled-new-array {v0, p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lcn/hutool/core/text/CharSequenceUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    :goto_0
    if-nez v0, :cond_3

    if-eqz v1, :cond_3

    invoke-interface {p2}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-interface {p1}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object p1

    check-cast p2, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    invoke-virtual {p2}, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;->getLinked()Lcn/hutool/core/annotation/AnnotationAttribute;

    move-result-object p2

    filled-new-array {v0, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lcn/hutool/core/text/CharSequenceUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    invoke-interface {p2}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-interface {p1}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-interface {p2}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object v2

    check-cast p2, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    invoke-virtual {p2}, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;->getLinked()Lcn/hutool/core/annotation/AnnotationAttribute;

    move-result-object v3

    invoke-interface {p1}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttribute()Ljava/lang/reflect/Method;

    move-result-object v4

    check-cast p1, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    invoke-virtual {p1}, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;->getLinked()Lcn/hutool/core/annotation/AnnotationAttribute;

    move-result-object v5

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x1a

    invoke-static {p2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcn/hutool/core/text/CharSequenceUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public order()I
    .locals 1

    const v0, -0x7fffffff

    return v0
.end method

.method protected processLinkedAttribute(Lcn/hutool/core/annotation/AnnotationSynthesizer;Lcn/hutool/core/annotation/Link;Lcn/hutool/core/annotation/SynthesizedAnnotation;Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/SynthesizedAnnotation;Lcn/hutool/core/annotation/AnnotationAttribute;)V
    .locals 1

    instance-of p1, p4, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    if-nez p1, :cond_1

    instance-of p1, p6, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p2, p4, p6}, Lcn/hutool/core/annotation/MirrorLinkAnnotationPostProcessor;->checkMirrorRelation(Lcn/hutool/core/annotation/Link;Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/AnnotationAttribute;)V

    new-instance p1, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    invoke-direct {p1, p4, p6}, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;-><init>(Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/AnnotationAttribute;)V

    invoke-interface {p4}, Lcn/hutool/core/annotation/AnnotationAttribute;->getAttributeName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0, p1}, Lcn/hutool/core/annotation/SynthesizedAnnotation;->setAttribute(Ljava/lang/String;Lcn/hutool/core/annotation/AnnotationAttribute;)V

    new-instance p1, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;

    invoke-direct {p1, p6, p4}, Lcn/hutool/core/annotation/MirroredAnnotationAttribute;-><init>(Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/AnnotationAttribute;)V

    invoke-interface {p2}, Lcn/hutool/core/annotation/Link;->attribute()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p5, p2, p1}, Lcn/hutool/core/annotation/SynthesizedAnnotation;->setAttribute(Ljava/lang/String;Lcn/hutool/core/annotation/AnnotationAttribute;)V

    return-void

    :cond_1
    :goto_0
    invoke-direct {p0, p4, p6}, Lcn/hutool/core/annotation/MirrorLinkAnnotationPostProcessor;->checkMirrored(Lcn/hutool/core/annotation/AnnotationAttribute;Lcn/hutool/core/annotation/AnnotationAttribute;)V

    return-void
.end method

.method protected processTypes()[Lcn/hutool/core/annotation/RelationType;
    .locals 1

    sget-object v0, Lcn/hutool/core/annotation/MirrorLinkAnnotationPostProcessor;->PROCESSED_RELATION_TYPES:[Lcn/hutool/core/annotation/RelationType;

    return-object v0
.end method
