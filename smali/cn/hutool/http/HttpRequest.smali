.class public Lcn/hutool/http/HttpRequest;
.super Lcn/hutool/http/HttpBase;
.source "HttpRequest.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcn/hutool/http/HttpBase<",
        "Lcn/hutool/http/HttpRequest;",
        ">;"
    }
.end annotation


# instance fields
.field private config:Lcn/hutool/http/HttpConfig;

.field private cookie:Ljava/lang/String;

.field private form:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private httpConnection:Lcn/hutool/http/HttpConnection;

.field private isMultiPart:Z

.field private isRest:Z

.field private method:Lcn/hutool/http/Method;

.field private redirectCount:I

.field private url:Lcn/hutool/core/net/url/UrlBuilder;

.field private urlHandler:Ljava/net/URLStreamHandler;


# direct methods
.method public constructor <init>(Lcn/hutool/core/net/url/UrlBuilder;)V
    .locals 2

    invoke-direct {p0}, Lcn/hutool/http/HttpBase;-><init>()V

    invoke-static {}, Lcn/hutool/http/HttpConfig;->create()Lcn/hutool/http/HttpConfig;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    sget-object v0, Lcn/hutool/http/Method;->GET:Lcn/hutool/http/Method;

    iput-object v0, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const v1, 0xa30

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Lcn/hutool/core/lang/Assert;->notNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/hutool/core/net/url/UrlBuilder;

    iput-object v0, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    invoke-virtual {p1}, Lcn/hutool/core/net/url/UrlBuilder;->getCharset()Ljava/nio/charset/Charset;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->charset(Ljava/nio/charset/Charset;)Ljava/lang/Object;

    :cond_0
    sget-object p1, Lcn/hutool/http/GlobalHeaders;->INSTANCE:Lcn/hutool/http/GlobalHeaders;

    iget-object p1, p1, Lcn/hutool/http/GlobalHeaders;->headers:Ljava/util/Map;

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->header(Ljava/util/Map;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p1}, Lcn/hutool/core/net/url/UrlBuilder;->ofHttp(Ljava/lang/String;)Lcn/hutool/core/net/url/UrlBuilder;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/hutool/http/HttpRequest;-><init>(Lcn/hutool/core/net/url/UrlBuilder;)V

    return-void
.end method

.method public static closeCookie()V
    .locals 3

    const/4 v0, 0x0

    invoke-static {v0}, Lcn/hutool/http/cookie/GlobalCookieManager;->setCookieManager(Ljava/net/CookieManager;)V

    return-void
.end method

.method private createBody()Lcn/hutool/http/body/RequestBody;
    .locals 2

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->body:Lcn/hutool/core/io/resource/Resource;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->body:Lcn/hutool/core/io/resource/Resource;

    invoke-static {v0}, Lcn/hutool/http/body/ResourceBody;->create(Lcn/hutool/core/io/resource/Resource;)Lcn/hutool/http/body/ResourceBody;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-static {v0, v1}, Lcn/hutool/http/body/FormUrlEncodedBody;->create(Ljava/util/Map;Ljava/nio/charset/Charset;)Lcn/hutool/http/body/FormUrlEncodedBody;

    move-result-object v0

    return-object v0
.end method

