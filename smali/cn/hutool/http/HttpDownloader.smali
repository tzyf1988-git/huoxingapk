.class public Lcn/hutool/http/HttpDownloader;
.super Ljava/lang/Object;
.source "HttpDownloader.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static download(Ljava/lang/String;Ljava/io/OutputStream;ZLcn/hutool/core/io/StreamProgress;)J
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const v1, 0xa21

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, -0x1

    invoke-static {p0, v0}, Lcn/hutool/http/HttpDownloader;->requestDownload(Ljava/lang/String;I)Lcn/hutool/http/HttpResponse;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcn/hutool/http/HttpResponse;->writeBody(Ljava/io/OutputStream;ZLcn/hutool/core/io/StreamProgress;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static downloadBytes(Ljava/lang/String;)[B
    .locals 1

    const/4 v0, -0x1

    invoke-static {p0, v0}, Lcn/hutool/http/HttpDownloader;->requestDownload(Ljava/lang/String;I)Lcn/hutool/http/HttpResponse;

    move-result-object p0

    invoke-virtual {p0}, Lcn/hutool/http/HttpResponse;->bodyBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public static downloadFile(Ljava/lang/String;Ljava/io/File;ILcn/hutool/core/io/StreamProgress;)J
    .locals 0

    invoke-static {p0, p2}, Lcn/hutool/http/HttpDownloader;->requestDownload(Ljava/lang/String;I)Lcn/hutool/http/HttpResponse;

    move-result-object p0

    invoke-virtual {p0, p1, p3}, Lcn/hutool/http/HttpResponse;->writeBody(Ljava/io/File;Lcn/hutool/core/io/StreamProgress;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static downloadFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ILcn/hutool/core/io/StreamProgress;)J
    .locals 0

    invoke-static {p0, p3}, Lcn/hutool/http/HttpDownloader;->requestDownload(Ljava/lang/String;I)Lcn/hutool/http/HttpResponse;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p4}, Lcn/hutool/http/HttpResponse;->writeBody(Ljava/io/File;Ljava/lang/String;Lcn/hutool/core/io/StreamProgress;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static downloadForFile(Ljava/lang/String;Ljava/io/File;ILcn/hutool/core/io/StreamProgress;)Ljava/io/File;
    .locals 0

    invoke-static {p0, p2}, Lcn/hutool/http/HttpDownloader;->requestDownload(Ljava/lang/String;I)Lcn/hutool/http/HttpResponse;

    move-result-object p0

    invoke-virtual {p0, p1, p3}, Lcn/hutool/http/HttpResponse;->writeBodyForFile(Ljava/io/File;Lcn/hutool/core/io/StreamProgress;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static downloadString(Ljava/lang/String;Ljava/nio/charset/Charset;Lcn/hutool/core/io/StreamProgress;)Ljava/lang/String;
    .locals 2

    new-instance v0, Lcn/hutool/core/io/FastByteArrayOutputStream;

    invoke-direct {v0}, Lcn/hutool/core/io/FastByteArrayOutputStream;-><init>()V

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, p2}, Lcn/hutool/http/HttpDownloader;->download(Ljava/lang/String;Ljava/io/OutputStream;ZLcn/hutool/core/io/StreamProgress;)J

    if-nez p1, :cond_0

    invoke-virtual {v0}, Lcn/hutool/core/io/FastByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {v0, p1}, Lcn/hutool/core/io/FastByteArrayOutputStream;->toString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static requestDownload(Ljava/lang/String;I)Lcn/hutool/http/HttpResponse;
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const v1, 0xa22

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Lcn/hutool/core/lang/Assert;->notBlank(Ljava/lang/CharSequence;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/CharSequence;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcn/hutool/http/HttpUtil;->createGet(Ljava/lang/String;Z)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->timeout(I)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    invoke-virtual {p0}, Lcn/hutool/http/HttpRequest;->executeAsync()Lcn/hutool/http/HttpResponse;

    move-result-object p0

    invoke-virtual {p0}, Lcn/hutool/http/HttpResponse;->isOk()Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p0

    :cond_0
    new-instance p1, Lcn/hutool/http/HttpException;

    invoke-virtual {p0}, Lcn/hutool/http/HttpResponse;->getStatus()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const v0, 0xa23

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Lcn/hutool/http/HttpException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method
