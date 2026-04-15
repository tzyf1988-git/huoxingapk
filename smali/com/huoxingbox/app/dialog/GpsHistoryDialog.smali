.class public Lcom/huoxingbox/app/dialog/GpsHistoryDialog;
.super Ljava/lang/Object;
.source "GpsHistoryDialog.java"


# instance fields
.field private mAlertDialog:Landroid/app/AlertDialog;

.field private final mGpsAdapter:Lcom/huoxingbox/app/adapter/GpsAdapter;


# direct methods
.method public static native synthetic $r8$lambda$YCFp-3eYTOSaWaw5hjkseTW-4wA(Lcom/huoxingbox/app/dialog/GpsHistoryDialog;Lcom/huoxingbox/app/hook/MenuHook;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end method

.method static constructor <clinit>()V
    .locals 2

    const v0, 0x70b

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public constructor <init>(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huoxingbox/app/adapter/GpsAdapter;

    invoke-direct {v0, p2}, Lcom/huoxingbox/app/adapter/GpsAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huoxingbox/app/dialog/GpsHistoryDialog;->mGpsAdapter:Lcom/huoxingbox/app/adapter/GpsAdapter;

    invoke-direct {p0, p1, p2}, Lcom/huoxingbox/app/dialog/GpsHistoryDialog;->showDialog(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;)V

    return-void
.end method

.method private native getGpsList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huoxingbox/app/model/GpsMsg;",
            ">;"
        }
    .end annotation
.end method

.method private native synthetic lambda$showDialog$0(Lcom/huoxingbox/app/hook/MenuHook;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end method

.method static native synthetic lambda$showDialog$1(Landroid/content/DialogInterface;I)V
.end method

.method private native setGpsMsg(Lcom/huoxingbox/app/hook/MenuHook;I)V
.end method

.method private native showDialog(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;)V
.end method
