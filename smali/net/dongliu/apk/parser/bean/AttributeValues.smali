.class public Lnet/dongliu/apk/parser/bean/AttributeValues;
.super Ljava/lang/Object;
.source "AttributeValues.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getConfigChanges(I)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    and-int/lit16 v1, p0, 0x1000

    if-eqz v1, :cond_0

    const p0, 0xdc1

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_0
    const/high16 v1, 0x40000000    # 2.0f

    and-int/2addr v1, p0

    if-eqz v1, :cond_1

    const p0, 0xdc2

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_1
    and-int/lit8 v1, p0, 0x10

    if-eqz v1, :cond_2

    const p0, 0xdc3

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_2
    and-int/lit8 v1, p0, 0x20

    if-eqz v1, :cond_3

    const p0, 0xdc4

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_3
    and-int/lit16 v1, p0, 0x2000

    if-eqz v1, :cond_4

    const p0, 0xdc5

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_4
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_5

    const p0, 0xdc6

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_5
    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_6

    const p0, 0xdc7

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_7

    const p0, 0xdc8

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    and-int/lit8 v1, p0, 0x40

    if-eqz v1, :cond_8

    const p0, 0xdc9

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_8
    and-int/lit16 v1, p0, 0x80

    if-eqz v1, :cond_9

    const p0, 0xdca

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_9
    and-int/lit16 v1, p0, 0x100

    if-eqz v1, :cond_a

    const p0, 0xdcb

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_a
    and-int/lit16 v1, p0, 0x400

    if-eqz v1, :cond_b

    const p0, 0xdcc

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_b
    and-int/lit16 v1, p0, 0x800

    if-eqz v1, :cond_c

    const p0, 0xdcd

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_c
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_d

    const p0, 0xdce

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_d
    and-int/lit16 p0, p0, 0x200

    if-eqz p0, :cond_e

    const p0, 0xdcf

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_e
    :goto_0
    const p0, 0xdd0

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lnet/dongliu/apk/parser/utils/Utils;->join(Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getInstallLocation(I)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xdd1

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const p0, 0xdd2

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const p0, 0xdd3

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const p0, 0xdd4

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getLaunchMode(I)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xdd5

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const p0, 0xdd6

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const p0, 0xdd7

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const p0, 0xdd8

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const p0, 0xdd9

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getProtectionLevel(I)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    and-int/lit8 v2, p0, 0x10

    if-eqz v2, :cond_0

    xor-int/lit8 p0, p0, 0x10

    const v2, 0xdda

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    and-int/lit8 v2, p0, 0x20

    if-eqz v2, :cond_1

    xor-int/lit8 p0, p0, 0x20

    const v2, 0xddb

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eqz p0, :cond_5

    const/4 v2, 0x1

    if-eq p0, v2, :cond_4

    const/4 v2, 0x2

    if-eq p0, v2, :cond_3

    if-eq p0, v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const v2, 0xddc

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const p0, 0xddd

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    const p0, 0xd0a

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    const p0, 0xdde

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    const p0, 0xddf

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    const p0, 0xdd0

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lnet/dongliu/apk/parser/utils/Utils;->join(Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getScreenOrientation(I)Ljava/lang/String;
    .locals 2

    packed-switch p0, :pswitch_data_0

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xde0

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    const p0, 0xde1

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1
    const p0, 0xde2

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    const p0, 0xde3

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_3
    const p0, 0xde4

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_4
    const p0, 0xde5

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_5
    const p0, 0xde6

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_6
    const p0, 0xde7

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_7
    const p0, 0xde8

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_8
    const p0, 0xde9

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_9
    const p0, 0xdea

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_a
    const p0, 0xdeb

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_b
    const p0, 0xdec

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_c
    const p0, 0xded

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_d
    const p0, 0xdee

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_e
    const p0, 0xdef

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_f
    const p0, 0xdf0    # 5.0E-42f

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getWindowSoftInputMode(I)Ljava/lang/String;
    .locals 5

    and-int/lit16 v0, p0, 0xf0

    and-int/lit8 p0, p0, 0xf

    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    if-eqz v0, :cond_3

    const/16 v3, 0x10

    if-eq v0, v3, :cond_2

    const/16 v3, 0x20

    if-eq v0, v3, :cond_1

    const/16 v3, 0x30

    if-eq v0, v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const v4, 0xdf1

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const v0, 0xdf2

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const v0, 0xdf3

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const v0, 0xdf4

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_0
    if-eqz p0, :cond_9

    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    if-eq p0, v2, :cond_7

    const/4 v0, 0x3

    if-eq p0, v0, :cond_6

    const/4 v0, 0x4

    if-eq p0, v0, :cond_5

    const/4 v0, 0x5

    if-eq p0, v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const v2, 0xdf5

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    const p0, 0xdf6

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5
    const p0, 0xdf7

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    const p0, 0xdf8

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_7
    const p0, 0xdf9

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_8
    const p0, 0xdfa

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_1
    const p0, 0xdd0

    invoke-static {p0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lnet/dongliu/apk/parser/utils/Utils;->join(Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
