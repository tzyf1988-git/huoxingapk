.class public Lcn/hutool/core/img/gif/GifDecoder;
.super Ljava/lang/Object;
.source "GifDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/hutool/core/img/gif/GifDecoder$GifFrame;
    }
.end annotation


# static fields
.field protected static final MAX_STACK_SIZE:I = 0x1000

.field public static final STATUS_FORMAT_ERROR:I = 0x1

.field public static final STATUS_OK:I = 0x0

.field public static final STATUS_OPEN_ERROR:I = 0x2


# instance fields
.field protected act:[I

.field protected bgColor:I

.field protected bgIndex:I

.field protected block:[B

.field protected blockSize:I

.field protected delay:I

.field protected dispose:I

.field protected frameCount:I

.field protected frames:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcn/hutool/core/img/gif/GifDecoder$GifFrame;",
            ">;"
        }
    .end annotation
.end field

.field protected gct:[I

.field protected gctFlag:Z

.field protected gctSize:I

.field protected height:I

.field protected ih:I

.field protected image:Ljava/awt/image/BufferedImage;

.field protected in:Ljava/io/BufferedInputStream;

.field protected interlace:Z

.field protected iw:I

.field protected ix:I

.field protected iy:I

.field protected lastBgColor:I

.field protected lastDispose:I

.field protected lastImage:Ljava/awt/image/BufferedImage;

.field protected lastRect:Ljava/awt/Rectangle;

.field protected lct:[I

.field protected lctFlag:Z

.field protected lctSize:I

.field protected loopCount:I

.field protected pixelAspect:I

.field protected pixelStack:[B

.field protected pixels:[B

.field protected prefix:[S

.field protected status:I

.field protected suffix:[B

.field protected transIndex:I

.field protected transparency:Z

.field protected width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->loopCount:I

    const/16 v0, 0x100

    new-array v0, v0, [B

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->block:[B

    const/4 v0, 0x0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->blockSize:I

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->dispose:I

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastDispose:I

    iput-boolean v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->transparency:Z

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->delay:I

    return-void
.end method


# virtual methods
.method protected decodeImageData()V
    .locals 28

    move-object/from16 v0, p0

    iget v1, v0, Lcn/hutool/core/img/gif/GifDecoder;->iw:I

    iget v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->ih:I

    mul-int/2addr v1, v2

    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixels:[B

    if-eqz v2, :cond_0

    array-length v2, v2

    if-ge v2, v1, :cond_1

    :cond_0
    new-array v2, v1, [B

    iput-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixels:[B

    :cond_1
    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->prefix:[S

    const/16 v3, 0x1000

    if-nez v2, :cond_2

    new-array v2, v3, [S

    iput-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->prefix:[S

    :cond_2
    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->suffix:[B

    if-nez v2, :cond_3

    new-array v2, v3, [B

    iput-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->suffix:[B

    :cond_3
    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixelStack:[B

    if-nez v2, :cond_4

    const/16 v2, 0x1001

    new-array v2, v2, [B

    iput-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixelStack:[B

    :cond_4
    invoke-virtual {v0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v2

    const/4 v4, 0x1

    shl-int v5, v4, v2

    add-int/lit8 v6, v5, 0x1

    add-int/lit8 v7, v5, 0x2

    add-int/2addr v2, v4

    shl-int v8, v4, v2

    sub-int/2addr v8, v4

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    if-ge v10, v5, :cond_5

    iget-object v11, v0, Lcn/hutool/core/img/gif/GifDecoder;->prefix:[S

    aput-short v9, v11, v10

    iget-object v11, v0, Lcn/hutool/core/img/gif/GifDecoder;->suffix:[B

    int-to-byte v12, v10

    aput-byte v12, v11, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_5
    move v14, v2

    move/from16 v17, v4

    move v4, v7

    move/from16 v16, v8

    move v3, v9

    move v11, v3

    move v12, v11

    move v13, v12

    move v15, v13

    move/from16 v18, v15

    move/from16 v19, v18

    move/from16 v20, v19

    move/from16 v21, v20

    const/4 v9, -0x1

    :goto_1
    if-ge v11, v1, :cond_12

    if-nez v12, :cond_11

    if-ge v13, v14, :cond_8

    if-nez v18, :cond_7

    invoke-virtual {v0}, Lcn/hutool/core/img/gif/GifDecoder;->readBlock()I

    move-result v18

    if-gtz v18, :cond_6

    goto/16 :goto_7

    :cond_6
    move/from16 v19, v21

    :cond_7
    const/16 v23, -0x1

    iget-object v10, v0, Lcn/hutool/core/img/gif/GifDecoder;->block:[B

    aget-byte v10, v10, v19

    and-int/lit16 v10, v10, 0xff

    shl-int/2addr v10, v13

    add-int/2addr v15, v10

    add-int/lit8 v13, v13, 0x8

    add-int/lit8 v19, v19, 0x1

    add-int/lit8 v18, v18, -0x1

    goto :goto_1

    :cond_8
    const/16 v23, -0x1

    and-int v10, v15, v16

    shr-int/2addr v15, v14

    sub-int/2addr v13, v14

    if-gt v10, v4, :cond_12

    if-ne v10, v6, :cond_9

    goto/16 :goto_7

    :cond_9
    if-ne v10, v5, :cond_a

    move v14, v2

    move v4, v7

    move/from16 v16, v8

    move/from16 v9, v23

    goto :goto_1

    :cond_a
    move/from16 v24, v2

    move/from16 v2, v23

    if-ne v9, v2, :cond_b

    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixelStack:[B

    add-int/lit8 v3, v12, 0x1

    iget-object v9, v0, Lcn/hutool/core/img/gif/GifDecoder;->suffix:[B

    aget-byte v9, v9, v10

    aput-byte v9, v2, v12

    move v12, v3

    move v3, v10

    move v9, v3

    goto/16 :goto_6

    :cond_b
    if-ne v10, v4, :cond_c

    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixelStack:[B

    add-int/lit8 v25, v12, 0x1

    int-to-byte v3, v3

    aput-byte v3, v2, v12

    move v2, v9

    :goto_2
    move/from16 v12, v25

    goto :goto_3

    :cond_c
    move v2, v10

    :goto_3
    if-le v2, v5, :cond_d

    iget-object v3, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixelStack:[B

    add-int/lit8 v25, v12, 0x1

    move/from16 v26, v2

    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->suffix:[B

    aget-byte v2, v2, v26

    aput-byte v2, v3, v12

    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->prefix:[S

    aget-short v2, v2, v26

    goto :goto_2

    :cond_d
    move/from16 v26, v2

    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->suffix:[B

    aget-byte v3, v2, v26

    and-int/lit16 v3, v3, 0xff

    move-object/from16 v25, v2

    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixelStack:[B

    move-object/from16 v26, v2

    const/16 v2, 0x1000

    if-lt v4, v2, :cond_e

    add-int/lit8 v2, v12, 0x1

    int-to-byte v10, v3

    aput-byte v10, v26, v12

    move v12, v2

    goto :goto_6

    :cond_e
    add-int/lit8 v2, v12, 0x1

    move/from16 v27, v2

    int-to-byte v2, v3

    aput-byte v2, v26, v12

    iget-object v12, v0, Lcn/hutool/core/img/gif/GifDecoder;->prefix:[S

    int-to-short v9, v9

    aput-short v9, v12, v4

    aput-byte v2, v25, v4

    add-int/lit8 v4, v4, 0x1

    and-int v2, v4, v16

    if-nez v2, :cond_f

    const/16 v2, 0x1000

    if-ge v4, v2, :cond_10

    add-int/lit8 v14, v14, 0x1

    add-int v16, v16, v4

    goto :goto_4

    :cond_f
    const/16 v2, 0x1000

    :cond_10
    :goto_4
    move v9, v10

    move/from16 v12, v27

    goto :goto_5

    :cond_11
    move/from16 v24, v2

    const/16 v2, 0x1000

    :goto_5
    const/16 v23, -0x1

    add-int/lit8 v12, v12, -0x1

    iget-object v10, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixels:[B

    add-int/lit8 v22, v20, 0x1

    iget-object v2, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixelStack:[B

    aget-byte v2, v2, v12

    aput-byte v2, v10, v20

    add-int/lit8 v11, v11, 0x1

    move/from16 v20, v22

    :goto_6
    move/from16 v2, v24

    goto/16 :goto_1

    :cond_12
    :goto_7
    move/from16 v2, v20

    :goto_8
    if-ge v2, v1, :cond_13

    iget-object v3, v0, Lcn/hutool/core/img/gif/GifDecoder;->pixels:[B

    aput-byte v21, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_13
    return-void
.end method

.method protected err()Z
    .locals 1

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getDelay(I)I
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->delay:I

    if-ltz p1, :cond_0

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frameCount:I

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frames:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/hutool/core/img/gif/GifDecoder$GifFrame;

    iget p1, p1, Lcn/hutool/core/img/gif/GifDecoder$GifFrame;->delay:I

    iput p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->delay:I

    :cond_0
    iget p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->delay:I

    return p1
.end method

.method public getFrame(I)Ljava/awt/image/BufferedImage;
    .locals 1

    if-ltz p1, :cond_0

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frameCount:I

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frames:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/hutool/core/img/gif/GifDecoder$GifFrame;

    iget-object p1, p1, Lcn/hutool/core/img/gif/GifDecoder$GifFrame;->image:Ljava/awt/image/BufferedImage;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFrameCount()I
    .locals 1

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frameCount:I

    return v0
.end method

.method public getFrameSize()Ljava/awt/Dimension;
    .locals 3

    new-instance v0, Ljava/awt/Dimension;

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->width:I

    iget v2, p0, Lcn/hutool/core/img/gif/GifDecoder;->height:I

    invoke-direct {v0, v1, v2}, Ljava/awt/Dimension;-><init>(II)V

    return-object v0
.end method

.method public getImage()Ljava/awt/image/BufferedImage;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/GifDecoder;->getFrame(I)Ljava/awt/image/BufferedImage;

    move-result-object v0

    return-object v0
.end method

.method public getLoopCount()I
    .locals 1

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->loopCount:I

    return v0
.end method

.method protected init()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frameCount:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frames:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->gct:[I

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->lct:[I

    return-void
.end method

.method protected read()I
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->in:Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->read()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x1

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    const/4 v0, 0x0

    return v0
.end method

.method public read(Ljava/io/BufferedInputStream;)I
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->init()V

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->in:Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readHeader()V

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->err()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readContents()V

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frameCount:I

    if-gez v0, :cond_1

    const/4 v0, 0x1

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    :cond_1
    :goto_0
    invoke-static {p1}, Lcn/hutool/core/io/IoUtil;->close(Ljava/io/Closeable;)V

    iget p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    return p1
.end method

.method public read(Ljava/io/InputStream;)I
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->init()V

    if-eqz p1, :cond_1

    instance-of v0, p1, Ljava/io/BufferedInputStream;

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object p1, v0

    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/io/BufferedInputStream;

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->in:Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readHeader()V

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->err()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readContents()V

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frameCount:I

    if-gez v0, :cond_2

    const/4 v0, 0x1

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    :cond_2
    :goto_0
    invoke-static {p1}, Lcn/hutool/core/io/IoUtil;->close(Ljava/io/Closeable;)V

    iget p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    return p1
.end method

.method public read(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, "766"

    invoke-static {v1}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "767"

    invoke-static {v1}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/BufferedInputStream;

    new-array v2, v0, [Ljava/lang/String;

    invoke-static {p1, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    invoke-static {p1, v0}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->in:Ljava/io/BufferedInputStream;

    goto :goto_1

    :cond_1
    :goto_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    new-instance p1, Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->in:Ljava/io/BufferedInputStream;

    :goto_1
    iget-object p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->in:Ljava/io/BufferedInputStream;

    invoke-virtual {p0, p1}, Lcn/hutool/core/img/gif/GifDecoder;->read(Ljava/io/BufferedInputStream;)I

    move-result p1

    iput p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const/4 p1, 0x2

    iput p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    :goto_2
    iget p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    return p1
.end method

.method protected readBlock()I
    .locals 4

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->blockSize:I

    const/4 v1, 0x0

    if-lez v0, :cond_2

    :goto_0
    :try_start_0
    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->blockSize:I

    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lcn/hutool/core/img/gif/GifDecoder;->in:Ljava/io/BufferedInputStream;

    iget-object v3, p0, Lcn/hutool/core/img/gif/GifDecoder;->block:[B

    sub-int/2addr v0, v1

    invoke-virtual {v2, v3, v1, v0}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v1, v0

    goto :goto_0

    :catch_0
    :cond_1
    :goto_1
    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->blockSize:I

    if-ge v1, v0, :cond_2

    const/4 v0, 0x1

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    :cond_2
    return v1
.end method

.method protected readColorTable(I)[I
    .locals 9

    mul-int/lit8 v0, p1, 0x3

    new-array v1, v0, [B

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcn/hutool/core/img/gif/GifDecoder;->in:Ljava/io/BufferedInputStream;

    invoke-virtual {v3, v1}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    const/4 p1, 0x1

    iput p1, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    const/4 p1, 0x0

    goto :goto_2

    :cond_0
    const/16 v0, 0x100

    new-array v0, v0, [I

    move v3, v2

    :goto_1
    if-ge v2, p1, :cond_1

    add-int/lit8 v4, v3, 0x1

    aget-byte v5, v1, v3

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v6, v3, 0x2

    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x3

    aget-byte v6, v1, v6

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v7, v2, 0x1

    shl-int/lit8 v5, v5, 0x10

    const/high16 v8, -0x1000000

    or-int/2addr v5, v8

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v5

    or-int/2addr v4, v6

    aput v4, v0, v2

    move v2, v7

    goto :goto_1

    :cond_1
    move-object p1, v0

    :goto_2
    return-object p1
.end method

.method protected readContents()V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    :goto_0
    if-nez v1, :cond_8

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->err()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v2

    if-eqz v2, :cond_0

    const/16 v3, 0x21

    if-eq v2, v3, :cond_3

    const/16 v3, 0x2c

    if-eq v2, v3, :cond_2

    const/16 v3, 0x3b

    const/4 v4, 0x1

    if-eq v2, v3, :cond_1

    iput v4, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    goto :goto_0

    :cond_1
    move v1, v4

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readImage()V

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v2

    const/16 v3, 0xf9

    if-eq v2, v3, :cond_7

    const/16 v3, 0xff

    if-eq v2, v3, :cond_4

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->skip()V

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readBlock()I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move v3, v0

    :goto_1
    const/16 v4, 0xb

    if-ge v3, v4, :cond_5

    iget-object v4, p0, Lcn/hutool/core/img/gif/GifDecoder;->block:[B

    aget-byte v4, v4, v3

    int-to-char v4, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    const v3, 0x2fd

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readNetscapeExt()V

    goto :goto_0

    :cond_6
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->skip()V

    goto :goto_0

    :cond_7
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readGraphicControlExt()V

    goto :goto_0

    :cond_8
    return-void
.end method

.method protected readGraphicControlExt()V
    .locals 3

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v0

    and-int/lit8 v1, v0, 0x1c

    shr-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->dispose:I

    const/4 v2, 0x1

    if-nez v1, :cond_0

    iput v2, p0, Lcn/hutool/core/img/gif/GifDecoder;->dispose:I

    :cond_0
    and-int/2addr v0, v2

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, p0, Lcn/hutool/core/img/gif/GifDecoder;->transparency:Z

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readShort()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->delay:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->transIndex:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    return-void
.end method

.method protected readHeader()V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x6

    if-ge v1, v2, :cond_0

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v2

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x300

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    return-void

    :cond_1
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readLSD()V

    iget-boolean v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->gctFlag:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->err()Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->gctSize:I

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/GifDecoder;->readColorTable(I)[I

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->gct:[I

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->bgIndex:I

    aget v0, v0, v1

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->bgColor:I

    :cond_2
    return-void
.end method

.method protected readImage()V
    .locals 5

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->ix:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->iy:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->iw:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->ih:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v0

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iput-boolean v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->lctFlag:Z

    and-int/lit8 v4, v0, 0x40

    if-eqz v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    iput-boolean v4, p0, Lcn/hutool/core/img/gif/GifDecoder;->interlace:Z

    and-int/lit8 v0, v0, 0x7

    const/4 v4, 0x2

    shl-int v0, v4, v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->lctSize:I

    if-eqz v1, :cond_2

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/GifDecoder;->readColorTable(I)[I

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->lct:[I

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->act:[I

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->gct:[I

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->act:[I

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->bgIndex:I

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->transIndex:I

    if-ne v0, v1, :cond_3

    iput v3, p0, Lcn/hutool/core/img/gif/GifDecoder;->bgColor:I

    :cond_3
    :goto_2
    iget-boolean v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->transparency:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->act:[I

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->transIndex:I

    aget v4, v0, v1

    aput v3, v0, v1

    move v3, v4

    :cond_4
    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->act:[I

    if-nez v0, :cond_5

    iput v2, p0, Lcn/hutool/core/img/gif/GifDecoder;->status:I

    :cond_5
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->err()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->decodeImageData()V

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->skip()V

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->err()Z

    move-result v0

    if-eqz v0, :cond_7

    :goto_3
    return-void

    :cond_7
    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frameCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frameCount:I

    new-instance v0, Ljava/awt/image/BufferedImage;

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->width:I

    iget v2, p0, Lcn/hutool/core/img/gif/GifDecoder;->height:I

    const/4 v4, 0x3

    invoke-direct {v0, v1, v2, v4}, Ljava/awt/image/BufferedImage;-><init>(III)V

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->image:Ljava/awt/image/BufferedImage;

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->setPixels()V

    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->frames:Ljava/util/ArrayList;

    new-instance v1, Lcn/hutool/core/img/gif/GifDecoder$GifFrame;

    iget-object v2, p0, Lcn/hutool/core/img/gif/GifDecoder;->image:Ljava/awt/image/BufferedImage;

    iget v4, p0, Lcn/hutool/core/img/gif/GifDecoder;->delay:I

    invoke-direct {v1, v2, v4}, Lcn/hutool/core/img/gif/GifDecoder$GifFrame;-><init>(Ljava/awt/image/BufferedImage;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->transparency:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->act:[I

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->transIndex:I

    aput v3, v0, v1

    :cond_8
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->resetFrame()V

    return-void
.end method

.method protected readLSD()V
    .locals 2

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->width:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->height:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v0

    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->gctFlag:Z

    and-int/lit8 v0, v0, 0x7

    const/4 v1, 0x2

    shl-int v0, v1, v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->gctSize:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->bgIndex:I

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v0

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->pixelAspect:I

    return-void
.end method

.method protected readNetscapeExt()V
    .locals 3

    :cond_0
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readBlock()I

    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->block:[B

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    aget-byte v1, v0, v2

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x2

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->loopCount:I

    :cond_1
    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->blockSize:I

    if-lez v0, :cond_2

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->err()Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_2
    return-void
.end method

.method protected readShort()I
    .locals 2

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v0

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->read()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method protected resetFrame()V
    .locals 5

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->dispose:I

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastDispose:I

    new-instance v0, Ljava/awt/Rectangle;

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->ix:I

    iget v2, p0, Lcn/hutool/core/img/gif/GifDecoder;->iy:I

    iget v3, p0, Lcn/hutool/core/img/gif/GifDecoder;->iw:I

    iget v4, p0, Lcn/hutool/core/img/gif/GifDecoder;->ih:I

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/awt/Rectangle;-><init>(IIII)V

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastRect:Ljava/awt/Rectangle;

    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->image:Ljava/awt/image/BufferedImage;

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastImage:Ljava/awt/image/BufferedImage;

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->bgColor:I

    iput v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastBgColor:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->lct:[I

    return-void
.end method

.method protected setPixels()V
    .locals 14

    iget-object v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->image:Ljava/awt/image/BufferedImage;

    invoke-virtual {v0}, Ljava/awt/image/BufferedImage;->getRaster()Ljava/awt/image/WritableRaster;

    move-result-object v0

    invoke-virtual {v0}, Ljava/awt/image/WritableRaster;->getDataBuffer()Ljava/awt/image/DataBuffer;

    move-result-object v0

    check-cast v0, Ljava/awt/image/DataBufferInt;

    invoke-virtual {v0}, Ljava/awt/image/DataBufferInt;->getData()[I

    move-result-object v0

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastDispose:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-lez v1, :cond_3

    if-ne v1, v2, :cond_1

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->frameCount:I

    add-int/lit8 v5, v1, -0x2

    if-lez v5, :cond_0

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcn/hutool/core/img/gif/GifDecoder;->getFrame(I)Ljava/awt/image/BufferedImage;

    move-result-object v1

    iput-object v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastImage:Ljava/awt/image/BufferedImage;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastImage:Ljava/awt/image/BufferedImage;

    :cond_1
    :goto_0
    iget-object v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastImage:Ljava/awt/image/BufferedImage;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/awt/image/BufferedImage;->getRaster()Ljava/awt/image/WritableRaster;

    move-result-object v1

    invoke-virtual {v1}, Ljava/awt/image/WritableRaster;->getDataBuffer()Ljava/awt/image/DataBuffer;

    move-result-object v1

    check-cast v1, Ljava/awt/image/DataBufferInt;

    invoke-virtual {v1}, Ljava/awt/image/DataBufferInt;->getData()[I

    move-result-object v1

    iget v5, p0, Lcn/hutool/core/img/gif/GifDecoder;->width:I

    iget v6, p0, Lcn/hutool/core/img/gif/GifDecoder;->height:I

    mul-int/2addr v5, v6

    invoke-static {v1, v4, v0, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastDispose:I

    if-ne v1, v3, :cond_3

    iget-object v1, p0, Lcn/hutool/core/img/gif/GifDecoder;->image:Ljava/awt/image/BufferedImage;

    invoke-virtual {v1}, Ljava/awt/image/BufferedImage;->createGraphics()Ljava/awt/Graphics2D;

    move-result-object v1

    iget-boolean v5, p0, Lcn/hutool/core/img/gif/GifDecoder;->transparency:Z

    if-eqz v5, :cond_2

    new-instance v5, Ljava/awt/Color;

    invoke-direct {v5, v4, v4, v4, v4}, Ljava/awt/Color;-><init>(IIII)V

    goto :goto_1

    :cond_2
    new-instance v5, Ljava/awt/Color;

    iget v6, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastBgColor:I

    invoke-direct {v5, v6}, Ljava/awt/Color;-><init>(I)V

    :goto_1
    invoke-virtual {v1, v5}, Ljava/awt/Graphics2D;->setColor(Ljava/awt/Color;)V

    sget-object v5, Ljava/awt/AlphaComposite;->Src:Ljava/awt/AlphaComposite;

    invoke-virtual {v1, v5}, Ljava/awt/Graphics2D;->setComposite(Ljava/awt/Composite;)V

    iget-object v5, p0, Lcn/hutool/core/img/gif/GifDecoder;->lastRect:Ljava/awt/Rectangle;

    invoke-virtual {v1, v5}, Ljava/awt/Graphics2D;->fill(Ljava/awt/Shape;)V

    invoke-virtual {v1}, Ljava/awt/Graphics2D;->dispose()V

    :cond_3
    const/4 v1, 0x1

    const/16 v5, 0x8

    move v7, v1

    move v6, v5

    move v5, v4

    :goto_2
    iget v8, p0, Lcn/hutool/core/img/gif/GifDecoder;->ih:I

    if-ge v4, v8, :cond_c

    iget-boolean v9, p0, Lcn/hutool/core/img/gif/GifDecoder;->interlace:Z

    if-eqz v9, :cond_8

    if-lt v5, v8, :cond_7

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x4

    if-eq v7, v3, :cond_6

    if-eq v7, v2, :cond_5

    if-eq v7, v8, :cond_4

    goto :goto_3

    :cond_4
    move v5, v1

    move v6, v3

    goto :goto_3

    :cond_5
    move v5, v3

    move v6, v8

    goto :goto_3

    :cond_6
    move v5, v8

    :cond_7
    :goto_3
    add-int v8, v5, v6

    goto :goto_4

    :cond_8
    move v8, v5

    move v5, v4

    :goto_4
    iget v9, p0, Lcn/hutool/core/img/gif/GifDecoder;->iy:I

    add-int/2addr v5, v9

    iget v9, p0, Lcn/hutool/core/img/gif/GifDecoder;->height:I

    if-ge v5, v9, :cond_b

    iget v9, p0, Lcn/hutool/core/img/gif/GifDecoder;->width:I

    mul-int/2addr v5, v9

    iget v10, p0, Lcn/hutool/core/img/gif/GifDecoder;->ix:I

    add-int/2addr v10, v5

    iget v11, p0, Lcn/hutool/core/img/gif/GifDecoder;->iw:I

    add-int v12, v10, v11

    add-int v13, v5, v9

    if-ge v13, v12, :cond_9

    add-int v12, v5, v9

    :cond_9
    mul-int/2addr v11, v4

    :goto_5
    if-ge v10, v12, :cond_b

    iget-object v5, p0, Lcn/hutool/core/img/gif/GifDecoder;->pixels:[B

    add-int/lit8 v9, v11, 0x1

    aget-byte v5, v5, v11

    and-int/lit16 v5, v5, 0xff

    iget-object v11, p0, Lcn/hutool/core/img/gif/GifDecoder;->act:[I

    aget v5, v11, v5

    if-eqz v5, :cond_a

    aput v5, v0, v10

    :cond_a
    add-int/lit8 v10, v10, 0x1

    move v11, v9

    goto :goto_5

    :cond_b
    add-int/lit8 v4, v4, 0x1

    move v5, v8

    goto :goto_2

    :cond_c
    return-void
.end method

.method protected skip()V
    .locals 1

    :cond_0
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->readBlock()I

    iget v0, p0, Lcn/hutool/core/img/gif/GifDecoder;->blockSize:I

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/GifDecoder;->err()Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_1
    return-void
.end method
