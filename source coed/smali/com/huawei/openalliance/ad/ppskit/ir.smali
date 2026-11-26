###### Class com.huawei.openalliance.ad.ppskit.ir (com.huawei.openalliance.ad.ppskit.ir)
.class public Lcom/huawei/openalliance/ad/ppskit/ir;
.super Landroid/os/FileObserver;


# static fields
.field private static final a:Ljava/lang/String; = "FileListener"


# instance fields
.field private b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/os/FileObserver;-><init>(Ljava/io/File;)V

    new-instance p1, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/os/FileObserver;-><init>(Ljava/lang/String;)V

    new-instance p1, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    return-void
.end method

.method private b(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-lez p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method private c(Ljava/lang/String;)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "FileListener"

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    new-array v4, v2, [Ljava/util/Map;

    aput-object v0, v4, v1

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v0, "setNotAccessed, accessMap = %s"

    invoke-static {v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    new-array v4, v2, [Ljava/util/Map;

    aput-object v0, v4, v1

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v0, "setAccessed, accessMap = %s"

    invoke-static {v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_49
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_4d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_49
.end method

.method private d(Ljava/lang/String;)V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    new-array v2, v1, [Ljava/util/Map;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    aput-object v0, v2, v3

    const-string v0, "FileListener"

    const-string v3, "setNotAccessed, accessMap = %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-le v0, v1, :cond_48

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_48
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4d
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Z
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ir;->b:Ljava/util/Map;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/util/Map;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v3

    const-string v0, "FileListener"

    const-string v2, "accessMap = %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1d
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ir;->b(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onEvent(ILjava/lang/String;)V
    .registers 7

    const/16 v0, 0x10

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "FileListener"

    if-eq p1, v0, :cond_20

    const/16 v0, 0x20

    if-eq p1, v0, :cond_d

    return-void

    :cond_d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_1c

    new-array p1, v2, [Ljava/lang/Object;

    aput-object p2, p1, v1

    const-string v0, "OPEN, path= %s"

    invoke-static {v3, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1c
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/ir;->c(Ljava/lang/String;)V

    return-void

    :cond_20
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_2f

    new-array p1, v2, [Ljava/lang/Object;

    aput-object p2, p1, v1

    const-string v0, "CLOSE_NOWRITE, path= %s"

    invoke-static {v3, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2f
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/ir;->d(Ljava/lang/String;)V

    return-void
.end method
