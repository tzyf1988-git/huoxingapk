.class public Lnet/dongliu/apk/parser/bean/ApkMeta;
.super Ljava/lang/Object;
.source "ApkMeta.java"


# instance fields
.field private anyDensity:Z

.field private glEsVersion:Lnet/dongliu/apk/parser/bean/GlEsVersion;

.field private icon:Ljava/lang/String;

.field private installLocation:Ljava/lang/String;

.field private label:Ljava/lang/String;

.field private largeScreens:Z

.field private maxSdkVersion:Ljava/lang/String;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private minSdkVersion:Ljava/lang/String;

.field private normalScreens:Z

.field private packageName:Ljava/lang/String;

.field private permissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/Permission;",
            ">;"
        }
    .end annotation
.end field

.field private smallScreens:Z

.field private targetSdkVersion:Ljava/lang/String;

.field private usesFeatures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/UseFeature;",
            ">;"
        }
    .end annotation
.end field

.field private usesPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private versionCode:Ljava/lang/Long;

.field private versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesPermissions:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesFeatures:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->permissions:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addPermission(Lnet/dongliu/apk/parser/bean/Permission;)V
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->permissions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addUseFeatures(Lnet/dongliu/apk/parser/bean/UseFeature;)V
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesFeatures:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addUsesPermission(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesPermissions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getGlEsVersion()Lnet/dongliu/apk/parser/bean/GlEsVersion;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->glEsVersion:Lnet/dongliu/apk/parser/bean/GlEsVersion;

    return-object v0
.end method

.method public getIcon()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->icon:Ljava/lang/String;

    return-object v0
.end method

.method public getInstallLocation()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->installLocation:Ljava/lang/String;

    return-object v0
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->label:Ljava/lang/String;

    return-object v0
.end method

.method public getMaxSdkVersion()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->maxSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getMinSdkVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->minSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->label:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getPermissions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/Permission;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->permissions:Ljava/util/List;

    return-object v0
.end method

.method public getTargetSdkVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->targetSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getUsesFeatures()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/UseFeature;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesFeatures:Ljava/util/List;

    return-object v0
.end method

.method public getUsesPermissions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesPermissions:Ljava/util/List;

    return-object v0
.end method

.method public getVersionCode()Ljava/lang/Long;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionCode:Ljava/lang/Long;

    return-object v0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public isAnyDensity()Z
    .locals 1

    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->anyDensity:Z

    return v0
.end method

.method public isLargeScreens()Z
    .locals 1

    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->largeScreens:Z

    return v0
.end method

.method public isNormalScreens()Z
    .locals 1

    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->normalScreens:Z

    return v0
.end method

.method public isSmallScreens()Z
    .locals 1

    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->smallScreens:Z

    return v0
.end method

.method public setAnyDensity(Z)V
    .locals 0

    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->anyDensity:Z

    return-void
.end method

.method public setGlEsVersion(Lnet/dongliu/apk/parser/bean/GlEsVersion;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->glEsVersion:Lnet/dongliu/apk/parser/bean/GlEsVersion;

    return-void
.end method

.method public setIcon(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->icon:Ljava/lang/String;

    return-void
.end method

.method public setInstallLocation(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->installLocation:Ljava/lang/String;

    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->label:Ljava/lang/String;

    return-void
.end method

.method public setLargeScreens(Z)V
    .locals 0

    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->largeScreens:Z

    return-void
.end method

.method public setMaxSdkVersion(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->maxSdkVersion:Ljava/lang/String;

    return-void
.end method

.method public setMinSdkVersion(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->minSdkVersion:Ljava/lang/String;

    return-void
.end method

.method public setNormalScreens(Z)V
    .locals 0

    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->normalScreens:Z

    return-void
.end method

.method public setPackageName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->packageName:Ljava/lang/String;

    return-void
.end method

.method public setSmallScreens(Z)V
    .locals 0

    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->smallScreens:Z

    return-void
.end method

.method public setTargetSdkVersion(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->targetSdkVersion:Ljava/lang/String;

    return-void
.end method

.method public setVersionCode(Ljava/lang/Long;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionCode:Ljava/lang/Long;

    return-void
.end method

.method public setVersionName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionName:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xdb6

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xdb7

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xdb8

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->icon:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xdb9

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xdba

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionCode:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xdbb

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->minSdkVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xdbc

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->targetSdkVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xdbd

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->maxSdkVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
