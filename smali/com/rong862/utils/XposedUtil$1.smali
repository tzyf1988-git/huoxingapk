.class Lcom/rong862/utils/XposedUtil$1;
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


# direct methods
.method constructor <init>(Lcom/rong862/utils/XposedUtil;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/rong862/utils/XposedUtil$1;->this$0:Lcom/rong862/utils/XposedUtil;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    iget-object v0, p0, Lcom/rong862/utils/XposedUtil$1;->this$0:Lcom/rong862/utils/XposedUtil;

    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    check-cast p1, Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/rong862/utils/XposedUtil;->-$$Nest$minit(Lcom/rong862/utils/XposedUtil;Landroid/content/Context;)V

    return-void
.end method
