.class public Lcn/hutool/core/compress/ZipReader;
.super Ljava/lang/Object;
.source "ZipReader.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final DEFAULT_MAX_SIZE_DIFF:I = 0x64


# instance fields
.field private in:Ljava/util/zip/ZipInputStream;

.field private maxSizeDiff:I

.field private zipFile:Ljava/util/zip/ZipFile;


# direct methods
.method public constructor <init>(Ljava/io/File;Ljava/nio/charset/Charset;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    iput v0, p0, Lcn/hutool/core/compress/ZipReader;->maxSizeDiff:I

    invoke-static {p1, p2}, Lcn/hutool/core/util/ZipUtil;->toZipFile(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/util/zip/ZipFile;

    move-result-object p1

    iput-object p1, p0, Lcn/hutool/core/compress/ZipReader;->zipFile:Ljava/util/zip/ZipFile;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    iput v0, p0, Lcn/hutool/core/compress/ZipReader;->maxSizeDiff:I

    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-direct {v0, p1, p2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    iput-object v0, p0, Lcn/hutool/core/compress/ZipReader;->in:Ljava/util/zip/ZipInputStream;

    return-void
.end method

.method public constructor <init>(Ljava/util/zip/ZipFile;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    iput v0, p0, Lcn/hutool/core/compress/ZipReader;->maxSizeDiff:I

    iput-object p1, p0, Lcn/hutool/core/compress/ZipReader;->zipFile:Ljava/util/zip/ZipFile;

    return-void
.end method

.method public constructor <init>(Ljava/util/zip/ZipInputStream;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    iput v0, p0, Lcn/hutool/core/compress/ZipReader;->maxSizeDiff:I

    iput-object p1, p0, Lcn/hutool/core/compress/ZipReader;->in:Ljava/util/zip/ZipInputStream;

    return-void
.end method

.method private checkZipBomb(Ljava/util/zip/ZipEntry;)Ljava/util/zip/ZipEntry;
    .locals 7

    iget v0, p0, Lcn/hutool/core/compress/ZipReader;->maxSizeDiff:I

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x0

    return-object p1

    :cond_1
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-ltz v6, :cond_2

    cmp-long v4, v2, v4

    if-ltz v4, :cond_2

    iget v4, p0, Lcn/hutool/core/compress/ZipReader;->maxSizeDiff:I

    int-to-long v4, v4

    mul-long/2addr v4, v0

    cmp-long v4, v4, v2

    if-ltz v4, :cond_2

    :goto_0
    return-object p1

    :cond_2
    new-instance v4, Lcn/hutool/core/exceptions/UtilException;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0xc0

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0, p1}, Lcn/hutool/core/exceptions/UtilException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v4
.end method

.method public static of(Ljava/io/File;Ljava/nio/charset/Charset;)Lcn/hutool/core/compress/ZipReader;
    .locals 1

    new-instance v0, Lcn/hutool/core/compress/ZipReader;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/compress/ZipReader;-><init>(Ljava/io/File;Ljava/nio/charset/Charset;)V

    return-object v0
.end method

.method public static of(Ljava/io/InputStream;Ljava/nio/charset/Charset;)Lcn/hutool/core/compress/ZipReader;
    .locals 1

    new-instance v0, Lcn/hutool/core/compress/ZipReader;

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/compress/ZipReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    return-object v0
.end method

.method private readFromStream(Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/zip/ZipEntry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    :goto_0
    :try_start_0
    iget-object v0, p0, Lcn/hutool/core/compress/ZipReader;->in:Ljava/util/zip/ZipInputStream;

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lcn/hutool/core/compress/ZipReader;->checkZipBomb(Ljava/util/zip/ZipEntry;)Ljava/util/zip/ZipEntry;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    new-instance v0, Lcn/hutool/core/io/IORuntimeException;

    invoke-direct {v0, p1}, Lcn/hutool/core/io/IORuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private readFromZipFile(Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/zip/ZipEntry;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/core/compress/ZipReader;->zipFile:Ljava/util/zip/ZipFile;

    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/zip/ZipEntry;

    invoke-direct {p0, v1}, Lcn/hutool/core/compress/ZipReader;->checkZipBomb(Ljava/util/zip/ZipEntry;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/core/compress/ZipReader;->zipFile:Ljava/util/zip/ZipFile;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->close(Ljava/io/Closeable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcn/hutool/core/compress/ZipReader;->in:Ljava/util/zip/ZipInputStream;

    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->close(Ljava/io/Closeable;)V

    return-void
.end method

.method public get(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/compress/ZipReader;->zipFile:Ljava/util/zip/ZipFile;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {v0, p1}, Lcn/hutool/core/util/ZipUtil;->getStream(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcn/hutool/core/compress/ZipReader;->in:Ljava/util/zip/ZipInputStream;

    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcn/hutool/core/compress/ZipReader;->in:Ljava/util/zip/ZipInputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1

    :catch_0
    move-exception p1

    new-instance v0, Lcn/hutool/core/io/IORuntimeException;

    invoke-direct {v0, p1}, Lcn/hutool/core/io/IORuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method synthetic lambda$readTo$0$cn-hutool-core-compress-ZipReader(Lcn/hutool/core/lang/Filter;Ljava/io/File;Ljava/util/zip/ZipEntry;)V
    .locals 2

    if-eqz p1, :cond_1

    invoke-interface {p1, p3}, Lcn/hutool/core/lang/Filter;->accept(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    invoke-virtual {p3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcn/hutool/core/io/FileUtil;->isWindows()Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, 0xc1

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xc2

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcn/hutool/core/util/StrUtil;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_2
    invoke-static {p2, p1}, Lcn/hutool/core/io/FileUtil;->file(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p3}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    return-void

    :cond_3
    iget-object p2, p0, Lcn/hutool/core/compress/ZipReader;->zipFile:Ljava/util/zip/ZipFile;

    if-eqz p2, :cond_4

    invoke-static {p2, p3}, Lcn/hutool/core/util/ZipUtil;->getStream(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p2

    goto :goto_1

    :cond_4
    iget-object p2, p0, Lcn/hutool/core/compress/ZipReader;->in:Ljava/util/zip/ZipInputStream;

    :goto_1
    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Lcn/hutool/core/io/FileUtil;->writeFromStream(Ljava/io/InputStream;Ljava/io/File;Z)Ljava/io/File;

    return-void
.end method

.method public read(Ljava/util/function/Consumer;)Lcn/hutool/core/compress/ZipReader;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/zip/ZipEntry;",
            ">;)",
            "Lcn/hutool/core/compress/ZipReader;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/core/compress/ZipReader;->zipFile:Ljava/util/zip/ZipFile;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcn/hutool/core/compress/ZipReader;->readFromZipFile(Ljava/util/function/Consumer;)V

    return-object p0

    :cond_0
    invoke-direct {p0, p1}, Lcn/hutool/core/compress/ZipReader;->readFromStream(Ljava/util/function/Consumer;)V

    return-object p0
.end method

.method public readTo(Ljava/io/File;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcn/hutool/core/compress/ZipReader;->readTo(Ljava/io/File;Lcn/hutool/core/lang/Filter;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public readTo(Ljava/io/File;Lcn/hutool/core/lang/Filter;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lcn/hutool/core/lang/Filter<",
            "Ljava/util/zip/ZipEntry;",
            ">;)",
            "Ljava/io/File;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    new-instance v0, Lcn/hutool/core/compress/ZipReader$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p1}, Lcn/hutool/core/compress/ZipReader$$ExternalSyntheticLambda0;-><init>(Lcn/hutool/core/compress/ZipReader;Lcn/hutool/core/lang/Filter;Ljava/io/File;)V

    invoke-virtual {p0, v0}, Lcn/hutool/core/compress/ZipReader;->read(Ljava/util/function/Consumer;)Lcn/hutool/core/compress/ZipReader;

    return-object p1
.end method

.method public setMaxSizeDiff(I)Lcn/hutool/core/compress/ZipReader;
    .locals 0

    iput p1, p0, Lcn/hutool/core/compress/ZipReader;->maxSizeDiff:I

    return-object p0
.end method
