.class public Lcn/hutool/core/net/multipart/UploadFile;
.super Ljava/lang/Object;
.source "UploadFile.java"


# static fields
.field private static final TMP_FILE_PREFIX:Ljava/lang/String;

.field private static final TMP_FILE_SUFFIX:Ljava/lang/String;


# instance fields
.field private data:[B

.field private final header:Lcn/hutool/core/net/multipart/UploadFileHeader;

.field private final setting:Lcn/hutool/core/net/multipart/UploadSetting;

.field private size:J

.field private tempFile:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x565

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/net/multipart/UploadFile;->TMP_FILE_PREFIX:Ljava/lang/String;

    const v0, 0x566

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/net/multipart/UploadFile;->TMP_FILE_SUFFIX:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcn/hutool/core/net/multipart/UploadFileHeader;Lcn/hutool/core/net/multipart/UploadSetting;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J

    iput-object p1, p0, Lcn/hutool/core/net/multipart/UploadFile;->header:Lcn/hutool/core/net/multipart/UploadFileHeader;

    iput-object p2, p0, Lcn/hutool/core/net/multipart/UploadFile;->setting:Lcn/hutool/core/net/multipart/UploadSetting;

    return-void
.end method

.method private assertValid()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcn/hutool/core/net/multipart/UploadFile;->isUploaded()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p0}, Lcn/hutool/core/net/multipart/UploadFile;->getFileName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x564

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lcn/hutool/core/util/StrUtil;->format(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private isAllowedExtension()Z
    .locals 6

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->setting:Lcn/hutool/core/net/multipart/UploadSetting;

    iget-object v0, v0, Lcn/hutool/core/net/multipart/UploadSetting;->fileExts:[Ljava/lang/String;

    iget-object v1, p0, Lcn/hutool/core/net/multipart/UploadFile;->setting:Lcn/hutool/core/net/multipart/UploadSetting;

    iget-boolean v1, v1, Lcn/hutool/core/net/multipart/UploadSetting;->isAllowFileExts:Z

    if-eqz v0, :cond_3

    array-length v0, v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcn/hutool/core/net/multipart/UploadFile;->getFileName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/io/FileUtil;->extName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcn/hutool/core/net/multipart/UploadFile;->setting:Lcn/hutool/core/net/multipart/UploadSetting;

    iget-object v2, v2, Lcn/hutool/core/net/multipart/UploadSetting;->fileExts:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    xor-int/lit8 v0, v1, 0x1

    return v0

    :cond_3
    :goto_1
    return v1
.end method


# virtual methods
.method public delete()V
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_0
    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    :cond_1
    return-void
.end method

.method public getFileContent()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcn/hutool/core/net/multipart/UploadFile;->assertValid()V

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcn/hutool/core/io/FileUtil;->readBytes(Ljava/io/File;)[B

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFileInputStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcn/hutool/core/net/multipart/UploadFile;->assertValid()V

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->toStream([B)Ljava/io/ByteArrayInputStream;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->toBuffered(Ljava/io/InputStream;)Ljava/io/BufferedInputStream;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->toStream(Ljava/io/File;)Ljava/io/FileInputStream;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->toBuffered(Ljava/io/InputStream;)Ljava/io/BufferedInputStream;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->header:Lcn/hutool/core/net/multipart/UploadFileHeader;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lcn/hutool/core/net/multipart/UploadFileHeader;->getFileName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeader()Lcn/hutool/core/net/multipart/UploadFileHeader;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->header:Lcn/hutool/core/net/multipart/UploadFileHeader;

    return-object v0
.end method

.method public isInMemory()Z
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isUploaded()Z
    .locals 4

    iget-wide v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected processStream(Lcn/hutool/core/net/multipart/MultipartRequestInputStream;)Z
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcn/hutool/core/net/multipart/UploadFile;->isAllowedExtension()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcn/hutool/core/net/multipart/MultipartRequestInputStream;->skipToBoundary()J

    move-result-wide v2

    iput-wide v2, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J

    return v1

    :cond_0
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->setting:Lcn/hutool/core/net/multipart/UploadSetting;

    iget v0, v0, Lcn/hutool/core/net/multipart/UploadSetting;->memoryThreshold:I

    const/4 v2, 0x1

    if-lez v0, :cond_1

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    int-to-long v4, v0

    invoke-virtual {p1, v3, v4, v5}, Lcn/hutool/core/net/multipart/MultipartRequestInputStream;->copy(Ljava/io/OutputStream;J)J

    move-result-wide v6

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    cmp-long v3, v6, v4

    if-gtz v3, :cond_1

    array-length p1, v0

    int-to-long v0, p1

    iput-wide v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J

    return v2

    :cond_1
    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->setting:Lcn/hutool/core/net/multipart/UploadSetting;

    iget-object v0, v0, Lcn/hutool/core/net/multipart/UploadSetting;->tmpUploadPath:Ljava/lang/String;

    invoke-static {v0}, Lcn/hutool/core/io/FileUtil;->touch(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const v3, 0x565

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x566

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v0, v1}, Lcn/hutool/core/io/FileUtil;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Z)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    invoke-static {v0}, Lcn/hutool/core/io/FileUtil;->getOutputStream(Ljava/io/File;)Ljava/io/BufferedOutputStream;

    move-result-object v0

    iget-object v3, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    array-length v5, v3

    int-to-long v5, v5

    iput-wide v5, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J

    invoke-virtual {v0, v3}, Ljava/io/BufferedOutputStream;->write([B)V

    iput-object v4, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    :cond_2
    iget-object v3, p0, Lcn/hutool/core/net/multipart/UploadFile;->setting:Lcn/hutool/core/net/multipart/UploadSetting;

    iget-wide v5, v3, Lcn/hutool/core/net/multipart/UploadSetting;->maxFileSize:J

    const-wide/16 v7, -0x1

    cmp-long v3, v5, v7

    iget-wide v7, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J

    if-nez v3, :cond_3

    :try_start_0
    invoke-virtual {p1, v0}, Lcn/hutool/core/net/multipart/MultipartRequestInputStream;->copy(Ljava/io/OutputStream;)J

    move-result-wide v3

    add-long/2addr v7, v3

    iput-wide v7, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->close(Ljava/io/Closeable;)V

    return v2

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_3
    sub-long v9, v5, v7

    const-wide/16 v11, 0x1

    add-long/2addr v9, v11

    :try_start_1
    invoke-virtual {p1, v0, v9, v10}, Lcn/hutool/core/net/multipart/MultipartRequestInputStream;->copy(Ljava/io/OutputStream;J)J

    move-result-wide v9

    add-long/2addr v7, v9

    iput-wide v7, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J

    cmp-long v3, v7, v5

    if-lez v3, :cond_4

    iget-object v2, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    iput-object v4, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    invoke-virtual {p1}, Lcn/hutool/core/net/multipart/MultipartRequestInputStream;->skipToBoundary()J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->close(Ljava/io/Closeable;)V

    return v1

    :cond_4
    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->close(Ljava/io/Closeable;)V

    return v2

    :goto_0
    invoke-static {v0}, Lcn/hutool/core/io/IoUtil;->close(Ljava/io/Closeable;)V

    throw p1
.end method

.method public size()J
    .locals 2

    iget-wide v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->size:J

    return-wide v0
.end method

.method public write(Ljava/io/File;)Ljava/io/File;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcn/hutool/core/net/multipart/UploadFile;->assertValid()V

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcn/hutool/core/net/multipart/UploadFile;->header:Lcn/hutool/core/net/multipart/UploadFileHeader;

    invoke-virtual {v2}, Lcn/hutool/core/net/multipart/UploadFileHeader;->getFileName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p1, v0

    :cond_0
    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    if-eqz v0, :cond_1

    invoke-static {v0, p1}, Lcn/hutool/core/io/FileUtil;->writeBytes([BLjava/io/File;)Ljava/io/File;

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    return-object p1

    :cond_1
    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    invoke-static {v0, p1, v1}, Lcn/hutool/core/io/FileUtil;->move(Ljava/io/File;Ljava/io/File;Z)V

    return-object p1

    :cond_2
    new-instance p1, Ljava/nio/file/NoSuchFileException;

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0x567

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0x568

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/nio/file/NoSuchFileException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Ljava/lang/NullPointerException;

    const v0, 0x569

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write(Ljava/lang/String;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->data:[B

    if-nez v0, :cond_1

    iget-object v0, p0, Lcn/hutool/core/net/multipart/UploadFile;->tempFile:Ljava/io/File;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return-object p1

    :cond_1
    :goto_0
    invoke-static {p1}, Lcn/hutool/core/io/FileUtil;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/hutool/core/net/multipart/UploadFile;->write(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method
