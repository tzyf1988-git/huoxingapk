.class public final synthetic Lcom/huoxingbox/app/dialog/LoginDialog$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/Boolean;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x710

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/Boolean;Ljava/lang/String;Landroid/app/AlertDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huoxingbox/app/dialog/LoginDialog$$ExternalSyntheticLambda4;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/huoxingbox/app/dialog/LoginDialog$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Boolean;

    iput-object p3, p0, Lcom/huoxingbox/app/dialog/LoginDialog$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/huoxingbox/app/dialog/LoginDialog$$ExternalSyntheticLambda4;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
