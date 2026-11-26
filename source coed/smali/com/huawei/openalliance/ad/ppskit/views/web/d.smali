###### Class com.huawei.openalliance.ad.ppskit.views.web.d (com.huawei.openalliance.ad.ppskit.views.web.d)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/d;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "PreloadWebViewMonitor"

.field private static final b:I = 0xea60

.field private static final c:Ljava/lang/String; = "PRELOAD_"


# instance fields
.field private final d:Ljava/lang/String;

.field private e:I

.field private f:Lcom/huawei/openalliance/ad/ppskit/views/web/d$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/d$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PRELOAD_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->d:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->e:I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->f:Lcom/huawei/openalliance/ad/ppskit/views/web/d$a;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/web/d;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->c()V

    return-void
.end method

.method private c()V
    .registers 3

    const-string v0, "PreloadWebViewMonitor"

    const-string v1, "unbindService"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->f:Lcom/huawei/openalliance/ad/ppskit/views/web/d$a;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/d$a;->a()V

    return-void
.end method


# virtual methods
.method public declared-synchronized a()V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->e:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->e:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->d:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    const-string v0, "PreloadWebViewMonitor"

    const-string v2, "inc count: %s"

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->e:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_20

    monitor-exit p0

    return-void

    :catchall_20
    move-exception v0

    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw v0
.end method

.method public declared-synchronized b()V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->e:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->e:I

    const/4 v2, 0x0

    if-gez v0, :cond_f

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->e:I

    goto :goto_f

    :catchall_d
    move-exception v0

    goto :goto_33

    :cond_f
    :goto_f
    const-string v0, "PreloadWebViewMonitor"

    const-string v3, "dec count: %s"

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->e:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v4, v1, v2

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->e:I

    if-gtz v0, :cond_31

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/d$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/d$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/d;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->d:Ljava/lang/String;

    const-wide/32 v2, 0xea60

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V
    :try_end_31
    .catchall {:try_start_1 .. :try_end_31} :catchall_d

    :cond_31
    monitor-exit p0

    return-void

    :goto_33
    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_d

    throw v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.d.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.web.d$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/d$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/web/d;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/d$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/d;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/d;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.d.a (com.huawei.openalliance.ad.ppskit.views.web.d$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/web/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method
