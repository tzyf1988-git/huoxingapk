.class public abstract Lcom/rong862/utils/XposedUtil;
.super Ljava/lang/Object;
.source "XposedUtil.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedHookLoadPackage;
.implements Lde/robv/android/xposed/IXposedHookZygoteInit;


# static fields
.field public static CL:Ljava/lang/ClassLoader;

.field public static SP:Lcom/rong862/utils/ConfigUtil;

.field private static SharedPreferencesMode:I

.field private static SharedPreferencesName:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String;

.field public static VersionCode:Ljava/lang/String;

.field public static Xres:Landroid/content/res/XModuleResources;

.field public static apkPath:Ljava/lang/String;

.field public static appContext:Landroid/content/Context;

.field public static appDataDir:Ljava/lang/String;

.field private static final hookClassList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static isHookApp:Z

.field private static isLoadPlugin:Z

.field public static loadPackageName:Ljava/lang/String;

.field private static packageName:Ljava/lang/String;

.field private static providerName:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$minit(Lcom/rong862/utils/XposedUtil;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/rong862/utils/XposedUtil;->init(Landroid/content/Context;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    const v0, 0xd9f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/XposedUtil;->TAG:Ljava/lang/String;

    const v0, 0xda0

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/XposedUtil;->packageName:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/rong862/utils/XposedUtil;->hookClassList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDrawableById(I)Landroid/graphics/drawable/Drawable;
    .locals 2

    sget-object v0, Lcom/rong862/utils/XposedUtil;->Xres:Landroid/content/res/XModuleResources;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/res/XModuleResources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static getIdByName(Ljava/lang/String;)I
    .locals 3

    sget-object v0, Lcom/rong862/utils/XposedUtil;->appContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/rong862/utils/XposedUtil;->appContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const v2, 0x50c

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getViewById(Landroid/content/Context;I)Landroid/view/View;
    .locals 1

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    sget-object v0, Lcom/rong862/utils/XposedUtil;->Xres:Landroid/content/res/XModuleResources;

    invoke-virtual {v0, p1}, Landroid/content/res/XModuleResources;->getLayout(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/LayoutInflater;->inflate(Lorg/xmlpull/v1/XmlPullParser;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 3

    sget-boolean v0, Lcom/rong862/utils/XposedUtil;->isLoadPlugin:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/rong862/utils/XposedUtil;->isLoadPlugin:Z

    sput-object p1, Lcom/rong862/utils/XposedUtil;->appContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    sput-object p1, Lcom/rong862/utils/XposedUtil;->CL:Ljava/lang/ClassLoader;

    sget-object p1, Lcom/rong862/utils/XposedUtil;->appContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/rong862/utils/VersionUtil;->getVersionCode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/rong862/utils/XposedUtil;->VersionCode:Ljava/lang/String;

    sget p1, Lcom/rong862/utils/XposedUtil;->SharedPreferencesMode:I

    if-ne p1, v0, :cond_1

    new-instance p1, Lcom/rong862/utils/ConfigUtil;

    sget-object v0, Lcom/rong862/utils/XposedUtil;->appContext:Landroid/content/Context;

    sget-object v1, Lcom/rong862/utils/XposedUtil;->SharedPreferencesName:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lcom/rong862/utils/ConfigUtil;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object p1, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    new-instance p1, Lcom/rong862/utils/ConfigUtil;

    sget-object v0, Lcom/rong862/utils/XposedUtil;->appContext:Landroid/content/Context;

    sget-object v1, Lcom/rong862/utils/XposedUtil;->SharedPreferencesName:Ljava/lang/String;

    sget-object v2, Lcom/rong862/utils/XposedUtil;->providerName:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2}, Lcom/rong862/utils/ConfigUtil;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    sput-object p1, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/rong862/utils/XposedUtil;->loadPlugin()V

    return-void
.end method

.method public static initConfig(Ljava/lang/String;)V
    .locals 2

    sget v0, Lcom/rong862/utils/XposedUtil;->SharedPreferencesMode:I

    if-eqz v0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const v0, 0xda1

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/rong862/utils/XposedUtil;->SharedPreferencesName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const v0, 0xd9f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/rong862/utils/LogUtil;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Lcom/rong862/utils/ConfigUtil;

    sget-object v1, Lcom/rong862/utils/XposedUtil;->appContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/rong862/utils/ConfigUtil;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v0, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    return-void
.end method

.method public static initConfig(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget v0, Lcom/rong862/utils/XposedUtil;->SharedPreferencesMode:I

    if-eqz v0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const p1, 0xda1

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lcom/rong862/utils/XposedUtil;->SharedPreferencesName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const p1, 0xd9f

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/rong862/utils/LogUtil;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Lcom/rong862/utils/ConfigUtil;

    sget-object v1, Lcom/rong862/utils/XposedUtil;->appContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0, p1}, Lcom/rong862/utils/ConfigUtil;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    return-void
.end method

.method public static isHook(Ljava/lang/Class;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    sget-object v0, Lcom/rong862/utils/XposedUtil;->hookClassList:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    return p0
.end method

.method public static setDebug(Z)V
    .locals 0

    invoke-static {p0}, Lcom/rong862/utils/LogUtil;->setDebug(Z)V

    return-void
.end method

.method public static setLogTag(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/rong862/utils/LogUtil;->setLogTag(Ljava/lang/String;)V

    return-void
.end method

.method public static setPackageName(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/rong862/utils/XposedUtil;->packageName:Ljava/lang/String;

    return-void
.end method

.method public static setSharedPreferences(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/rong862/utils/XposedUtil;->SharedPreferencesName:Ljava/lang/String;

    const/4 p0, 0x1

    sput p0, Lcom/rong862/utils/XposedUtil;->SharedPreferencesMode:I

    return-void
.end method

.method public static setSharedPreferences(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/rong862/utils/XposedUtil;->SharedPreferencesName:Ljava/lang/String;

    const/4 p0, 0x2

    sput p0, Lcom/rong862/utils/XposedUtil;->SharedPreferencesMode:I

    sput-object p1, Lcom/rong862/utils/XposedUtil;->providerName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 5

    invoke-virtual {p0, p1}, Lcom/rong862/utils/XposedUtil;->loadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V

    sget-object v0, Lcom/rong862/utils/XposedUtil;->packageName:Ljava/lang/String;

    const v1, 0xda0

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/rong862/utils/XposedUtil;->packageName:Ljava/lang/String;

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/rong862/utils/XposedUtil;->isHookApp:Z

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/rong862/utils/XposedUtil;->isHookApp:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xda2

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0xd9f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/rong862/utils/LogUtil;->debug(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    sput-object v0, Lcom/rong862/utils/XposedUtil;->apkPath:Ljava/lang/String;

    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    sput-object v0, Lcom/rong862/utils/XposedUtil;->appDataDir:Ljava/lang/String;

    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    sput-object v0, Lcom/rong862/utils/XposedUtil;->loadPackageName:Ljava/lang/String;

    const v0, 0xda3

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v2}, Lcom/rong862/utils/ClassFilter;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const v2, 0xda4

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v2, v3}, Lcom/rong862/utils/ClassFilter;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const v3, 0xda5

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v3, v4}, Lcom/rong862/utils/ClassFilter;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    if-eqz v0, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const v3, 0xda6

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/rong862/utils/LogUtil;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-class p1, Landroid/content/Context;

    new-instance v1, Lcom/rong862/utils/XposedUtil$1;

    invoke-direct {v1, p0}, Lcom/rong862/utils/XposedUtil$1;-><init>(Lcom/rong862/utils/XposedUtil;)V

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    const v1, 0x9a6

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    return-void

    :cond_2
    if-eqz v2, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const v3, 0xda7

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/rong862/utils/LogUtil;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-class p1, Landroid/content/Context;

    new-instance v0, Lcom/rong862/utils/XposedUtil$2;

    invoke-direct {v0, p0}, Lcom/rong862/utils/XposedUtil$2;-><init>(Lcom/rong862/utils/XposedUtil;)V

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0xda8

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, p1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    return-void

    :cond_3
    if-eqz v3, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const v2, 0xda9

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/rong862/utils/LogUtil;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/rong862/utils/XposedUtil$3;

    invoke-direct {p1, p0, v3}, Lcom/rong862/utils/XposedUtil$3;-><init>(Lcom/rong862/utils/XposedUtil;Ljava/lang/Class;)V

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0xcde

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, p1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    return-void

    :cond_4
    const-class p1, Landroid/app/Application;

    const-class v0, Landroid/content/Context;

    new-instance v1, Lcom/rong862/utils/XposedUtil$4;

    invoke-direct {v1, p0}, Lcom/rong862/utils/XposedUtil$4;-><init>(Lcom/rong862/utils/XposedUtil;)V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0xdaa

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    return-void
.end method

.method public initZygote(Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xdab

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;->modulePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0xd9f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/rong862/utils/LogUtil;->debug(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p1, Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;->modulePath:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/content/res/XModuleResources;->createInstance(Ljava/lang/String;Landroid/content/res/XResources;)Landroid/content/res/XModuleResources;

    move-result-object p1

    sput-object p1, Lcom/rong862/utils/XposedUtil;->Xres:Landroid/content/res/XModuleResources;

    return-void
.end method

.method public loadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 0

    return-void
.end method

.method public abstract loadPlugin()V
.end method
