.class public Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;
.super Ljava/lang/Object;
.source "ResTableConfig.java"


# instance fields
.field private country:Ljava/lang/String;

.field private density:S

.field private inputFlags:S

.field private inputPad0:S

.field private keyboard:S

.field private language:Ljava/lang/String;

.field private mcc:S

.field private minorVersion:I

.field private mnc:S

.field private navigation:S

.field private orientation:B

.field private screenConfigPad1:S

.field private screenConfigPad2:S

.field private screenHeight:I

.field private screenLayout:S

.field private screenWidth:I

.field private sdkVersion:I

.field private size:J

.field private touchscreen:B

.field private uiMode:S


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCountry()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->country:Ljava/lang/String;

    return-object v0
.end method

.method public getDensity()I
    .locals 2

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->density:S

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public getInputFlags()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->inputFlags:S

    return v0
.end method

.method public getInputPad0()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->inputPad0:S

    return v0
.end method

.method public getKeyboard()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->keyboard:S

    return v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->language:Ljava/lang/String;

    return-object v0
.end method

.method public getMcc()I
    .locals 2

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->mcc:S

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public getMinorVersion()I
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->minorVersion:I

    return v0
.end method

.method public getMnc()I
    .locals 2

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->mnc:S

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public getNavigation()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->navigation:S

    return v0
.end method

.method public getOrientation()S
    .locals 1

    iget-byte v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->orientation:B

    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    return v0
.end method

.method public getScreenConfigPad1()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenConfigPad1:S

    return v0
.end method

.method public getScreenConfigPad2()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenConfigPad2:S

    return v0
.end method

.method public getScreenHeight()I
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenHeight:I

    return v0
.end method

.method public getScreenLayout()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenLayout:S

    return v0
.end method

.method public getScreenWidth()I
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenWidth:I

    return v0
.end method

.method public getSdkVersion()I
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->sdkVersion:I

    return v0
.end method

.method public getSize()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->size:J

    return-wide v0
.end method

.method public getTouchscreen()S
    .locals 1

    iget-byte v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->touchscreen:B

    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    return v0
.end method

.method public getUiMode()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->uiMode:S

    return v0
.end method

.method public setCountry(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->country:Ljava/lang/String;

    return-void
.end method

.method public setDensity(I)V
    .locals 0

    int-to-short p1, p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->density:S

    return-void
.end method

.method public setInputFlags(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->inputFlags:S

    return-void
.end method

.method public setInputPad0(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->inputPad0:S

    return-void
.end method

.method public setKeyboard(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->keyboard:S

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->language:Ljava/lang/String;

    return-void
.end method

.method public setMcc(I)V
    .locals 0

    int-to-short p1, p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->mcc:S

    return-void
.end method

.method public setMinorVersion(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->minorVersion:I

    return-void
.end method

.method public setMnc(I)V
    .locals 0

    int-to-short p1, p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->mnc:S

    return-void
.end method

.method public setNavigation(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->navigation:S

    return-void
.end method

.method public setOrientation(S)V
    .locals 0

    int-to-byte p1, p1

    iput-byte p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->orientation:B

    return-void
.end method

.method public setScreenConfigPad1(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenConfigPad1:S

    return-void
.end method

.method public setScreenConfigPad2(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenConfigPad2:S

    return-void
.end method

.method public setScreenHeight(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenHeight:I

    return-void
.end method

.method public setScreenLayout(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenLayout:S

    return-void
.end method

.method public setScreenWidth(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->screenWidth:I

    return-void
.end method

.method public setSdkVersion(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->sdkVersion:I

    return-void
.end method

.method public setSize(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->size:J

    return-void
.end method

.method public setTouchscreen(S)V
    .locals 0

    int-to-byte p1, p1

    iput-byte p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->touchscreen:B

    return-void
.end method

.method public setUiMode(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->uiMode:S

    return-void
.end method
