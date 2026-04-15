.class public final enum Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;
.super Ljava/lang/Enum;
.source "DesensitizedUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/hutool/core/util/DesensitizedUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DesensitizedType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum ADDRESS:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum BANK_CARD:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum CAR_LICENSE:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum CHINESE_NAME:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum CLEAR_TO_EMPTY:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum CLEAR_TO_NULL:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum EMAIL:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum FIRST_MASK:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum FIXED_PHONE:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum ID_CARD:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum IPV4:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum IPV6:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum MOBILE_PHONE:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum PASSWORD:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

.field public static final enum USER_ID:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    new-instance v0, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v1, 0x802

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->USER_ID:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v1, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v2, 0x803

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->CHINESE_NAME:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v2, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v3, 0x804

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->ID_CARD:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v3, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v4, 0x805

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->FIXED_PHONE:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v4, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v5, 0x806

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->MOBILE_PHONE:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v5, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v6, 0x807

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->ADDRESS:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v6, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v7, 0x808

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->EMAIL:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v7, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v8, 0x809

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->PASSWORD:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v8, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v9, 0x80a

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->CAR_LICENSE:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v9, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v10, 0x80b

    invoke-static {v10}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x9

    invoke-direct {v9, v10, v11}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->BANK_CARD:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v10, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v11, 0x80c

    invoke-static {v11}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0xa

    invoke-direct {v10, v11, v12}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->IPV4:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v11, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v12, 0x80d

    invoke-static {v12}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0xb

    invoke-direct {v11, v12, v13}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->IPV6:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v12, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v13, 0x80e

    invoke-static {v13}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0xc

    invoke-direct {v12, v13, v14}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->FIRST_MASK:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v13, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v14, 0x80f

    invoke-static {v14}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v14

    const/16 v15, 0xd

    invoke-direct {v13, v14, v15}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->CLEAR_TO_NULL:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    new-instance v14, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    const v15, 0x810

    invoke-static {v15}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v0

    const/16 v0, 0xe

    invoke-direct {v14, v15, v0}, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->CLEAR_TO_EMPTY:Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    move-object/from16 v0, v16

    filled-new-array/range {v0 .. v14}, [Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->$VALUES:[Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;
    .locals 1

    const-class v0, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    return-object p0
.end method

.method public static values()[Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;
    .locals 3

    sget-object v0, Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->$VALUES:[Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    invoke-virtual {v0}, [Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/hutool/core/util/DesensitizedUtil$DesensitizedType;

    return-object v0
.end method
