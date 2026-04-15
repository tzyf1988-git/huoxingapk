.class public Lnet/dongliu/apk/parser/bean/DexClass;
.super Ljava/lang/Object;
.source "DexClass.java"


# instance fields
.field private accessFlags:I

.field private classType:Ljava/lang/String;

.field private superClass:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getClassType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v4, 0x4c

    if-ne v1, v4, :cond_0

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v4, 0x2f

    if-lez v1, :cond_2

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x3b

    if-ne v1, v5, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_0
    const/16 v1, 0x2e

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSuperClass()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->superClass:Ljava/lang/String;

    return-object v0
.end method

.method public isAnnotation()Z
    .locals 2

    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_ANNOTATION:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isEnum()Z
    .locals 2

    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_ENUM:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isInterface()Z
    .locals 2

    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_INTERFACE:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isProtected()Z
    .locals 2

    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_PROTECTED:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isPublic()Z
    .locals 2

    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_PUBLIC:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isStatic()Z
    .locals 2

    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_STATIC:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setAccessFlags(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    return-void
.end method

.method public setClassType(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    return-void
.end method

.method public setSuperClass(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/DexClass;->superClass:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    return-object v0
.end method
