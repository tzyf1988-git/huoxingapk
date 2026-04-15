.class public Lcom/huoxingbox/app/utils/ClassSearchUtil;
.super Ljava/lang/Object;
.source "ClassSearchUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0xd37

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huoxingbox/app/utils/ClassSearchUtil;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private findClassFromApk(Ljava/lang/String;)V
    .locals 8

    const v0, 0xd37

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0xd38

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0xd39

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcom/rong862/utils/ClassFilter;->getClassNameList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v3, "3386"

    invoke-static {v3}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huoxingbox/app/utils/Log;->d(Ljava/lang/Object;)V

    sget-object v3, Lcom/rong862/utils/XposedUtil;->CL:Ljava/lang/ClassLoader;

    invoke-static {v3, p1}, Lcom/rong862/utils/ClassFilter;->findDefaultClasses(Ljava/lang/ClassLoader;Ljava/util/List;)Lcom/rong862/utils/ClassFilter$Classes;

    move-result-object p1

    const-class v3, Landroid/graphics/Bitmap;

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/graphics/Bitmap;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const/4 v6, 0x1

    const/4 v7, 0x0

    aput-object v7, v5, v6

    invoke-virtual {p1, v3, v5}, Lcom/rong862/utils/ClassFilter$Classes;->filterByMethodMatchParameters(Ljava/lang/Class;[Ljava/lang/Class;)Lcom/rong862/utils/ClassFilter$Classes;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/rong862/utils/ClassFilter$Classes;->filterByMethodCountLess(I)Lcom/rong862/utils/ClassFilter$Classes;

    move-result-object p1

    invoke-virtual {p1}, Lcom/rong862/utils/ClassFilter$Classes;->firstOrNull()Ljava/lang/Class;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/rong862/utils/LogUtil;->log(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_1

    const-string p1, "3387"

    invoke-static {p1}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/rong862/utils/LogUtil;->error(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/rong862/utils/LogUtil;->log(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    const-string v2, "3303"

    invoke-static {v2}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcom/rong862/utils/ConfigUtil;->setString(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/rong862/utils/XposedUtil;->SP:Lcom/rong862/utils/ConfigUtil;

    const-string v1, "3185"

    invoke-static {v1}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/rong862/utils/XposedUtil;->VersionCode:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lcom/rong862/utils/ConfigUtil;->setString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "3388"

    invoke-static {p1}, Lv/m/p;->abcdstr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/rong862/utils/LogUtil;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huoxingbox/app/hook/PicHook;

    invoke-direct {p1}, Lcom/huoxingbox/app/hook/PicHook;-><init>()V

    invoke-virtual {p1}, Lcom/huoxingbox/app/hook/PicHook;->startHook()V
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const v2, 0xd3d

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/rong862/utils/LogUtil;->error(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    sget-object v0, Lcom/rong862/utils/XposedUtil;->apkPath:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huoxingbox/app/utils/ClassSearchUtil;->findClassFromApk(Ljava/lang/String;)V

    return-void
.end method
