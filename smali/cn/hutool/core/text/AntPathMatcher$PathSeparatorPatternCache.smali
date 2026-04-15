.class Lcn/hutool/core/text/AntPathMatcher$PathSeparatorPatternCache;
.super Ljava/lang/Object;
.source "AntPathMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/hutool/core/text/AntPathMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PathSeparatorPatternCache"
.end annotation


# instance fields
.field private final endsOnDoubleWildCard:Ljava/lang/String;

.field private final endsOnWildCard:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0xc1

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/hutool/core/text/AntPathMatcher$PathSeparatorPatternCache;->endsOnWildCard:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const v0, 0x584

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/hutool/core/text/AntPathMatcher$PathSeparatorPatternCache;->endsOnDoubleWildCard:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getEndsOnDoubleWildCard()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/text/AntPathMatcher$PathSeparatorPatternCache;->endsOnDoubleWildCard:Ljava/lang/String;

    return-object v0
.end method

.method public getEndsOnWildCard()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcn/hutool/core/text/AntPathMatcher$PathSeparatorPatternCache;->endsOnWildCard:Ljava/lang/String;

    return-object v0
.end method
