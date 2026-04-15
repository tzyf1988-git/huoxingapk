.class public Lcn/hutool/http/server/HttpServerRequest;
.super Lcn/hutool/http/server/HttpServerBase;
.source "HttpServerRequest.java"


# instance fields
.field private bodyCache:[B

.field private charsetCache:Ljava/nio/charset/Charset;

.field private cookieCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation
.end field

.field private multipartFormDataCache:Lcn/hutool/core/net/multipart/MultipartFormData;

.field private paramsCache:Lcn/hutool/core/map/multi/ListValueMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcn/hutool/core/map/multi/ListValueMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$4hbra4GR0nkW9Gyj_xs_Cc9U7fs(Ljava/net/HttpCookie;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Ljava/net/HttpCookie;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/sun/net/httpserver/HttpExchange;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/hutool/http/server/HttpServerBase;-><init>(Lcom/sun/net/httpserver/HttpExchange;)V

    return-void
.end method


# virtual methods
.method public getBody()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/hutool/http/server/HttpServerRequest;->getBody(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBody(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getBodyBytes()[B

    move-result-object v0

    invoke-static {v0, p1}, Lcn/hutool/core/util/StrUtil;->str([BLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getBodyBytes()[B
    .locals 2

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->bodyCache:[B

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getBodyStream()Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcn/hutool/core/io/IoUtil;->readBytes(Ljava/io/InputStream;Z)[B

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->bodyCache:[B

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->bodyCache:[B

    return-object v0
.end method

.method public getBodyStream()Ljava/io/InputStream;
    .locals 5

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->httpExchange:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getRequestBody()Ljava/io/InputStream;

    move-result-object v0

    sget-object v1, Lcn/hutool/http/Header;->CONTENT_LENGTH:Lcn/hutool/http/Header;

    invoke-virtual {p0, v1}, Lcn/hutool/http/server/HttpServerRequest;->getHeader(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/hutool/core/util/StrUtil;->isNotBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_0

    :try_start_0
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    move-wide v1, v3

    :goto_0
    cmp-long v3, v1, v3

    if-lez v3, :cond_1

    new-instance v3, Lcn/hutool/core/io/LimitedInputStream;

    invoke-direct {v3, v0, v1, v2}, Lcn/hutool/core/io/LimitedInputStream;-><init>(Ljava/io/InputStream;J)V

    move-object v0, v3

    :cond_1
    return-object v0
.end method

.method public getCharset()Ljava/nio/charset/Charset;
    .locals 2

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->charsetCache:Ljava/nio/charset/Charset;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/http/HttpUtil;->getCharset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcn/hutool/http/server/HttpServerRequest;->DEFAULT_CHARSET:Ljava/nio/charset/Charset;

    invoke-static {v0, v1}, Lcn/hutool/core/util/CharsetUtil;->parse(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->charsetCache:Ljava/nio/charset/Charset;

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->charsetCache:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method public varargs getClientIP([Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const v1, 0xa55

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0xa56

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const v1, 0xa57

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const/4 v1, 0x3

    const v5, 0xa58

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/4 v1, 0x4

    const v5, 0xa59

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/4 v1, 0x5

    const v5, 0xa5a

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    invoke-static {p1}, Lcn/hutool/core/util/ArrayUtil;->isNotEmpty([Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-array v1, v4, [[Ljava/lang/String;

    aput-object v0, v1, v2

    aput-object p1, v1, v3

    invoke-static {v1}, Lcn/hutool/core/util/ArrayUtil;->addAll([[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, [Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, v0}, Lcn/hutool/http/server/HttpServerRequest;->getClientIPByHeader([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs getClientIPByHeader([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Lcn/hutool/http/server/HttpServerRequest;->getHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/hutool/core/net/NetUtil;->isUnknown(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v2}, Lcn/hutool/core/net/NetUtil;->getMultistageReverseProxyIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcn/hutool/http/server/HttpServerRequest;->httpExchange:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {p1}, Lcom/sun/net/httpserver/HttpExchange;->getRemoteAddress()Ljava/net/InetSocketAddress;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getHostName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/hutool/core/net/NetUtil;->getMultistageReverseProxyIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getContentType()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcn/hutool/http/Header;->CONTENT_TYPE:Lcn/hutool/http/Header;

    invoke-virtual {p0, v0}, Lcn/hutool/http/server/HttpServerRequest;->getHeader(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCookie(Ljava/lang/String;)Ljava/net/HttpCookie;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getCookieMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/net/HttpCookie;

    return-object p1
.end method

.method public getCookieMap()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->cookieCache:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getCookiesStr()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/net/NetUtil;->parseCookies(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcn/hutool/core/map/CaseInsensitiveMap;

    invoke-direct {v1}, Lcn/hutool/core/map/CaseInsensitiveMap;-><init>()V

    new-instance v2, Lcn/hutool/http/server/HttpServerRequest$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcn/hutool/http/server/HttpServerRequest$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1, v2}, Lcn/hutool/core/collection/CollUtil;->toMap(Ljava/lang/Iterable;Ljava/util/Map;Lcn/hutool/core/lang/func/Func1;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->cookieCache:Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->cookieCache:Ljava/util/Map;

    return-object v0
.end method

.method public getCookies()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getCookieMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getCookiesStr()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcn/hutool/http/Header;->COOKIE:Lcn/hutool/http/Header;

    invoke-virtual {p0, v0}, Lcn/hutool/http/server/HttpServerRequest;->getHeader(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeader(Lcn/hutool/http/Header;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Lcn/hutool/http/Header;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/hutool/http/server/HttpServerRequest;->getHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getHeader(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getHeaders()Lcom/sun/net/httpserver/Headers;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sun/net/httpserver/Headers;->getFirst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getHeader(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0, p1}, Lcn/hutool/http/server/HttpServerRequest;->getHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object v0, Lcn/hutool/core/util/CharsetUtil;->CHARSET_ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-static {p1, v0, p2}, Lcn/hutool/core/util/CharsetUtil;->convert(Ljava/lang/String;Ljava/nio/charset/Charset;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getHeaders()Lcom/sun/net/httpserver/Headers;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->httpExchange:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getRequestHeaders()Lcom/sun/net/httpserver/Headers;

    move-result-object v0

    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->httpExchange:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getRequestMethod()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMultipart()Lcn/hutool/core/net/multipart/MultipartFormData;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->multipartFormDataCache:Lcn/hutool/core/net/multipart/MultipartFormData;

    if-nez v0, :cond_0

    new-instance v0, Lcn/hutool/core/net/multipart/UploadSetting;

    invoke-direct {v0}, Lcn/hutool/core/net/multipart/UploadSetting;-><init>()V

    invoke-virtual {p0, v0}, Lcn/hutool/http/server/HttpServerRequest;->parseMultipart(Lcn/hutool/core/net/multipart/UploadSetting;)Lcn/hutool/core/net/multipart/MultipartFormData;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->multipartFormDataCache:Lcn/hutool/core/net/multipart/MultipartFormData;

    :cond_0
    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->multipartFormDataCache:Lcn/hutool/core/net/multipart/MultipartFormData;

    return-object v0
.end method

.method public getParam(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getParams()Lcn/hutool/core/map/multi/ListValueMap;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcn/hutool/core/map/multi/ListValueMap;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getParams()Lcn/hutool/core/map/multi/ListValueMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/hutool/core/map/multi/ListValueMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->paramsCache:Lcn/hutool/core/map/multi/ListValueMap;

    if-nez v0, :cond_2

    new-instance v0, Lcn/hutool/core/map/multi/ListValueMap;

    invoke-direct {v0}, Lcn/hutool/core/map/multi/ListValueMap;-><init>()V

    iput-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->paramsCache:Lcn/hutool/core/map/multi/ListValueMap;

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getQuery()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/hutool/core/util/StrUtil;->isNotBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcn/hutool/http/server/HttpServerRequest;->paramsCache:Lcn/hutool/core/map/multi/ListValueMap;

    const/4 v3, 0x0

    invoke-static {v1, v0, v3}, Lcn/hutool/http/HttpUtil;->decodeParams(Ljava/lang/String;Ljava/nio/charset/Charset;Z)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcn/hutool/core/map/multi/ListValueMap;->putAll(Ljava/util/Map;)V

    :cond_0
    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->isMultipart()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->paramsCache:Lcn/hutool/core/map/multi/ListValueMap;

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getMultipart()Lcn/hutool/core/net/multipart/MultipartFormData;

    move-result-object v1

    invoke-virtual {v1}, Lcn/hutool/core/net/multipart/MultipartFormData;->getParamListMap()Lcn/hutool/core/map/multi/ListValueMap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/hutool/core/map/multi/ListValueMap;->putAll(Ljava/util/Map;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getBody()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/hutool/core/util/StrUtil;->isNotBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcn/hutool/http/server/HttpServerRequest;->paramsCache:Lcn/hutool/core/map/multi/ListValueMap;

    const/4 v3, 0x1

    invoke-static {v1, v0, v3}, Lcn/hutool/http/HttpUtil;->decodeParams(Ljava/lang/String;Ljava/nio/charset/Charset;Z)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcn/hutool/core/map/multi/ListValueMap;->putAll(Ljava/util/Map;)V

    :cond_2
    :goto_0
    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->paramsCache:Lcn/hutool/core/map/multi/ListValueMap;

    return-object v0
.end method

.method public getParams(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getParams()Lcn/hutool/core/map/multi/ListValueMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/hutool/core/map/multi/ListValueMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getURI()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getQuery()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getURI()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getQuery()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getURI()Ljava/net/URI;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpServerRequest;->httpExchange:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getRequestURI()Ljava/net/URI;

    move-result-object v0

    return-object v0
.end method

.method public getUserAgent()Lcn/hutool/http/useragent/UserAgent;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getUserAgentStr()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/http/useragent/UserAgentUtil;->parse(Ljava/lang/String;)Lcn/hutool/http/useragent/UserAgent;

    move-result-object v0

    return-object v0
.end method

.method public getUserAgentStr()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcn/hutool/http/Header;->USER_AGENT:Lcn/hutool/http/Header;

    invoke-virtual {p0, v0}, Lcn/hutool/http/server/HttpServerRequest;->getHeader(Lcn/hutool/http/Header;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isGetMethod()Z
    .locals 2

    sget-object v0, Lcn/hutool/http/Method;->GET:Lcn/hutool/http/Method;

    invoke-virtual {v0}, Lcn/hutool/http/Method;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getMethod()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isMultipart()Z
    .locals 3

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->isPostMethod()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/util/StrUtil;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const v1, 0xa5b

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isPostMethod()Z
    .locals 2

    sget-object v0, Lcn/hutool/http/Method;->POST:Lcn/hutool/http/Method;

    invoke-virtual {v0}, Lcn/hutool/http/Method;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getMethod()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public parseMultipart(Lcn/hutool/core/net/multipart/UploadSetting;)Lcn/hutool/core/net/multipart/MultipartFormData;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    new-instance v0, Lcn/hutool/core/net/multipart/MultipartFormData;

    invoke-direct {v0, p1}, Lcn/hutool/core/net/multipart/MultipartFormData;-><init>(Lcn/hutool/core/net/multipart/UploadSetting;)V

    :try_start_0
    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getBodyStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {p0}, Lcn/hutool/http/server/HttpServerRequest;->getCharset()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcn/hutool/core/net/multipart/MultipartFormData;->parseRequestStream(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    new-instance v0, Lcn/hutool/core/io/IORuntimeException;

    invoke-direct {v0, p1}, Lcn/hutool/core/io/IORuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
