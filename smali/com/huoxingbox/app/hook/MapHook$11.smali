.class Lcom/huoxingbox/app/hook/MapHook$11;
.super Lcom/google/gson/reflect/TypeToken;
.source "MapHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huoxingbox/app/hook/MapHook;->addGpsHistory(Lcom/huoxingbox/app/model/GpsMsg;)V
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
.field final synthetic this$0:Lcom/huoxingbox/app/hook/MapHook;


# direct methods
.method constructor <init>(Lcom/huoxingbox/app/hook/MapHook;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/huoxingbox/app/hook/MapHook$11;->this$0:Lcom/huoxingbox/app/hook/MapHook;

    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method
