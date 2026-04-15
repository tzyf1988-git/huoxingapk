.class public Lcom/huoxingbox/app/model/WifiMsg;
.super Ljava/lang/Object;
.source "WifiMsg.java"


# instance fields
.field public mBSSID:Ljava/lang/String;

.field public mMAC:Ljava/lang/String;

.field public mSSID:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBSSID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/huoxingbox/app/model/WifiMsg;->mBSSID:Ljava/lang/String;

    return-object v0
.end method

.method public getMAC()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/huoxingbox/app/model/WifiMsg;->mMAC:Ljava/lang/String;

    return-object v0
.end method

.method public getSSID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/huoxingbox/app/model/WifiMsg;->mSSID:Ljava/lang/String;

    return-object v0
.end method

.method public setBSSID(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/model/WifiMsg;->mBSSID:Ljava/lang/String;

    return-void
.end method

.method public setMAC(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/model/WifiMsg;->mMAC:Ljava/lang/String;

    return-void
.end method

.method public setSSID(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/huoxingbox/app/model/WifiMsg;->mSSID:Ljava/lang/String;

    return-void
.end method
