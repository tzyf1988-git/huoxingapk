.class Lcom/huoxingbox/app/hook/PicHook$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "PicHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huoxingbox/app/hook/PicHook;->startHook()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huoxingbox/app/hook/PicHook;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x74a

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method constructor <init>(Lcom/huoxingbox/app/hook/PicHook;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/huoxingbox/app/hook/PicHook$1;->this$0:Lcom/huoxingbox/app/hook/PicHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected native beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation
.end method
