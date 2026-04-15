.class public Lcom/huoxingbox/app/km/exception/BusinessException;
.super Ljava/lang/Exception;
.source "BusinessException.java"


# instance fields
.field private final errorCode:Ljava/lang/String;

.field private final errorMessage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x75d

    invoke-static {v0}, Lv/m/p;->abcd65537(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huoxingbox/app/km/exception/BusinessException;->errorCode:Ljava/lang/String;

    iput-object p2, p0, Lcom/huoxingbox/app/km/exception/BusinessException;->errorMessage:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public native getErrorCode()Ljava/lang/String;
.end method

.method public native getErrorMessage()Ljava/lang/String;
.end method
