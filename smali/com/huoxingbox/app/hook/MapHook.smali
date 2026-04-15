.class public Lcom/huoxingbox/app/hook/MapHook;
.super Ljava/lang/Object;
.source "MapHook.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field public static mLatitude:D

.field public static mLongitude:D

.field public static mPlaceAdress:Ljava/lang/String;

.field public static mPlaceName:Ljava/lang/String;


# instance fields
.field private isGPS:Z


# direct methods
.method static bridge native synthetic -$$Nest$fgetisGPS(Lcom/huoxingbox/app/hook/MapHook;)Z
.end method

.method static bridge native synthetic -$$Nest$fputisGPS(Lcom/huoxingbox/app/hook/MapHook;Z)V
.end method

.method static bridge native synthetic -$$Nest$mTencentLocationHook(Lcom/huoxingbox/app/hook/MapHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end method

.method static bridge native synthetic -$$Nest$maddGpsHistory(Lcom/huoxingbox/app/hook/MapHook;Lcom/huoxingbox/app/model/GpsMsg;)V
.end method

.method static constructor <clinit>()V
    .locals 2

    const v0, 0xcad

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/hook/MapHook;->TAG:Ljava/lang/String;

    const v0, 0x72e

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    const v1, 0xc75

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x47

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/rong862/utils/ConfigUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    sput-wide v0, Lcom/huoxingbox/app/hook/MapHook;->mLatitude:D

    sget-object v0, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    const v1, 0xc76

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/rong862/utils/ConfigUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    sput-wide v0, Lcom/huoxingbox/app/hook/MapHook;->mLongitude:D

    sget-object v0, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    const v1, 0xc77

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/rong862/utils/ConfigUtil;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/hook/MapHook;->mPlaceName:Ljava/lang/String;

    sget-object v0, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    const v1, 0xc78

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/rong862/utils/ConfigUtil;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/hook/MapHook;->mPlaceAdress:Ljava/lang/String;

    return-void
.end method

.method private native TencentLocationHook(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end method

.method private native addGpsHistory(Lcom/huoxingbox/app/model/GpsMsg;)V
.end method


# virtual methods
.method public native startHook()V
.end method
