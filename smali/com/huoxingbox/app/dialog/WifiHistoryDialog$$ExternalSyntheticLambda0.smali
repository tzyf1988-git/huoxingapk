.class public final synthetic Lcom/huoxingbox/app/dialog/WifiHistoryDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/huoxingbox/app/dialog/WifiHistoryDialog;

.field public final synthetic f$1:Lcom/huoxingbox/app/hook/MenuHook;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x717

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huoxingbox/app/dialog/WifiHistoryDialog;Lcom/huoxingbox/app/hook/MenuHook;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huoxingbox/app/dialog/WifiHistoryDialog$$ExternalSyntheticLambda0;->f$0:Lcom/huoxingbox/app/dialog/WifiHistoryDialog;

    iput-object p2, p0, Lcom/huoxingbox/app/dialog/WifiHistoryDialog$$ExternalSyntheticLambda0;->f$1:Lcom/huoxingbox/app/hook/MenuHook;

    return-void
.end method


# virtual methods
.method public final native onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end method
