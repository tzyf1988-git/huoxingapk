.class public Lcn/hutool/json/JSONUtil;
.super Ljava/lang/Object;
.source "JSONUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createArray()Lcn/hutool/json/JSONArray;
    .locals 1

    new-instance v0, Lcn/hutool/json/JSONArray;

    invoke-direct {v0}, Lcn/hutool/json/JSONArray;-><init>()V

    return-object v0
.end method

.method public static createArray(Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONArray;
    .locals 1

    new-instance v0, Lcn/hutool/json/JSONArray;

    invoke-direct {v0, p0}, Lcn/hutool/json/JSONArray;-><init>(Lcn/hutool/json/JSONConfig;)V

    return-object v0
.end method

.method public static createObj()Lcn/hutool/json/JSONObject;
    .locals 3

    new-instance v0, Lcn/hutool/json/JSONObject;

    invoke-direct {v0}, Lcn/hutool/json/JSONObject;-><init>()V

    return-object v0
.end method

.method public static createObj(Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONObject;
    .locals 1

    new-instance v0, Lcn/hutool/json/JSONObject;

    invoke-direct {v0, p0}, Lcn/hutool/json/JSONObject;-><init>(Lcn/hutool/json/JSONConfig;)V

    return-object v0
.end method

.method private static escape(C)Ljava/lang/String;
    .locals 1

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const/16 v0, 0x20

    if-lt p0, v0, :cond_4

    const/16 v0, 0x80

    if-lt p0, v0, :cond_0

    const/16 v0, 0xa0

    if-le p0, v0, :cond_4

    goto :goto_0

    :pswitch_1
    const p0, 0xb43

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    const p0, 0xb44

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_3
    const p0, 0xb45

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_4
    const p0, 0xb46

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_5
    const p0, 0xb47

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    :goto_0
    const/16 v0, 0x2000

    if-lt p0, v0, :cond_1

    const/16 v0, 0x2010

    if-le p0, v0, :cond_4

    :cond_1
    const/16 v0, 0x2028

    if-lt p0, v0, :cond_2

    const/16 v0, 0x202f

    if-le p0, v0, :cond_4

    :cond_2
    const/16 v0, 0x2066

    if-lt p0, v0, :cond_3

    const/16 v0, 0x206f

    if-gt p0, v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {p0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_1
    invoke-static {p0}, Lcn/hutool/core/util/HexUtil;->toUnicodeHex(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static escape(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcn/hutool/json/JSONUtil;->escape(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatJsonStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/hutool/json/JSONStrFormatter;->format(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getByPath(Lcn/hutool/json/JSON;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcn/hutool/json/JSONUtil;->getByPath(Lcn/hutool/json/JSON;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static getByPath(Lcn/hutool/json/JSON;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/json/JSON;",
            "Ljava/lang/String;",
            "TT;)TT;"
        }
    .end annotation

    if-eqz p0, :cond_2

    invoke-static {p1}, Lcn/hutool/core/util/StrUtil;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Lcn/hutool/json/JSON;->getByPath(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, p2}, Lcn/hutool/core/util/ObjectUtil;->defaultIfNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-interface {p0, p1}, Lcn/hutool/json/JSON;->getByPath(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    return-object p2
.end method

.method public static isJson(Ljava/lang/String;)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->isTypeJSON(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isJsonArray(Ljava/lang/String;)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->isTypeJSONArray(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isJsonObj(Ljava/lang/String;)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->isTypeJSONObject(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isNull(Ljava/lang/Object;)Z
    .locals 0

    if-eqz p0, :cond_1

    instance-of p0, p0, Lcn/hutool/json/JSONNull;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isTypeJSON(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->isTypeJSONObject(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->isTypeJSONArray(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isTypeJSONArray(Ljava/lang/String;)Z
    .locals 2

    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->trim(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x5b

    const/16 v1, 0x5d

    invoke-static {p0, v0, v1}, Lcn/hutool/core/util/StrUtil;->isWrap(Ljava/lang/CharSequence;CC)Z

    move-result p0

    return p0
.end method

.method public static isTypeJSONObject(Ljava/lang/String;)Z
    .locals 2

    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->trim(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x7b

    const/16 v1, 0x7d

    invoke-static {p0, v0, v1}, Lcn/hutool/core/util/StrUtil;->isWrap(Ljava/lang/CharSequence;CC)Z

    move-result p0

    return p0
.end method

.method public static parse(Ljava/lang/Object;)Lcn/hutool/json/JSON;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcn/hutool/json/JSONUtil;->parse(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSON;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSON;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    instance-of v0, p0, Lcn/hutool/json/JSON;

    if-eqz v0, :cond_1

    check-cast p0, Lcn/hutool/json/JSON;

    return-object p0

    :cond_1
    instance-of v0, p0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->trim(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->isTypeJSONArray(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->parseArray(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONArray;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->parseObj(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_3
    instance-of v0, p0, Lcn/hutool/core/map/MapWrapper;

    if-eqz v0, :cond_4

    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->parseObj(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_4
    instance-of v0, p0, Ljava/lang/Iterable;

    if-nez v0, :cond_6

    instance-of v0, p0, Ljava/util/Iterator;

    if-nez v0, :cond_6

    invoke-static {p0}, Lcn/hutool/core/util/ArrayUtil;->isArray(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    :cond_5
    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->parseObj(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_6
    :goto_0
    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->parseArray(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static parseArray(Ljava/lang/Object;)Lcn/hutool/json/JSONArray;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcn/hutool/json/JSONUtil;->parseArray(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static parseArray(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONArray;
    .locals 1

    new-instance v0, Lcn/hutool/json/JSONArray;

    invoke-direct {v0, p0, p1}, Lcn/hutool/json/JSONArray;-><init>(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)V

    return-object v0
.end method

.method public static parseArray(Ljava/lang/Object;Z)Lcn/hutool/json/JSONArray;
    .locals 1

    new-instance v0, Lcn/hutool/json/JSONArray;

    invoke-direct {v0, p0, p1}, Lcn/hutool/json/JSONArray;-><init>(Ljava/lang/Object;Z)V

    return-object v0
.end method

.method public static parseArray(Ljava/lang/String;)Lcn/hutool/json/JSONArray;
    .locals 1

    new-instance v0, Lcn/hutool/json/JSONArray;

    invoke-direct {v0, p0}, Lcn/hutool/json/JSONArray;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static parseFromXml(Ljava/lang/String;)Lcn/hutool/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lcn/hutool/json/XML;->toJSONObject(Ljava/lang/String;)Lcn/hutool/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static parseObj(Ljava/lang/Object;)Lcn/hutool/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcn/hutool/json/JSONUtil;->parseObj(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static parseObj(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONObject;
    .locals 2

    new-instance v0, Lcn/hutool/json/JSONObject;

    new-instance v1, Lcn/hutool/json/JSONArray$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcn/hutool/json/JSONArray$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, v1}, Lcn/hutool/core/util/ObjectUtil;->defaultIfNull(Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/hutool/json/JSONConfig;

    invoke-direct {v0, p0, p1}, Lcn/hutool/json/JSONObject;-><init>(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)V

    return-object v0
.end method

.method public static parseObj(Ljava/lang/Object;Z)Lcn/hutool/json/JSONObject;
    .locals 1

    new-instance v0, Lcn/hutool/json/JSONObject;

    invoke-direct {v0, p0, p1}, Lcn/hutool/json/JSONObject;-><init>(Ljava/lang/Object;Z)V

    return-object v0
.end method

.method public static parseObj(Ljava/lang/Object;ZZ)Lcn/hutool/json/JSONObject;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance p2, Lcn/hutool/json/JSONObject;

    invoke-direct {p2, p0, p1}, Lcn/hutool/json/JSONObject;-><init>(Ljava/lang/Object;Z)V

    return-object p2
.end method

.method public static parseObj(Ljava/lang/String;)Lcn/hutool/json/JSONObject;
    .locals 1

    new-instance v0, Lcn/hutool/json/JSONObject;

    invoke-direct {v0, p0}, Lcn/hutool/json/JSONObject;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static putByPath(Lcn/hutool/json/JSON;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    invoke-interface {p0, p1, p2}, Lcn/hutool/json/JSON;->putByPath(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static putDeserializer(Ljava/lang/reflect/Type;Lcn/hutool/json/serialize/JSONDeserializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Type;",
            "Lcn/hutool/json/serialize/JSONDeserializer<",
            "*>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lcn/hutool/json/serialize/GlobalSerializeMapping;->put(Ljava/lang/reflect/Type;Lcn/hutool/json/serialize/JSONDeserializer;)V

    return-void
.end method

.method public static putSerializer(Ljava/lang/reflect/Type;Lcn/hutool/json/serialize/JSONArraySerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Type;",
            "Lcn/hutool/json/serialize/JSONArraySerializer<",
            "*>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lcn/hutool/json/serialize/GlobalSerializeMapping;->put(Ljava/lang/reflect/Type;Lcn/hutool/json/serialize/JSONArraySerializer;)V

    return-void
.end method

.method public static putSerializer(Ljava/lang/reflect/Type;Lcn/hutool/json/serialize/JSONObjectSerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Type;",
            "Lcn/hutool/json/serialize/JSONObjectSerializer<",
            "*>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lcn/hutool/json/serialize/GlobalSerializeMapping;->put(Ljava/lang/reflect/Type;Lcn/hutool/json/serialize/JSONObjectSerializer;)V

    return-void
.end method

.method public static quote(Ljava/lang/String;Ljava/io/Writer;)Ljava/io/Writer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcn/hutool/json/JSONUtil;->quote(Ljava/lang/String;Ljava/io/Writer;Z)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public static quote(Ljava/lang/String;Ljava/io/Writer;Z)Ljava/io/Writer;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_4

    const p0, 0xb48

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-object p1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x22

    if-eqz p2, :cond_1

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v1, :cond_2

    const/16 v4, 0x5c

    if-eq v3, v4, :cond_2

    invoke-static {v3}, Lcn/hutool/json/JSONUtil;->escape(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const v4, 0x8c1

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V

    :cond_4
    return-object p1
.end method

.method public static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcn/hutool/json/JSONUtil;->quote(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static quote(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    :try_start_0
    invoke-static {p0, v0, p1}, Lcn/hutool/json/JSONUtil;->quote(Ljava/lang/String;Ljava/io/Writer;Z)Ljava/io/Writer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method public static readJSON(Ljava/io/File;Ljava/nio/charset/Charset;)Lcn/hutool/json/JSON;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    invoke-static {p0, p1}, Lcn/hutool/core/io/file/FileReader;->create(Ljava/io/File;Ljava/nio/charset/Charset;)Lcn/hutool/core/io/file/FileReader;

    move-result-object p0

    invoke-virtual {p0}, Lcn/hutool/core/io/file/FileReader;->readString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->parse(Ljava/lang/Object;)Lcn/hutool/json/JSON;

    move-result-object p0

    return-object p0
.end method

.method public static readJSONArray(Ljava/io/File;Ljava/nio/charset/Charset;)Lcn/hutool/json/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    invoke-static {p0, p1}, Lcn/hutool/core/io/file/FileReader;->create(Ljava/io/File;Ljava/nio/charset/Charset;)Lcn/hutool/core/io/file/FileReader;

    move-result-object p0

    invoke-virtual {p0}, Lcn/hutool/core/io/file/FileReader;->readString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->parseArray(Ljava/lang/String;)Lcn/hutool/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static readJSONObject(Ljava/io/File;Ljava/nio/charset/Charset;)Lcn/hutool/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/hutool/core/io/IORuntimeException;
        }
    .end annotation

    invoke-static {p0, p1}, Lcn/hutool/core/io/file/FileReader;->create(Ljava/io/File;Ljava/nio/charset/Charset;)Lcn/hutool/core/io/file/FileReader;

    move-result-object p0

    invoke-virtual {p0}, Lcn/hutool/core/io/file/FileReader;->readString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->parseObj(Ljava/lang/String;)Lcn/hutool/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static toBean(Lcn/hutool/json/JSON;Lcn/hutool/core/lang/TypeReference;Z)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/json/JSON;",
            "Lcn/hutool/core/lang/TypeReference<",
            "TT;>;Z)TT;"
        }
    .end annotation

    invoke-virtual {p1}, Lcn/hutool/core/lang/TypeReference;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcn/hutool/json/JSONUtil;->toBean(Lcn/hutool/json/JSON;Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toBean(Lcn/hutool/json/JSON;Ljava/lang/reflect/Type;Z)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/json/JSON;",
            "Ljava/lang/reflect/Type;",
            "Z)TT;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0, p1, p2}, Lcn/hutool/json/JSON;->toBean(Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toBean(Lcn/hutool/json/JSONObject;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/json/JSONObject;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcn/hutool/json/JSONObject;->toBean(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toBean(Ljava/lang/String;Lcn/hutool/core/lang/TypeReference;Z)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lcn/hutool/core/lang/TypeReference<",
            "TT;>;Z)TT;"
        }
    .end annotation

    invoke-virtual {p1}, Lcn/hutool/core/lang/TypeReference;->getType()Ljava/lang/reflect/Type;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcn/hutool/json/JSONUtil;->toBean(Ljava/lang/String;Ljava/lang/reflect/Type;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toBean(Ljava/lang/String;Lcn/hutool/json/JSONConfig;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lcn/hutool/json/JSONConfig;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->parseObj(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSONObject;

    move-result-object p0

    invoke-static {p0, p2}, Lcn/hutool/json/JSONUtil;->toBean(Lcn/hutool/json/JSONObject;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->parseObj(Ljava/lang/String;)Lcn/hutool/json/JSONObject;

    move-result-object p0

    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->toBean(Lcn/hutool/json/JSONObject;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toBean(Ljava/lang/String;Ljava/lang/reflect/Type;Z)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Type;",
            "Z)TT;"
        }
    .end annotation

    invoke-static {}, Lcn/hutool/json/JSONConfig;->create()Lcn/hutool/json/JSONConfig;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcn/hutool/json/JSONConfig;->setIgnoreError(Z)Lcn/hutool/json/JSONConfig;

    move-result-object p2

    invoke-static {p0, p2}, Lcn/hutool/json/JSONUtil;->parse(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSON;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0, p1}, Lcn/hutool/json/JSON;->toBean(Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toJsonPrettyStr(Lcn/hutool/json/JSON;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x4

    invoke-interface {p0, v0}, Lcn/hutool/json/JSON;->toJSONString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toJsonPrettyStr(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->parse(Ljava/lang/Object;)Lcn/hutool/json/JSON;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->toJsonPrettyStr(Lcn/hutool/json/JSON;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toJsonStr(Lcn/hutool/json/JSON;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcn/hutool/json/JSON;->toJSONString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toJsonStr(Lcn/hutool/json/JSON;I)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0, p1}, Lcn/hutool/json/JSON;->toJSONString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toJsonStr(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Lcn/hutool/json/JSONConfig;

    invoke-static {p0, v0}, Lcn/hutool/json/JSONUtil;->toJsonStr(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toJsonStr(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    instance-of v0, p0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lcn/hutool/core/util/StrUtil;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->parse(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Lcn/hutool/json/JSON;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->toJsonStr(Lcn/hutool/json/JSON;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toJsonStr(Lcn/hutool/json/JSON;Ljava/io/Writer;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcn/hutool/json/JSON;->write(Ljava/io/Writer;)Ljava/io/Writer;

    :cond_0
    return-void
.end method

.method public static toJsonStr(Ljava/lang/Object;Ljava/io/Writer;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->parse(Ljava/lang/Object;)Lcn/hutool/json/JSON;

    move-result-object p0

    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->toJsonStr(Lcn/hutool/json/JSON;Ljava/io/Writer;)V

    :cond_0
    return-void
.end method

.method public static toList(Lcn/hutool/json/JSONArray;Ljava/lang/Class;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/hutool/json/JSONArray;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1}, Lcn/hutool/json/JSONArray;->toList(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static toList(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p0}, Lcn/hutool/json/JSONUtil;->parseArray(Ljava/lang/String;)Lcn/hutool/json/JSONArray;

    move-result-object p0

    invoke-static {p0, p1}, Lcn/hutool/json/JSONUtil;->toList(Lcn/hutool/json/JSONArray;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static toXmlStr(Lcn/hutool/json/JSON;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/hutool/json/XML;->toXml(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static wrap(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Lcn/hutool/json/JSONConfig;->isIgnoreNullValue()Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    sget-object p0, Lcn/hutool/json/JSONNull;->NULL:Lcn/hutool/json/JSONNull;

    return-object p0

    :cond_1
    instance-of v1, p0, Lcn/hutool/json/JSON;

    if-nez v1, :cond_b

    invoke-static {p0}, Lcn/hutool/core/util/ObjectUtil;->isNull(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    instance-of v1, p0, Lcn/hutool/json/JSONString;

    if-nez v1, :cond_b

    instance-of v1, p0, Ljava/lang/CharSequence;

    if-nez v1, :cond_b

    instance-of v1, p0, Ljava/lang/Number;

    if-nez v1, :cond_b

    invoke-static {p0}, Lcn/hutool/core/util/ObjectUtil;->isBasicType(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    :try_start_0
    instance-of v1, p0, Ljava/sql/SQLException;

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    instance-of v1, p0, Ljava/lang/Iterable;

    if-nez v1, :cond_a

    invoke-static {p0}, Lcn/hutool/core/util/ArrayUtil;->isArray(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    instance-of v1, p0, Ljava/util/Map;

    if-nez v1, :cond_9

    instance-of v1, p0, Ljava/util/Map$Entry;

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    instance-of v1, p0, Ljava/util/Date;

    if-nez v1, :cond_c

    instance-of v1, p0, Ljava/util/Calendar;

    if-nez v1, :cond_c

    instance-of v1, p0, Ljava/time/temporal/TemporalAccessor;

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    instance-of v1, p0, Ljava/lang/Enum;

    if-eqz v1, :cond_7

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Lcn/hutool/core/util/ClassUtil;->isJdkClass(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    new-instance v1, Lcn/hutool/json/JSONObject;

    invoke-direct {v1, p0, p1}, Lcn/hutool/json/JSONObject;-><init>(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)V

    return-object v1

    :cond_9
    :goto_0
    new-instance v1, Lcn/hutool/json/JSONObject;

    invoke-direct {v1, p0, p1}, Lcn/hutool/json/JSONObject;-><init>(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)V

    return-object v1

    :cond_a
    :goto_1
    new-instance v1, Lcn/hutool/json/JSONArray;

    invoke-direct {v1, p0, p1}, Lcn/hutool/json/JSONArray;-><init>(Ljava/lang/Object;Lcn/hutool/json/JSONConfig;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    return-object v0

    :cond_b
    :goto_2
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Lcn/hutool/json/JSONConfig;->getDateFormat()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    new-instance v0, Lcn/hutool/core/convert/NumberWithFormat;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p1}, Lcn/hutool/json/JSONConfig;->getDateFormat()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcn/hutool/core/convert/NumberWithFormat;-><init>(Ljava/lang/Number;Ljava/lang/String;)V

    return-object v0

    :cond_c
    :goto_3
    return-object p0
.end method

.method public static xmlToJson(Ljava/lang/String;)Lcn/hutool/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lcn/hutool/json/XML;->toJSONObject(Ljava/lang/String;)Lcn/hutool/json/JSONObject;

    move-result-object p0

    return-object p0
.end method
