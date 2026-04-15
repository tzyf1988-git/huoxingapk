.class Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;
.super Lnet/dongliu/apk/parser/struct/ResourceValue;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResourceValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StringResourceValue"
.end annotation


# instance fields
.field private final stringPool:Lnet/dongliu/apk/parser/struct/StringPool;


# direct methods
.method private constructor <init>(ILnet/dongliu/apk/parser/struct/StringPool;)V
    .locals 0

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;-><init>(I)V

    iput-object p2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-void
.end method

.method synthetic constructor <init>(ILnet/dongliu/apk/parser/struct/StringPool;Lnet/dongliu/apk/parser/struct/ResourceValue$1;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;-><init>(ILnet/dongliu/apk/parser/struct/StringPool;)V

    return-void
.end method


# virtual methods
.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    iget p1, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->value:I

    if-ltz p1, :cond_0

    iget-object p1, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    iget p2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;->value:I

    invoke-virtual {p1, p2}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
