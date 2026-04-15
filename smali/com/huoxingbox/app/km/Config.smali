.class public Lcom/huoxingbox/app/km/Config;
.super Ljava/lang/Object;
.source "Config.java"


# instance fields
.field private appId:I

.field private appKey:Ljava/lang/String;

.field private encryptKey:Ljava/lang/String;

.field private host:Ljava/lang/String;

.field private reqRule:[Ljava/lang/String;

.field private resRule:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x74e

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huoxingbox/app/km/Config;->host:Ljava/lang/String;

    iput p2, p0, Lcom/huoxingbox/app/km/Config;->appId:I

    iput-object p3, p0, Lcom/huoxingbox/app/km/Config;->appKey:Ljava/lang/String;

    iput-object p4, p0, Lcom/huoxingbox/app/km/Config;->encryptKey:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public native getAppId()I
.end method

.method public native getAppKey()Ljava/lang/String;
.end method

.method public native getEncryptKey()Ljava/lang/String;
.end method

.method public native getHost()Ljava/lang/String;
.end method

.method public native getReqRule()[Ljava/lang/String;
.end method

.method public native getResRule()[Ljava/lang/String;
.end method

.method public native setAppId(I)V
.end method

.method public native setAppKey(Ljava/lang/String;)V
.end method

.method public native setEncryptKey(Ljava/lang/String;)V
.end method

.method public native setHost(Ljava/lang/String;)V
.end method

.method public native setReqRule([Ljava/lang/String;)V
.end method

.method public native setResRule([Ljava/lang/String;)V
.end method
