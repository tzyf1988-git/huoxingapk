.class public Lcn/hutool/core/annotation/CacheableAnnotationAttribute;
.super Ljava/lang/Object;
.source "CacheableAnnotationAttribute.java"

# interfaces
.implements Lcn/hutool/core/annotation/AnnotationAttribute;


# instance fields
.field private final annotation:Ljava/lang/annotation/Annotation;

.field private final attribute:Ljava/lang/reflect/Method;

.field private defaultValue:Ljava/lang/Object;

.field private defaultValueInvoked:Z

.field private value:Ljava/lang/Object;

.field private volatile valueInvoked:Z


# direct methods
.method public constructor <init>(Ljava/lang/annotation/Annotation;Ljava/lang/reflect/Method;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const v2, 0x12

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v1}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x13

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p2, v1, v2}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->annotation:Ljava/lang/annotation/Annotation;

    iput-object p2, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->attribute:Ljava/lang/reflect/Method;

    iput-boolean v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->valueInvoked:Z

    iput-boolean v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->defaultValueInvoked:Z

    return-void
.end method


# virtual methods
.method public getAnnotation()Ljava/lang/annotation/Annotation;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->annotation:Ljava/lang/annotation/Annotation;

    return-object v0
.end method

.method public getAttribute()Ljava/lang/reflect/Method;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->attribute:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 3

    iget-boolean v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->valueInvoked:Z

    if-nez v0, :cond_1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->valueInvoked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->valueInvoked:Z

    iget-object v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->annotation:Ljava/lang/annotation/Annotation;

    iget-object v1, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->attribute:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcn/hutool/core/util/ReflectUtil;->invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->value:Ljava/lang/Object;

    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public isValueEquivalentToDefaultValue()Z
    .locals 2

    iget-boolean v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->defaultValueInvoked:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->attribute:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getDefaultValue()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->defaultValue:Ljava/lang/Object;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->defaultValueInvoked:Z

    :cond_0
    invoke-virtual {p0}, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->getValue()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/core/annotation/CacheableAnnotationAttribute;->defaultValue:Ljava/lang/Object;

    invoke-static {v0, v1}, Lcn/hutool/core/util/ObjectUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
