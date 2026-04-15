.class public Lnet/dongliu/apk/parser/bean/UseFeature;
.super Ljava/lang/Object;
.source "UseFeature.java"


# instance fields
.field private name:Ljava/lang/String;

.field private required:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->required:Z

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->name:Ljava/lang/String;

    return-object v0
.end method

.method public isRequired()Z
    .locals 1

    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->required:Z

    return v0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->name:Ljava/lang/String;

    return-void
.end method

.method public setRequired(Z)V
    .locals 0

    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->required:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->name:Ljava/lang/String;

    return-object v0
.end method
