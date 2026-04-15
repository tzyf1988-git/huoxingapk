.class public Lnet/dongliu/apk/parser/parser/BinaryXmlParser;
.super Ljava/lang/Object;
.source "BinaryXmlParser.java"


# static fields
.field private static final intAttributes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private buffer:Ljava/nio/ByteBuffer;

.field private byteOrder:Ljava/nio/ByteOrder;

.field private locale:Ljava/util/Locale;

.field private resourceMap:[Ljava/lang/String;

.field private final resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

.field private stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

.field private xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const v3, 0xe1c

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const v3, 0xe1d

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const v3, 0xe1e

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const v3, 0xe1f

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const v3, 0xe15

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const v3, 0xe20

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->intAttributes:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/resource/ResourceTable;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->byteOrder:Ljava/nio/ByteOrder;

    sget-object v0, Lnet/dongliu/apk/parser/bean/Locales;->any:Ljava/util/Locale;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->locale:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->byteOrder:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    iput-object p2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    return-void
.end method

.method private getFinalValueAsString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const v1, 0xe20

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_1
    const v1, 0xe1f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_2
    const v1, 0xe1c

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_3
    const v1, 0xe1d

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_4
    const v1, 0xe15

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_5
    const v1, 0xe1e

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    return-object p2

    :pswitch_0
    invoke-static {v0}, Lnet/dongliu/apk/parser/bean/AttributeValues;->getProtectionLevel(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1
    invoke-static {v0}, Lnet/dongliu/apk/parser/bean/AttributeValues;->getLaunchMode(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2
    invoke-static {v0}, Lnet/dongliu/apk/parser/bean/AttributeValues;->getScreenOrientation(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_3
    invoke-static {v0}, Lnet/dongliu/apk/parser/bean/AttributeValues;->getConfigChanges(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_4
    invoke-static {v0}, Lnet/dongliu/apk/parser/bean/AttributeValues;->getInstallLocation(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_5
    invoke-static {v0}, Lnet/dongliu/apk/parser/bean/AttributeValues;->getWindowSoftInputMode(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7fad7a8d -> :sswitch_5
        0x5525e70 -> :sswitch_4
        0xd28a921 -> :sswitch_3
        0xd90a1c4 -> :sswitch_2
        0x208ebff6 -> :sswitch_1
        0x7cf7702b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private readAttribute()Lnet/dongliu/apk/parser/struct/xml/Attribute;
    .locals 4

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    new-instance v2, Lnet/dongliu/apk/parser/struct/xml/Attribute;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/xml/Attribute;-><init>()V

    if-lez v0, :cond_0

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setNamespace(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setName(Ljava/lang/String;)V

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceMap:[Ljava/lang/String;

    if-eqz v0, :cond_1

    array-length v3, v0

    if-ge v1, v3, :cond_1

    aget-object v0, v0, v1

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setName(Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setRawValue(Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-static {v0, v1}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readResValue(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPool;)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setTypedValue(Lnet/dongliu/apk/parser/struct/ResourceValue;)V

    return-object v2
.end method

.method private readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;
    .locals 9

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v2

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v3

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    if-eqz v2, :cond_4

    const/4 v6, 0x1

    if-eq v2, v6, :cond_3

    const/4 v6, 0x3

    if-eq v2, v6, :cond_2

    const/16 v6, 0x180

    if-eq v2, v6, :cond_1

    packed-switch v2, :pswitch_data_0

    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const v3, 0xe21

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    new-instance v6, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;

    invoke-direct {v6, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;-><init>(IIJ)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    long-to-int v2, v4

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;->setLineNum(I)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    long-to-int v2, v4

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;->setCommentRef(I)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v6

    :cond_1
    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v7, v3

    add-long/2addr v0, v7

    invoke-static {v6, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;

    invoke-direct {v0, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;-><init>(IIJ)V

    return-object v0

    :cond_2
    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/XmlHeader;

    invoke-direct {v0, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/xml/XmlHeader;-><init>(IIJ)V

    return-object v0

    :cond_3
    new-instance v6, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    invoke-direct {v6, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;-><init>(IIJ)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStringCount(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStyleCount(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setFlags(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStringsStart(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStylesStart(J)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v6

    :cond_4
    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/NullHeader;

    invoke-direct {v0, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/xml/NullHeader;-><init>(IIJ)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x100
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private readXmlCData()Lnet/dongliu/apk/parser/struct/xml/XmlCData;
    .locals 3

    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/xml/XmlCData;-><init>()V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v2, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->setData(Ljava/lang/String;)V

    :cond_0
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-static {v1, v2}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readResValue(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPool;)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->setTypedData(Lnet/dongliu/apk/parser/struct/ResourceValue;)V

    return-object v0
.end method

.method private readXmlNamespaceEndTag()Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;
    .locals 4

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    new-instance v2, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;-><init>()V

    if-lez v0, :cond_0

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;->setPrefix(Ljava/lang/String;)V

    :cond_0
    if-lez v1, :cond_1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;->setUri(Ljava/lang/String;)V

    :cond_1
    return-object v2
.end method

.method private readXmlNamespaceStartTag()Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;
    .locals 4

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    new-instance v2, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;-><init>()V

    if-lez v0, :cond_0

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;->setPrefix(Ljava/lang/String;)V

    :cond_0
    if-lez v1, :cond_1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;->setUri(Ljava/lang/String;)V

    :cond_1
    return-object v2
.end method

.method private readXmlNodeEndTag()Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;
    .locals 4

    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;-><init>()V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    if-lez v1, :cond_0

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;->setNamespace(Ljava/lang/String;)V

    :cond_0
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;->setName(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    if-eqz v1, :cond_1

    invoke-interface {v1, v0}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onEndTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;)V

    :cond_1
    return-object v0
.end method

.method private readXmlNodeStartTag()Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;
    .locals 8

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    new-instance v2, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;-><init>()V

    if-lez v0, :cond_0

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->setNamespace(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->setName(Ljava/lang/String;)V

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    new-instance v1, Lnet/dongliu/apk/parser/struct/xml/Attributes;

    invoke-direct {v1, v0}, Lnet/dongliu/apk/parser/struct/xml/Attributes;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_3

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readAttribute()Lnet/dongliu/apk/parser/struct/xml/Attribute;

    move-result-object v4

    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    if-eqz v5, :cond_2

    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->locale:Ljava/util/Locale;

    invoke-virtual {v4, v5, v6}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->intAttributes:Ljava/util/Set;

    invoke-virtual {v4}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/Utils;->isNumeric(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    :try_start_0
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6, v5}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->getFinalValueAsString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    invoke-virtual {v4, v5}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setValue(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->set(ILnet/dongliu/apk/parser/struct/xml/Attribute;)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v2, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->setAttributes(Lnet/dongliu/apk/parser/struct/xml/Attributes;)V

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    if-eqz v0, :cond_4

    invoke-interface {v0, v2}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onStartTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)V

    :cond_4
    return-object v2
.end method

.method private readXmlResourceMap(Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;)[J
    .locals 4

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;->getBodySize()I

    move-result p1

    div-int/lit8 p1, p1, 0x4

    new-array v0, p1, [J

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getLocale()Ljava/util/Locale;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->locale:Ljava/util/Locale;

    return-object v0
.end method

.method public getXmlStreamer()Lnet/dongliu/apk/parser/parser/XmlStreamer;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    return-object v0
.end method

.method public parse()V
    .locals 6

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    if-nez v0, :cond_2

    goto/16 :goto_3

    :cond_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Lnet/dongliu/apk/parser/utils/ParseUtils;->checkChunkType(II)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    check-cast v0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    invoke-static {v1, v0}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringPool(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPoolHeader;)Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    if-nez v0, :cond_3

    goto/16 :goto_3

    :cond_3
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v1

    const/16 v2, 0x180

    if-ne v1, v2, :cond_5

    check-cast v0, Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlResourceMap(Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;)[J

    move-result-object v0

    array-length v1, v0

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceMap:[Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_4

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceMap:[Ljava/lang/String;

    aget-wide v3, v0, v1

    invoke-static {v3, v4}, Lnet/dongliu/apk/parser/struct/xml/Attribute$AttrIds;->getString(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    :cond_5
    :goto_1
    if-eqz v0, :cond_7

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v3

    const/16 v4, 0x100

    if-lt v3, v4, :cond_6

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v3

    const/16 v4, 0x17f

    if-gt v3, v4, :cond_6

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getBodySize()I

    move-result v4

    invoke-static {v3, v4}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->skip(Ljava/nio/ByteBuffer;I)V

    goto :goto_2

    :pswitch_0
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlCData()Lnet/dongliu/apk/parser/struct/xml/XmlCData;

    goto :goto_2

    :pswitch_1
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlNodeEndTag()Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;

    goto :goto_2

    :pswitch_2
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlNodeStartTag()Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;

    goto :goto_2

    :pswitch_3
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlNamespaceEndTag()Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;

    move-result-object v3

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    invoke-interface {v4, v3}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onNamespaceEnd(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;)V

    goto :goto_2

    :pswitch_4
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlNamespaceStartTag()Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;

    move-result-object v3

    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    invoke-interface {v4, v3}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onNamespaceStart(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;)V

    :goto_2
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getBodySize()I

    move-result v0

    int-to-long v4, v0

    add-long/2addr v1, v4

    invoke-static {v3, v1, v2}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    goto :goto_1

    :cond_6
    new-instance v1, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    const v3, 0xe21

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_7
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x100
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setLocale(Ljava/util/Locale;)V
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->locale:Ljava/util/Locale;

    :cond_0
    return-void
.end method

.method public setXmlStreamer(Lnet/dongliu/apk/parser/parser/XmlStreamer;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    return-void
.end method
