.class public Lcom/huoxingbox/app/MainHook;
.super Lcom/rong862/utils/XposedUtil;
.source "MainHook.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xc6f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/MainHook;->TAG:Ljava/lang/String;

    const v0, 0xc6c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huoxingbox/app/MainHook;->setPackageName(Ljava/lang/String;)V

    const v0, 0xc6d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huoxingbox/app/MainHook;->setSharedPreferences(Ljava/lang/String;)V

    const v0, 0xc6e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huoxingbox/app/MainHook;->setLogTag(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/huoxingbox/app/MainHook;->setDebug(Z)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/rong862/utils/XposedUtil;-><init>()V

    return-void
.end method


# virtual methods
.method public loadPlugin()V
    .locals 4

    const v0, 0xc70

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huoxingbox/app/utils/Log;->d(Ljava/lang/Object;)V

    sget-object v0, Lcom/huoxingbox/app/MainHook;->appContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    invoke-static {v0}, Lcom/github/gzuliyujiang/oaid/DeviceIdentifier;->register(Landroid/app/Application;)V

    new-instance v0, Lcom/huoxingbox/app/hook/NewVersionHook;

    invoke-direct {v0}, Lcom/huoxingbox/app/hook/NewVersionHook;-><init>()V

    invoke-virtual {v0}, Lcom/huoxingbox/app/hook/NewVersionHook;->startHook()V

    new-instance v0, Lcom/huoxingbox/app/hook/MapHook;

    invoke-direct {v0}, Lcom/huoxingbox/app/hook/MapHook;-><init>()V

    invoke-virtual {v0}, Lcom/huoxingbox/app/hook/MapHook;->startHook()V

    new-instance v0, Lcom/huoxingbox/app/hook/MenuHook;

    invoke-direct {v0}, Lcom/huoxingbox/app/hook/MenuHook;-><init>()V

    invoke-virtual {v0}, Lcom/huoxingbox/app/hook/MenuHook;->startHook()V

    new-instance v0, Lcom/huoxingbox/app/hook/WifiHook;

    invoke-direct {v0}, Lcom/huoxingbox/app/hook/WifiHook;-><init>()V

    invoke-virtual {v0}, Lcom/huoxingbox/app/hook/WifiHook;->startHook()V

    new-instance v0, Lcom/huoxingbox/app/hook/ChatWatermarkHook;

    invoke-direct {v0}, Lcom/huoxingbox/app/hook/ChatWatermarkHook;-><init>()V

    invoke-virtual {v0}, Lcom/huoxingbox/app/hook/ChatWatermarkHook;->startHook()V

    sget-object v0, Lcom/huoxingbox/app/MainHook;->SP:Lcom/rong862/utils/ConfigUtil;

    const v1, 0xc71

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/rong862/utils/ConfigUtil;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/huoxingbox/app/MainHook;->VersionCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/huoxingbox/app/utils/ClassSearchUtil;

    invoke-direct {v1}, Lcom/huoxingbox/app/utils/ClassSearchUtil;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/huoxingbox/app/hook/PicHook;

    invoke-direct {v0}, Lcom/huoxingbox/app/hook/PicHook;-><init>()V

    invoke-virtual {v0}, Lcom/huoxingbox/app/hook/PicHook;->startHook()V

    :goto_0
    sget-object v0, Lcom/huoxingbox/app/MainHook;->CL:Ljava/lang/ClassLoader;

    const-class v1, Ljava/lang/Object;

    new-instance v2, Lcom/huoxingbox/app/MainHook$1;

    invoke-direct {v2, p0}, Lcom/huoxingbox/app/MainHook$1;-><init>(Lcom/huoxingbox/app/MainHook;)V

    const v3, 0xc72

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0xc73

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x9a6

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v0, v3, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    return-void
.end method
