.class Lorg/intellij/lang/annotations/PrintFormatPattern;
.super Ljava/lang/Object;
.source "PrintFormat.java"


# static fields
.field private static final ARG_INDEX:Ljava/lang/String;

.field private static final CONVERSION:Ljava/lang/String;

.field private static final FLAGS:Ljava/lang/String;

.field private static final PRECISION:Ljava/lang/String;

.field static final PRINT_FORMAT:Ljava/lang/String;

.field private static final TEXT:Ljava/lang/String;

.field private static final WIDTH:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xe89

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/intellij/lang/annotations/PrintFormatPattern;->ARG_INDEX:Ljava/lang/String;

    const v0, 0xe8a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/intellij/lang/annotations/PrintFormatPattern;->CONVERSION:Ljava/lang/String;

    const v0, 0xe8b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/intellij/lang/annotations/PrintFormatPattern;->FLAGS:Ljava/lang/String;

    const v0, 0xe8c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/intellij/lang/annotations/PrintFormatPattern;->PRECISION:Ljava/lang/String;

    const v0, 0xe8d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/intellij/lang/annotations/PrintFormatPattern;->PRINT_FORMAT:Ljava/lang/String;

    const v0, 0xe8e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/intellij/lang/annotations/PrintFormatPattern;->TEXT:Ljava/lang/String;

    const v0, 0xe8f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/intellij/lang/annotations/PrintFormatPattern;->WIDTH:Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
