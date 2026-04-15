.class public Lcom/huoxingbox/app/dialog/LoginDialog;
.super Ljava/lang/Object;
.source "LoginDialog.java"


# static fields
.field private static currentDialog:Landroid/app/AlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x711

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native isDarkMode(Landroid/content/Context;)Z
.end method

.method static native synthetic lambda$showDialog$0(Landroid/content/DialogInterface;I)V
.end method

.method static native synthetic lambda$showDialog$1(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
.end method

.method static native synthetic lambda$showDialog$2(Landroid/content/Context;Ljava/lang/Boolean;Ljava/lang/String;Landroid/app/AlertDialog;)V
.end method

.method static native synthetic lambda$showDialog$3(Landroid/content/Context;Ljava/lang/String;Landroid/app/AlertDialog;Ljava/lang/Boolean;)V
.end method

.method static native synthetic lambda$showDialog$4(Landroid/widget/EditText;Landroid/content/Context;Landroid/app/AlertDialog;Landroid/view/View;)V
.end method

.method public static native showDialog(Landroid/content/Context;)V
.end method
