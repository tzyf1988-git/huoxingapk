.class public Lcom/rong862/utils/MultiprocessSharedPreferences;
.super Landroid/content/ContentProvider;
.source "MultiprocessSharedPreferences.java"

# interfaces
.implements Landroid/content/SharedPreferences;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rong862/utils/MultiprocessSharedPreferences$ReflectionUtil;,
        Lcom/rong862/utils/MultiprocessSharedPreferences$EditorImpl;,
        Lcom/rong862/utils/MultiprocessSharedPreferences$BundleCursor;
    }
.end annotation


# static fields
.field private static final APPLY:I = 0x8

.field private static AUTHORITY:Ljava/lang/String; = null

.field private static volatile AUTHORITY_URI:Landroid/net/Uri; = null

.field private static final COMMIT:I = 0x9

.field private static final CONTAINS:I = 0x7

.field private static final CONTENT:Ljava/lang/Object;

.field private static final GET_ALL:I = 0x1

.field private static final GET_BOOLEAN:I = 0x6

.field private static final GET_FLOAT:I = 0x5

.field private static final GET_INT:I = 0x3

.field private static final GET_LONG:I = 0x4

.field private static final GET_STRING:I = 0x2

.field private static final GET_STRING_SET:I = 0xc

.field private static final KEY:Ljava/lang/String;

.field private static final KEY_NAME:Ljava/lang/String;

.field private static final PATH_APPLY:Ljava/lang/String;

.field private static final PATH_COMMIT:Ljava/lang/String;

.field private static final PATH_CONTAINS:Ljava/lang/String;

.field private static final PATH_GET_ALL:Ljava/lang/String;

.field private static final PATH_GET_BOOLEAN:Ljava/lang/String;

.field private static final PATH_GET_FLOAT:Ljava/lang/String;

.field private static final PATH_GET_INT:Ljava/lang/String;

.field private static final PATH_GET_LONG:Ljava/lang/String;

.field private static final PATH_GET_STRING:Ljava/lang/String;

.field private static final PATH_GET_STRING_SET:Ljava/lang/String;

.field private static final PATH_REGISTER_ON_SHARED_PREFERENCE_CHANGE_LISTENER:Ljava/lang/String;

.field private static final PATH_UNREGISTER_ON_SHARED_PREFERENCE_CHANGE_LISTENER:Ljava/lang/String;

.field private static final PATH_WILDCARD:Ljava/lang/String;

.field private static final REGISTER_ON_SHARED_PREFERENCE_CHANGE_LISTENER:I = 0xa

.field private static final UNREGISTER_ON_SHARED_PREFERENCE_CHANGE_LISTENER:I = 0xb


# instance fields
.field private mContext:Landroid/content/Context;

.field private mIsSafeMode:Z

.field private mListeners:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mListenersCount:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mMode:I

