.class public final synthetic Lcom/huoxingbox/app/dialog/GpsEditDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Lcom/huoxingbox/app/hook/MenuHook;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x705

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/huoxingbox/app/hook/MenuHook;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huoxingbox/app/dialog/GpsEditDialog$$ExternalSyntheticLambda0;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/huoxingbox/app/dialog/GpsEditDialog$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/huoxingbox/app/dialog/GpsEditDialog$$ExternalSyntheticLambda0;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/huoxingbox/app/dialog/GpsEditDialog$$ExternalSyntheticLambda0;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/huoxingbox/app/dialog/GpsEditDialog$$ExternalSyntheticLambda0;->f$4:Lcom/huoxingbox/app/hook/MenuHook;

    return-void
.end method


# virtual methods
.method public final native onClick(Landroid/content/DialogInterface;I)V
.end method
