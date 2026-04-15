.class public Lcom/huoxingbox/app/hook/WifiHook;
.super Ljava/lang/Object;
.source "WifiHook.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xcf6

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/hook/WifiHook;->TAG:Ljava/lang/String;

    const v0, 0x74d

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public native startHook()V
.end method
