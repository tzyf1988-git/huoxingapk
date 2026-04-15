.class public Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "LibraryHeader.java"


# instance fields
.field private count:J


# direct methods
.method public constructor <init>(IIJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getCount()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;->count:J

    return-wide v0
.end method

.method public setCount(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;->count:J

    return-void
.end method
