.class public Lcn/hutool/http/server/handler/ActionHandler;
.super Ljava/lang/Object;
.source "ActionHandler.java"

# interfaces
.implements Lcom/sun/net/httpserver/HttpHandler;


# instance fields
.field private final action:Lcn/hutool/http/server/action/Action;


# direct methods
.method public constructor <init>(Lcn/hutool/http/server/action/Action;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/hutool/http/server/handler/ActionHandler;->action:Lcn/hutool/http/server/action/Action;

    return-void
.end method


# virtual methods
.method public handle(Lcom/sun/net/httpserver/HttpExchange;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    instance-of v0, p1, Lcn/hutool/http/server/HttpExchangeWrapper;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcn/hutool/http/server/HttpExchangeWrapper;

    invoke-virtual {v0}, Lcn/hutool/http/server/HttpExchangeWrapper;->getRequest()Lcn/hutool/http/server/HttpServerRequest;

    move-result-object v1

    invoke-virtual {v0}, Lcn/hutool/http/server/HttpExchangeWrapper;->getResponse()Lcn/hutool/http/server/HttpServerResponse;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v1, Lcn/hutool/http/server/HttpServerRequest;

    invoke-direct {v1, p1}, Lcn/hutool/http/server/HttpServerRequest;-><init>(Lcom/sun/net/httpserver/HttpExchange;)V

    new-instance v0, Lcn/hutool/http/server/HttpServerResponse;

    invoke-direct {v0, p1}, Lcn/hutool/http/server/HttpServerResponse;-><init>(Lcom/sun/net/httpserver/HttpExchange;)V

    :goto_0
    iget-object v2, p0, Lcn/hutool/http/server/handler/ActionHandler;->action:Lcn/hutool/http/server/action/Action;

    invoke-interface {v2, v1, v0}, Lcn/hutool/http/server/action/Action;->doAction(Lcn/hutool/http/server/HttpServerRequest;Lcn/hutool/http/server/HttpServerResponse;)V

    invoke-virtual {p1}, Lcom/sun/net/httpserver/HttpExchange;->close()V

    return-void
.end method
