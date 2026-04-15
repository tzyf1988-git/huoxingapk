.class public Lnet/dongliu/apk/parser/bean/GlEsVersion;
.super Ljava/lang/Object;
.source "GlEsVersion.java"


# instance fields
.field private major:I

.field private minor:I

.field private required:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->required:Z

    return-void
.end method


# virtual methods
.method public getMajor()I
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->major:I

    return v0
.end method

.method public getMinor()I
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->minor:I

    return v0
.end method

.method public isRequired()Z
    .locals 1

    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->required:Z

    return v0
.end method

.method public setMajor(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->major:I

    return-void
.end method

.method public setMinor(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->minor:I

    return-void
.end method

.method public setRequired(Z)V
    .locals 0

    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->required:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->major:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0x10c

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->minor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
