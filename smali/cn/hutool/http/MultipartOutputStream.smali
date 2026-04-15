.class public Lcn/hutool/http/MultipartOutputStream;
.super Ljava/io/OutputStream;
.source "MultipartOutputStream.java"


# static fields
.field private static final CONTENT_DISPOSITION_FILE_TEMPLATE:Ljava/lang/String;

.field private static final CONTENT_DISPOSITION_TEMPLATE:Ljava/lang/String;

.field private static final CONTENT_TYPE_FILE_TEMPLATE:Ljava/lang/String;


# instance fields
.field private final boundary:Ljava/lang/String;

.field private final charset:Ljava/nio/charset/Charset;

.field private isFinish:Z

.field private final out:Ljava/io/OutputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xa50

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/MultipartOutputStream;->CONTENT_DISPOSITION_FILE_TEMPLATE:Ljava/lang/String;

    const v0, 0xa4f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/MultipartOutputStream;->CONTENT_DISPOSITION_TEMPLATE:Ljava/lang/String;

    const v0, 0xa51

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/MultipartOutputStream;->CONTENT_TYPE_FILE_TEMPLATE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    .locals 1

    invoke-static {}, Lcn/hutool/http/HttpGlobalConfig;->getBoundary()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcn/hutool/http/MultipartOutputStream;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    iput-object p1, p0, Lcn/hutool/http/MultipartOutputStream;->out:Ljava/io/OutputStream;

    iput-object p2, p0, Lcn/hutool/http/MultipartOutputStream;->charset:Ljava/nio/charset/Charset;

    iput-object p3, p0, Lcn/hutool/http/MultipartOutputStream;->boundary:Ljava/lang/String;

    return-void
.end method

.method private appendResource(Ljava/lang/String;Lcn/hutool/core/io/resource/Resource;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    invoke-interface {p2}, Lcn/hutool/core/io/resource/Resource;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const v1, 0xa4f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcn/hutool/core/util/StrUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/http/MultipartOutputStream;->write([Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const v1, 0xa50

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcn/hutool/core/util/StrUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/http/MultipartOutputStream;->write([Ljava/lang/Object;)V

    :goto_0
    instance-of p1, p2, Lcn/hutool/http/HttpResource;

    const v1, 0xa51

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_1

    move-object p1, p2

    check-cast p1, Lcn/hutool/http/HttpResource;

    invoke-virtual {p1}, Lcn/hutool/http/HttpResource;->getContentType()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/hutool/core/util/StrUtil;->isNotBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcn/hutool/core/util/StrUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/http/MultipartOutputStream;->write([Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    invoke-static {v0}, Lcn/hutool/core/util/StrUtil;->isNotEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcn/hutool/http/ContentType;->OCTET_STREAM:Lcn/hutool/http/ContentType;

    invoke-virtual {p1}, Lcn/hutool/http/ContentType;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/hutool/http/HttpUtil;->getMimeType(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcn/hutool/core/util/StrUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/http/MultipartOutputStream;->write([Ljava/lang/Object;)V

    :cond_2
    :goto_1
    const p1, 0x459

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/http/MultipartOutputStream;->write([Ljava/lang/Object;)V

    invoke-interface {p2, p0}, Lcn/hutool/core/io/resource/Resource;->writeTo(Ljava/io/OutputStream;)V

    return-void
.end method

.method private beginPart()V
    .locals 3

    iget-object v0, p0, Lcn/hutool/http/MultipartOutputStream;->boundary:Ljava/lang/String;

    const v1, 0x459

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xa52

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/hutool/http/MultipartOutputStream;->write([Ljava/lang/Object;)V

    return-void
.end method

.method private varargs write([Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcn/hutool/http/MultipartOutputStream;->charset:Ljava/nio/charset/Charset;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, p1}, Lcn/hutool/core/io/IoUtil;->write(Ljava/io/OutputStream;Ljava/nio/charset/Charset;Z[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/MultipartOutputStream;->finish()V

    iget-object v0, p0, Lcn/hutool/http/MultipartOutputStream;->out:Ljava/io/OutputStream;

    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->close(Ljava/io/Closeable;)V

    return-void
.end method

.method public finish()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    iget-boolean v0, p0, Lcn/hutool/http/MultipartOutputStream;->isFinish:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/hutool/http/MultipartOutputStream;->boundary:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0xa53

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcn/hutool/core/util/StrUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/hutool/http/MultipartOutputStream;->write([Ljava/lang/Object;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/hutool/http/MultipartOutputStream;->isFinish:Z

    :cond_0
    return-void
.end method

.method public write(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/http/MultipartOutputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    instance-of v0, p2, Lcn/hutool/core/io/resource/MultiResource;

    if-eqz v0, :cond_1

    check-cast p2, Lcn/hutool/core/io/resource/MultiResource;

    invoke-virtual {p2}, Lcn/hutool/core/io/resource/MultiResource;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/hutool/core/io/resource/Resource;

    invoke-virtual {p0, p1, v0}, Lcn/hutool/http/MultipartOutputStream;->write(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/http/MultipartOutputStream;

    goto :goto_0

    :cond_0
    return-object p0

    :cond_1
    invoke-direct {p0}, Lcn/hutool/http/MultipartOutputStream;->beginPart()V

    instance-of v0, p2, Lcn/hutool/core/io/resource/Resource;

    if-eqz v0, :cond_2

    check-cast p2, Lcn/hutool/core/io/resource/Resource;

    invoke-direct {p0, p1, p2}, Lcn/hutool/http/MultipartOutputStream;->appendResource(Ljava/lang/String;Lcn/hutool/core/io/resource/Resource;)V

    goto :goto_1

    :cond_2
    new-instance v0, Lcn/hutool/core/io/resource/StringResource;

    invoke-static {p2}, Lcn/hutool/core/convert/Convert;->toStr(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    iget-object v2, p0, Lcn/hutool/http/MultipartOutputStream;->charset:Ljava/nio/charset/Charset;

    invoke-direct {v0, p2, v1, v2}, Lcn/hutool/core/io/resource/StringResource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    invoke-direct {p0, p1, v0}, Lcn/hutool/http/MultipartOutputStream;->appendResource(Ljava/lang/String;Lcn/hutool/core/io/resource/Resource;)V

    :goto_1
    const p1, 0x459

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/http/MultipartOutputStream;->write([Ljava/lang/Object;)V

    return-object p0
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/MultipartOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method
