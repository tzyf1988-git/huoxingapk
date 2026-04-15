.class public interface abstract Lcom/github/gzuliyujiang/oaid/IRegisterCallback;
.super Ljava/lang/Object;
.source "IRegisterCallback.java"


# virtual methods
.method public onComplete()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, ""

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Lcom/github/gzuliyujiang/oaid/IRegisterCallback;->onComplete(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public onComplete(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method
