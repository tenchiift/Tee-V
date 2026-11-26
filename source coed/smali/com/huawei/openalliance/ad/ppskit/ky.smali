###### Class com.huawei.openalliance.ad.ppskit.ky (com.huawei.openalliance.ad.ppskit.ky)
.class public Lcom/huawei/openalliance/ad/ppskit/ky;
.super Ljava/lang/Object;


# static fields
.field private static final a:I = 0xea60

.field private static final b:Ljava/lang/String; = "unbindTask"

.field private static final c:Ljava/lang/String; = "Monitor"


# instance fields
.field private d:Lcom/huawei/openalliance/ad/ppskit/ky$a;

.field private final e:Ljava/lang/String;

.field private f:I

.field private g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ky$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unbindTask"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->e:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->f:I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->g:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->d:Lcom/huawei/openalliance/ad/ppskit/ky$a;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ky;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ky;->d()V

    return-void
.end method

.method private c()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Monitor_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private d()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ky;->c()Ljava/lang/String;

    move-result-object v0

    const-string v1, "unbindService"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->d:Lcom/huawei/openalliance/ad/ppskit/ky$a;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ky$a;->d()V

    return-void
.end method


# virtual methods
.method public declared-synchronized a()V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->f:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->f:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ky;->c()Ljava/lang/String;

    move-result-object v0

    const-string v2, "inc count: %d"

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->f:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    monitor-exit p0

    return-void

    :catchall_22
    move-exception v0

    :try_start_23
    monitor-exit p0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw v0
.end method

.method public declared-synchronized b()V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->f:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->f:I

    const/4 v2, 0x0

    if-gez v0, :cond_f

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->f:I

    goto :goto_f

    :catchall_d
    move-exception v0

    goto :goto_35

    :cond_f
    :goto_f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ky;->c()Ljava/lang/String;

    move-result-object v0

    const-string v3, "dec count: %d"

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->f:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v4, v1, v2

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->f:I

    if-gtz v0, :cond_33

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ky$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ky$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ky;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ky;->e:Ljava/lang/String;

    const-wide/32 v2, 0xea60

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_d

    :cond_33
    monitor-exit p0

    return-void

    :goto_35
    :try_start_35
    monitor-exit p0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_d

    throw v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.ky.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ky$1)
.class Lcom/huawei/openalliance/ad/ppskit/ky$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/ky;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ky;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ky$1;->a:Lcom/huawei/openalliance/ad/ppskit/ky;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ky$1;->a:Lcom/huawei/openalliance/ad/ppskit/ky;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ky;->a(Lcom/huawei/openalliance/ad/ppskit/ky;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ky.a (com.huawei.openalliance.ad.ppskit.ky$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/ky$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract d()V
.end method
