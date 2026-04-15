.class Lcom/huoxingbox/app/hook/MenuHook$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "MenuHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huoxingbox/app/hook/MenuHook;->startHook()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huoxingbox/app/hook/MenuHook;


# direct methods
.method public static native synthetic $r8$lambda$FiAhbXoFfCnZq2IcC3fuxbmN3Fg(Lcom/huoxingbox/app/hook/MenuHook$3;Landroid/content/Context;Ljava/lang/Boolean;)V
.end method

.method public static native synthetic $r8$lambda$yuEzdUHPmkyS0ZbdISPMx-4uH_A(Lcom/huoxingbox/app/hook/MenuHook$3;Landroid/content/Context;Ljava/lang/Boolean;)V
.end method

.method public static native synthetic $r8$lambda$zneTGHyasM3QAeo18l2SIZ4t9eQ(Lcom/huoxingbox/app/hook/MenuHook$3;Landroid/view/View;)Z
.end method

.method static constructor <clinit>()V
    .locals 2

    const v0, 0x741

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method constructor <init>(Lcom/huoxingbox/app/hook/MenuHook;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/huoxingbox/app/hook/MenuHook$3;->this$0:Lcom/huoxingbox/app/hook/MenuHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method

.method private native synthetic lambda$afterHookedMethod$0(Landroid/content/Context;Ljava/lang/Boolean;)V
.end method

.method private native synthetic lambda$afterHookedMethod$1(Landroid/content/Context;Ljava/lang/Boolean;)V
.end method

.method private native synthetic lambda$afterHookedMethod$2(Landroid/view/View;)Z
.end method


# virtual methods
.method protected native afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method
