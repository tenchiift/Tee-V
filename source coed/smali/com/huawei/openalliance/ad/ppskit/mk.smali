###### Class com.huawei.openalliance.ad.ppskit.mk (com.huawei.openalliance.ad.ppskit.mk)
.class public Lcom/huawei/openalliance/ad/ppskit/mk;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "CacheConfig"

.field private static final b:Ljava/lang/String; = "diskcache"


# instance fields
.field private c:Ljava/io/File;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v3, "pps"

    const-string v4, "diskcache"

    invoke-static {v1, v2, v3, v2, v4}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mk;->c:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_36

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mk;->c:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-nez p1, :cond_36

    const-string p1, "CacheConfig"

    const-string v0, "Create cache dir failed"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_36
    return-void
.end method


# virtual methods
.method public a()Ljava/io/File;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mk;->c:Ljava/io/File;

    return-object v0
.end method
