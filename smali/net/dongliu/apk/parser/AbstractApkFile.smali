.class public abstract Lnet/dongliu/apk/parser/AbstractApkFile;
.super Ljava/lang/Object;
.source "AbstractApkFile.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final DEFAULT_LOCALE:Ljava/util/Locale;


# instance fields
.field private apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

.field private certificateMetaMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/CertificateMeta;",
            ">;>;"
        }
    .end annotation
.end field

.field private dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

.field private iconPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/IconPath;",
            ">;"
        }
    .end annotation
.end field

.field private locales:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation
.end field

.field private manifestParsed:Z

.field private manifestXml:Ljava/lang/String;

.field private preferredLocale:Ljava/util/Locale;

.field private resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

.field private resourceTableParsed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    sput-object v0, Lnet/dongliu/apk/parser/AbstractApkFile;->DEFAULT_LOCALE:Ljava/util/Locale;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lnet/dongliu/apk/parser/AbstractApkFile;->DEFAULT_LOCALE:Ljava/util/Locale;

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    return-void
.end method

.method private mergeDexClasses([Lnet/dongliu/apk/parser/bean/DexClass;[Lnet/dongliu/apk/parser/bean/DexClass;)[Lnet/dongliu/apk/parser/bean/DexClass;
    .locals 3

    array-length v0, p1

    array-length v1, p2

    add-int/2addr v0, v1

    new-array v0, v0, [Lnet/dongliu/apk/parser/bean/DexClass;

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p1, p1

    array-length v1, p2

    invoke-static {p2, v2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private parseCertificates()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getAllCertificateData()Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->certificateMetaMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    new-instance v2, Lnet/dongliu/apk/parser/parser/CertificateParser;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-direct {v2, v3}, Lnet/dongliu/apk/parser/parser/CertificateParser;-><init>([B)V

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/parser/CertificateParser;->parse()V

    iget-object v3, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->certificateMetaMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/parser/CertificateParser;->getCertificateMetas()Ljava/util/List;

    move-result-object v2

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private parseDexFile(Ljava/lang/String;)[Lnet/dongliu/apk/parser/bean/DexClass;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    new-instance v0, Lnet/dongliu/apk/parser/parser/DexParser;

    invoke-direct {v0, p1}, Lnet/dongliu/apk/parser/parser/DexParser;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/DexParser;->parse()V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/DexParser;->getDexClasses()[Lnet/dongliu/apk/parser/bean/DexClass;

    move-result-object p1

    return-object p1

    :cond_0
    const v0, 0xdac

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    invoke-direct {v0, p1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private parseDexFiles()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0xdad

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseDexFile(Ljava/lang/String;)[Lnet/dongliu/apk/parser/bean/DexClass;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    const/4 v0, 0x2

    :goto_0
    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0xdae

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :try_start_0
    invoke-direct {p0, v1}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseDexFile(Ljava/lang/String;)[Lnet/dongliu/apk/parser/bean/DexClass;

    move-result-object v1

    iget-object v2, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    invoke-direct {p0, v2, v1}, Lnet/dongliu/apk/parser/AbstractApkFile;->mergeDexClasses([Lnet/dongliu/apk/parser/bean/DexClass;[Lnet/dongliu/apk/parser/bean/DexClass;)[Lnet/dongliu/apk/parser/bean/DexClass;

    move-result-object v1

    iput-object v1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;
    :try_end_0
    .catch Lnet/dongliu/apk/parser/exception/ParserException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-void
.end method

.method private parseManifest()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestParsed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseResourceTable()V

    new-instance v0, Lnet/dongliu/apk/parser/parser/XmlTranslator;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;-><init>()V

    new-instance v1, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;

    iget-object v2, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iget-object v3, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;-><init>(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)V

    new-instance v2, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;

    const/4 v3, 0x2

    new-array v3, v3, [Lnet/dongliu/apk/parser/parser/XmlStreamer;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v4, 0x1

    aput-object v1, v3, v4

    invoke-direct {v2, v3}, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;-><init>([Lnet/dongliu/apk/parser/parser/XmlStreamer;)V

    const v3, 0xdaf

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-direct {p0, v3, v2}, Lnet/dongliu/apk/parser/AbstractApkFile;->transBinaryXml([BLnet/dongliu/apk/parser/parser/XmlStreamer;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;->getXml()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestXml:Ljava/lang/String;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->getIconPaths()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->iconPaths:Ljava/util/List;

    iput-boolean v4, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestParsed:Z

    return-void

    :cond_1
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    const v1, 0xdb0

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private parseResourceTable()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTableParsed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTableParsed:Z

    const v0, 0xdb1

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_1

    new-instance v0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->locales:Ljava/util/Set;

    return-void

    :cond_1
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    new-instance v1, Lnet/dongliu/apk/parser/parser/ResourceTableParser;

    invoke-direct {v1, v0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->parse()V

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->getResourceTable()Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->getLocales()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->locales:Ljava/util/Set;

    return-void
.end method

.method private transBinaryXml([BLnet/dongliu/apk/parser/parser/XmlStreamer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseResourceTable()V

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    new-instance v0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;

    iget-object v1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-direct {v0, p1, v1}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;-><init>(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/resource/ResourceTable;)V

    iget-object p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->setLocale(Ljava/util/Locale;)V

    invoke-virtual {v0, p2}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->setXmlStreamer(Lnet/dongliu/apk/parser/parser/XmlStreamer;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->parse()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->certificateMetaMap:Ljava/util/Map;

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->iconPaths:Ljava/util/List;

    return-void
.end method

.method protected abstract getAllCertificateData()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getAllCertificateMetas()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/CertificateMeta;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->certificateMetaMap:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseCertificates()V

    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->certificateMetaMap:Ljava/util/Map;

    return-object v0
.end method

.method public getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseManifest()V

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    return-object v0
.end method

.method public getCertificateMetaList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/CertificateMeta;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->certificateMetaMap:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseCertificates()V

    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->certificateMetaMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->certificateMetaMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0

    :cond_1
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    const v1, 0xdb2

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDexClasses()[Lnet/dongliu/apk/parser/bean/DexClass;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseDexFiles()V

    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    return-object v0
.end method

.method public abstract getFileData(Ljava/lang/String;)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getIconFile()Lnet/dongliu/apk/parser/bean/Icon;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object v0

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/bean/ApkMeta;->getIcon()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v1, Lnet/dongliu/apk/parser/bean/Icon;

    const/4 v2, 0x0

    invoke-virtual {p0, v0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v1, v0, v2, v3}, Lnet/dongliu/apk/parser/bean/Icon;-><init>(Ljava/lang/String;I[B)V

    return-object v1
.end method

.method public getIconFiles()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/Icon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getIconPaths()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/bean/IconPath;

    new-instance v3, Lnet/dongliu/apk/parser/bean/Icon;

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getDensity()I

    move-result v5

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {v3, v4, v5, v2}, Lnet/dongliu/apk/parser/bean/Icon;-><init>(Ljava/lang/String;I[B)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseManifest()V

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->iconPaths:Ljava/util/List;

    return-object v0
.end method

.method public getLocales()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseResourceTable()V

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->locales:Ljava/util/Set;

    return-object v0
.end method

.method public getManifestXml()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseManifest()V

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestXml:Ljava/lang/String;

    return-object v0
.end method

.method public getPreferredLocale()Ljava/util/Locale;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    return-object v0
.end method

.method public setPreferredLocale(Ljava/util/Locale;)V
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    const/4 p1, 0x0

    iput-object p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestXml:Ljava/lang/String;

    iput-object p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    :cond_0
    return-void
.end method

.method public transBinaryXml(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseResourceTable()V

    new-instance v0, Lnet/dongliu/apk/parser/parser/XmlTranslator;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;-><init>()V

    invoke-direct {p0, p1, v0}, Lnet/dongliu/apk/parser/AbstractApkFile;->transBinaryXml([BLnet/dongliu/apk/parser/parser/XmlStreamer;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;->getXml()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abstract verifyApk()Lnet/dongliu/apk/parser/bean/ApkSignStatus;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
