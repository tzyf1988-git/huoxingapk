.class public Lnet/dongliu/apk/parser/struct/resource/TypeHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "TypeHeader.java"


# static fields
.field public static final NO_ENTRY:J = 0xffffffffL


# instance fields
.field private config:Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

.field private entriesStart:J

.field private entryCount:J

.field private id:S

.field private res0:S

.field private res1:I


# direct methods
.method public constructor <init>(IIJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getConfig()Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->config:Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

    return-object v0
.end method

.method public getEntriesStart()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->entriesStart:J

    return-wide v0
.end method

.method public getEntryCount()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->entryCount:J

    return-wide v0
.end method

.method public getId()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->id:S

    return v0
.end method

.method public getRes0()S
    .locals 1

    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->res0:S

    return v0
.end method

.method public getRes1()I
    .locals 1

    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->res1:I

    return v0
.end method

.method public setConfig(Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->config:Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

    return-void
.end method

.method public setEntriesStart(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->entriesStart:J

    return-void
.end method

.method public setEntryCount(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->entryCount:J

    return-void
.end method

.method public setId(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->id:S

    return-void
.end method

.method public setRes0(S)V
    .locals 0

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->res0:S

    return-void
.end method

.method public setRes1(I)V
    .locals 0

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->res1:I

    return-void
.end method
