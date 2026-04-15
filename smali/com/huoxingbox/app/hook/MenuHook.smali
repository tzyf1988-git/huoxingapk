.class public Lcom/huoxingbox/app/hook/MenuHook;
.super Ljava/lang/Object;
.source "MenuHook.java"


# static fields
.field private static final PIC_REQUEST_CODE:I = 0x12b

.field private static final TAG:Ljava/lang/String;

.field public static menuHook:Lcom/huoxingbox/app/hook/MenuHook;


# instance fields
.field public endTimeTextView:Landroid/widget/TextView;

.field public gpsMsg:Landroid/widget/TextView;

.field private mActivity:Landroid/app/Activity;

.field private picImageView:Landroid/widget/ImageView;

.field private picTextview:Landroid/widget/TextView;

.field public wifiText:Landroid/widget/TextView;


# direct methods
.method public static native synthetic $r8$lambda$3nE4hlg8-B75u9kRscrrnP2c1bg(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;Landroid/view/View;)V
.end method

.method public static native synthetic $r8$lambda$Ph7laMnZPYNa--2OORHAPpUE7Bw(Lcom/huoxingbox/app/hook/MenuHook;Landroid/view/View;)V
.end method

.method public static native synthetic $r8$lambda$SR1b9n5RqLoMSgoHis5lzL2fNKI(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;Landroid/view/View;)V
.end method

.method public static native synthetic $r8$lambda$WYuwE8LHFdJohRTJRmXy7h3u5AE(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;Landroid/view/View;)V
.end method

.method public static native synthetic $r8$lambda$dIalcA4vkKaib4L2TM5mz-7PQV4(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;Landroid/view/View;)V
.end method

.method public static native synthetic $r8$lambda$e7rqIGWYX4T1ismylPGKgKIMSSQ(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;Landroid/view/View;)V
.end method

.method public static native synthetic $r8$lambda$jW0v0wK58jU2YphBr3EZNiXzwdk(Lcom/huoxingbox/app/hook/MenuHook;Landroid/content/Context;Landroid/view/View;)V
.end method

.method static bridge native synthetic -$$Nest$fgetpicImageView(Lcom/huoxingbox/app/hook/MenuHook;)Landroid/widget/ImageView;
.end method

.method static bridge native synthetic -$$Nest$fgetpicTextview(Lcom/huoxingbox/app/hook/MenuHook;)Landroid/widget/TextView;
.end method

.method static bridge native synthetic -$$Nest$fputmActivity(Lcom/huoxingbox/app/hook/MenuHook;Landroid/app/Activity;)V
.end method

.method static bridge native synthetic -$$Nest$mgetPicPath(Lcom/huoxingbox/app/hook/MenuHook;Landroid/net/Uri;)Ljava/lang/String;
.end method

.method static constructor <clinit>()V
    .locals 2

    const v0, 0xcc2

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/hook/MenuHook;->TAG:Ljava/lang/String;

    const v0, 0x743

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native getMenuHook()Lcom/huoxingbox/app/hook/MenuHook;
.end method

.method private native getPicPath(Landroid/net/Uri;)Ljava/lang/String;
.end method

.method private native initGpsView(Landroid/content/Context;Landroid/view/View;)V
.end method

.method private native initPicView(Landroid/content/Context;Landroid/view/View;)V
.end method

.method private native initWaterView(Landroid/view/View;)V
.end method

.method private native initWifiView(Landroid/content/Context;Landroid/view/View;)V
.end method

.method private native synthetic lambda$initGpsView$1(Landroid/content/Context;Landroid/view/View;)V
.end method

.method private native synthetic lambda$initGpsView$2(Landroid/content/Context;Landroid/view/View;)V
.end method

.method private native synthetic lambda$initGpsView$3(Landroid/content/Context;Landroid/view/View;)V
.end method

.method static native synthetic lambda$initGpsView$4(Landroid/view/ViewGroup;Landroid/widget/CompoundButton;Z)V
.end method

.method private native synthetic lambda$initPicView$5(Landroid/view/View;)V
.end method

.method static native synthetic lambda$initPicView$6(Landroid/view/ViewGroup;Landroid/widget/CompoundButton;Z)V
.end method

.method static native synthetic lambda$initWaterView$11(Landroid/widget/CompoundButton;Z)V
.end method

.method static native synthetic lambda$initWaterView$12(Landroid/view/ViewGroup;Landroid/widget/CompoundButton;Z)V
.end method

.method static native synthetic lambda$initWifiView$10(Landroid/view/ViewGroup;Landroid/widget/CompoundButton;Z)V
.end method

.method private native synthetic lambda$initWifiView$7(Landroid/content/Context;Landroid/view/View;)V
.end method

.method private native synthetic lambda$initWifiView$8(Landroid/content/Context;Landroid/view/View;)V
.end method

.method private native synthetic lambda$initWifiView$9(Landroid/content/Context;Landroid/view/View;)V
.end method

.method static native synthetic lambda$settingDialog$0(Landroid/content/DialogInterface;I)V
.end method


# virtual methods
.method public native settingDialog(Landroid/content/Context;)V
.end method

.method public native startHook()V
.end method
