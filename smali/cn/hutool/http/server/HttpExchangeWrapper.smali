.class public Lcn/hutool/http/server/HttpExchangeWrapper;
.super Lcom/sun/net/httpserver/HttpExchange;
.source "HttpExchangeWrapper.java"


# instance fields
.field private final raw:Lcom/sun/net/httpserver/HttpExchange;

.field private final request:Lcn/hutool/http/server/HttpServerRequest;

.field private final response:Lcn/hutool/http/server/HttpServerResponse;


# direct methods
.method public constructor <init>(Lcom/sun/net/httpserver/HttpExchange;)V
    .locals 0

    invoke-direct {p0}, Lcom/sun/net/httpserver/HttpExchange;-><init>()V

    iput-object p1, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    new-instance p1, Lcn/hutool/http/server/HttpServerRequest;

    invoke-direct {p1, p0}, Lcn/hutool/http/server/HttpServerRequest;-><init>(Lcom/sun/net/httpserver/HttpExchange;)V

    iput-object p1, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->request:Lcn/hutool/http/server/HttpServerRequest;

    new-instance p1, Lcn/hutool/http/server/HttpServerResponse;

    invoke-direct {p1, p0}, Lcn/hutool/http/server/HttpServerResponse;-><init>(Lcom/sun/net/httpserver/HttpExchange;)V

    iput-object p1, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->response:Lcn/hutool/http/server/HttpServerResponse;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->close()V

    return-void
.end method

.method public getAttribute(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0, p1}, Lcom/sun/net/httpserver/HttpExchange;->getAttribute(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getHttpContext()Lcom/sun/net/httpserver/HttpContext;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getHttpContext()Lcom/sun/net/httpserver/HttpContext;

    move-result-object v0

    return-object v0
.end method

.method public getLocalAddress()Ljava/net/InetSocketAddress;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getLocalAddress()Ljava/net/InetSocketAddress;

    move-result-object v0

    return-object v0
.end method

.method public getPrincipal()Lcom/sun/net/httpserver/HttpPrincipal;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getPrincipal()Lcom/sun/net/httpserver/HttpPrincipal;

    move-result-object v0

    return-object v0
.end method

.method public getProtocol()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getProtocol()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRaw()Lcom/sun/net/httpserver/HttpExchange;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    return-object v0
.end method

.method public getRemoteAddress()Ljava/net/InetSocketAddress;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getRemoteAddress()Ljava/net/InetSocketAddress;

    move-result-object v0

    return-object v0
.end method

.method public getRequest()Lcn/hutool/http/server/HttpServerRequest;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->request:Lcn/hutool/http/server/HttpServerRequest;

    return-object v0
.end method

.method public getRequestBody()Ljava/io/InputStream;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getRequestBody()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getRequestHeaders()Lcom/sun/net/httpserver/Headers;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getRequestHeaders()Lcom/sun/net/httpserver/Headers;

    move-result-object v0

    return-object v0
.end method

.method public getRequestMethod()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getRequestMethod()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRequestURI()Ljava/net/URI;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getRequestURI()Ljava/net/URI;

    move-result-object v0

    return-object v0
.end method

.method public getResponse()Lcn/hutool/http/server/HttpServerResponse;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->response:Lcn/hutool/http/server/HttpServerResponse;

    return-object v0
.end method

.method public getResponseBody()Ljava/io/OutputStream;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getResponseBody()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method

.method public getResponseCode()I
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getResponseCode()I

    move-result v0

    return v0
.end method

.method public getResponseHeaders()Lcom/sun/net/httpserver/Headers;
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0}, Lcom/sun/net/httpserver/HttpExchange;->getResponseHeaders()Lcom/sun/net/httpserver/Headers;

    move-result-object v0

    return-object v0
.end method

.method public sendResponseHeaders(IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sun/net/httpserver/HttpExchange;->sendResponseHeaders(IJ)V

    return-void
.end method

.method public setAttribute(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0, p1, p2}, Lcom/sun/net/httpserver/HttpExchange;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setStreams(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 1

    iget-object v0, p0, Lcn/hutool/http/server/HttpExchangeWrapper;->raw:Lcom/sun/net/httpserver/HttpExchange;

    invoke-virtual {v0, p1, p2}, Lcom/sun/net/httpserver/HttpExchange;->setStreams(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method
