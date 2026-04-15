.class public Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;
.super Ljava/lang/Object;
.source "XmlNodeStartTag.java"


# instance fields
.field private attributes:Lnet/dongliu/apk/parser/struct/xml/Attributes;

.field private name:Ljava/lang/String;

.field private namespace:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAttributes()Lnet/dongliu/apk/parser/struct/xml/Attributes;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->attributes:Lnet/dongliu/apk/parser/struct/xml/Attributes;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->namespace:Ljava/lang/String;

    return-object v0
.end method

.method public setAttributes(Lnet/dongliu/apk/parser/struct/xml/Attributes;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->attributes:Lnet/dongliu/apk/parser/struct/xml/Attributes;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->name:Ljava/lang/String;

    return-void
.end method

.method public setNamespace(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->namespace:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0x7b5

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->namespace:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const v2, 0xbf

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
