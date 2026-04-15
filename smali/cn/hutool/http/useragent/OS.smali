.class public Lcn/hutool/http/useragent/OS;
.super Lcn/hutool/http/useragent/UserAgentInfo;
.source "OS.java"


# static fields
.field public static final Unknown:Lcn/hutool/http/useragent/OS;

.field public static final oses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/hutool/http/useragent/OS;",
            ">;"
        }
    .end annotation
.end field

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private versionPattern:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 29

    new-instance v0, Lcn/hutool/http/useragent/OS;

    const v1, 0xa68

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcn/hutool/http/useragent/OS;->Unknown:Lcn/hutool/http/useragent/OS;

    new-instance v3, Lcn/hutool/http/useragent/OS;

    const v0, 0xacc

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xacd

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xace

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lcn/hutool/http/useragent/OS;

    const v0, 0xacf

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xad0

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xad1

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lcn/hutool/http/useragent/OS;

    const v0, 0xad2

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xad3

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xad4

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Lcn/hutool/http/useragent/OS;

    const v0, 0xad5

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xad6

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xad7

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v7, Lcn/hutool/http/useragent/OS;

    const v0, 0xad8

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xad9

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xada

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v8, Lcn/hutool/http/useragent/OS;

    const v0, 0xadb

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xadc

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xadd

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, Lcn/hutool/http/useragent/OS;

    const v0, 0xade

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xadf

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xae0

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v10, Lcn/hutool/http/useragent/OS;

    const v0, 0xae1

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xae2

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xae3

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v10, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lcn/hutool/http/useragent/OS;

    const v0, 0xae4

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xae5

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xae6

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Lcn/hutool/http/useragent/OS;

    const v0, 0xae7

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xae8

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v12, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v13, Lcn/hutool/http/useragent/OS;

    const v0, 0xae9

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xaea

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xaeb

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v13, v2, v0, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v14, Lcn/hutool/http/useragent/OS;

    const v0, 0xaec

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xaed

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v14, v1, v1, v0}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v15, Lcn/hutool/http/useragent/OS;

    const v0, 0xaee

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v2, 0xaef

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v1, v0, v2}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcn/hutool/http/useragent/OS;

    const v1, 0xaf0

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xaf1

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcn/hutool/http/useragent/OS;

    const v2, 0xaf2

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v16, v0

    const v0, 0xaf3

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v3

    const v3, 0xaf4

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v2, v0}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcn/hutool/http/useragent/OS;

    const v2, 0xa99

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0xaf5

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v18, v1

    const v1, 0xa9b

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcn/hutool/http/useragent/OS;

    const v2, 0xa9c

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0xaf6

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v19, v0

    const v0, 0xa9e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcn/hutool/http/useragent/OS;

    const v2, 0xaf7

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0xaf8

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v20, v1

    const v1, 0xaf9

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcn/hutool/http/useragent/OS;

    const v2, 0xafa

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0xafb

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v21, v0

    const v0, 0xafc

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcn/hutool/http/useragent/OS;

    const v2, 0xafd

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0xafe

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v22, v1

    const v1, 0xaff

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcn/hutool/http/useragent/OS;

    const v2, 0xb00

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0xb01

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v23, v0

    const v0, 0xb02

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcn/hutool/http/useragent/OS;

    const v2, 0xb03

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0xb04

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v24, v1

    const v1, 0xb05

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2, v3}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcn/hutool/http/useragent/OS;

    const v2, 0xb06

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0xb07

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcn/hutool/http/useragent/OS;

    const v3, 0xb08

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v25, v0

    const v0, 0xb09

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0, v0}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcn/hutool/http/useragent/OS;

    const v3, 0xb0a

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v26, v1

    const v1, 0xb0b

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1, v1}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcn/hutool/http/useragent/OS;

    const v3, 0xb0c

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v27, v0

    const v0, 0xb0d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0, v0}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v28, v1

    move-object/from16 v3, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v21

    move-object/from16 v21, v22

    move-object/from16 v22, v23

    move-object/from16 v23, v24

    move-object/from16 v24, v25

    move-object/from16 v25, v26

    move-object/from16 v26, v2

    filled-new-array/range {v3 .. v28}, [Lcn/hutool/http/useragent/OS;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/collection/CollUtil;->newArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lcn/hutool/http/useragent/OS;->oses:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/hutool/http/useragent/UserAgentInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p3, :cond_0

    const/4 p1, 0x2

    invoke-static {p3, p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p1

    iput-object p1, p0, Lcn/hutool/http/useragent/OS;->versionPattern:Ljava/util/regex/Pattern;

    :cond_0
    return-void
.end method

.method public static declared-synchronized addCustomOs(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-class v0, Lcn/hutool/http/useragent/OS;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcn/hutool/http/useragent/OS;->oses:Ljava/util/List;

    new-instance v2, Lcn/hutool/http/useragent/OS;

    invoke-direct {v2, p0, p1, p2}, Lcn/hutool/http/useragent/OS;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public getVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcn/hutool/http/useragent/OS;->isUnknown()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcn/hutool/http/useragent/OS;->versionPattern:Ljava/util/regex/Pattern;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0, p1}, Lcn/hutool/core/util/ReUtil;->getGroup1(Ljava/util/regex/Pattern;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
