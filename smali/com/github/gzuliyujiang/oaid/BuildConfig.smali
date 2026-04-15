.class public final Lcom/github/gzuliyujiang/oaid/BuildConfig;
.super Ljava/lang/Object;
.source "BuildConfig.java"


# static fields
.field public static final BUILD_TIME:Ljava/lang/String;

.field public static final BUILD_TYPE:Ljava/lang/String;

.field public static final DEBUG:Z

.field public static final GIT_BRANCH:Ljava/lang/String;

.field public static final GIT_LATEST_COMMIT_HASH:Ljava/lang/String;

.field public static final LIBRARY_PACKAGE_NAME:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xb68

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/github/gzuliyujiang/oaid/BuildConfig;->BUILD_TIME:Ljava/lang/String;

    const v0, 0xb69

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/github/gzuliyujiang/oaid/BuildConfig;->BUILD_TYPE:Ljava/lang/String;

    const v0, 0x556

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/github/gzuliyujiang/oaid/BuildConfig;->GIT_BRANCH:Ljava/lang/String;

    const v0, 0xb6a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/github/gzuliyujiang/oaid/BuildConfig;->GIT_LATEST_COMMIT_HASH:Ljava/lang/String;

    const v0, 0xb6b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/github/gzuliyujiang/oaid/BuildConfig;->LIBRARY_PACKAGE_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
