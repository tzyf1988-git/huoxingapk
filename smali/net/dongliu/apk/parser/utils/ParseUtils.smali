.class public Lnet/dongliu/apk/parser/utils/ParseUtils;
.super Ljava/lang/Object;
.source "ParseUtils.java"


# static fields
.field public static charsetUTF8:Ljava/nio/charset/Charset;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x302

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/utils/ParseUtils;->charsetUTF8:Ljava/nio/charset/Charset;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkChunkType(II)V
    .locals 3

    if-ne p0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const v2, 0xe58

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const v1, 0xe59

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readLen(Ljava/nio/ByteBuffer;)I
    .locals 2

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v0

    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_0

    and-int/lit8 v0, v0, 0x7f

    shl-int/lit8 v0, v0, 0x7

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method private static readLen16(Ljava/nio/ByteBuffer;)I
    .locals 2

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v0

    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_0

    and-int/lit16 v0, v0, 0x7fff

    shl-int/lit8 v0, v0, 0xf

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result p0

    add-int/2addr v0, p0

    :cond_0
    return v0
.end method

.method public static readResValue(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPool;)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 p1, 0x5

    if-eq v0, p1, :cond_1

    const/4 p1, 0x6

    if-eq v0, p1, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0, v0}, Lnet/dongliu/apk/parser/struct/ResourceValue;->raw(IS)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;->rgb(II)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :pswitch_1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    const/16 p1, 0x8

    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;->rgb(II)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :pswitch_2
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0}, Lnet/dongliu/apk/parser/struct/ResourceValue;->bool(I)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :pswitch_3
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0}, Lnet/dongliu/apk/parser/struct/ResourceValue;->hexadecimal(I)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :pswitch_4
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0}, Lnet/dongliu/apk/parser/struct/ResourceValue;->decimal(I)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0}, Lnet/dongliu/apk/parser/struct/ResourceValue;->fraction(I)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0}, Lnet/dongliu/apk/parser/struct/ResourceValue;->dimension(I)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    if-ltz p0, :cond_3

    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;->string(ILnet/dongliu/apk/parser/struct/StringPool;)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0

    :cond_4
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0}, Lnet/dongliu/apk/parser/struct/ResourceValue;->reference(I)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    :cond_5
    invoke-static {}, Lnet/dongliu/apk/parser/struct/ResourceValue;->nullValue()Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1c
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static readString(Ljava/nio/ByteBuffer;Z)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readLen(Ljava/nio/ByteBuffer;)I

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readLen(Ljava/nio/ByteBuffer;)I

    move-result p1

    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readBytes(Ljava/nio/ByteBuffer;I)[B

    move-result-object p1

    new-instance v0, Ljava/lang/String;

    sget-object v1, Lnet/dongliu/apk/parser/utils/ParseUtils;->charsetUTF8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUByte(Ljava/nio/ByteBuffer;)S

    return-object v0

    :cond_0
    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readLen16(Ljava/nio/ByteBuffer;)I

    move-result p1

    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUShort(Ljava/nio/ByteBuffer;)I

    return-object p1
.end method

.method public static readStringPool(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPoolHeader;)Lnet/dongliu/apk/parser/struct/StringPool;
    .locals 13

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getStringCount()J

    move-result-wide v2

    long-to-int v2, v2

    new-array v3, v2, [J

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getStringCount()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    const/4 v5, 0x0

    if-lez v4, :cond_0

    move v4, v5

    :goto_0
    int-to-long v8, v4

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getStringCount()J

    move-result-wide v10

    cmp-long v8, v8, v10

    if-gez v8, :cond_0

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    aput-wide v8, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getFlags()J

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getFlags()J

    move-result-wide v8

    const-wide/16 v10, 0x100

    and-long/2addr v8, v10

    cmp-long v4, v8, v6

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    move v4, v5

    :goto_1
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getStringsStart()J

    move-result-wide v6

    add-long/2addr v6, v0

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getHeaderSize()I

    move-result v8

    int-to-long v8, v8

    sub-long/2addr v6, v8

    invoke-static {p0, v6, v7}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    new-array v8, v2, [Lnet/dongliu/apk/parser/parser/StringPoolEntry;

    move v9, v5

    :goto_2
    if-ge v9, v2, :cond_2

    new-instance v10, Lnet/dongliu/apk/parser/parser/StringPoolEntry;

    aget-wide v11, v3, v9

    add-long/2addr v11, v6

    invoke-direct {v10, v9, v11, v12}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;-><init>(IJ)V

    aput-object v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_2
    new-instance v3, Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getStringCount()J

    move-result-wide v6

    long-to-int v6, v6

    invoke-direct {v3, v6}, Lnet/dongliu/apk/parser/struct/StringPool;-><init>(I)V

    const/4 v6, 0x0

    const-wide/16 v9, -0x1

    :goto_3
    if-ge v5, v2, :cond_4

    aget-object v7, v8, v5

    invoke-virtual {v7}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getOffset()J

    move-result-wide v11

    cmp-long v11, v11, v9

    if-nez v11, :cond_3

    invoke-virtual {v7}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getIdx()I

    move-result v7

    invoke-virtual {v3, v7, v6}, Lnet/dongliu/apk/parser/struct/StringPool;->set(ILjava/lang/String;)V

    goto :goto_4

    :cond_3
    invoke-virtual {v7}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getOffset()J

    move-result-wide v9

    invoke-static {p0, v9, v10}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    invoke-virtual {v7}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getOffset()J

    move-result-wide v9

    invoke-static {p0, v4}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readString(Ljava/nio/ByteBuffer;Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7}, Lnet/dongliu/apk/parser/parser/StringPoolEntry;->getIdx()I

    move-result v7

    invoke-virtual {v3, v7, v6}, Lnet/dongliu/apk/parser/struct/StringPool;->set(ILjava/lang/String;)V

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_4
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getStyleCount()J

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->getBodySize()I

    move-result p1

    int-to-long v4, p1

    add-long/2addr v0, v4

    invoke-static {p0, v0, v1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v3
.end method

.method public static readStringUTF16(Ljava/nio/ByteBuffer;I)Ljava/lang/String;
    .locals 2

    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/utils/ByteBuffers;->readString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    move v0, p1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method
