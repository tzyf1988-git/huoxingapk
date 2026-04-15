.class Lcom/huoxingbox/app/adapter/WifiAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "WifiAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huoxingbox/app/adapter/WifiAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# instance fields
.field private wifiSubTitle:Landroid/widget/TextView;

.field private wifiTitle:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetwifiSubTitle(Lcom/huoxingbox/app/adapter/WifiAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/huoxingbox/app/adapter/WifiAdapter$ViewHolder;->wifiSubTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwifiTitle(Lcom/huoxingbox/app/adapter/WifiAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/huoxingbox/app/adapter/WifiAdapter$ViewHolder;->wifiTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputwifiSubTitle(Lcom/huoxingbox/app/adapter/WifiAdapter$ViewHolder;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/adapter/WifiAdapter$ViewHolder;->wifiSubTitle:Landroid/widget/TextView;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwifiTitle(Lcom/huoxingbox/app/adapter/WifiAdapter$ViewHolder;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/adapter/WifiAdapter$ViewHolder;->wifiTitle:Landroid/widget/TextView;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
