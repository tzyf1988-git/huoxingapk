.class Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "GpsAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huoxingbox/app/adapter/GpsAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# instance fields
.field private gpsMsg:Landroid/widget/TextView;

.field private gpsSubTitle:Landroid/widget/TextView;

.field private gpsTitle:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetgpsMsg(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->gpsMsg:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetgpsSubTitle(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->gpsSubTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetgpsTitle(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->gpsTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputgpsMsg(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->gpsMsg:Landroid/widget/TextView;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputgpsSubTitle(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->gpsSubTitle:Landroid/widget/TextView;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputgpsTitle(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->gpsTitle:Landroid/widget/TextView;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
