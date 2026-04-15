.class public Lcn/hutool/core/img/gif/AnimatedGifEncoder;
.super Ljava/lang/Object;
.source "AnimatedGifEncoder.java"


# instance fields
.field protected background:Ljava/awt/Color;

.field protected closeStream:Z

.field protected colorDepth:I

.field protected colorTab:[B

.field protected delay:I

.field protected dispose:I

.field protected firstFrame:Z

.field protected height:I

.field protected image:Ljava/awt/image/BufferedImage;

.field protected indexedPixels:[B

.field protected out:Ljava/io/OutputStream;

.field protected palSize:I

.field protected pixels:[B

.field protected repeat:I

.field protected sample:I

.field protected sizeSet:Z

.field protected started:Z

.field protected transIndex:I

.field protected transparent:Ljava/awt/Color;

.field protected transparentExactMatch:Z

.field protected usedEntry:[Z

.field protected width:I


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transparent:Ljava/awt/Color;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transparentExactMatch:Z

    iput-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->background:Ljava/awt/Color;

    const/4 v0, -0x1

    iput v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->repeat:I

    iput v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->delay:I

    iput-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->started:Z

    const/16 v2, 0x100

    new-array v2, v2, [Z

    iput-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->usedEntry:[Z

    const/4 v2, 0x7

    iput v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->palSize:I

    iput v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->dispose:I

    iput-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->closeStream:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->firstFrame:Z

    iput-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->sizeSet:Z

    const/16 v0, 0xa

    iput v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->sample:I

    return-void
.end method


# virtual methods
.method public addFrame(Ljava/awt/image/BufferedImage;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    iget-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->started:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->sizeSet:Z

    if-nez v1, :cond_1

    invoke-virtual {p1}, Ljava/awt/image/BufferedImage;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Ljava/awt/image/BufferedImage;->getHeight()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->setSize(II)V

    :cond_1
    iput-object p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->image:Ljava/awt/image/BufferedImage;

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->getImagePixels()V

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->analyzePixels()V

    iget-boolean p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->firstFrame:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeLSD()V

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writePalette()V

    iget p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->repeat:I

    if-ltz p1, :cond_2

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeNetscapeExt()V

    :cond_2
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeGraphicCtrlExt()V

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeImageDesc()V

    iget-boolean p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->firstFrame:Z

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writePalette()V

    :cond_3
    invoke-virtual {p0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writePixels()V

    const/4 p1, 0x1

    iput-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->firstFrame:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    :cond_4
    :goto_0
    return v0
.end method

.method protected analyzePixels()V
    .locals 8

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->pixels:[B

    array-length v0, v0

    div-int/lit8 v1, v0, 0x3

    new-array v2, v1, [B

    iput-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->indexedPixels:[B

    new-instance v2, Lcn/hutool/core/img/gif/NeuQuant;

    iget-object v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->pixels:[B

    iget v4, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->sample:I

    invoke-direct {v2, v3, v0, v4}, Lcn/hutool/core/img/gif/NeuQuant;-><init>([BII)V

    invoke-virtual {v2}, Lcn/hutool/core/img/gif/NeuQuant;->process()[B

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    const/4 v0, 0x0

    move v3, v0

    :goto_0
    iget-object v4, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    array-length v5, v4

    if-ge v3, v5, :cond_0

    aget-byte v5, v4, v3

    add-int/lit8 v6, v3, 0x2

    aget-byte v7, v4, v6

    aput-byte v7, v4, v3

    aput-byte v5, v4, v6

    iget-object v4, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->usedEntry:[Z

    div-int/lit8 v5, v3, 0x3

    aput-boolean v0, v4, v5

    add-int/lit8 v3, v3, 0x3

    goto :goto_0

    :cond_0
    move v3, v0

    :goto_1
    if-ge v0, v1, :cond_1

    iget-object v4, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->pixels:[B

    add-int/lit8 v5, v3, 0x1

    aget-byte v6, v4, v3

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v7, v3, 0x2

    aget-byte v5, v4, v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v3, v3, 0x3

    aget-byte v4, v4, v7

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v2, v6, v5, v4}, Lcn/hutool/core/img/gif/NeuQuant;->map(III)I

    move-result v4

    iget-object v5, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->usedEntry:[Z

    const/4 v6, 0x1

    aput-boolean v6, v5, v4

    iget-object v5, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->indexedPixels:[B

    int-to-byte v4, v4

    aput-byte v4, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->pixels:[B

    const/16 v0, 0x8

    iput v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorDepth:I

    const/4 v0, 0x7

    iput v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->palSize:I

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transparent:Ljava/awt/Color;

    if-eqz v0, :cond_3

    iget-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transparentExactMatch:Z

    if-eqz v1, :cond_2

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->findExact(Ljava/awt/Color;)I

    move-result v0

    goto :goto_2

    :cond_2
    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->findClosest(Ljava/awt/Color;)I

    move-result v0

    :goto_2
    iput v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transIndex:I

    :cond_3
    return-void
.end method

.method protected findClosest(Ljava/awt/Color;)I
    .locals 10

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    invoke-virtual {p1}, Ljava/awt/Color;->getRed()I

    move-result v0

    invoke-virtual {p1}, Ljava/awt/Color;->getGreen()I

    move-result v1

    invoke-virtual {p1}, Ljava/awt/Color;->getBlue()I

    move-result p1

    iget-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    array-length v2, v2

    const/4 v3, 0x0

    const/high16 v4, 0x1000000

    move v5, v4

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_2

    iget-object v6, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    add-int/lit8 v7, v3, 0x1

    aget-byte v8, v6, v3

    and-int/lit16 v8, v8, 0xff

    sub-int v8, v0, v8

    add-int/lit8 v9, v3, 0x2

    aget-byte v7, v6, v7

    and-int/lit16 v7, v7, 0xff

    sub-int v7, v1, v7

    aget-byte v6, v6, v9

    and-int/lit16 v6, v6, 0xff

    sub-int v6, p1, v6

    mul-int/2addr v8, v8

    mul-int/2addr v7, v7

    add-int/2addr v8, v7

    mul-int/2addr v6, v6

    add-int/2addr v8, v6

    div-int/lit8 v9, v9, 0x3

    iget-object v6, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->usedEntry:[Z

    aget-boolean v6, v6, v9

    if-eqz v6, :cond_1

    if-ge v8, v5, :cond_1

    move v5, v8

    move v4, v9

    :cond_1
    add-int/lit8 v3, v3, 0x3

    goto :goto_0

    :cond_2
    return v4
.end method

.method protected findExact(Ljava/awt/Color;)I
    .locals 8

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Ljava/awt/Color;->getRed()I

    move-result v0

    invoke-virtual {p1}, Ljava/awt/Color;->getGreen()I

    move-result v2

    invoke-virtual {p1}, Ljava/awt/Color;->getBlue()I

    move-result p1

    iget-object v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    array-length v3, v3

    div-int/lit8 v3, v3, 0x3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    mul-int/lit8 v5, v4, 0x3

    iget-object v6, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->usedEntry:[Z

    aget-boolean v6, v6, v4

    if-eqz v6, :cond_1

    iget-object v6, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    aget-byte v7, v6, v5

    and-int/lit16 v7, v7, 0xff

    if-ne v0, v7, :cond_1

    add-int/lit8 v7, v5, 0x1

    aget-byte v7, v6, v7

    and-int/lit16 v7, v7, 0xff

    if-ne v2, v7, :cond_1

    add-int/lit8 v5, v5, 0x2

    aget-byte v5, v6, v5

    and-int/lit16 v5, v5, 0xff

    if-ne p1, v5, :cond_1

    return v4

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public finish()Z
    .locals 4

    iget-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->started:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iput-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->started:Z

    const/4 v0, 0x1

    :try_start_0
    iget-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/16 v3, 0x3b

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write(I)V

    iget-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    iget-boolean v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->closeStream:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    move v2, v0

    goto :goto_0

    :catch_0
    move v2, v1

    :goto_0
    iput v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transIndex:I

    const/4 v3, 0x0

    iput-object v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    iput-object v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->image:Ljava/awt/image/BufferedImage;

    iput-object v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->pixels:[B

    iput-object v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->indexedPixels:[B

    iput-object v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    iput-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->closeStream:Z

    iput-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->firstFrame:Z

    return v2
.end method

.method protected getImagePixels()V
    .locals 5

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->image:Ljava/awt/image/BufferedImage;

    invoke-virtual {v0}, Ljava/awt/image/BufferedImage;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->image:Ljava/awt/image/BufferedImage;

    invoke-virtual {v1}, Ljava/awt/image/BufferedImage;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->image:Ljava/awt/image/BufferedImage;

    invoke-virtual {v2}, Ljava/awt/image/BufferedImage;->getType()I

    move-result v2

    iget v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->width:I

    const/4 v4, 0x5

    if-ne v0, v3, :cond_0

    iget v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->height:I

    if-ne v1, v0, :cond_0

    if-eq v2, v4, :cond_1

    :cond_0
    new-instance v0, Ljava/awt/image/BufferedImage;

    iget v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->width:I

    iget v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->height:I

    invoke-direct {v0, v1, v2, v4}, Ljava/awt/image/BufferedImage;-><init>(III)V

    invoke-virtual {v0}, Ljava/awt/image/BufferedImage;->createGraphics()Ljava/awt/Graphics2D;

    move-result-object v1

    iget-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->background:Ljava/awt/Color;

    invoke-virtual {v1, v2}, Ljava/awt/Graphics2D;->setColor(Ljava/awt/Color;)V

    iget v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->width:I

    iget v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->height:I

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Ljava/awt/Graphics2D;->fillRect(IIII)V

    iget-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->image:Ljava/awt/image/BufferedImage;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v4, v4, v3}, Ljava/awt/Graphics2D;->drawImage(Ljava/awt/Image;IILjava/awt/image/ImageObserver;)Z

    iput-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->image:Ljava/awt/image/BufferedImage;

    :cond_1
    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->image:Ljava/awt/image/BufferedImage;

    invoke-virtual {v0}, Ljava/awt/image/BufferedImage;->getRaster()Ljava/awt/image/WritableRaster;

    move-result-object v0

    invoke-virtual {v0}, Ljava/awt/image/WritableRaster;->getDataBuffer()Ljava/awt/image/DataBuffer;

    move-result-object v0

    check-cast v0, Ljava/awt/image/DataBufferByte;

    invoke-virtual {v0}, Ljava/awt/image/DataBufferByte;->getData()[B

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->pixels:[B

    return-void
.end method

.method isColorUsed(Ljava/awt/Color;)Z
    .locals 1

    invoke-virtual {p0, p1}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->findExact(Ljava/awt/Color;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isStarted()Z
    .locals 1

    iget-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->started:Z

    return v0
.end method

.method public setBackground(Ljava/awt/Color;)V
    .locals 0

    iput-object p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->background:Ljava/awt/Color;

    return-void
.end method

.method public setDelay(I)V
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x41200000    # 10.0f

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->delay:I

    return-void
.end method

.method public setDispose(I)V
    .locals 0

    if-ltz p1, :cond_0

    iput p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->dispose:I

    :cond_0
    return-void
.end method

.method public setFrameRate(F)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->delay:I

    :cond_0
    return-void
.end method

.method public setQuality(I)V
    .locals 1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    move p1, v0

    :cond_0
    iput p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->sample:I

    return-void
.end method

.method public setRepeat(I)V
    .locals 0

    if-ltz p1, :cond_0

    iput p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->repeat:I

    :cond_0
    return-void
.end method

.method public setSize(II)V
    .locals 1

    iget-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->started:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->firstFrame:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->width:I

    iput p2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->height:I

    const/4 v0, 0x1

    if-ge p1, v0, :cond_1

    const/16 p1, 0x140

    iput p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->width:I

    :cond_1
    if-ge p2, v0, :cond_2

    const/16 p1, 0xf0

    iput p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->height:I

    :cond_2
    iput-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->sizeSet:Z

    return-void
.end method

.method public setTransparent(Ljava/awt/Color;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->setTransparent(Ljava/awt/Color;Z)V

    return-void
.end method

.method public setTransparent(Ljava/awt/Color;Z)V
    .locals 0

    iput-object p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transparent:Ljava/awt/Color;

    iput-boolean p2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transparentExactMatch:Z

    return-void
.end method

.method public start(Ljava/io/OutputStream;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    iput-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->closeStream:Z

    iput-object p1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    :try_start_0
    const-string p1, "764"

    invoke-static {p1}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeString(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    :catch_0
    iput-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->started:Z

    return v0
.end method

.method public start(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-array v2, v0, [Ljava/lang/String;

    invoke-static {p1, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    new-array v2, v0, [Ljava/nio/file/OpenOption;

    invoke-static {p1, v2}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {p0, v1}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->start(Ljava/io/OutputStream;)Z

    move-result p1

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->closeStream:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, p1

    :catch_0
    iput-boolean v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->started:Z

    return v0
.end method

.method protected writeGraphicCtrlExt()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0xf9

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transparent:Ljava/awt/Color;

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v2

    move v3, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    move v3, v1

    :goto_0
    iget v4, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->dispose:I

    if-ltz v4, :cond_1

    and-int/lit8 v3, v4, 0x7

    :cond_1
    shl-int/lit8 v1, v3, 0x2

    iget-object v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    or-int/2addr v0, v1

    invoke-virtual {v3, v0}, Ljava/io/OutputStream;->write(I)V

    iget v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->delay:I

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeShort(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    iget v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->transIndex:I

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writeImageDesc()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeShort(I)V

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeShort(I)V

    iget v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->width:I

    invoke-virtual {p0, v1}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeShort(I)V

    iget v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->height:I

    invoke-virtual {p0, v1}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeShort(I)V

    iget-boolean v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->firstFrame:Z

    iget-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    if-eqz v1, :cond_0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write(I)V

    return-void

    :cond_0
    iget v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->palSize:I

    or-int/lit16 v0, v0, 0x80

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writeLSD()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->width:I

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeShort(I)V

    iget v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->height:I

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeShort(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    iget v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->palSize:I

    or-int/lit16 v1, v1, 0xf0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writeNetscapeExt()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    const v0, 0x2fd

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->repeat:I

    invoke-virtual {p0, v0}, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->writeShort(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writePalette()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorTab:[B

    array-length v0, v0

    rsub-int v0, v0, 0x300

    move v1, v3

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected writePixels()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcn/hutool/core/img/gif/LZWEncoder;

    iget v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->width:I

    iget v2, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->height:I

    iget-object v3, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->indexedPixels:[B

    iget v4, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->colorDepth:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcn/hutool/core/img/gif/LZWEncoder;-><init>(II[BI)V

    iget-object v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Lcn/hutool/core/img/gif/LZWEncoder;->encode(Ljava/io/OutputStream;)V

    return-void
.end method

.method protected writeShort(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    and-int/lit16 v1, p1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    iget-object v0, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writeString(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcn/hutool/core/img/gif/AnimatedGifEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
