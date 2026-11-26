###### Class i7.c0 (i7.c0)
.class public final Li7/c0;
.super Lr7/c;

# interfaces
.implements Li7/x0;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr7/c<",
        "Li7/a$b;",
        ">;",
        "Li7/x0;"
    }
.end annotation


# static fields
.field public static final F:Lo7/b;

.field public static final G:Lr7/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr7/a<",
            "Li7/a$b;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final A:Ljava/util/HashMap;

.field public final B:Ljava/util/HashMap;

.field public final C:Lj7/e0;

.field public final D:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Li7/w0;",
            ">;"
        }
    .end annotation
.end field

.field public E:I

.field public final j:Li7/b0;

.field public k:Lcom/google/android/gms/internal/cast/i0;

.field public l:Z

.field public m:Z

.field public n:Lcom/google/android/gms/tasks/TaskCompletionSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/tasks/TaskCompletionSource<",
            "Li7/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public o:Lcom/google/android/gms/tasks/TaskCompletionSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/tasks/TaskCompletionSource<",
            "Lcom/google/android/gms/common/api/Status;",
            ">;"
        }
    .end annotation
.end field

.field public final p:Ljava/util/concurrent/atomic/AtomicLong;

.field public final q:Ljava/lang/Object;

.field public final r:Ljava/lang/Object;

.field public s:Lcom/google/android/gms/cast/ApplicationMetadata;

.field public t:Ljava/lang/String;

.field public u:D

.field public v:Z

.field public w:I

.field public x:I

.field public y:Lcom/google/android/gms/cast/zzar;

