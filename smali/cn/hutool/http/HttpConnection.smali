.class public Lcn/hutool/http/HttpConnection;
.super Ljava/lang/Object;
.source "HttpConnection.java"


# instance fields
.field private conn:Ljava/net/HttpURLConnection;

.field private final proxy:Ljava/net/Proxy;

.field private final url:Ljava/net/URL;


# direct methods
.method public constructor <init>(Ljava/net/URL;Ljava/net/Proxy;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/hutool/http/HttpConnection;->url:Ljava/net/URL;

    iput-object p2, p0, Lcn/hutool/http/HttpConnection;->proxy:Ljava/net/Proxy;

    invoke-virtual {p0}, Lcn/hutool/http/HttpConnection;->initConn()Lcn/hutool/http/HttpConnection;

    return-void
.end method

.method public static create(Ljava/lang/String;Ljava/net/Proxy;)Lcn/hutool/http/HttpConnection;
    .locals 0

    invoke-static {p0}, Lcn/hutool/core/util/URLUtil;->toUrlForHttp(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p0

    invoke-static {p0, p1}, Lcn/hutool/http/HttpConnection;->create(Ljava/net/URL;Ljava/net/Proxy;)Lcn/hutool/http/HttpConnection;

    move-result-object p0

    return-object p0
.end method

.method public static create(Ljava/net/URL;Ljava/net/Proxy;)Lcn/hutool/http/HttpConnection;
    .locals 1

    new-instance v0, Lcn/hutool/http/HttpConnection;

    invoke-direct {v0, p0, p1}, Lcn/hutool/http/HttpConnection;-><init>(Ljava/net/URL;Ljava/net/Proxy;)V

    return-object v0
.end method

.method private openConnection()Ljava/net/URLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->proxy:Ljava/net/Proxy;

    iget-object v1, p0, Lcn/hutool/http/HttpConnection;->url:Ljava/net/URL;

    if-nez v0, :cond_0

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual {v1, v0}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v0

    return-object v0
.end method

.method private openHttp()Ljava/net/HttpURLConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcn/hutool/http/HttpConnection;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    instance-of v1, v0, Ljava/net/HttpURLConnection;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/net/HttpURLConnection;

    return-object v0

    :cond_0
    new-instance v1, Lcn/hutool/http/HttpException;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcn/hutool/http/HttpConnection;->url:Ljava/net/URL;

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    const v2, 0xa1b

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcn/hutool/http/HttpException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1
.end method

.method private reflectSetMethod(Lcn/hutool/http/Method;)V
    .locals 3

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Lcn/hutool/http/Method;->name()Ljava/lang/String;

    move-result-object v1

    const v2, 0xa1c

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lcn/hutool/core/util/ReflectUtil;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    const v1, 0xa1d

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/hutool/core/util/ReflectUtil;->getFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcn/hutool/http/Method;->name()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lcn/hutool/core/util/ReflectUtil;->setFieldValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public connect()Lcn/hutool/http/HttpConnection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    :cond_0
    return-object p0
.end method

.method public disableCache()Lcn/hutool/http/HttpConnection;
    .locals 2

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    return-object p0
.end method

.method public disconnect()Lcn/hutool/http/HttpConnection;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-object p0
.end method

.method public disconnectQuietly()Lcn/hutool/http/HttpConnection;
    .locals 0

    :try_start_0
    invoke-virtual {p0}, Lcn/hutool/http/HttpConnection;->disconnect()Lcn/hutool/http/HttpConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method public getCharset()Ljava/nio/charset/Charset;
    .locals 2

    invoke-virtual {p0}, Lcn/hutool/http/HttpConnection;->getCharsetName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/util/StrUtil;->isNotBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    :try_start_0
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0
    :try_end_0
    .catch Ljava/nio/charset/UnsupportedCharsetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCharsetName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    invoke-static {v0}, Lcn/hutool/http/HttpUtil;->getCharset(Ljava/net/HttpURLConnection;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getErrorStream()Ljava/io/InputStream;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getHttpURLConnection()Ljava/net/HttpURLConnection;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMethod()Lcn/hutool/http/Method;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/http/Method;->valueOf(Ljava/lang/String;)Lcn/hutool/http/Method;

    move-result-object v0

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcn/hutool/http/HttpConnection;->getMethod()Lcn/hutool/http/Method;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    iget-object v1, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    sget-object v2, Lcn/hutool/http/Method;->GET:Lcn/hutool/http/Method;

    if-ne v0, v2, :cond_0

    invoke-virtual {p0}, Lcn/hutool/http/HttpConnection;->getMethod()Lcn/hutool/http/Method;

    move-result-object v2

    if-eq v0, v2, :cond_0

    invoke-direct {p0, v0}, Lcn/hutool/http/HttpConnection;->reflectSetMethod(Lcn/hutool/http/Method;)V

    :cond_0
    return-object v1

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const v1, 0xa1e

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getProxy()Ljava/net/Proxy;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->proxy:Ljava/net/Proxy;

    return-object v0
.end method

.method public getUrl()Ljava/net/URL;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->url:Ljava/net/URL;

    return-object v0
.end method

.method public header(Lcn/hutool/http/Header;Ljava/lang/String;Z)Lcn/hutool/http/HttpConnection;
    .locals 0

    invoke-virtual {p1}, Lcn/hutool/http/Header;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcn/hutool/http/HttpConnection;->header(Ljava/lang/String;Ljava/lang/String;Z)Lcn/hutool/http/HttpConnection;

    move-result-object p1

    return-object p1
.end method

.method public header(Ljava/lang/String;Ljava/lang/String;Z)Lcn/hutool/http/HttpConnection;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_1

    if-eqz p3, :cond_0

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_0
    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object p0
.end method

.method public header(Ljava/util/Map;Z)Lcn/hutool/http/HttpConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;Z)",
            "Lcn/hutool/http/HttpConnection;"
        }
    .end annotation

    invoke-static {p1}, Lcn/hutool/core/map/MapUtil;->isNotEmpty(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcn/hutool/core/util/StrUtil;->nullToEmpty(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, p2}, Lcn/hutool/http/HttpConnection;->header(Ljava/lang/String;Ljava/lang/String;Z)Lcn/hutool/http/HttpConnection;

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public header(Lcn/hutool/http/Header;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Lcn/hutool/http/Header;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpConnection;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public header(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public headers()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public initConn()Lcn/hutool/http/HttpConnection;
    .locals 2

    :try_start_0
    invoke-direct {p0}, Lcn/hutool/http/HttpConnection;->openHttp()Ljava/net/HttpURLConnection;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    return-object p0

    :catch_0
    move-exception v0

    new-instance v1, Lcn/hutool/http/HttpException;

    invoke-direct {v1, v0}, Lcn/hutool/http/HttpException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public responseCode()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setChunkedStreamingMode(I)Lcn/hutool/http/HttpConnection;
    .locals 1

    if-lez p1, :cond_0

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    :cond_0
    return-object p0
.end method

.method public setConnectTimeout(I)Lcn/hutool/http/HttpConnection;
    .locals 1

    if-lez p1, :cond_0

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    :cond_0
    return-object p0
.end method

.method public setConnectionAndReadTimeout(I)Lcn/hutool/http/HttpConnection;
    .locals 0

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpConnection;->setConnectTimeout(I)Lcn/hutool/http/HttpConnection;

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpConnection;->setReadTimeout(I)Lcn/hutool/http/HttpConnection;

    return-object p0
.end method

.method public setCookie(Ljava/lang/String;)Lcn/hutool/http/HttpConnection;
    .locals 2

    if-eqz p1, :cond_0

    sget-object v0, Lcn/hutool/http/Header;->COOKIE:Lcn/hutool/http/Header;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Lcn/hutool/http/HttpConnection;->header(Lcn/hutool/http/Header;Ljava/lang/String;Z)Lcn/hutool/http/HttpConnection;

    :cond_0
    return-object p0
.end method

.method public setHttpsInfo(Ljavax/net/ssl/HostnameVerifier;Ljavax/net/ssl/SSLSocketFactory;)Lcn/hutool/http/HttpConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/http/HttpException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    instance-of v1, v0, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v1, :cond_0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v1, Lcn/hutool/http/ssl/DefaultSSLInfo;->TRUST_ANY_HOSTNAME_VERIFIER:Lcn/hutool/http/ssl/TrustAnyHostnameVerifier;

    invoke-static {p1, v1}, Lcn/hutool/core/util/ObjectUtil;->defaultIfNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    sget-object p1, Lcn/hutool/http/ssl/DefaultSSLInfo;->DEFAULT_SSF:Ljavax/net/ssl/SSLSocketFactory;

    invoke-static {p2, p1}, Lcn/hutool/core/util/ObjectUtil;->defaultIfNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/SSLSocketFactory;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    :cond_0
    return-object p0
.end method

.method public setInstanceFollowRedirects(Z)Lcn/hutool/http/HttpConnection;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    return-object p0
.end method

.method public setMethod(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpConnection;
    .locals 2

    sget-object v0, Lcn/hutool/http/Method;->POST:Lcn/hutool/http/Method;

    invoke-virtual {v0, p1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcn/hutool/http/Method;->PUT:Lcn/hutool/http/Method;

    invoke-virtual {v0, p1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcn/hutool/http/Method;->PATCH:Lcn/hutool/http/Method;

    invoke-virtual {v0, p1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcn/hutool/http/Method;->DELETE:Lcn/hutool/http/Method;

    invoke-virtual {v0, p1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    sget-object v0, Lcn/hutool/http/Method;->PATCH:Lcn/hutool/http/Method;

    invoke-virtual {v0, p1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    invoke-static {}, Lcn/hutool/http/HttpGlobalConfig;->allowPatch()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Lcn/hutool/http/Method;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/net/ProtocolException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    sget-object v1, Lcn/hutool/http/Method;->PATCH:Lcn/hutool/http/Method;

    invoke-virtual {v1, p1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct {p0, p1}, Lcn/hutool/http/HttpConnection;->reflectSetMethod(Lcn/hutool/http/Method;)V

    :goto_0
    return-object p0

    :cond_2
    new-instance p1, Lcn/hutool/http/HttpException;

    invoke-direct {p1, v0}, Lcn/hutool/http/HttpException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public setReadTimeout(I)Lcn/hutool/http/HttpConnection;
    .locals 1

    if-lez p1, :cond_0

    iget-object v0, p0, Lcn/hutool/http/HttpConnection;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    :cond_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    invoke-static {}, Lcn/hutool/core/util/StrUtil;->builder()Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xa1f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/hutool/http/HttpConnection;->url:Ljava/net/URL;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const v2, 0x459

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0xa20

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcn/hutool/http/HttpConnection;->getMethod()Lcn/hutool/http/Method;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
