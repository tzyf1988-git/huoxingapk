.class public Lnet/dongliu/apk/parser/parser/ResourceTableParser;
.super Ljava/lang/Object;
.source "ResourceTableParser.java"


# instance fields
.field private buffer:Ljava/nio/ByteBuffer;

.field private byteOrder:Ljava/nio/ByteOrder;

.field private locales:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation
.end field

.field private resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

.field private stringPool:Lnet/dongliu/apk/parser/struct/StringPool;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->byteOrder:Ljava/nio/ByteOrder;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->byteOrder:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->locales:Ljava/util/Set;

    return-void
.end method

.method private readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;
    .locals 9

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v2

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v3

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    if-eqz v2, :cond_2

    const/4 v6, 0x1

    if-eq v2, v6, :cond_1

    const/4 v6, 0x2

    if-eq v2, v6, :cond_0

    packed-switch v2, :pswitch_data_0

    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const v3, 0xe29

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    new-instance v6, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;

    invoke-direct {v6, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;-><init>(IIJ)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;->setCount(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v6

    :pswitch_1
    new-instance v6, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;

    invoke-direct {v6, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;-><init>(IIJ)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v2

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->setId(S)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v2

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->setRes0(S)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v2

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->setRes1(I)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->setEntryCount(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v6

    :pswitch_2
    new-instance v6, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;

    invoke-direct {v6, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;-><init>(IIJ)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v2

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setId(S)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v2

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setRes0(S)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v2

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setRes1(I)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setEntryCount(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setEntriesStart(J)V

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readResTableConfig()Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

    move-result-object v2

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setConfig(Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v6

    :pswitch_3
    new-instance v6, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;

    invoke-direct {v6, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;-><init>(IIJ)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setId(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    const/16 v4, 0x80

    invoke-static {v2, v4}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringUTF16(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setName(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setTypeStrings(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setLastPublicType(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setKeyStrings(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setLastPublicKey(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v6

    :cond_0
    new-instance v6, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;

    invoke-direct {v6, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;-><init>(IIJ)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;->setPackageCount(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v6

    :cond_1
    new-instance v6, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    invoke-direct {v6, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;-><init>(IIJ)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStringCount(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStyleCount(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setFlags(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStringsStart(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStylesStart(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v6

    :cond_2
    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v7, v3

    add-long/2addr v0, v7

    invoke-static {v6, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    new-instance v0, Lnet/dongliu/apk/parser/struct/resource/NullHeader;

    invoke-direct {v0, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/NullHeader;-><init>(IIJ)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x200
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private readPackage(Lnet/dongliu/apk/parser/struct/resource/PackageHeader;)Lnet/dongliu/apk/parser/utils/Pair;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/dongliu/apk/parser/struct/resource/PackageHeader;",
            ")",
            "Lnet/dongliu/apk/parser/utils/Pair<",
            "Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;",
            "Lnet/dongliu/apk/parser/struct/resource/PackageHeader;",
            ">;"
        }
    .end annotation

    new-instance v0, Lnet/dongliu/apk/parser/utils/Pair;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/utils/Pair;-><init>()V

    new-instance v1, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;

    invoke-direct {v1, p1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;-><init>(Lnet/dongliu/apk/parser/struct/resource/PackageHeader;)V

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/utils/Pair;->setLeft(Ljava/lang/Object;)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getTypeStrings()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getTypeStrings()J

    move-result-wide v8

    add-long/2addr v8, v2

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getHeaderSize()I

    move-result v5

    int-to-long v10, v5

    sub-long/2addr v8, v10

    invoke-static {v4, v8, v9}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v5

    check-cast v5, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    invoke-static {v4, v5}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringPool(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPoolHeader;)Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v4

    invoke-virtual {v1, v4}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->setTypeStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    :cond_0
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getKeyStrings()J

    move-result-wide v4

    cmp-long v4, v4, v6

    if-lez v4, :cond_1

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getKeyStrings()J

    move-result-wide v8

    add-long/2addr v2, v8

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getHeaderSize()I

    move-result p1

    int-to-long v8, p1

    sub-long/2addr v2, v8

    invoke-static {v4, v2, v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    invoke-static {p1, v2}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringPool(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPoolHeader;)Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object p1

    invoke-virtual {v1, p1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->setKeyStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    :cond_1
    :goto_0
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object p1

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v4

    if-eqz v4, :cond_5

    const/4 v5, 0x0

    packed-switch v4, :pswitch_data_0

    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const v2, 0xe2a

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object v4, p1

    check-cast v4, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;

    move-wide v8, v6

    :goto_1
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;->getCount()J

    move-result-wide v10

    cmp-long v5, v8, v10

    iget-object v10, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    if-gez v5, :cond_2

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    iget-object v10, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    const/16 v11, 0x80

    invoke-static {v10, v11}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readZeroTerminatedString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lnet/dongliu/apk/parser/struct/resource/LibraryEntry;

    invoke-direct {v11, v5, v10}, Lnet/dongliu/apk/parser/struct/resource/LibraryEntry;-><init>(ILjava/lang/String;)V

    const-wide/16 v10, 0x1

    add-long/2addr v8, v10

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getBodySize()I

    move-result p1

    int-to-long v4, p1

    add-long/2addr v2, v4

    invoke-static {v10, v2, v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    goto :goto_0

    :pswitch_1
    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->getEntryCount()J

    move-result-wide v8

    long-to-int v4, v8

    new-array v4, v4, [J

    :goto_2
    int-to-long v8, v5

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->getEntryCount()J

    move-result-wide v10

    cmp-long v8, v8, v10

    if-gez v8, :cond_3

    iget-object v8, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v8}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    aput-wide v8, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    new-instance v5, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;

    invoke-direct {v5, p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;-><init>(Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;)V

    invoke-virtual {v5, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->setEntryFlags([J)V

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->getTypeStringPool()Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v4

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->getId()S

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-virtual {v4, v8}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->setName(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->addTypeSpec(Lnet/dongliu/apk/parser/struct/resource/TypeSpec;)V

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->getBodySize()I

    move-result p1

    int-to-long v8, p1

    add-long/2addr v2, v8

    invoke-static {v4, v2, v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    goto/16 :goto_0

    :pswitch_2
    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getEntryCount()J

    move-result-wide v8

    long-to-int v4, v8

    new-array v4, v4, [J

    :goto_3
    int-to-long v8, v5

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getEntryCount()J

    move-result-wide v10

    cmp-long v8, v8, v10

    if-gez v8, :cond_4

    iget-object v8, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v8}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    aput-wide v8, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_4
    new-instance v5, Lnet/dongliu/apk/parser/struct/resource/Type;

    invoke-direct {v5, p1}, Lnet/dongliu/apk/parser/struct/resource/Type;-><init>(Lnet/dongliu/apk/parser/struct/resource/TypeHeader;)V

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->getTypeStringPool()Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v8

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getId()S

    move-result v9

    add-int/lit8 v9, v9, -0x1

    invoke-virtual {v8, v9}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Lnet/dongliu/apk/parser/struct/resource/Type;->setName(Ljava/lang/String;)V

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getEntriesStart()J

    move-result-wide v8

    add-long/2addr v8, v2

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getHeaderSize()I

    move-result v10

    int-to-long v10, v10

    sub-long/2addr v8, v10

    iget-object v10, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v10, v8, v9}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    iget-object v8, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v8

    iget-object v9, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->byteOrder:Ljava/nio/ByteOrder;

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v8}, Lnet/dongliu/apk/parser/struct/resource/Type;->setBuffer(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->getKeyStringPool()Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v8

    invoke-virtual {v5, v8}, Lnet/dongliu/apk/parser/struct/resource/Type;->setKeyStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    invoke-virtual {v5, v4}, Lnet/dongliu/apk/parser/struct/resource/Type;->setOffsets([J)V

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v5, v4}, Lnet/dongliu/apk/parser/struct/resource/Type;->setStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    invoke-virtual {v1, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->addType(Lnet/dongliu/apk/parser/struct/resource/Type;)V

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->locales:Ljava/util/Set;

    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/Type;->getLocale()Ljava/util/Locale;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getBodySize()I

    move-result p1

    int-to-long v8, p1

    add-long/2addr v2, v8

    invoke-static {v4, v2, v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    goto/16 :goto_0

    :pswitch_3
    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;

    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/utils/Pair;->setRight(Ljava/lang/Object;)V

    return-object v0

    :cond_5
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {p1, v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;I)V

    goto/16 :goto_0

    :cond_6
    return-object v0

    :pswitch_data_0
    .packed-switch 0x200
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private readResTableConfig()Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;
    .locals 10

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    new-instance v2, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;-><init>()V

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v3

    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setMcc(I)V

    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setMnc(I)V

    new-instance v5, Ljava/lang/String;

    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    const/4 v7, 0x2

    invoke-static {v6, v7}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readBytes(Ljava/nio/ByteBuffer;I)[B

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([B)V

    const v6, 0x949

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const-string v8, ""

    invoke-virtual {v5, v6, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setLanguage(Ljava/lang/String;)V

    new-instance v5, Ljava/lang/String;

    iget-object v9, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v9, v7}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readBytes(Ljava/nio/ByteBuffer;I)[B

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v5, v6, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setCountry(Ljava/lang/String;)V

    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setOrientation(S)V

    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setTouchscreen(S)V

    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setDensity(I)V

    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    int-to-long v5, v5

    iget-object v7, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    sub-long/2addr v5, v0

    sub-long/2addr v3, v5

    long-to-int v0, v3

    invoke-static {v7, v0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->skip(Ljava/nio/ByteBuffer;I)V

    return-object v2
.end method


# virtual methods
.method public getLocales()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->locales:Ljava/util/Set;

    return-object v0
.end method

.method public getResourceTable()Lnet/dongliu/apk/parser/struct/resource/ResourceTable;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    return-object v0
.end method

.method public parse()V
    .locals 7

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    check-cast v0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    invoke-static {v1, v2}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringPool(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPoolHeader;)Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v1

    iput-object v1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    new-instance v1, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-direct {v1}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;-><init>()V

    iput-object v1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->setStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v1

    check-cast v1, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;

    const/4 v2, 0x0

    :goto_0
    int-to-long v3, v2

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;->getPackageCount()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    invoke-direct {p0, v1}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readPackage(Lnet/dongliu/apk/parser/struct/resource/PackageHeader;)Lnet/dongliu/apk/parser/utils/Pair;

    move-result-object v1

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/utils/Pair;->getLeft()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;

    invoke-virtual {v3, v4}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->addPackage(Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;)V

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/utils/Pair;->getRight()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
