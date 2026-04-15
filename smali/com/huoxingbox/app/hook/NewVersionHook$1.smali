.class Lcom/huoxingbox/app/hook/NewVersionHook$1;
.super Ljava/lang/Object;
.source "NewVersionHook.java"

# interfaces
.implements Lcom/github/gzuliyujiang/oaid/IGetter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huoxingbox/app/hook/NewVersionHook;->ensureDeviceId(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/app/Activity;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x744

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huoxingbox/app/hook/NewVersionHook$1;->val$context:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public native onOAIDGetComplete(Ljava/lang/String;)V
.end method

.method public native onOAIDGetError(Ljava/lang/Exception;)V
.end method
