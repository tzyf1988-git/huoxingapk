.class public Lcom/huoxingbox/app/model/GpsMsg;
.super Ljava/lang/Object;
.source "GpsMsg.java"


# instance fields
.field public mLatitude:Ljava/lang/String;

.field public mLongitude:Ljava/lang/String;

.field public mPlaceAdress:Ljava/lang/String;

.field public mPlaceName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLatitude()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/huoxingbox/app/model/GpsMsg;->mLatitude:Ljava/lang/String;

    return-object v0
.end method

.method public getLongitude()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/huoxingbox/app/model/GpsMsg;->mLongitude:Ljava/lang/String;

    return-object v0
.end method

.method public getPlaceAdress()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/huoxingbox/app/model/GpsMsg;->mPlaceAdress:Ljava/lang/String;

    return-object v0
.end method

.method public getPlaceName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/huoxingbox/app/model/GpsMsg;->mPlaceName:Ljava/lang/String;

    return-object v0
.end method

.method public setLatitude(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/model/GpsMsg;->mLatitude:Ljava/lang/String;

    return-void
.end method

.method public setLongitude(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/model/GpsMsg;->mLongitude:Ljava/lang/String;

    return-void
.end method

.method public setPlaceAdress(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/model/GpsMsg;->mPlaceAdress:Ljava/lang/String;

    return-void
.end method

.method public setPlaceName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/model/GpsMsg;->mPlaceName:Ljava/lang/String;

    return-void
.end method
