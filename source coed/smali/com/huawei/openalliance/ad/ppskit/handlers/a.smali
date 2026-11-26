###### Class com.huawei.openalliance.ad.ppskit.handlers.a (com.huawei.openalliance.ad.ppskit.handlers.a)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/a;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

.field private static final b:[B


# instance fields
.field private final c:[B

.field private d:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

.field private e:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

.field private f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

.field private g:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private h:Landroid/content/Context;

.field private i:Lcom/huawei/openalliance/ad/ppskit/kl;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->b:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c:[B

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->h:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->i:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/handlers/a;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->h:Landroid/content/Context;

    return-object p0
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->b:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/handlers/a;)Lcom/huawei/openalliance/ad/ppskit/kl;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->i:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-object p0
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->d:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public a(Landroid/util/Pair;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c:[B

    monitor-enter v0

    :try_start_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->g:Landroid/util/Pair;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c:[B

    monitor-enter v0

    :try_start_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->e:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c:[B

    monitor-enter v0

    :try_start_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c:[B

    monitor-enter v0

    :try_start_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->d:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/a;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->e:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public d()Landroid/util/Pair;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->c:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->g:Landroid/util/Pair;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.handlers.a$1)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/a;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/a;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->a:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/a;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->f(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/util/Pair;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/a;)Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;-><init>(Landroid/content/Context;Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/a;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v2

    if-eqz v2, :cond_4a

    if-eqz v0, :cond_4a

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CellInfo;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CellInfo;-><init>()V

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CellInfo;->a(Landroid/util/Pair;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;->b()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Network;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/a;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/a;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;-><init>(Landroid/content/Context;Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/a$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)V

    return-void
.end method
