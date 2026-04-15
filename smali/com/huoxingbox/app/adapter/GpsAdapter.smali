.class public Lcom/huoxingbox/app/adapter/GpsAdapter;
.super Landroid/widget/BaseAdapter;
.source "GpsAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huoxingbox/app/model/GpsMsg;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    iput-object p1, p0, Lcom/huoxingbox/app/adapter/GpsAdapter;->mContext:Landroid/content/Context;

    return-void
.end method

.method private onBindView(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;I)V
    .locals 3

    invoke-virtual {p0, p2}, Lcom/huoxingbox/app/adapter/GpsAdapter;->getItem(I)Lcom/huoxingbox/app/model/GpsMsg;

    move-result-object p2

    invoke-static {p1}, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->-$$Nest$fgetgpsTitle(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/huoxingbox/app/model/GpsMsg;->getPlaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p1}, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->-$$Nest$fgetgpsMsg(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/huoxingbox/app/model/GpsMsg;->getLatitude()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/huoxingbox/app/model/GpsMsg;->getLongitude()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0xc74

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p1}, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->-$$Nest$fgetgpsSubTitle(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huoxingbox/app/model/GpsMsg;->getPlaceAdress()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    iget-object v0, p0, Lcom/huoxingbox/app/adapter/GpsAdapter;->mItems:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/huoxingbox/app/model/GpsMsg;
    .locals 1

    iget-object v0, p0, Lcom/huoxingbox/app/adapter/GpsAdapter;->mItems:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huoxingbox/app/model/GpsMsg;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huoxingbox/app/adapter/GpsAdapter;->getItem(I)Lcom/huoxingbox/app/model/GpsMsg;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/huoxingbox/app/adapter/GpsAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget-object p3, Lcom/huoxingbox/app/MainHook;->Xres:Landroid/content/res/XModuleResources;

    sget v0, Lcom/huoxingbox/app/R$layout;->gps_item_history:I

    invoke-virtual {p3, v0}, Landroid/content/res/XModuleResources;->getLayout(I)Landroid/content/res/XmlResourceParser;

    move-result-object p3

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(Lorg/xmlpull/v1/XmlPullParser;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;

    invoke-direct {p3}, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;-><init>()V

    sget v0, Lcom/huoxingbox/app/R$id;->gps_msg:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->-$$Nest$fputgpsMsg(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;Landroid/widget/TextView;)V

    sget v0, Lcom/huoxingbox/app/R$id;->gps_title:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->-$$Nest$fputgpsTitle(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;Landroid/widget/TextView;)V

    sget v0, Lcom/huoxingbox/app/R$id;->gps_title_sub:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;->-$$Nest$fputgpsSubTitle(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;Landroid/widget/TextView;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;

    :goto_0
    invoke-direct {p0, p3, p1}, Lcom/huoxingbox/app/adapter/GpsAdapter;->onBindView(Lcom/huoxingbox/app/adapter/GpsAdapter$ViewHolder;I)V

    return-object p2
.end method

.method public setItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huoxingbox/app/model/GpsMsg;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huoxingbox/app/adapter/GpsAdapter;->mItems:Ljava/util/List;

    return-void
.end method
