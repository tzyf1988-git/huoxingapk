.class public final synthetic Lcom/huoxingbox/app/dialog/LoginDialog$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x70d

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/app/AlertDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huoxingbox/app/dialog/LoginDialog$$ExternalSyntheticLambda1;->f$0:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final native onDismiss(Landroid/content/DialogInterface;)V
.end method