.method public static delete(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p0}, Lcn/hutool/http/HttpRequest;->of(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    sget-object v0, Lcn/hutool/http/Method;->DELETE:Lcn/hutool/http/Method;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method private doExecute(ZLcn/hutool/http/HttpInterceptor$Chain;Lcn/hutool/http/HttpInterceptor$Chain;)Lcn/hutool/http/HttpResponse;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcn/hutool/http/HttpInterceptor$Chain<",
            "Lcn/hutool/http/HttpRequest;",
            ">;",
            "Lcn/hutool/http/HttpInterceptor$Chain<",
            "Lcn/hutool/http/HttpResponse;",
            ">;)",
            "Lcn/hutool/http/HttpResponse;"
        }
    .end annotation

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcn/hutool/http/HttpInterceptor$Chain;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/hutool/http/HttpInterceptor;

    invoke-interface {v0, p0}, Lcn/hutool/http/HttpInterceptor;->process(Lcn/hutool/http/HttpBase;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcn/hutool/http/HttpRequest;->urlWithParamIfGet()V

    invoke-direct {p0}, Lcn/hutool/http/HttpRequest;->initConnection()V

    invoke-direct {p0}, Lcn/hutool/http/HttpRequest;->send()V

    invoke-direct {p0, p1}, Lcn/hutool/http/HttpRequest;->sendRedirectIfPossible(Z)Lcn/hutool/http/HttpResponse;

    move-result-object p2

    if-nez p2, :cond_1

    new-instance v0, Lcn/hutool/http/HttpResponse;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    iget-object v2, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-object v3, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-direct {p0}, Lcn/hutool/http/HttpRequest;->isIgnoreResponseBody()Z

    move-result v5

    move v4, p1

    invoke-direct/range {v0 .. v5}, Lcn/hutool/http/HttpResponse;-><init>(Lcn/hutool/http/HttpConnection;Lcn/hutool/http/HttpConfig;Ljava/nio/charset/Charset;ZZ)V

    move-object p2, v0

    :cond_1
    if-eqz p3, :cond_2

    invoke-virtual {p3}, Lcn/hutool/http/HttpInterceptor$Chain;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcn/hutool/http/HttpInterceptor;

    invoke-interface {p3, p2}, Lcn/hutool/http/HttpInterceptor;->process(Lcn/hutool/http/HttpBase;)V

    goto :goto_1

    :cond_2
    return-object p2
.end method

.method public static get(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p0}, Lcn/hutool/http/HttpRequest;->of(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    sget-object v0, Lcn/hutool/http/Method;->GET:Lcn/hutool/http/Method;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static getCookieManager()Ljava/net/CookieManager;
    .locals 1

    invoke-static {}, Lcn/hutool/http/cookie/GlobalCookieManager;->getCookieManager()Ljava/net/CookieManager;

    move-result-object v0

    return-object v0
.end method

.method public static head(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p0}, Lcn/hutool/http/HttpRequest;->of(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    sget-object v0, Lcn/hutool/http/Method;->HEAD:Lcn/hutool/http/Method;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method private initConnection()V
    .locals 3

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcn/hutool/http/HttpConnection;->disconnectQuietly()Lcn/hutool/http/HttpConnection;

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Lcn/hutool/core/net/url/UrlBuilder;->setCharset(Ljava/nio/charset/Charset;)Lcn/hutool/core/net/url/UrlBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->urlHandler:Ljava/net/URLStreamHandler;

    invoke-virtual {v0, v1}, Lcn/hutool/core/net/url/UrlBuilder;->toURL(Ljava/net/URLStreamHandler;)Ljava/net/URL;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-object v1, v1, Lcn/hutool/http/HttpConfig;->proxy:Ljava/net/Proxy;

    invoke-static {v0, v1}, Lcn/hutool/http/HttpConnection;->create(Ljava/net/URL;Ljava/net/Proxy;)Lcn/hutool/http/HttpConnection;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget v1, v1, Lcn/hutool/http/HttpConfig;->connectionTimeout:I

    invoke-virtual {v0, v1}, Lcn/hutool/http/HttpConnection;->setConnectTimeout(I)Lcn/hutool/http/HttpConnection;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget v1, v1, Lcn/hutool/http/HttpConfig;->readTimeout:I

    invoke-virtual {v0, v1}, Lcn/hutool/http/HttpConnection;->setReadTimeout(I)Lcn/hutool/http/HttpConnection;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    invoke-virtual {v0, v1}, Lcn/hutool/http/HttpConnection;->setMethod(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpConnection;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-object v1, v1, Lcn/hutool/http/HttpConfig;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    iget-object v2, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-object v2, v2, Lcn/hutool/http/HttpConfig;->ssf:Ljavax/net/ssl/SSLSocketFactory;

    invoke-virtual {v0, v1, v2}, Lcn/hutool/http/HttpConnection;->setHttpsInfo(Ljavax/net/ssl/HostnameVerifier;Ljavax/net/ssl/SSLSocketFactory;)Lcn/hutool/http/HttpConnection;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcn/hutool/http/HttpConnection;->setInstanceFollowRedirects(Z)Lcn/hutool/http/HttpConnection;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget v1, v1, Lcn/hutool/http/HttpConfig;->blockSize:I

    invoke-virtual {v0, v1}, Lcn/hutool/http/HttpConnection;->setChunkedStreamingMode(I)Lcn/hutool/http/HttpConnection;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->headers:Ljava/util/Map;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcn/hutool/http/HttpConnection;->header(Ljava/util/Map;Z)Lcn/hutool/http/HttpConnection;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->cookie:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Lcn/hutool/http/HttpConnection;->setCookie(Ljava/lang/String;)Lcn/hutool/http/HttpConnection;

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lcn/hutool/http/cookie/GlobalCookieManager;->add(Lcn/hutool/http/HttpConnection;)V

    :goto_0
    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-boolean v0, v0, Lcn/hutool/http/HttpConfig;->isDisableCache:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    invoke-virtual {v0}, Lcn/hutool/http/HttpConnection;->disableCache()Lcn/hutool/http/HttpConnection;

    :cond_2
    return-void
.end method

.method private isIgnoreResponseBody()Z
    .locals 2

    sget-object v0, Lcn/hutool/http/Method;->HEAD:Lcn/hutool/http/Method;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    if-eq v0, v1, :cond_1

    sget-object v0, Lcn/hutool/http/Method;->CONNECT:Lcn/hutool/http/Method;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    if-eq v0, v1, :cond_1

    sget-object v0, Lcn/hutool/http/Method;->TRACE:Lcn/hutool/http/Method;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private isMultipart()Z
    .locals 3

    iget-boolean v0, p0, Lcn/hutool/http/HttpRequest;->isMultiPart:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Lcn/hutool/http/Header;->CONTENT_TYPE:Lcn/hutool/http/Header;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/util/StrUtil;->isNotEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcn/hutool/http/ContentType;->MULTIPART:Lcn/hutool/http/ContentType;

    invoke-virtual {v2}, Lcn/hutool/http/ContentType;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$fileForm$0(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    instance-of v0, p2, Lcn/hutool/core/io/resource/Resource;

    if-eqz v0, :cond_0

    check-cast p2, Lcn/hutool/core/io/resource/Resource;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static of(Lcn/hutool/core/net/url/UrlBuilder;)Lcn/hutool/http/HttpRequest;
    .locals 1

    new-instance v0, Lcn/hutool/http/HttpRequest;

    invoke-direct {v0, p0}, Lcn/hutool/http/HttpRequest;-><init>(Lcn/hutool/core/net/url/UrlBuilder;)V

    return-object v0
.end method

.method public static of(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {}, Lcn/hutool/http/HttpGlobalConfig;->isDecodeUrl()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcn/hutool/http/HttpRequest;->DEFAULT_CHARSET:Ljava/nio/charset/Charset;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p0, v0}, Lcn/hutool/http/HttpRequest;->of(Ljava/lang/String;Ljava/nio/charset/Charset;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static of(Ljava/lang/String;Ljava/nio/charset/Charset;)Lcn/hutool/http/HttpRequest;
    .locals 0

    invoke-static {p0, p1}, Lcn/hutool/core/net/url/UrlBuilder;->ofHttp(Ljava/lang/String;Ljava/nio/charset/Charset;)Lcn/hutool/core/net/url/UrlBuilder;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/http/HttpRequest;->of(Lcn/hutool/core/net/url/UrlBuilder;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static options(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p0}, Lcn/hutool/http/HttpRequest;->of(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    sget-object v0, Lcn/hutool/http/Method;->OPTIONS:Lcn/hutool/http/Method;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static patch(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p0}, Lcn/hutool/http/HttpRequest;->of(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    sget-object v0, Lcn/hutool/http/Method;->PATCH:Lcn/hutool/http/Method;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static post(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p0}, Lcn/hutool/http/HttpRequest;->of(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    sget-object v0, Lcn/hutool/http/Method;->POST:Lcn/hutool/http/Method;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static put(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p0}, Lcn/hutool/http/HttpRequest;->of(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    sget-object v0, Lcn/hutool/http/Method;->PUT:Lcn/hutool/http/Method;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method private putToForm(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/http/HttpRequest;
    .locals 2

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    if-nez v0, :cond_1

    new-instance v0, Lcn/hutool/core/map/TableMap;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lcn/hutool/core/map/TableMap;-><init>(I)V

    iput-object v0, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    :cond_1
    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-object p0
.end method

.method private send()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    :try_start_0
    sget-object v0, Lcn/hutool/http/Method;->POST:Lcn/hutool/http/Method;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    invoke-virtual {v0, v1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcn/hutool/http/Method;->PUT:Lcn/hutool/http/Method;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    invoke-virtual {v0, v1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcn/hutool/http/Method;->DELETE:Lcn/hutool/http/Method;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    invoke-virtual {v0, v1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcn/hutool/http/HttpRequest;->isRest:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    invoke-virtual {v0}, Lcn/hutool/http/HttpConnection;->connect()Lcn/hutool/http/HttpConnection;

    return-void

    :cond_1
    :goto_0
    invoke-direct {p0}, Lcn/hutool/http/HttpRequest;->isMultipart()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcn/hutool/http/HttpRequest;->sendMultipart()V

    return-void

    :cond_2
    invoke-direct {p0}, Lcn/hutool/http/HttpRequest;->sendFormUrlEncoded()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    invoke-virtual {v1}, Lcn/hutool/http/HttpConnection;->disconnectQuietly()Lcn/hutool/http/HttpConnection;

    new-instance v1, Lcn/hutool/core/io/IORuntimeException;

    invoke-direct {v1, v0}, Lcn/hutool/core/io/IORuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private sendFormUrlEncoded()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcn/hutool/http/Header;->CONTENT_TYPE:Lcn/hutool/http/Header;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/util/StrUtil;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    sget-object v1, Lcn/hutool/http/Header;->CONTENT_TYPE:Lcn/hutool/http/Header;

    sget-object v2, Lcn/hutool/http/ContentType;->FORM_URLENCODED:Lcn/hutool/http/ContentType;

    iget-object v3, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Lcn/hutool/http/ContentType;->toString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcn/hutool/http/HttpConnection;->header(Lcn/hutool/http/Header;Ljava/lang/String;Z)Lcn/hutool/http/HttpConnection;

    :cond_0
    invoke-direct {p0}, Lcn/hutool/http/HttpRequest;->createBody()Lcn/hutool/http/body/RequestBody;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    invoke-virtual {v1}, Lcn/hutool/http/HttpConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-interface {v0, v1}, Lcn/hutool/http/body/RequestBody;->writeClose(Ljava/io/OutputStream;)V

    return-void
.end method

.method private sendMultipart()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->body:Lcn/hutool/core/io/resource/Resource;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->body:Lcn/hutool/core/io/resource/Resource;

    invoke-static {v0}, Lcn/hutool/http/body/ResourceBody;->create(Lcn/hutool/core/io/resource/Resource;)Lcn/hutool/http/body/ResourceBody;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-static {v0, v1}, Lcn/hutool/http/body/MultipartBody;->create(Ljava/util/Map;Ljava/nio/charset/Charset;)Lcn/hutool/http/body/MultipartBody;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    sget-object v2, Lcn/hutool/http/Header;->CONTENT_TYPE:Lcn/hutool/http/Header;

    invoke-virtual {v0}, Lcn/hutool/http/body/MultipartBody;->getContentType()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcn/hutool/http/HttpConnection;->header(Lcn/hutool/http/Header;Ljava/lang/String;Z)Lcn/hutool/http/HttpConnection;

    :goto_0
    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    invoke-virtual {v1}, Lcn/hutool/http/HttpConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-interface {v0, v1}, Lcn/hutool/http/body/RequestBody;->writeClose(Ljava/io/OutputStream;)V

    return-void
.end method

.method private sendRedirectIfPossible(Z)Lcn/hutool/http/HttpResponse;
    .locals 11

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget v0, v0, Lcn/hutool/http/HttpConfig;->maxRedirectCount:I

    const/4 v1, 0x0

    if-lez v0, :cond_6

    :try_start_0
    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    invoke-virtual {v0}, Lcn/hutool/http/HttpConnection;->responseCode()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v2, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-boolean v2, v2, Lcn/hutool/http/HttpConfig;->followRedirectsCookie:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    invoke-static {v2}, Lcn/hutool/http/cookie/GlobalCookieManager;->store(Lcn/hutool/http/HttpConnection;)V

    :cond_0
    const/16 v2, 0xc8

    if-eq v0, v2, :cond_6

    invoke-static {v0}, Lcn/hutool/http/HttpStatus;->isRedirected(I)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    sget-object v2, Lcn/hutool/http/Header;->LOCATION:Lcn/hutool/http/Header;

    invoke-virtual {v0, v2}, Lcn/hutool/http/HttpConnection;->header(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/http/HttpUtil;->isHttp(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_3

    invoke-static {v0}, Lcn/hutool/http/HttpUtil;->isHttps(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const v2, 0xc3

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    invoke-virtual {v5}, Lcn/hutool/core/net/url/UrlBuilder;->getPathStr()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Lcn/hutool/core/util/StrUtil;->addSuffixIfNot(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    const/16 v2, 0x3f

    const/4 v4, 0x2

    invoke-static {v0, v2, v4}, Lcn/hutool/core/util/StrUtil;->split(Ljava/lang/CharSequence;CI)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v4, :cond_2

    const/4 v0, 0x0

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object v8, v2

    goto :goto_0

    :cond_2
    move-object v8, v1

    :goto_0
    move-object v7, v0

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    invoke-virtual {v0}, Lcn/hutool/core/net/url/UrlBuilder;->getScheme()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    invoke-virtual {v0}, Lcn/hutool/core/net/url/UrlBuilder;->getHost()Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    invoke-virtual {v0}, Lcn/hutool/core/net/url/UrlBuilder;->getPort()I

    move-result v6

    const/4 v9, 0x0

    iget-object v10, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-static/range {v4 .. v10}, Lcn/hutool/core/net/url/UrlBuilder;->of(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/nio/charset/Charset;)Lcn/hutool/core/net/url/UrlBuilder;

    move-result-object v0

    goto :goto_1

    :cond_3
    invoke-static {v0}, Lcn/hutool/core/net/url/UrlBuilder;->ofHttpWithoutEncode(Ljava/lang/String;)Lcn/hutool/core/net/url/UrlBuilder;

    move-result-object v0

    :goto_1
    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->setUrl(Lcn/hutool/core/net/url/UrlBuilder;)Lcn/hutool/http/HttpRequest;

    iget v0, p0, Lcn/hutool/http/HttpRequest;->redirectCount:I

    iget-object v2, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget v2, v2, Lcn/hutool/http/HttpConfig;->maxRedirectCount:I

    if-ge v0, v2, :cond_6

    iget v0, p0, Lcn/hutool/http/HttpRequest;->redirectCount:I

    add-int/2addr v0, v3

    iput v0, p0, Lcn/hutool/http/HttpRequest;->redirectCount:I

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-boolean v0, v0, Lcn/hutool/http/HttpConfig;->interceptorOnRedirect:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-object v0, v0, Lcn/hutool/http/HttpConfig;->requestInterceptors:Lcn/hutool/http/HttpInterceptor$Chain;

    goto :goto_2

    :cond_4
    move-object v0, v1

    :goto_2
    iget-object v2, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-boolean v2, v2, Lcn/hutool/http/HttpConfig;->interceptorOnRedirect:Z

    if-eqz v2, :cond_5

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-object v1, v1, Lcn/hutool/http/HttpConfig;->responseInterceptors:Lcn/hutool/http/HttpInterceptor$Chain;

    :cond_5
    invoke-direct {p0, p1, v0, v1}, Lcn/hutool/http/HttpRequest;->doExecute(ZLcn/hutool/http/HttpInterceptor$Chain;Lcn/hutool/http/HttpInterceptor$Chain;)Lcn/hutool/http/HttpResponse;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception v0

    move-object p1, v0

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    invoke-virtual {v0}, Lcn/hutool/http/HttpConnection;->disconnectQuietly()Lcn/hutool/http/HttpConnection;

    new-instance v0, Lcn/hutool/http/HttpException;

    invoke-direct {v0, p1}, Lcn/hutool/http/HttpException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_6
    return-object v1
.end method

.method public static setCookieManager(Ljava/net/CookieManager;)V
    .locals 0

    invoke-static {p0}, Lcn/hutool/http/cookie/GlobalCookieManager;->setCookieManager(Ljava/net/CookieManager;)V

    return-void
.end method

.method public static setGlobalTimeout(I)V
    .locals 0

    invoke-static {p0}, Lcn/hutool/http/HttpGlobalConfig;->setTimeout(I)V

    return-void
.end method

.method public static trace(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p0}, Lcn/hutool/http/HttpRequest;->of(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    sget-object v0, Lcn/hutool/http/Method;->TRACE:Lcn/hutool/http/Method;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method private urlWithParamIfGet()V
    .locals 3

    sget-object v0, Lcn/hutool/http/Method;->GET:Lcn/hutool/http/Method;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    invoke-virtual {v0, v1}, Lcn/hutool/http/Method;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcn/hutool/http/HttpRequest;->isRest:Z

    if-nez v0, :cond_2

    iget v0, p0, Lcn/hutool/http/HttpRequest;->redirectCount:I

    if-gtz v0, :cond_2

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    invoke-virtual {v0}, Lcn/hutool/core/net/url/UrlBuilder;->getQuery()Lcn/hutool/core/net/url/UrlQuery;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lcn/hutool/core/net/url/UrlQuery;

    invoke-direct {v0}, Lcn/hutool/core/net/url/UrlQuery;-><init>()V

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    invoke-virtual {v1, v0}, Lcn/hutool/core/net/url/UrlBuilder;->setQuery(Lcn/hutool/core/net/url/UrlQuery;)Lcn/hutool/core/net/url/UrlBuilder;

    :cond_0
    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->body:Lcn/hutool/core/io/resource/Resource;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->body:Lcn/hutool/core/io/resource/Resource;

    invoke-interface {v1}, Lcn/hutool/core/io/resource/Resource;->readBytes()[B

    move-result-object v1

    iget-object v2, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-static {v1, v2}, Lcn/hutool/core/util/StrUtil;->str([BLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1, v2}, Lcn/hutool/core/net/url/UrlQuery;->parse(Ljava/lang/String;Ljava/nio/charset/Charset;)Lcn/hutool/core/net/url/UrlQuery;

    return-void

    :cond_1
    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcn/hutool/core/net/url/UrlQuery;->addAll(Ljava/util/Map;)Lcn/hutool/core/net/url/UrlQuery;

    :cond_2
    return-void
.end method


# virtual methods
.method public addInterceptor(Lcn/hutool/http/HttpInterceptor;)Lcn/hutool/http/HttpRequest;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/hutool/http/HttpInterceptor<",
            "Lcn/hutool/http/HttpRequest;",
            ">;)",
            "Lcn/hutool/http/HttpRequest;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->addRequestInterceptor(Lcn/hutool/http/HttpInterceptor;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public addRequestInterceptor(Lcn/hutool/http/HttpInterceptor;)Lcn/hutool/http/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/hutool/http/HttpInterceptor<",
            "Lcn/hutool/http/HttpRequest;",
            ">;)",
            "Lcn/hutool/http/HttpRequest;"
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->addRequestInterceptor(Lcn/hutool/http/HttpInterceptor;)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public addResponseInterceptor(Lcn/hutool/http/HttpInterceptor;)Lcn/hutool/http/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/hutool/http/HttpInterceptor<",
            "Lcn/hutool/http/HttpResponse;",
            ">;)",
            "Lcn/hutool/http/HttpRequest;"
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->addResponseInterceptor(Lcn/hutool/http/HttpInterceptor;)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public auth(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 2

    sget-object v0, Lcn/hutool/http/Header;->AUTHORIZATION:Lcn/hutool/http/Header;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;Ljava/lang/String;Z)Ljava/lang/Object;

    return-object p0
.end method

.method public basicAuth(Ljava/lang/String;Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-static {p1, p2, v0}, Lcn/hutool/http/HttpUtil;->buildBasicAuth(Ljava/lang/String;Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->auth(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public basicProxyAuth(Ljava/lang/String;Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-static {p1, p2, v0}, Lcn/hutool/http/HttpUtil;->buildBasicAuth(Ljava/lang/String;Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->proxyAuth(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public bearerAuth(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xa31

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->auth(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public body(Lcn/hutool/core/io/resource/Resource;)Lcn/hutool/http/HttpRequest;
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcn/hutool/http/HttpRequest;->body:Lcn/hutool/core/io/resource/Resource;

    :cond_0
    return-object p0
.end method

.method public body(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcn/hutool/http/HttpRequest;->body(Ljava/lang/String;Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public body(Ljava/lang/String;Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 3

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-static {p1, v0}, Lcn/hutool/core/util/StrUtil;->bytes(Ljava/lang/CharSequence;Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->body([B)Lcn/hutool/http/HttpRequest;

    const/4 v1, 0x0

    iput-object v1, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    if-eqz p2, :cond_0

    invoke-virtual {p0, p2}, Lcn/hutool/http/HttpRequest;->contentType(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcn/hutool/http/HttpUtil;->getContentTypeByRequestBody(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    sget-object p1, Lcn/hutool/http/Header;->CONTENT_TYPE:Lcn/hutool/http/Header;

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/hutool/http/ContentType;->isDefault(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-static {p2, p1}, Lcn/hutool/http/ContentType;->build(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    move-object p2, p1

    :cond_1
    invoke-virtual {p0, p2}, Lcn/hutool/http/HttpRequest;->contentType(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    :cond_2
    :goto_0
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const v2, 0xa32

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v1

    const v1, 0x8d5

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, p1, v2

    invoke-static {p2, p1}, Lcn/hutool/core/util/StrUtil;->containsAnyIgnoreCase(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    iput-boolean v2, p0, Lcn/hutool/http/HttpRequest;->isRest:Z

    array-length p1, v0

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->contentLength(I)Lcn/hutool/http/HttpRequest;

    :cond_3
    return-object p0
.end method

.method public body([B)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p1}, Lcn/hutool/core/util/ArrayUtil;->isNotEmpty([B)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcn/hutool/core/io/resource/BytesResource;

    invoke-direct {v0, p1}, Lcn/hutool/core/io/resource/BytesResource;-><init>([B)V

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->body(Lcn/hutool/core/io/resource/Resource;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p0
.end method

.method public contentLength(I)Lcn/hutool/http/HttpRequest;
    .locals 1

    sget-object v0, Lcn/hutool/http/Header;->CONTENT_LENGTH:Lcn/hutool/http/Header;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;Ljava/lang/String;)Ljava/lang/Object;

    return-object p0
.end method

.method public contentLength()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcn/hutool/http/Header;->CONTENT_LENGTH:Lcn/hutool/http/Header;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public contentType(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    sget-object v0, Lcn/hutool/http/Header;->CONTENT_TYPE:Lcn/hutool/http/Header;

    invoke-virtual {p0, v0, p1}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;Ljava/lang/String;)Ljava/lang/Object;

    return-object p0
.end method

.method public cookie(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 0

    iput-object p1, p0, Lcn/hutool/http/HttpRequest;->cookie:Ljava/lang/String;

    return-object p0
.end method

.method public cookie(Ljava/util/Collection;)Lcn/hutool/http/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/net/HttpCookie;",
            ">;)",
            "Lcn/hutool/http/HttpRequest;"
        }
    .end annotation

    invoke-static {p1}, Lcn/hutool/core/collection/CollUtil;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/net/HttpCookie;

    invoke-interface {p1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/net/HttpCookie;

    :goto_0
    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->cookie([Ljava/net/HttpCookie;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public varargs cookie([Ljava/net/HttpCookie;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-static {p1}, Lcn/hutool/core/util/ArrayUtil;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcn/hutool/http/HttpRequest;->disableCookie()Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_0
    const v0, 0xa33

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/hutool/core/util/ArrayUtil;->join([Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->cookie(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public disableCache()Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0}, Lcn/hutool/http/HttpConfig;->disableCache()Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public disableCookie()Lcn/hutool/http/HttpRequest;
    .locals 1

    const-string v0, ""

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->cookie(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public enableDefaultCookie()Lcn/hutool/http/HttpRequest;
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->cookie(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public execute()Lcn/hutool/http/HttpResponse;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->execute(Z)Lcn/hutool/http/HttpResponse;

    move-result-object v0

    return-object v0
.end method

.method public execute(Z)Lcn/hutool/http/HttpResponse;
    .locals 2

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-object v0, v0, Lcn/hutool/http/HttpConfig;->requestInterceptors:Lcn/hutool/http/HttpInterceptor$Chain;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    iget-object v1, v1, Lcn/hutool/http/HttpConfig;->responseInterceptors:Lcn/hutool/http/HttpInterceptor$Chain;

    invoke-direct {p0, p1, v0, v1}, Lcn/hutool/http/HttpRequest;->doExecute(ZLcn/hutool/http/HttpInterceptor$Chain;Lcn/hutool/http/HttpInterceptor$Chain;)Lcn/hutool/http/HttpResponse;

    move-result-object p1

    return-object p1
.end method

.method public executeAsync()Lcn/hutool/http/HttpResponse;
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->execute(Z)Lcn/hutool/http/HttpResponse;

    move-result-object v0

    return-object v0
.end method

.method public fileForm()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcn/hutool/core/io/resource/Resource;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcn/hutool/core/map/MapUtil;->newHashMap()Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    new-instance v2, Lcn/hutool/http/HttpRequest$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcn/hutool/http/HttpRequest$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-interface {v1, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-object v0
.end method

.method public form(Ljava/lang/String;Lcn/hutool/core/io/resource/Resource;)Lcn/hutool/http/HttpRequest;
    .locals 2

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcn/hutool/http/HttpRequest;->isKeepAlive()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p0, v1}, Lcn/hutool/http/HttpRequest;->keepAlive(Z)Lcn/hutool/http/HttpRequest;

    :cond_0
    iput-boolean v1, p0, Lcn/hutool/http/HttpRequest;->isMultiPart:Z

    invoke-direct {p0, p1, p2}, Lcn/hutool/http/HttpRequest;->putToForm(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_1
    return-object p0
.end method

.method public form(Ljava/lang/String;Ljava/io/File;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public form(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    if-eqz p2, :cond_0

    new-instance v0, Lcn/hutool/core/io/resource/FileResource;

    invoke-direct {v0, p2, p3}, Lcn/hutool/core/io/resource/FileResource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;Lcn/hutool/core/io/resource/Resource;)Lcn/hutool/http/HttpRequest;

    :cond_0
    return-object p0
.end method

.method public form(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/http/HttpRequest;
    .locals 3

    invoke-static {p1}, Lcn/hutool/core/util/StrUtil;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {p2}, Lcn/hutool/core/util/ObjectUtil;->isNull(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcn/hutool/http/HttpRequest;->body:Lcn/hutool/core/io/resource/Resource;

    instance-of v1, p2, Ljava/io/File;

    if-eqz v1, :cond_1

    check-cast p2, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;Ljava/io/File;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_1
    instance-of v1, p2, Lcn/hutool/core/io/resource/Resource;

    if-eqz v1, :cond_2

    check-cast p2, Lcn/hutool/core/io/resource/Resource;

    invoke-virtual {p0, p1, p2}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;Lcn/hutool/core/io/resource/Resource;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_2
    instance-of v1, p2, Ljava/lang/Iterable;

    const v2, 0x146

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_3

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {p2, v2}, Lcn/hutool/core/collection/CollUtil;->join(Ljava/lang/Iterable;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_3
    invoke-static {p2}, Lcn/hutool/core/util/ArrayUtil;->isArray(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-class v0, Ljava/io/File;

    invoke-static {p2}, Lcn/hutool/core/util/ArrayUtil;->getComponentType(Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_4

    check-cast p2, [Ljava/io/File;

    check-cast p2, [Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;[Ljava/io/File;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_4
    check-cast p2, [Ljava/lang/Object;

    check-cast p2, [Ljava/lang/Object;

    invoke-static {p2, v2}, Lcn/hutool/core/util/ArrayUtil;->join([Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_5
    invoke-static {p2, v0}, Lcn/hutool/core/convert/Convert;->toStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-direct {p0, p1, p2}, Lcn/hutool/http/HttpRequest;->putToForm(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_6
    :goto_1
    return-object p0
.end method

.method public varargs form(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Lcn/hutool/http/HttpRequest;
    .locals 1

    invoke-virtual {p0, p1, p2}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/http/HttpRequest;

    const/4 p1, 0x0

    :goto_0
    array-length p2, p3

    if-ge p1, p2, :cond_0

    aget-object p2, p3, p1

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    add-int/lit8 v0, p1, 0x1

    aget-object v0, p3, v0

    invoke-virtual {p0, p2, v0}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;Ljava/lang/Object;)Lcn/hutool/http/HttpRequest;

    add-int/lit8 p1, p1, 0x2

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public form(Ljava/lang/String;[BLjava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    if-eqz p2, :cond_0

    new-instance v0, Lcn/hutool/core/io/resource/BytesResource;

    invoke-direct {v0, p2, p3}, Lcn/hutool/core/io/resource/BytesResource;-><init>([BLjava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;Lcn/hutool/core/io/resource/Resource;)Lcn/hutool/http/HttpRequest;

    :cond_0
    return-object p0
.end method

.method public varargs form(Ljava/lang/String;[Ljava/io/File;)Lcn/hutool/http/HttpRequest;
    .locals 2

    invoke-static {p2}, Lcn/hutool/core/util/ArrayUtil;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const/4 v0, 0x1

    array-length v1, p2

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    aget-object p2, p2, v0

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_1
    new-instance v0, Lcn/hutool/core/io/resource/MultiFileResource;

    invoke-direct {v0, p2}, Lcn/hutool/core/io/resource/MultiFileResource;-><init>([Ljava/io/File;)V

    invoke-virtual {p0, p1, v0}, Lcn/hutool/http/HttpRequest;->form(Ljava/lang/String;Lcn/hutool/core/io/resource/Resource;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public form(Ljava/util/Map;)Lcn/hutool/http/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/hutool/http/HttpRequest;"
        }
    .end annotation

    invoke-static {p1}, Lcn/hutool/core/map/MapUtil;->isNotEmpty(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcn/hutool/http/HttpRequest$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcn/hutool/http/HttpRequest$$ExternalSyntheticLambda1;-><init>(Lcn/hutool/http/HttpRequest;)V

    invoke-interface {p1, v0}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    :cond_0
    return-object p0
.end method

.method public form()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->form:Ljava/util/Map;

    return-object v0
.end method

.method public formStr(Ljava/util/Map;)Lcn/hutool/http/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcn/hutool/http/HttpRequest;"
        }
    .end annotation

    invoke-static {p1}, Lcn/hutool/core/map/MapUtil;->isNotEmpty(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcn/hutool/http/HttpRequest$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcn/hutool/http/HttpRequest$$ExternalSyntheticLambda2;-><init>(Lcn/hutool/http/HttpRequest;)V

    invoke-interface {p1, v0}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    :cond_0
    return-object p0
.end method

.method public getConnection()Lcn/hutool/http/HttpConnection;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->httpConnection:Lcn/hutool/http/HttpConnection;

    return-object v0
.end method

.method public getMethod()Lcn/hutool/http/Method;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    invoke-virtual {v0}, Lcn/hutool/core/net/url/UrlBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isKeepAlive()Z
    .locals 2

    sget-object v0, Lcn/hutool/http/Header;->CONNECTION:Lcn/hutool/http/Header;

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const v0, 0xa14

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->httpVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    :goto_0
    xor-int/lit8 v0, v0, 0x1

    return v0

    :cond_0
    const v1, 0xa34

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    goto :goto_0
.end method

.method public keepAlive(Z)Lcn/hutool/http/HttpRequest;
    .locals 1

    sget-object v0, Lcn/hutool/http/Header;->CONNECTION:Lcn/hutool/http/Header;

    if-eqz p1, :cond_0

    const p1, 0xa35

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const p1, 0xa36

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, v0, p1}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;Ljava/lang/String;)Ljava/lang/Object;

    return-object p0
.end method

.method public method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;
    .locals 0

    iput-object p1, p0, Lcn/hutool/http/HttpRequest;->method:Lcn/hutool/http/Method;

    return-object p0
.end method

.method public proxyAuth(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 2

    sget-object v0, Lcn/hutool/http/Header;->PROXY_AUTHORIZATION:Lcn/hutool/http/Header;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Lcn/hutool/http/HttpRequest;->header(Lcn/hutool/http/Header;Ljava/lang/String;Z)Ljava/lang/Object;

    return-object p0
.end method

.method public setChunkedStreamingMode(I)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->setBlockSize(I)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setConfig(Lcn/hutool/http/HttpConfig;)Lcn/hutool/http/HttpRequest;
    .locals 0

    iput-object p1, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setConnectionTimeout(I)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->setConnectionTimeout(I)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setFollowRedirects(Z)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    if-eqz p1, :cond_0

    iget p1, v0, Lcn/hutool/http/HttpConfig;->maxRedirectCount:I

    if-gtz p1, :cond_1

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->setMaxRedirectCount(I)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_0
    iget p1, v0, Lcn/hutool/http/HttpConfig;->maxRedirectCount:I

    if-gez p1, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->setMaxRedirectCount(I)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1

    :cond_1
    return-object p0
.end method

.method public setFollowRedirectsCookie(Z)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->setFollowRedirectsCookie(Z)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setHttpProxy(Ljava/lang/String;I)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1, p2}, Lcn/hutool/http/HttpConfig;->setHttpProxy(Ljava/lang/String;I)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setMaxRedirectCount(I)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->setMaxRedirectCount(I)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setMethod(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;
    .locals 0

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->method(Lcn/hutool/http/Method;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public setProxy(Ljava/net/Proxy;)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->setProxy(Ljava/net/Proxy;)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setReadTimeout(I)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->setReadTimeout(I)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setRest(Z)Lcn/hutool/http/HttpRequest;
    .locals 0

    iput-boolean p1, p0, Lcn/hutool/http/HttpRequest;->isRest:Z

    return-object p0
.end method

.method public setSSLProtocol(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->setSSLProtocol(Ljava/lang/String;)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public setUrl(Lcn/hutool/core/net/url/UrlBuilder;)Lcn/hutool/http/HttpRequest;
    .locals 0

    iput-object p1, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    return-object p0
.end method

.method public setUrl(Ljava/lang/String;)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-static {p1, v0}, Lcn/hutool/core/net/url/UrlBuilder;->ofHttp(Ljava/lang/String;Ljava/nio/charset/Charset;)Lcn/hutool/core/net/url/UrlBuilder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/hutool/http/HttpRequest;->setUrl(Lcn/hutool/core/net/url/UrlBuilder;)Lcn/hutool/http/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public setUrlHandler(Ljava/net/URLStreamHandler;)Lcn/hutool/http/HttpRequest;
    .locals 0

    iput-object p1, p0, Lcn/hutool/http/HttpRequest;->urlHandler:Ljava/net/URLStreamHandler;

    return-object p0
.end method

.method public then(Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcn/hutool/http/HttpResponse;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->execute(Z)Lcn/hutool/http/HttpResponse;

    move-result-object v0

    :try_start_0
    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcn/hutool/http/HttpResponse;->close()V

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    if-eqz v0, :cond_1

    :try_start_2
    invoke-virtual {v0}, Lcn/hutool/http/HttpResponse;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1
.end method

.method public thenFunction(Ljava/util/function/Function;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "Lcn/hutool/http/HttpResponse;",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcn/hutool/http/HttpRequest;->execute(Z)Lcn/hutool/http/HttpResponse;

    move-result-object v0

    :try_start_0
    invoke-interface {p1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcn/hutool/http/HttpResponse;->close()V

    :cond_0
    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    if-eqz v0, :cond_1

    :try_start_2
    invoke-virtual {v0}, Lcn/hutool/http/HttpResponse;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1
.end method

.method public timeout(I)Lcn/hutool/http/HttpRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/HttpRequest;->config:Lcn/hutool/http/HttpConfig;

    invoke-virtual {v0, p1}, Lcn/hutool/http/HttpConfig;->timeout(I)Lcn/hutool/http/HttpConfig;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    invoke-static {}, Lcn/hutool/core/util/StrUtil;->builder()Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xa37

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/hutool/http/HttpRequest;->url:Lcn/hutool/core/net/url/UrlBuilder;

    iget-object v3, p0, Lcn/hutool/http/HttpRequest;->charset:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Lcn/hutool/core/net/url/UrlBuilder;->setCharset(Ljava/nio/charset/Charset;)Lcn/hutool/core/net/url/UrlBuilder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const v2, 0x459

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0xa38

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcn/hutool/http/HttpRequest;->headers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const v4, 0xa17

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const v5, 0xa18

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    const v5, 0x146

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcn/hutool/core/collection/CollUtil;->join(Ljava/lang/Iterable;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const v1, 0xa39

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Lcn/hutool/http/HttpRequest;->createBody()Lcn/hutool/http/body/RequestBody;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
