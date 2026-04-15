.class public Lcn/hutool/http/server/action/RootAction;
.super Ljava/lang/Object;
.source "RootAction.java"

# interfaces
.implements Lcn/hutool/http/server/action/Action;


# static fields
.field public static final DEFAULT_INDEX_FILE_NAME:Ljava/lang/String;


# instance fields
.field private final indexFileNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final rootDir:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xa61

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/server/action/RootAction;->DEFAULT_INDEX_FILE_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const v2, 0xa61

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-direct {p0, p1, v0}, Lcn/hutool/http/server/action/RootAction;-><init>(Ljava/io/File;[Ljava/lang/String;)V

    return-void
.end method

.method public varargs constructor <init>(Ljava/io/File;[Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/hutool/http/server/action/RootAction;->rootDir:Ljava/io/File;

    invoke-static {p2}, Lcn/hutool/core/collection/CollUtil;->toList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcn/hutool/http/server/action/RootAction;->indexFileNames:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcn/hutool/http/server/action/RootAction;-><init>(Ljava/io/File;)V

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p2}, Lcn/hutool/http/server/action/RootAction;-><init>(Ljava/io/File;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public doAction(Lcn/hutool/http/server/HttpServerRequest;Lcn/hutool/http/server/HttpServerResponse;)V
    .locals 2

    invoke-virtual {p1}, Lcn/hutool/http/server/HttpServerRequest;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/hutool/http/server/action/RootAction;->rootDir:Ljava/io/File;

    invoke-static {v1, v0}, Lcn/hutool/core/io/FileUtil;->file(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p1, p0, Lcn/hutool/http/server/action/RootAction;->indexFileNames:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/hutool/core/io/FileUtil;->file(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p2, v0}, Lcn/hutool/http/server/HttpServerResponse;->write(Ljava/io/File;)Lcn/hutool/http/server/HttpServerResponse;

    return-void

    :cond_1
    const v1, 0x50f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcn/hutool/http/server/HttpServerRequest;->getParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcn/hutool/http/server/HttpServerResponse;->write(Ljava/io/File;Ljava/lang/String;)Lcn/hutool/http/server/HttpServerResponse;

    return-void

    :cond_2
    const p1, 0xa62

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcn/hutool/http/server/HttpServerResponse;->send404(Ljava/lang/String;)Lcn/hutool/http/server/HttpServerResponse;

    return-void
.end method
