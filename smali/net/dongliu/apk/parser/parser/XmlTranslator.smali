.class public Lnet/dongliu/apk/parser/parser/XmlTranslator;
.super Ljava/lang/Object;
.source "XmlTranslator.java"

# interfaces
.implements Lnet/dongliu/apk/parser/parser/XmlStreamer;


# instance fields
.field private isLastStartTag:Z

.field private namespaces:Lnet/dongliu/apk/parser/parser/XmlNamespaces;

.field private sb:Ljava/lang/StringBuilder;

.field private shift:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->shift:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const v1, 0xe2b

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/parser/XmlNamespaces;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->namespaces:Lnet/dongliu/apk/parser/parser/XmlNamespaces;

    return-void
.end method

.method private appendShift(I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const v2, 0xe2c

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private onAttribute(Lnet/dongliu/apk/parser/struct/xml/Attribute;)V
    .locals 2

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const v1, 0x10d

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->namespaces:Lnet/dongliu/apk/parser/parser/XmlNamespaces;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->getPrefixViaUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getNamespace()Ljava/lang/String;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/xml/XmlEscaper;->escapeXml10(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v1, 0x3d

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v1, 0x22

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public getXml()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onCData(Lnet/dongliu/apk/parser/struct/xml/XmlCData;)V
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->shift:I

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;->appendShift(I)V

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->isLastStartTag:Z

    return-void
.end method

.method public onEndTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;)V
    .locals 2

    iget v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->shift:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->shift:I

    iget-boolean v1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->isLastStartTag:Z

    if-eqz v1, :cond_0

    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const v0, 0xe2d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;->appendShift(I)V

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const v1, 0x9c4

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;->getNamespace()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;->getNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xbf

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const v0, 0xe2e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->isLastStartTag:Z

    return-void
.end method

.method public onNamespaceEnd(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;)V
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->namespaces:Lnet/dongliu/apk/parser/parser/XmlNamespaces;

    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->removeNamespace(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;)V

    return-void
.end method

.method public onNamespaceStart(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;)V
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->namespaces:Lnet/dongliu/apk/parser/parser/XmlNamespaces;

    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->addNamespace(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;)V

    return-void
.end method

.method public onStartTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)V
    .locals 4

    iget-boolean v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->isLastStartTag:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const v1, 0xe2e

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->shift:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->shift:I

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;->appendShift(I)V

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getNamespace()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->namespaces:Lnet/dongliu/apk/parser/parser/XmlNamespaces;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->getPrefixViaUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const v2, 0xbf

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    :goto_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->namespaces:Lnet/dongliu/apk/parser/parser/XmlNamespaces;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->consumeNameSpaces()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->sb:Ljava/lang/StringBuilder;

    const v3, 0xe2f

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->getPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const v3, 0x9ca

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const v2, 0x58b

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/parser/XmlTranslator;->isLastStartTag:Z

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getAttributes()Lnet/dongliu/apk/parser/struct/xml/Attributes;

    move-result-object p1

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->values()[Lnet/dongliu/apk/parser/struct/xml/Attribute;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_4

    aget-object v2, p1, v1

    invoke-direct {p0, v2}, Lnet/dongliu/apk/parser/parser/XmlTranslator;->onAttribute(Lnet/dongliu/apk/parser/struct/xml/Attribute;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method
