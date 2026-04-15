.class Lcom/huoxingbox/app/hook/NewVersionHook$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "NewVersionHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huoxingbox/app/hook/NewVersionHook;->startHook()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huoxingbox/app/hook/NewVersionHook;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x748

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method constructor <init>(Lcom/huoxingbox/app/hook/NewVersionHook;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/huoxingbox/app/hook/NewVersionHook$2;->this$0:Lcom/huoxingbox/app/hook/NewVersionHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method

.method static native synthetic lambda$afterHookedMethod$0(Landroid/app/Activity;Ljava/lang/String;)V
.end method

.method static native synthetic lambda$afterHookedMethod$1(Landroid/app/Activity;Ljava/lang/Boolean;)V
.end method

.method static native synthetic lambda$afterHookedMethod$2(Landroid/app/Activity;Ljava/lang/Boolean;)V
.end method


# virtual methods
.method protected native afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method