.field private mName:Ljava/lang/String;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mUriMatcher:Landroid/content/UriMatcher;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/rong862/utils/MultiprocessSharedPreferences;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsSafeMode(Lcom/rong862/utils/MultiprocessSharedPreferences;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mIsSafeMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmListeners(Lcom/rong862/utils/MultiprocessSharedPreferences;)Ljava/util/WeakHashMap;
    .locals 0

    iget-object p0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListeners:Ljava/util/WeakHashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMode(Lcom/rong862/utils/MultiprocessSharedPreferences;)I
    .locals 0

    iget p0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mMode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmName(Lcom/rong862/utils/MultiprocessSharedPreferences;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckInitAuthority(Lcom/rong862/utils/MultiprocessSharedPreferences;Landroid/content/Context;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->checkInitAuthority(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misPackageManagerHasDiedException(Lcom/rong862/utils/MultiprocessSharedPreferences;Ljava/lang/Throwable;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->isPackageManagerHasDiedException(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misUnstableCountException(Lcom/rong862/utils/MultiprocessSharedPreferences;Ljava/lang/Throwable;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->isUnstableCountException(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetAUTHORITY_URI()Landroid/net/Uri;
    .locals 1

    sget-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY_URI:Landroid/net/Uri;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    const v0, 0xd

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->KEY:Ljava/lang/String;

    const v0, 0x50f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->KEY_NAME:Ljava/lang/String;

    const v0, 0xd6f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_APPLY:Ljava/lang/String;

    const v0, 0xd70

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_COMMIT:Ljava/lang/String;

    const v0, 0xd74

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_CONTAINS:Ljava/lang/String;

    const v0, 0xd75

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_GET_ALL:Ljava/lang/String;

    const v0, 0xd76

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_GET_BOOLEAN:Ljava/lang/String;

    const v0, 0xd77

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_GET_FLOAT:Ljava/lang/String;

    const v0, 0xd78

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_GET_INT:Ljava/lang/String;

    const v0, 0xd79

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_GET_LONG:Ljava/lang/String;

    const v0, 0xd7a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_GET_STRING:Ljava/lang/String;

    const v0, 0xd73

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_GET_STRING_SET:Ljava/lang/String;

    const v0, 0xd7b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_REGISTER_ON_SHARED_PREFERENCE_CHANGE_LISTENER:Ljava/lang/String;

    const v0, 0xd7c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_UNREGISTER_ON_SHARED_PREFERENCE_CHANGE_LISTENER:Ljava/lang/String;

    const v0, 0x8ca

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->PATH_WILDCARD:Ljava/lang/String;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->CONTENT:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    iput-object p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mName:Ljava/lang/String;

    iput p3, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mMode:I

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->isSafeMode(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mIsSafeMode:Z

    return-void
.end method

.method private checkInitAuthority(Landroid/content/Context;)Z
    .locals 6

    sget-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY_URI:Landroid/net/Uri;

    const/4 v1, 0x0

    if-nez v0, :cond_5

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY_URI:Landroid/net/Uri;

    if-nez v0, :cond_4

    sget-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    if-nez v0, :cond_3

    instance-of v0, p0, Landroid/content/ContentProvider;

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/rong862/utils/MultiprocessSharedPreferences$ReflectionUtil;->contentProvidermAuthority(Landroid/content/ContentProvider;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :cond_0
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {v0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_2
    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->isPackageManagerHasDiedException(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "3453"

    invoke-static {v1}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_3

    iget-object v0, p1, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    if-eqz v0, :cond_3

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    array-length v0, p1

    move v2, v1

    :goto_2
    if-ge v2, v0, :cond_3

    aget-object v3, p1, v2

    iget-object v4, v3, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    const-class v5, Lcom/rong862/utils/MultiprocessSharedPreferences;

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object p1, v3, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    sput-object p1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    goto :goto_3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "3454"

    invoke-static {v0}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    sput-object p1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY_URI:Landroid/net/Uri;

    :cond_4
    monitor-exit p0

    goto :goto_4

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :cond_5
    :goto_4
    sget-object p1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY_URI:Landroid/net/Uri;

    if-eqz p1, :cond_6

    const/4 v1, 0x1

    :cond_6
    return v1
.end method

.method private checkInitListenersCount()V
    .locals 1

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    :cond_0
    return-void
.end method

.method private getLastCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    move-object v1, v0

    move-object v0, p1

    move-object p1, v1

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    new-instance p1, Ljava/lang/Throwable;

    invoke-direct {p1}, Ljava/lang/Throwable;-><init>()V

    return-object p1

    :cond_1
    return-object v0
.end method

.method public static getSharedPreferences(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/SharedPreferences;
    .locals 1

    new-instance v0, Lcom/rong862/utils/MultiprocessSharedPreferences;

    invoke-direct {v0, p0, p1, p2}, Lcom/rong862/utils/MultiprocessSharedPreferences;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    return-object v0
.end method

.method private getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    .locals 1

    invoke-virtual {p0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    return-object p1
.end method

.method private getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget-boolean v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mIsSafeMode:Z

    const/4 v1, 0x0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->checkInitAuthority(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mName:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const v0, 0xd73

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    move-object p1, p3

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-object v4, v0

    goto :goto_0

    :cond_0
    move-object v4, v1

    :goto_0
    const/4 p1, 0x3

    new-array v6, p1, [Ljava/lang/String;

    iget p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mMode:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aput-object p1, v6, v0

    const/4 p1, 0x1

    aput-object p2, v6, p1

    if-nez p3, :cond_1

    move-object p1, v1

    goto :goto_1

    :cond_1
    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    const/4 p2, 0x2

    aput-object p1, v6, p2

    :try_start_0
    iget-object p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    move-object p1, v0

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->isPackageManagerHasDiedException(Ljava/lang/Throwable;)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->isUnstableCountException(Ljava/lang/Throwable;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_2

    :cond_2
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    :cond_3
    :goto_2
    move-object p1, v1

    :goto_3
    if-eqz p1, :cond_5

    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->getExtras()Landroid/os/Bundle;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_4

    :catch_2
    move-object p2, v1

    :goto_4
    if-eqz p2, :cond_4

    const v0, 0xd

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2}, Landroid/os/Bundle;->clear()V

    move-object v1, v0

    :cond_4
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_5
    if-nez v1, :cond_6

    goto :goto_5

    :cond_6
    move-object p3, v1

    :goto_5
    return-object p3
.end method

.method private isPackageManagerHasDiedException(Ljava/lang/Throwable;)Z
    .locals 2

    instance-of v0, p1, Ljava/lang/RuntimeException;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const v1, 0xd7f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getLastCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p1

    instance-of v0, p1, Landroid/os/DeadObjectException;

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const v0, 0xd80

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private isSafeMode(Landroid/content/Context;)Z
    .locals 1

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->isSafeMode()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->isPackageManagerHasDiedException(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    throw p1
.end method

.method private isUnstableCountException(Ljava/lang/Throwable;)Z
    .locals 2

    instance-of v0, p1, Ljava/lang/RuntimeException;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const v1, 0xd81

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getLastCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Ljava/lang/IllegalStateException;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private makeAction(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-class v0, Lcom/rong862/utils/MultiprocessSharedPreferences;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0xd82

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private notifyListeners(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-direct {p0, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->makeAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0x50f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const p1, 0xd

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public static setAuthority(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const v1, 0xd74

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p1, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const p2, 0xd83

    invoke-static {p2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public edit()Landroid/content/SharedPreferences$Editor;
    .locals 1

    new-instance v0, Lcom/rong862/utils/MultiprocessSharedPreferences$EditorImpl;

    invoke-direct {v0, p0}, Lcom/rong862/utils/MultiprocessSharedPreferences$EditorImpl;-><init>(Lcom/rong862/utils/MultiprocessSharedPreferences;)V

    return-object v0
.end method

.method public getAll()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    const v0, 0xd75

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :cond_0
    return-object v0
.end method

.method public getBoolean(Ljava/lang/String;Z)Z
    .locals 1

    const v0, 0xd76

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {p0, v0, p1, p2}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public getFloat(Ljava/lang/String;F)F
    .locals 1

    const v0, 0xd77

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-direct {p0, v0, p1, p2}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1
.end method

.method public getInt(Ljava/lang/String;I)I
    .locals 1

    const v0, 0xd78

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {p0, v0, p1, p2}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getLong(Ljava/lang/String;J)J
    .locals 1

    const v0, 0xd79

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-direct {p0, v0, p1, p2}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const v0, 0xd7a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const v0, 0xd73

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const v0, 0xd84

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const p2, 0xd85

    invoke-static {p2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onCreate()Z
    .locals 5

    invoke-virtual {p0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->checkInitAuthority(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    iput-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd86

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd87

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd88

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x3

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd89

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd8a

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x5

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd8b

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x6

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd8c

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x7

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd8d

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x8

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd8e

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x9

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd8f

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xa

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd90

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xb

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->AUTHORITY:Ljava/lang/String;

    const v2, 0xd91

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xc

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    return v3

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 5

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p3

    const/4 p5, 0x0

    invoke-interface {p3, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    aget-object v0, p4, p5

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    aget-object v2, p4, v1

    const/4 v3, 0x2

    aget-object p4, p4, v3

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    iget-object v4, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v4, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    const v4, 0xd

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_5

    :pswitch_1
    if-eqz p2, :cond_0

    new-instance p1, Ljava/util/HashSet;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p3, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-static {p2, v2, p1}, Lcom/rong862/utils/MultiprocessSharedPreferences$ReflectionUtil;->sharedPreferencesGetStringSet(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/util/HashSet;

    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    goto/16 :goto_5

    :pswitch_2
    invoke-direct {p0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->checkInitListenersCount()V

    iget-object p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    invoke-virtual {p1, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_1

    move p1, p5

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_1
    sub-int/2addr p1, v1

    iget-object p2, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    if-gtz p1, :cond_2

    invoke-virtual {p2, p3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    invoke-virtual {p1, p3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v1

    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto/16 :goto_5

    :cond_2
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    invoke-virtual {p2, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-nez p2, :cond_3

    move p2, p5

    goto :goto_2

    :cond_3
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :goto_2
    if-ne p1, p2, :cond_4

    move p5, v1

    :cond_4
    invoke-virtual {v3, v4, p5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto/16 :goto_5

    :pswitch_3
    invoke-direct {p0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->checkInitListenersCount()V

    iget-object p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    invoke-virtual {p1, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_5

    move p1, p5

    goto :goto_3

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_3
    add-int/2addr p1, v1

    iget-object p2, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    invoke-virtual {p2, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-nez p2, :cond_6

    move p2, p5

    goto :goto_4

    :cond_6
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :goto_4
    if-ne p1, p2, :cond_7

    move p5, v1

    :cond_7
    invoke-virtual {v3, v4, p5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_5

    :pswitch_4
    invoke-direct {p0, p3, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_5

    :pswitch_5
    invoke-direct {p0, p3, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p2

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_5

    :pswitch_6
    invoke-direct {p0, p3, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    goto :goto_5

    :pswitch_7
    invoke-direct {p0, p3, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p2

    invoke-interface {p1, v2, p2, p3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    invoke-virtual {v3, v4, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    goto :goto_5

    :pswitch_8
    invoke-direct {p0, p3, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_5

    :pswitch_9
    invoke-direct {p0, p3, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, v2, p4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :pswitch_a
    invoke-direct {p0, p3, v0}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    :goto_5
    new-instance p1, Lcom/rong862/utils/MultiprocessSharedPreferences$BundleCursor;

    invoke-direct {p1, v3}, Lcom/rong862/utils/MultiprocessSharedPreferences$BundleCursor;-><init>(Landroid/os/Bundle;)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListeners:Ljava/util/WeakHashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListeners:Ljava/util/WeakHashMap;

    :cond_0
    const-string v0, "3451"

    invoke-static {v0}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListeners:Ljava/util/WeakHashMap;

    sget-object v1, Lcom/rong862/utils/MultiprocessSharedPreferences;->CONTENT:Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mReceiver:Landroid/content/BroadcastReceiver;

    if-nez p1, :cond_1

    new-instance p1, Lcom/rong862/utils/MultiprocessSharedPreferences$1;

    invoke-direct {p1, p0}, Lcom/rong862/utils/MultiprocessSharedPreferences$1;-><init>(Lcom/rong862/utils/MultiprocessSharedPreferences;)V

    iput-object p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mReceiver:Landroid/content/BroadcastReceiver;

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/content/IntentFilter;

    iget-object v2, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mName:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/rong862/utils/MultiprocessSharedPreferences;->makeAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    const-string v0, "3452"

    invoke-static {v0}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v1}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListeners:Ljava/util/WeakHashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListeners:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Ljava/util/WeakHashMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 16

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aget-object v3, p4, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v0, v1, v3}, Lcom/rong862/utils/MultiprocessSharedPreferences;->getSystemSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    iget-object v4, v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mUriMatcher:Landroid/content/UriMatcher;

    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v4

    const/16 v5, 0x9

    const/16 v6, 0x8

    if-eq v4, v6, :cond_0

    if-eq v4, v5, :cond_0

    return v2

    :cond_0
    iget-object v7, v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    const/4 v8, 0x1

    if-eqz v7, :cond_1

    invoke-virtual {v7, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_1

    iget-object v7, v0, Lcom/rong862/utils/MultiprocessSharedPreferences;->mListenersCount:Ljava/util/HashMap;

    invoke-virtual {v7, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-lez v7, :cond_1

    move v7, v8

    goto :goto_0

    :cond_1
    move v7, v2

    :goto_0
    if-eqz v7, :cond_2

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v10

    goto :goto_1

    :cond_2
    const/4 v9, 0x0

    move-object v10, v9

    :goto_1
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    aget-object v11, p4, v8

    invoke-static {v11}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    if-eqz v7, :cond_3

    invoke-interface {v10}, Ljava/util/Map;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_3

    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    :cond_4
    invoke-virtual/range {p2 .. p2}, Landroid/content/ContentValues;->valueSet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_5
    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_f

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    instance-of v14, v12, Lcom/rong862/utils/MultiprocessSharedPreferences$EditorImpl;

    if-nez v14, :cond_8

    if-nez v12, :cond_6

    goto :goto_4

    :cond_6
    if-eqz v7, :cond_9

    invoke-interface {v10, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    invoke-interface {v10, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_9

    invoke-interface {v10, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_9

    :cond_7
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_8
    :goto_4
    invoke-interface {v3, v13}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    if-eqz v7, :cond_9

    invoke-interface {v10, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_9

    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_5
    instance-of v14, v12, Ljava/lang/String;

    if-eqz v14, :cond_a

    check-cast v12, Ljava/lang/String;

    invoke-interface {v3, v13, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    :cond_a
    instance-of v14, v12, Ljava/util/Set;

    if-eqz v14, :cond_b

    check-cast v12, Ljava/util/Set;

    invoke-static {v3, v13, v12}, Lcom/rong862/utils/MultiprocessSharedPreferences$ReflectionUtil;->editorPutStringSet(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    :cond_b
    instance-of v14, v12, Ljava/lang/Integer;

    if-eqz v14, :cond_c

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-interface {v3, v13, v12}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    :cond_c
    instance-of v14, v12, Ljava/lang/Long;

    if-eqz v14, :cond_d

    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    invoke-interface {v3, v13, v14, v15}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    :cond_d
    instance-of v14, v12, Ljava/lang/Float;

    if-eqz v14, :cond_e

    check-cast v12, Ljava/lang/Float;

    invoke-virtual {v12}, Ljava/lang/Float;->floatValue()F

    move-result v12

    invoke-interface {v3, v13, v12}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_3

    :cond_e
    instance-of v14, v12, Ljava/lang/Boolean;

    if-eqz v14, :cond_5

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    invoke-interface {v3, v13, v12}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_3

    :cond_f
    if-eqz v7, :cond_10

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_10

    goto :goto_6

    :cond_10
    if-eq v4, v6, :cond_12

    if-eq v4, v5, :cond_11

    goto :goto_7

    :cond_11
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-direct {v0, v1, v9}, Lcom/rong862/utils/MultiprocessSharedPreferences;->notifyListeners(Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_6

    :cond_12
    invoke-static {v3}, Lcom/rong862/utils/MultiprocessSharedPreferences$ReflectionUtil;->editorApply(Landroid/content/SharedPreferences$Editor;)V

    invoke-direct {v0, v1, v9}, Lcom/rong862/utils/MultiprocessSharedPreferences;->notifyListeners(Ljava/lang/String;Ljava/util/ArrayList;)V

    :goto_6
    move v2, v8

    :cond_13
    :goto_7
    invoke-virtual/range {p2 .. p2}, Landroid/content/ContentValues;->clear()V

    return v2
.end method