.field public final z:Lcom/google/android/gms/cast/CastDevice;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lo7/b;

    const-string v1, "CastClient"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Li7/c0;->F:Lo7/b;

    new-instance v0, Li7/v;

    invoke-direct {v0}, Lr7/a$a;-><init>()V

    new-instance v1, Lr7/a;

    const-string v2, "Cast.API_CXLESS"

    sget-object v3, Lo7/i;->a:Lr7/a$f;

    invoke-direct {v1, v2, v0, v3}, Lr7/a;-><init>(Ljava/lang/String;Lr7/a$a;Lr7/a$f;)V

    sput-object v1, Li7/c0;->G:Lr7/a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Li7/a$b;)V
    .registers 5

    sget-object v0, Li7/c0;->G:Lr7/a;

    sget-object v1, Lr7/c$a;->c:Lr7/c$a;

    invoke-direct {p0, p1, v0, p2, v1}, Lr7/c;-><init>(Landroid/content/Context;Lr7/a;Lr7/a$c;Lr7/c$a;)V

    new-instance p1, Li7/b0;

    invoke-direct {p1, p0}, Li7/b0;-><init>(Li7/c0;)V

    iput-object p1, p0, Li7/c0;->j:Li7/b0;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/c0;->q:Ljava/lang/Object;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/c0;->r:Ljava/lang/Object;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Lj$/util/DesugarCollections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Li7/c0;->D:Ljava/util/List;

    iget-object p1, p2, Li7/a$b;->c:Lj7/e0;

    iput-object p1, p0, Li7/c0;->C:Lj7/e0;

    iget-object p1, p2, Li7/a$b;->b:Lcom/google/android/gms/cast/CastDevice;

    iput-object p1, p0, Li7/c0;->z:Lcom/google/android/gms/cast/CastDevice;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Li7/c0;->A:Ljava/util/HashMap;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Li7/c0;->B:Ljava/util/HashMap;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v0, 0x0

    invoke-direct {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p1, p0, Li7/c0;->p:Ljava/util/concurrent/atomic/AtomicLong;

    const/4 p1, 0x1

    iput p1, p0, Li7/c0;->E:I

    invoke-virtual {p0}, Li7/c0;->j()V

    return-void
.end method

.method public static d(Li7/c0;JI)V
    .registers 6

    iget-object v0, p0, Li7/c0;->A:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Li7/c0;->A:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    iget-object p0, p0, Li7/c0;->A:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_36

    if-eqz p2, :cond_35

    const/4 p0, 0x0

    if-nez p3, :cond_1e

    invoke-virtual {p2, p0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void

    :cond_1e
    new-instance p1, Lcom/google/android/gms/common/api/Status;

    invoke-direct {p1, p3, p0}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    iget-object p0, p1, Lcom/google/android/gms/common/api/Status;->d:Landroid/app/PendingIntent;

    if-eqz p0, :cond_2d

    new-instance p0, Lr7/g;

    invoke-direct {p0, p1}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    goto :goto_32

    :cond_2d
    new-instance p0, Lr7/b;

    invoke-direct {p0, p1}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    :goto_32
    invoke-virtual {p2, p0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    :cond_35
    return-void

    :catchall_36
    move-exception p0

    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw p0
.end method

.method public static e(Li7/c0;I)V
    .registers 6

    iget-object v0, p0, Li7/c0;->r:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Li7/c0;->o:Lcom/google/android/gms/tasks/TaskCompletionSource;

    if-nez v1, :cond_b

    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_33

    :cond_b
    const/4 v2, 0x0

    if-nez p1, :cond_18

    new-instance p1, Lcom/google/android/gms/common/api/Status;

    const/4 v3, 0x0

    invoke-direct {p1, v3, v2}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    goto :goto_2f

    :cond_18
    new-instance v3, Lcom/google/android/gms/common/api/Status;

    invoke-direct {v3, p1, v2}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    iget-object p1, v3, Lcom/google/android/gms/common/api/Status;->d:Landroid/app/PendingIntent;

    if-eqz p1, :cond_27

    new-instance p1, Lr7/g;

    invoke-direct {p1, v3}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    goto :goto_2c

    :cond_27
    new-instance p1, Lr7/b;

    invoke-direct {p1, v3}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    :goto_2c
    invoke-virtual {v1, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    :goto_2f
    iput-object v2, p0, Li7/c0;->o:Lcom/google/android/gms/tasks/TaskCompletionSource;

    monitor-exit v0

    return-void

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_9

    throw p0
.end method

.method public static k(Li7/c0;)Landroid/os/Handler;
    .registers 3

    iget-object v0, p0, Li7/c0;->k:Lcom/google/android/gms/internal/cast/i0;

    if-nez v0, :cond_d

    new-instance v0, Lcom/google/android/gms/internal/cast/i0;

    iget-object v1, p0, Lr7/c;->f:Landroid/os/Looper;

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Li7/c0;->k:Lcom/google/android/gms/internal/cast/i0;

    :cond_d
    iget-object p0, p0, Li7/c0;->k:Lcom/google/android/gms/internal/cast/i0;

    return-object p0
.end method


# virtual methods
.method public final f(Lo7/g;)Lcom/google/android/gms/tasks/Task;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lo7/g;",
            ")",
            "Lcom/google/android/gms/tasks/Task<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lr7/c;->b(Lo7/g;)Lcom/google/android/gms/common/api/internal/h;

    move-result-object p1

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/h;->a:Lcom/google/android/gms/common/api/internal/h$a;

    const-string v0, "Key must not be null"

    invoke-static {p1, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lr7/c;->i:Lcom/google/android/gms/common/api/internal/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    const/16 v2, 0x20df

    invoke-virtual {v0, v1, v2, p0}, Lcom/google/android/gms/common/api/internal/e;->e(Lcom/google/android/gms/tasks/TaskCompletionSource;ILr7/c;)V

    new-instance v2, Lcom/google/android/gms/common/api/internal/w0;

    invoke-direct {v2, p1, v1}, Lcom/google/android/gms/common/api/internal/w0;-><init>(Lcom/google/android/gms/common/api/internal/h$a;Lcom/google/android/gms/tasks/TaskCompletionSource;)V

    iget-object p1, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    new-instance v3, Lcom/google/android/gms/common/api/internal/j0;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-direct {v3, v2, v0, p0}, Lcom/google/android/gms/common/api/internal/j0;-><init>(Lcom/google/android/gms/common/api/internal/g0;ILr7/c;)V

    const/16 v0, 0xd

    invoke-virtual {p1, v0, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    invoke-virtual {v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    return-object p1
.end method

.method public final g()V
    .registers 3

    iget v0, p0, Li7/c0;->E:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    const-string v1, "Not connected to device"

    invoke-static {v1, v0}, Lt7/g;->h(Ljava/lang/String;Z)V

    return-void
.end method

.method public final h()V
    .registers 4

    sget-object v0, Li7/c0;->F:Lo7/b;

    const-string v1, "removing all MessageReceivedCallbacks"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Li7/c0;->B:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_d
    iget-object v1, p0, Li7/c0;->B:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    monitor-exit v0

    return-void

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_14

    throw v1
.end method

.method public final i(I)V
    .registers 6

    iget-object v0, p0, Li7/c0;->q:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Li7/c0;->n:Lcom/google/android/gms/tasks/TaskCompletionSource;

    const/4 v2, 0x0

    if-eqz v1, :cond_22

    new-instance v3, Lcom/google/android/gms/common/api/Status;

    invoke-direct {v3, p1, v2}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    iget-object p1, v3, Lcom/google/android/gms/common/api/Status;->d:Landroid/app/PendingIntent;

    if-eqz p1, :cond_17

    new-instance p1, Lr7/g;

    invoke-direct {p1, v3}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    goto :goto_1c

    :cond_17
    new-instance p1, Lr7/b;

    invoke-direct {p1, v3}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    :goto_1c
    invoke-virtual {v1, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    goto :goto_22

    :catchall_20
    move-exception p1

    goto :goto_26

    :cond_22
    :goto_22
    iput-object v2, p0, Li7/c0;->n:Lcom/google/android/gms/tasks/TaskCompletionSource;

    monitor-exit v0

    return-void

    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_20

    throw p1
.end method

.method public final j()V
    .registers 3
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "device"
        }
    .end annotation

    const/16 v0, 0x800

    iget-object v1, p0, Li7/c0;->z:Lcom/google/android/gms/cast/CastDevice;

    invoke-virtual {v1, v0}, Lcom/google/android/gms/cast/CastDevice;->g(I)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_20

    :cond_b
    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Lcom/google/android/gms/cast/CastDevice;->g(I)Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/google/android/gms/cast/CastDevice;->g(I)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "Chromecast Audio"

    iget-object v1, v1, Lcom/google/android/gms/cast/CastDevice;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_20
    :goto_20
    return-void
.end method
