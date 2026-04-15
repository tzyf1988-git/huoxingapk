.class Lcom/huoxingbox/app/dialog/GpsHistoryDialog$1;
.super Lcom/google/gson/reflect/TypeToken;
.source "GpsHistoryDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huoxingbox/app/dialog/GpsHistoryDialog;->getGpsList()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/reflect/TypeToken<",
        "Ljava/util/List<",
        "Lcom/huoxingbox/app/model/GpsMsg;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huoxingbox/app/dialog/GpsHistoryDialog;


# direct methods
.method constructor <init>(Lcom/huoxingbox/app/dialog/GpsHistoryDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/huoxingbox/app/dialog/GpsHistoryDialog$1;->this$0:Lcom/huoxingbox/app/dialog/GpsHistoryDialog;

    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method
