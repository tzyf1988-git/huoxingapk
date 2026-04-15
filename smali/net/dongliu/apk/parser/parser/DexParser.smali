.class public Lnet/dongliu/apk/parser/parser/DexParser;
.super Ljava/lang/Object;
.source "DexParser.java"


# static fields
.field private static final NO_INDEX:I = -0x1


# instance fields
.field private buffer:Ljava/nio/ByteBuffer;

.field private byteOrder:Ljava/nio/ByteOrder;

.field private dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->byteOrder:Ljava/nio/ByteOrder;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->byteOrder:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private readClass(JI)[Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;
    .locals 3

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0, p1, p2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    new-array p1, p3, [Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p3, :cond_0

    new-instance v0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;-><init>()V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->setClassIdx(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->setAccessFlags(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->setSuperclassIdx(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->setInterfacesOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->setSourceFileIdx(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->setAnnotationsOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->setClassDataOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->setStaticValuesOff(J)V

    aput-object v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method private readDexHeader()Lnet/dongliu/apk/parser/struct/dex/DexHeader;
    .locals 4

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    const/16 v1, 0x14

    invoke-static {v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readBytes(Ljava/nio/ByteBuffer;I)[B

    new-instance v0, Lnet/dongliu/apk/parser/struct/dex/DexHeader;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;-><init>()V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setFileSize(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setHeaderSize(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setLinkSize(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setLinkOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setMapOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setStringIdsSize(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setStringIdsOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setTypeIdsSize(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setTypeIdsOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setProtoIdsSize(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setProtoIdsOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setFieldIdsSize(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setFieldIdsOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setMethodIdsSize(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setMethodIdsOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setClassDefsSize(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setClassDefsOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setDataSize(I)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setDataOff(J)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->getHeaderSize()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v0
.end method

.method private readString()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/DexParser;->readVarInts()I

    move-result v0

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/DexParser;->readString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private readString(I)Ljava/lang/String;
    .locals 5

    new-array v0, p1, [C

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_3

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v2

    and-int/lit16 v3, v2, 0x80

    if-nez v3, :cond_0

    int-to-char v2, v2

    aput-char v2, v0, v1

    goto :goto_1

    :cond_0
    and-int/lit16 v3, v2, 0xe0

    const/16 v4, 0xc0

    if-ne v3, v4, :cond_1

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v3

    and-int/lit8 v2, v2, 0x1f

    shl-int/lit8 v2, v2, 0x6

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v2, v3

    int-to-char v2, v2

    aput-char v2, v0, v1

    goto :goto_1

    :cond_1
    and-int/lit16 v3, v2, 0xf0

    const/16 v4, 0xe0

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v3

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v4

    and-int/lit8 v2, v2, 0xf

    shl-int/lit8 v2, v2, 0xc

    and-int/lit8 v3, v3, 0x3f

    shl-int/lit8 v3, v3, 0x6

    or-int/2addr v2, v3

    and-int/lit8 v3, v4, 0x3f

    or-int/2addr v2, v3

    int-to-char v2, v2

    aput-char v2, v0, v1

    :cond_2
    :goto_1
    aget-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V

    return-object p1
.end method

.method private readStringPool(JI)[J
    .locals 2

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0, p1, p2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    new-array p1, p3, [J

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p3, :cond_0

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    aput-wide v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method private readStrings([J)Lnet/dongliu/apk/parser/struct/StringPool;
    .locals 9

    array-length v0, p1

    new-array v1, v0, [Lnet/dongliu/apk/parser/parser/StringPoolEntry;

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_0

    new-instance v4, Lnet/dongliu/apk/parser/parser/StringPoolEntry;

    aget-wide v5, p1, v3

    invoke-direct {v4, v3, v5, v6}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;-><init>(IJ)V

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    new-instance v3, Lnet/dongliu/apk/parser/struct/StringPool;

    array-length p1, p1

    invoke-direct {v3, p1}, Lnet/dongliu/apk/parser/struct/StringPool;-><init>(I)V

    const/4 p1, 0x0

    const-wide/16 v4, -0x1

    :goto_1
    if-ge v2, v0, :cond_2

    aget-object v6, v1, v2

    invoke-virtual {v6}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getOffset()J

    move-result-wide v7

    cmp-long v7, v7, v4

    if-nez v7, :cond_1

    invoke-virtual {v6}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getIdx()I

    move-result v6

    invoke-virtual {v3, v6, p1}, Lnet/dongliu/apk/parser/struct/StringPool;->set(ILjava/lang/String;)V

    goto :goto_2

    :cond_1
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getOffset()J

    move-result-wide v4

    invoke-static {p1, v4, v5}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    invoke-virtual {v6}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getOffset()J

    move-result-wide v4

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/DexParser;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getIdx()I

    move-result v6

    invoke-virtual {v3, v6, p1}, Lnet/dongliu/apk/parser/struct/StringPool;->set(ILjava/lang/String;)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-object v3
.end method

.method private readTypes(JI)[I
    .locals 2

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0, p1, p2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    new-array p1, p3, [I

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p3, :cond_0

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method private readVarInts()I
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    const/4 v2, 0x4

    if-gt v0, v2, :cond_1

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v2

    and-int/lit8 v3, v2, 0x7f

    mul-int/lit8 v4, v0, 0x7

    shl-int/2addr v3, v4

    or-int/2addr v1, v3

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_0

    return v1

    :cond_1
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    const v1, 0xe25

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getDexClasses()[Lnet/dongliu/apk/parser/bean/DexClass;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    return-object v0
.end method

.method public parse()V
    .locals 7

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/DexParser;->buffer:Ljava/nio/ByteBuffer;

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readBytes(Ljava/nio/ByteBuffer;I)[B

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    const v1, 0xe26

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x4

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x23

    if-lt v0, v1, :cond_5

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/DexParser;->readDexHeader()Lnet/dongliu/apk/parser/struct/dex/DexHeader;

    move-result-object v1

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->setVersion(I)V

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->getStringIdsOff()J

    move-result-wide v2

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->getStringIdsSize()I

    move-result v0

    invoke-direct {p0, v2, v3, v0}, Lnet/dongliu/apk/parser/parser/DexParser;->readStringPool(JI)[J

    move-result-object v0

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->getTypeIdsOff()J

    move-result-wide v2

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->getTypeIdsSize()I

    move-result v4

    invoke-direct {p0, v2, v3, v4}, Lnet/dongliu/apk/parser/parser/DexParser;->readTypes(JI)[I

    move-result-object v2

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->getClassDefsOff()J

    move-result-wide v3

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/dex/DexHeader;->getClassDefsSize()I

    move-result v1

    invoke-direct {p0, v3, v4, v1}, Lnet/dongliu/apk/parser/parser/DexParser;->readClass(JI)[Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;

    move-result-object v1

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/DexParser;->readStrings([J)Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v0

    array-length v3, v2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    array-length v6, v2

    if-ge v5, v6, :cond_1

    aget v6, v2, v5

    invoke-virtual {v0, v6}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    array-length v0, v1

    new-array v0, v0, [Lnet/dongliu/apk/parser/bean/DexClass;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/DexParser;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    move v0, v4

    :goto_1
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/DexParser;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    array-length v5, v2

    if-ge v0, v5, :cond_2

    new-instance v5, Lnet/dongliu/apk/parser/bean/DexClass;

    invoke-direct {v5}, Lnet/dongliu/apk/parser/bean/DexClass;-><init>()V

    aput-object v5, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    array-length v0, v1

    if-ge v4, v0, :cond_4

    aget-object v0, v1, v4

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/DexParser;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    aget-object v2, v2, v4

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->getClassIdx()I

    move-result v5

    aget-object v5, v3, v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/bean/DexClass;->setClassType(Ljava/lang/String;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->getSuperclassIdx()I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->getSuperclassIdx()I

    move-result v5

    aget-object v5, v3, v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/bean/DexClass;->setSuperClass(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->getAccessFlags()I

    move-result v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/bean/DexClass;->setAccessFlags(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_4
    :goto_3
    return-void

    :cond_5
    new-instance v1, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    const v3, 0xe27

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const v2, 0xe28

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
