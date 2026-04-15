.class Lcom/rong862/utils/XposedUtil$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "XposedUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rong862/utils/XposedUtil;->handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rong862/utils/XposedUtil;

.field final synthetic val$secneoClass:Ljava/lang/Class;


# direct methods
.method constructor <init>(Lcom/rong862/utils/XposedUtil;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/rong862/utils/XposedUtil$3;->this$0:Lcom/rong862/utils/XposedUtil;

    iput-object p2, p0, Lcom/rong862/utils/XposedUtil$3;->val$secneoClass:Ljava/lang/Class;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method public afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    iget-object p1, p0, Lcom/rong862/utils/XposedUtil$3;->val$secneoClass:Ljava/lang/Class;

    const v0, 0x9a6

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Application;

    iget-object v0, p0, Lcom/rong862/utils/XposedUtil$3;->this$0:Lcom/rong862/utils/XposedUtil;

    invoke-virtual {p1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/rong862/utils/XposedUtil;->-$$Nest$minit(Lcom/rong862/utils/XposedUtil;Landroid/content/Context;)V

    return-void
.end method
