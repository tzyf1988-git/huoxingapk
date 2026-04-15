.class public Lcom/huoxingbox/app/hook/NewVersionHook;
.super Ljava/lang/Object;
.source "NewVersionHook.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field public static deviceId:Ljava/lang/String;

.field private static isShow:Z


# direct methods
.method static bridge native synthetic -$$Nest$sfgetisShow()Z
.end method

.method static bridge native synthetic -$$Nest$sfputisShow(Z)V
.end method

.method static bridge native synthetic -$$Nest$smensureDeviceId(Landroid/app/Activity;)V
.end method

.method static bridge native synthetic -$$Nest$smupdateDevice(Landroid/content/Context;)V
.end method

.method static constructor <clinit>()V
    .locals 2

    const v0, 0xce4

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/hook/NewVersionHook;->TAG:Ljava/lang/String;

    const v0, 0x749

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    const v0, 0xce3

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huoxingbox/app/utils/Log;->d(Ljava/lang/Object;)V

    invoke-static {}, Lcom/huoxingbox/app/utils/DeviceIdManager;->get()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/hook/NewVersionHook;->deviceId:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native ensureDeviceId(Landroid/app/Activity;)V
.end method

.method private static native updateDevice(Landroid/content/Context;)V
.end method


# virtual methods
.method public native startHook()V
.end method
