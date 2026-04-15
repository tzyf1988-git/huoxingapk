.class Lcom/huoxingbox/app/hook/MapHook$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "MapHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huoxingbox/app/hook/MapHook;->startHook()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huoxingbox/app/hook/MapHook;


# direct methods
.method public static native synthetic $r8$lambda$reVNeBUTV9brx7V8PgXgkxckZrg(Lcom/huoxingbox/app/hook/MapHook$1;Landroid/app/Activity;Landroid/view/View;)V
.end method

.method static constructor <clinit>()V
    .locals 2

    const v0, 0x724

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method constructor <init>(Lcom/huoxingbox/app/hook/MapHook;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/huoxingbox/app/hook/MapHook$1;->this$0:Lcom/huoxingbox/app/hook/MapHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method

.method private native synthetic lambda$afterHookedMethod$0(Landroid/app/Activity;Landroid/view/View;)V
.end method


# virtual methods
.method protected native afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end method
