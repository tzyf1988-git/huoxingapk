.class Lcom/huoxingbox/app/hook/WifiHook$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "WifiHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huoxingbox/app/hook/WifiHook;->startHook()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huoxingbox/app/hook/WifiHook;

.field final synthetic val$WifiSsidClass:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x74c

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method constructor <init>(Lcom/huoxingbox/app/hook/WifiHook;Ljava/lang/Class;)V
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

    iput-object p1, p0, Lcom/huoxingbox/app/hook/WifiHook$1;->this$0:Lcom/huoxingbox/app/hook/WifiHook;

    iput-object p2, p0, Lcom/huoxingbox/app/hook/WifiHook$1;->val$WifiSsidClass:Ljava/lang/Class;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected native afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method
