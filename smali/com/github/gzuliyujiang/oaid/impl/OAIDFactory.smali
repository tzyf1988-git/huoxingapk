.class public final Lcom/github/gzuliyujiang/oaid/impl/OAIDFactory;
.super Ljava/lang/Object;
.source "OAIDFactory.java"


# static fields
.field private static ioaid:Lcom/github/gzuliyujiang/oaid/IOAID;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Landroid/content/Context;)Lcom/github/gzuliyujiang/oaid/IOAID;
    .locals 1

    if-eqz p0, :cond_0

    instance-of v0, p0, Landroid/app/Application;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :cond_0
    sget-object v0, Lcom/github/gzuliyujiang/oaid/impl/OAIDFactory;->ioaid:Lcom/github/gzuliyujiang/oaid/IOAID;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    invoke-static {p0}, Lcom/github/gzuliyujiang/oaid/impl/OAIDFactory;->createManufacturerImpl(Landroid/content/Context;)Lcom/github/gzuliyujiang/oaid/IOAID;

    move-result-object v0

    sput-object v0, Lcom/github/gzuliyujiang/oaid/impl/OAIDFactory;->ioaid:Lcom/github/gzuliyujiang/oaid/IOAID;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/github/gzuliyujiang/oaid/IOAID;->supported()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const v0, 0xbe5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/github/gzuliyujiang/oaid/impl/OAIDFactory;->ioaid:Lcom/github/gzuliyujiang/oaid/IOAID;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/github/gzuliyujiang/oaid/OAIDLog;->print(Ljava/lang/Object;)V

    sget-object p0, Lcom/github/gzuliyujiang/oaid/impl/OAIDFactory;->ioaid:Lcom/github/gzuliyujiang/oaid/IOAID;

    return-object p0

    :cond_2
    invoke-static {p0}, Lcom/github/gzuliyujiang/oaid/impl/OAIDFactory;->createUniversalImpl(Landroid/content/Context;)Lcom/github/gzuliyujiang/oaid/IOAID;

    move-result-object p0

    sput-object p0, Lcom/github/gzuliyujiang/oaid/impl/OAIDFactory;->ioaid:Lcom/github/gzuliyujiang/oaid/IOAID;

    return-object p0
.end method

.method private static createManufacturerImpl(Landroid/content/Context;)Lcom/github/gzuliyujiang/oaid/IOAID;
    .locals 2

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isLenovo()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isMotorola()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isMeizu()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/MeizuImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/MeizuImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_1
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isNubia()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/NubiaImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/NubiaImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_2
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isXiaomi()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isBlackShark()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isMiui()Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_2

    :cond_3
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isSamsung()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/SamsungImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/SamsungImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_4
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isVivo()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/VivoImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/VivoImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_5
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isASUS()Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/AsusImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/AsusImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_6
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isHonor()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isEmui()Z

    move-result v0

    if-nez v0, :cond_7

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/HonorImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/HonorImpl;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/github/gzuliyujiang/oaid/impl/HonorImpl;->supported()Z

    move-result v1

    if-eqz v1, :cond_7

    return-object v0

    :cond_7
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isHuawei()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isHonor()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isHarmonyOS()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isEmui()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isMagicUI()Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_1

    :cond_8
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isOppo()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isOnePlus()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_0

    :cond_9
    invoke-static {p0}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isCoolpad(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/CoolpadImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/CoolpadImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_a
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isCoosea()Z

    move-result v0

    if-eqz v0, :cond_b

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/CooseaImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/CooseaImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_b
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isFreeme()Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/FreemeImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/FreemeImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_c
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->is360OS()Z

    move-result v0

    if-eqz v0, :cond_d

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/QikuImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/QikuImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_d
    const/4 p0, 0x0

    return-object p0

    :cond_e
    :goto_0
    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/OppoImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/OppoImpl;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/github/gzuliyujiang/oaid/impl/OppoImpl;->supported()Z

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    :cond_f
    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/OppoExtImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/OppoExtImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_10
    :goto_1
    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/HuaweiImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/HuaweiImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_11
    :goto_2
    invoke-static {}, Lcom/github/gzuliyujiang/oaid/OAIDRom;->isMiuiGlobal()Z

    move-result v0

    if-eqz v0, :cond_12

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/GmsImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/GmsImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_12
    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/XiaomiImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/XiaomiImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :cond_13
    :goto_3
    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/LenovoImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/LenovoImpl;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static createUniversalImpl(Landroid/content/Context;)Lcom/github/gzuliyujiang/oaid/IOAID;
    .locals 2

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/MsaImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/MsaImpl;-><init>(Landroid/content/Context;)V

    invoke-interface {v0}, Lcom/github/gzuliyujiang/oaid/IOAID;->supported()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const v1, 0xbe6

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/github/gzuliyujiang/oaid/OAIDLog;->print(Ljava/lang/Object;)V

    return-object v0

    :cond_0
    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/GmsImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/GmsImpl;-><init>(Landroid/content/Context;)V

    invoke-interface {v0}, Lcom/github/gzuliyujiang/oaid/IOAID;->supported()Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const v1, 0xbe7

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/github/gzuliyujiang/oaid/OAIDLog;->print(Ljava/lang/Object;)V

    return-object v0

    :cond_1
    new-instance p0, Lcom/github/gzuliyujiang/oaid/impl/DefaultImpl;

    invoke-direct {p0}, Lcom/github/gzuliyujiang/oaid/impl/DefaultImpl;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xbe8

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/github/gzuliyujiang/oaid/OAIDLog;->print(Ljava/lang/Object;)V

    return-object p0
.end method

.method public static ofGms(Landroid/content/Context;)Lcom/github/gzuliyujiang/oaid/IOAID;
    .locals 1

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/GmsImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/GmsImpl;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static ofManufacturer(Landroid/content/Context;)Lcom/github/gzuliyujiang/oaid/IOAID;
    .locals 0

    invoke-static {p0}, Lcom/github/gzuliyujiang/oaid/impl/OAIDFactory;->createManufacturerImpl(Landroid/content/Context;)Lcom/github/gzuliyujiang/oaid/IOAID;

    move-result-object p0

    if-nez p0, :cond_0

    new-instance p0, Lcom/github/gzuliyujiang/oaid/impl/DefaultImpl;

    invoke-direct {p0}, Lcom/github/gzuliyujiang/oaid/impl/DefaultImpl;-><init>()V

    :cond_0
    return-object p0
.end method

.method public static ofMsa(Landroid/content/Context;)Lcom/github/gzuliyujiang/oaid/IOAID;
    .locals 1

    new-instance v0, Lcom/github/gzuliyujiang/oaid/impl/MsaImpl;

    invoke-direct {v0, p0}, Lcom/github/gzuliyujiang/oaid/impl/MsaImpl;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
