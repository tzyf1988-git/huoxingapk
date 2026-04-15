.class public Lcom/huoxingbox/app/dialog/GpsEditDialog;
.super Ljava/lang/Object;
.source "GpsEditDialog.java"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x707

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public constructor <init>(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1, p2}, Lcom/huoxingbox/app/dialog/GpsEditDialog;->showDialog(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;)V

    return-void
.end method

.method static native synthetic lambda$showDialog$0(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/DialogInterface;I)V
.end method

.method static native synthetic lambda$showDialog$1(Landroid/content/DialogInterface;I)V
.end method

.method private native showDialog(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;)V
.end method
