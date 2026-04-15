.class public Lnet/dongliu/apk/parser/utils/xml/XmlEscaper;
.super Ljava/lang/Object;
.source "XmlEscaper.java"


# static fields
.field public static final ESCAPE_XML10:Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    new-instance v0, Lnet/dongliu/apk/parser/utils/xml/AggregateTranslator;

    const/4 v1, 0x6

    new-array v2, v1, [Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;

    new-instance v3, Lnet/dongliu/apk/parser/utils/xml/LookupTranslator;

    invoke-static {}, Lnet/dongliu/apk/parser/utils/xml/EntityArrays;->BASIC_ESCAPE()[[Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lnet/dongliu/apk/parser/utils/xml/LookupTranslator;-><init>([[Ljava/lang/CharSequence;)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-instance v3, Lnet/dongliu/apk/parser/utils/xml/LookupTranslator;

    invoke-static {}, Lnet/dongliu/apk/parser/utils/xml/EntityArrays;->APOS_ESCAPE()[[Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Lnet/dongliu/apk/parser/utils/xml/LookupTranslator;-><init>([[Ljava/lang/CharSequence;)V

    const/4 v5, 0x1

    aput-object v3, v2, v5

    new-instance v3, Lnet/dongliu/apk/parser/utils/xml/LookupTranslator;

    const/16 v6, 0x1f

    new-array v6, v6, [[Ljava/lang/String;

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/String;

    const v9, 0x949

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v4

    const-string v9, ""

    aput-object v9, v8, v5

    aput-object v8, v6, v4

    new-array v8, v7, [Ljava/lang/String;

    const v10, 0xe6b

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v4

    aput-object v9, v8, v5

    aput-object v8, v6, v5

    new-array v8, v7, [Ljava/lang/String;

    const v10, 0xe6c

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v4

    aput-object v9, v8, v5

    aput-object v8, v6, v7

    new-array v8, v7, [Ljava/lang/String;

    const v10, 0xe6d

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v4

    aput-object v9, v8, v5

    const/4 v10, 0x3

    aput-object v8, v6, v10

    new-array v8, v7, [Ljava/lang/String;

    const v11, 0xe6e

    invoke-static {v11}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v4

    aput-object v9, v8, v5

    const/4 v11, 0x4

    aput-object v8, v6, v11

    new-array v8, v7, [Ljava/lang/String;

    const v12, 0xe6f

    invoke-static {v12}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v8, v4

    aput-object v9, v8, v5

    const/4 v12, 0x5

    aput-object v8, v6, v12

    new-array v8, v7, [Ljava/lang/String;

    const v13, 0xe70

    invoke-static {v13}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v8, v4

    aput-object v9, v8, v5

    aput-object v8, v6, v1

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe71

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/4 v8, 0x7

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe72

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x8

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe73

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x9

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe74

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0xa

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe75

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0xb

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe76

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0xc

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe77

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0xd

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe78

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0xe

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe79

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0xf

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe7a

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x10

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe7b

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x11

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe7c

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x12

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe7d

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x13

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe7e

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x14

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe7f

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x15

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe80

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x16

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe81

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x17

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe82

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x18

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe83

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x19

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe84

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x1a

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe85

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x1b

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe86

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x1c

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe87

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v8, 0x1d

    aput-object v1, v6, v8

    new-array v1, v7, [Ljava/lang/String;

    const v8, 0xe88

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v4

    aput-object v9, v1, v5

    const/16 v4, 0x1e

    aput-object v1, v6, v4

    invoke-direct {v3, v6}, Lnet/dongliu/apk/parser/utils/xml/LookupTranslator;-><init>([[Ljava/lang/CharSequence;)V

    aput-object v3, v2, v7

    const/16 v1, 0x7f

    const/16 v3, 0x84

    invoke-static {v1, v3}, Lnet/dongliu/apk/parser/utils/xml/NumericEntityEscaper;->between(II)Lnet/dongliu/apk/parser/utils/xml/NumericEntityEscaper;

    move-result-object v1

    aput-object v1, v2, v10

    const/16 v1, 0x86

    const/16 v3, 0x9f

    invoke-static {v1, v3}, Lnet/dongliu/apk/parser/utils/xml/NumericEntityEscaper;->between(II)Lnet/dongliu/apk/parser/utils/xml/NumericEntityEscaper;

    move-result-object v1

    aput-object v1, v2, v11

    new-instance v1, Lnet/dongliu/apk/parser/utils/xml/UnicodeUnpairedSurrogateRemover;

    invoke-direct {v1}, Lnet/dongliu/apk/parser/utils/xml/UnicodeUnpairedSurrogateRemover;-><init>()V

    aput-object v1, v2, v12

    invoke-direct {v0, v2}, Lnet/dongliu/apk/parser/utils/xml/AggregateTranslator;-><init>([Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;)V

    sput-object v0, Lnet/dongliu/apk/parser/utils/xml/XmlEscaper;->ESCAPE_XML10:Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static escapeXml10(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lnet/dongliu/apk/parser/utils/xml/XmlEscaper;->ESCAPE_XML10:Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;

    invoke-virtual {v0, p0}, Lnet/dongliu/apk/parser/utils/xml/CharSequenceTranslator;->translate(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
