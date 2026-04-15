.class public Lnet/dongliu/apk/parser/struct/AndroidConstants;
.super Ljava/lang/Object;
.source "AndroidConstants.java"


# static fields
.field public static final ARCH_ARMEABI:Ljava/lang/String; = ""

.field public static final ASSETS_PREFIX:Ljava/lang/String;

.field public static final ATTR_ID_START:I = 0x1010000

.field public static final DEX_ADDITIONAL:Ljava/lang/String;

.field public static final DEX_FILE:Ljava/lang/String;

.field public static final LIB_PREFIX:Ljava/lang/String;

.field public static final MANIFEST_FILE:Ljava/lang/String;

.field public static final META_PREFIX:Ljava/lang/String;

.field public static final RESOURCE_FILE:Ljava/lang/String;

.field public static final RES_PREFIX:Ljava/lang/String;

.field public static final SYS_STYLE_ID_END:I = 0x1031000

.field public static final SYS_STYLE_ID_START:I = 0x1030000


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xe30

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/struct/AndroidConstants;->ASSETS_PREFIX:Ljava/lang/String;

    const v0, 0xdae

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/struct/AndroidConstants;->DEX_ADDITIONAL:Ljava/lang/String;

    const v0, 0xdad

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/struct/AndroidConstants;->DEX_FILE:Ljava/lang/String;

    const v0, 0xe31

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/struct/AndroidConstants;->LIB_PREFIX:Ljava/lang/String;

    const v0, 0xdaf

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/struct/AndroidConstants;->MANIFEST_FILE:Ljava/lang/String;

    const v0, 0xe32

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/struct/AndroidConstants;->META_PREFIX:Ljava/lang/String;

    const v0, 0xdb1

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/struct/AndroidConstants;->RESOURCE_FILE:Ljava/lang/String;

    const v0, 0xe33

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/struct/AndroidConstants;->RES_PREFIX:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
