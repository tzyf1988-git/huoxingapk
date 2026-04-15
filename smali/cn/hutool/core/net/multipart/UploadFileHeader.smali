.class public Lcn/hutool/core/net/multipart/UploadFileHeader;
.super Ljava/lang/Object;
.source "UploadFileHeader.java"


# instance fields
.field contentDisposition:Ljava/lang/String;

.field contentType:Ljava/lang/String;

.field fileName:Ljava/lang/String;

.field formFieldName:Ljava/lang/String;

.field formFileName:Ljava/lang/String;

.field isFile:Z

.field mimeSubtype:Ljava/lang/String;

.field mimeType:Ljava/lang/String;

.field path:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1}, Lcn/hutool/core/net/multipart/UploadFileHeader;->processHeaderString(Ljava/lang/String;)V

    return-void
.end method

.method private getContentDisposition(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x3b

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getContentType(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const v0, 0x56a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    const-string p1, ""

    return-object p1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getDataFieldValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const v0, 0x56b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v0, p2}, Lcn/hutool/core/util/StrUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr v0, p2

    const/16 p2, 0x22

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result p2

    if-lez v0, :cond_0

    if-lez p2, :cond_0

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getMimeSubtype(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-object p1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getMimeType(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-object p1

    :cond_0
    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private processHeaderString(Ljava/lang/String;)V
    .locals 4

    const v0, 0x56c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iput-boolean v1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->isFile:Z

    const v1, 0x50f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcn/hutool/core/net/multipart/UploadFileHeader;->getDataFieldValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->formFieldName:Ljava/lang/String;

    iget-boolean v1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->isFile:Z

    if-eqz v1, :cond_4

    invoke-direct {p0, p1, v0}, Lcn/hutool/core/net/multipart/UploadFileHeader;->getDataFieldValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->formFileName:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_2

    iput-object v1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->path:Ljava/lang/String;

    iput-object v1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->fileName:Ljava/lang/String;

    :cond_2
    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->formFileName:Ljava/lang/String;

    invoke-static {v0}, Lcn/hutool/core/io/FileUtil;->lastIndexOfSeparator(Ljava/lang/String;)I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_3

    iput-object v1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->path:Ljava/lang/String;

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->formFileName:Ljava/lang/String;

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->fileName:Ljava/lang/String;

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->formFileName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->path:Ljava/lang/String;

    iget-object v1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->formFileName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->fileName:Ljava/lang/String;

    :goto_1
    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->fileName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    invoke-direct {p0, p1}, Lcn/hutool/core/net/multipart/UploadFileHeader;->getContentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->contentType:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcn/hutool/core/net/multipart/UploadFileHeader;->getMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->mimeType:Ljava/lang/String;

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->contentType:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcn/hutool/core/net/multipart/UploadFileHeader;->getMimeSubtype(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->mimeSubtype:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcn/hutool/core/net/multipart/UploadFileHeader;->getContentDisposition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->contentDisposition:Ljava/lang/String;

    :cond_4
    :goto_2
    return-void
.end method


# virtual methods
.method public getContentDisposition()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->contentDisposition:Ljava/lang/String;

    return-object v0
.end method

.method public getContentType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public getFormFieldName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->formFieldName:Ljava/lang/String;

    return-object v0
.end method

.method public getFormFileName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->formFileName:Ljava/lang/String;

    return-object v0
.end method

.method public getMimeSubtype()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->mimeSubtype:Ljava/lang/String;

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public isFile()Z
    .locals 1

    iget-boolean v0, p0, Lcn/hutool/core/net/multipart/UploadFileHeader;->isFile:Z

    return v0
.end method
