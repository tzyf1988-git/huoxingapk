.class public Lnet/dongliu/apk/parser/struct/ChunkHeader;
.super Ljava/lang/Object;
.source "ChunkHeader.java"


# instance fields
.field private chunkSize:J

.field private chunkType:I

.field private headerSize:I


# direct methods
.method public constructor <init>(IIJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkType:I

    iput p2, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->headerSize:I

    iput-wide p3, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkSize:J

    return-void
.end method


# virtual methods
.method public getBodySize()I
    .locals 4

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkSize:J

    iget v2, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->headerSize:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public getChunkSize()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkSize:J

    return-wide v0
.end method

.method public getChunkType()I
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkType:I

    return v0
.end method

.method public getHeaderSize()I
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->headerSize:I

    return v0
.end method

.method public setChunkSize(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkSize:J

    return-void
.end method

.method public setChunkType(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->chunkType:I

    return-void
.end method

.method public setHeaderSize(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/struct/ChunkHeader;->headerSize:I

    return-void
.end method
