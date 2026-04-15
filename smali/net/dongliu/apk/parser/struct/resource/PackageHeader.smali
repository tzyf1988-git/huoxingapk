.class public Lnet/dongliu/apk/parser/struct/resource/PackageHeader;
.super Lnet/dongliu/apk/parser/struct/ChunkHeader;
.source "PackageHeader.java"


# instance fields
.field private id:J

.field private keyStrings:J

.field private lastPublicKey:J

.field private lastPublicType:J

.field private name:Ljava/lang/String;

.field private typeStrings:J


# direct methods
.method public constructor <init>(IIJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lnet/dongliu/apk/parser/struct/ChunkHeader;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public getId()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->id:J

    return-wide v0
.end method

.method public getKeyStrings()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->keyStrings:J

    return-wide v0
.end method

.method public getLastPublicKey()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->lastPublicKey:J

    return-wide v0
.end method

.method public getLastPublicType()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->lastPublicType:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeStrings()J
    .locals 2

    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->typeStrings:J

    return-wide v0
.end method

.method public setId(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->id:J

    return-void
.end method

.method public setKeyStrings(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->keyStrings:J

    return-void
.end method

.method public setLastPublicKey(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->lastPublicKey:J

    return-void
.end method

.method public setLastPublicType(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->lastPublicType:J

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->name:Ljava/lang/String;

    return-void
.end method

.method public setTypeStrings(J)V
    .locals 0

    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->typeStrings:J

    return-void
.end method
