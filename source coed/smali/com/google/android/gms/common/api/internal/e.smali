###### Class com.google.android.gms.common.api.internal.e (com.google.android.gms.common.api.internal.e)
.class public final Lcom/google/android/gms/common/api/internal/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field public static final o:Lcom/google/android/gms/common/api/Status;

.field public static final p:Lcom/google/android/gms/common/api/Status;

.field public static final q:Ljava/lang/Object;

.field public static r:Lcom/google/android/gms/common/api/internal/e;
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "lock"
    .end annotation
.end field


# instance fields
.field public a:J

.field public b:Z

.field public c:Lcom/google/android/gms/common/internal/TelemetryData;

.field public d:Lv7/c;

.field public final e:Landroid/content/Context;

.field public final f:Lq7/c;

.field public final g:Lt7/r;

.field public final h:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final i:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final j:Lj$/util/concurrent/ConcurrentHashMap;

.field public final k:Lv/b;
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "lock"
    .end annotation
.end field

.field public final l:Lv/b;

.field public final m:Lf8/f;
    .annotation runtime Lorg/checkerframework/checker/initialization/qual/NotOnlyInitialized;
    .end annotation
.end field

.field public volatile n:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const-string v1, "Sign-out occurred while this API call was in progress."

    const/4 v2, 0x4

    invoke-direct {v0, v2, v1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/common/api/internal/e;->o:Lcom/google/android/gms/common/api/Status;

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const-string v1, "The user must be signed in to make this API call."

    invoke-direct {v0, v2, v1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/common/api/internal/e;->p:Lcom/google/android/gms/common/api/Status;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/common/api/internal/e;->q:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 9

    sget-object v0, Lq7/c;->d:Lq7/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v1, 0x2710

    iput-wide v1, p0, Lcom/google/android/gms/common/api/internal/e;->a:J

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/google/android/gms/common/api/internal/e;->b:Z

    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v2, Lj$/util/concurrent/ConcurrentHashMap;

    const/4 v4, 0x5

    const/high16 v5, 0x3f400000    # 0.75f

    invoke-direct {v2, v4, v5, v3}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    iput-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    new-instance v2, Lv/b;

    invoke-direct {v2, v1}, Lv/b;-><init>(I)V

    iput-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->k:Lv/b;

    new-instance v2, Lv/b;

    invoke-direct {v2, v1}, Lv/b;-><init>(I)V

    iput-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->l:Lv/b;

    iput-boolean v3, p0, Lcom/google/android/gms/common/api/internal/e;->n:Z

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    new-instance v2, Lf8/f;

    invoke-direct {v2, p2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    iput-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->f:Lq7/c;

    new-instance p2, Lt7/r;

    invoke-direct {p2}, Lt7/r;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/common/api/internal/e;->g:Lt7/r;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    sget-object p2, Lx7/a;->d:Ljava/lang/Boolean;

    if-nez p2, :cond_65

    invoke-static {}, Lx7/c;->a()Z

    move-result p2

    if-eqz p2, :cond_5e

    const-string p2, "android.hardware.type.automotive"

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5e

    goto :goto_5f

    :cond_5e
    const/4 v3, 0x0

    :goto_5f
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    sput-object p1, Lx7/a;->d:Ljava/lang/Boolean;

    :cond_65
    sget-object p1, Lx7/a;->d:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_6f

    iput-boolean v1, p0, Lcom/google/android/gms/common/api/internal/e;->n:Z

    :cond_6f
    const/4 p1, 0x6

    invoke-virtual {v2, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public static c(Lcom/google/android/gms/common/api/internal/a;Lcom/google/android/gms/common/ConnectionResult;)Lcom/google/android/gms/common/api/Status;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/internal/a<",
            "*>;",
            "Lcom/google/android/gms/common/ConnectionResult;",
            ")",
            "Lcom/google/android/gms/common/api/Status;"
        }
    .end annotation

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    iget-object p0, p0, Lcom/google/android/gms/common/api/internal/a;->b:Lr7/a;

    iget-object p0, p0, Lr7/a;->b:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x3f

    add-int/2addr v2, v3

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "API: "

    const-string v3, " is not available on this device. Connection failed with: "

    invoke-static {v4, v2, p0, v3, v1}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v1, 0x1

    iget-object v4, p1, Lcom/google/android/gms/common/ConnectionResult;->c:Landroid/app/PendingIntent;

    const/16 v2, 0x11

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/common/api/Status;-><init>(IILjava/lang/String;Landroid/app/PendingIntent;Lcom/google/android/gms/common/ConnectionResult;)V

    return-object v0
.end method

.method public static f(Landroid/content/Context;)Lcom/google/android/gms/common/api/internal/e;
    .registers 5

    sget-object v0, Lcom/google/android/gms/common/api/internal/e;->q:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/google/android/gms/common/api/internal/e;->r:Lcom/google/android/gms/common/api/internal/e;

    if-nez v1, :cond_1f

    invoke-static {}, Lt7/d;->a()Landroid/os/HandlerThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/common/api/internal/e;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v3, Lq7/c;->c:Ljava/lang/Object;

    invoke-direct {v2, p0, v1}, Lcom/google/android/gms/common/api/internal/e;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    sput-object v2, Lcom/google/android/gms/common/api/internal/e;->r:Lcom/google/android/gms/common/api/internal/e;

    goto :goto_1f

    :catchall_1d
    move-exception p0

    goto :goto_23

    :cond_1f
    :goto_1f
    sget-object p0, Lcom/google/android/gms/common/api/internal/e;->r:Lcom/google/android/gms/common/api/internal/e;

    monitor-exit v0

    return-object p0

    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_1d

    throw p0
.end method


# virtual methods
.method public final a()Z
    .registers 4

    iget-boolean v0, p0, Lcom/google/android/gms/common/api/internal/e;->b:Z

    if-eqz v0, :cond_5

    goto :goto_22

    :cond_5
    invoke-static {}, Lt7/h;->a()Lt7/h;

    move-result-object v0

    iget-object v0, v0, Lt7/h;->a:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    if-eqz v0, :cond_11

    iget-boolean v0, v0, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->b:Z

    if-eqz v0, :cond_22

    :cond_11
    const v0, 0xc1fa340

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/e;->g:Lt7/r;

    iget-object v1, v1, Lt7/r;->a:Landroid/util/SparseIntArray;

    const/4 v2, -0x1

    invoke-virtual {v1, v0, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    if-eq v0, v2, :cond_24

    if-nez v0, :cond_22

    goto :goto_24

    :cond_22
    :goto_22
    const/4 v0, 0x0

    return v0

    :cond_24
    :goto_24
    const/4 v0, 0x1

    return v0
.end method

.method public final b(Lcom/google/android/gms/common/ConnectionResult;I)Z
    .registers 11

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->f:Lq7/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    invoke-static {v1}, Ly7/a;->a(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_f

    goto :goto_54

    :cond_f
    iget v2, p1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    iget-object p1, p1, Lcom/google/android/gms/common/ConnectionResult;->c:Landroid/app/PendingIntent;

    const/4 v4, 0x1

    if-eqz v2, :cond_1a

    if-eqz p1, :cond_1a

    const/4 v5, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v5, 0x0

    :goto_1b
    const/high16 v6, 0x8000000

    if-eqz v5, :cond_20

    goto :goto_2f

    :cond_20
    const/4 p1, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lq7/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    if-nez v5, :cond_28

    goto :goto_2f

    :cond_28
    sget p1, Lg8/d;->a:I

    or-int/2addr p1, v6

    invoke-static {v1, v3, v5, p1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    :goto_2f
    if-eqz p1, :cond_54

    sget v5, Lcom/google/android/gms/common/api/GoogleApiActivity;->b:I

    new-instance v5, Landroid/content/Intent;

    const-class v7, Lcom/google/android/gms/common/api/GoogleApiActivity;

    invoke-direct {v5, v1, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v7, "pending_intent"

    invoke-virtual {v5, v7, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p1, "failing_client_id"

    invoke-virtual {v5, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "notify_manager"

    invoke-virtual {v5, p1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    sget p1, Lf8/e;->a:I

    or-int/2addr p1, v6

    invoke-static {v1, v3, v5, p1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Lq7/c;->g(Landroid/content/Context;ILandroid/app/PendingIntent;)V

    return v4

    :cond_54
    :goto_54
    return v3
.end method

.method public final d(Lr7/c;)Lcom/google/android/gms/common/api/internal/a0;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lr7/c<",
            "*>;)",
            "Lcom/google/android/gms/common/api/internal/a0<",
            "*>;"
        }
    .end annotation

    iget-object v0, p1, Lr7/c;->e:Lcom/google/android/gms/common/api/internal/a;

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/api/internal/a0;

    if-nez v2, :cond_14

    new-instance v2, Lcom/google/android/gms/common/api/internal/a0;

    invoke-direct {v2, p0, p1}, Lcom/google/android/gms/common/api/internal/a0;-><init>(Lcom/google/android/gms/common/api/internal/e;Lr7/c;)V

    invoke-virtual {v1, v0, v2}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    iget-object p1, v2, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {p1}, Lr7/a$e;->f()Z

    move-result p1

    if-eqz p1, :cond_21

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->l:Lv/b;

    invoke-virtual {p1, v0}, Lv/b;->add(Ljava/lang/Object;)Z

    :cond_21
    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/a0;->l()V

    return-object v2
.end method

.method public final e(Lcom/google/android/gms/tasks/TaskCompletionSource;ILr7/c;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/android/gms/tasks/TaskCompletionSource<",
            "TT;>;I",
            "Lr7/c;",
            ")V"
        }
    .end annotation

    if-eqz p2, :cond_78

    iget-object v3, p3, Lr7/c;->e:Lcom/google/android/gms/common/api/internal/a;

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/internal/e;->a()Z

    move-result p3

    const/4 v0, 0x0

    if-nez p3, :cond_d

    :goto_b
    move-object v1, p0

    goto :goto_64

    :cond_d
    invoke-static {}, Lt7/h;->a()Lt7/h;

    move-result-object p3

    iget-object p3, p3, Lt7/h;->a:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    const/4 v1, 0x1

    if-eqz p3, :cond_4a

    iget-boolean v2, p3, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->b:Z

    if-nez v2, :cond_1b

    goto :goto_b

    :cond_1b
    iget-boolean p3, p3, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->c:Z

    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v3}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/api/internal/a0;

    if-eqz v2, :cond_49

    iget-object v4, v2, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    instance-of v5, v4, Lt7/a;

    if-nez v5, :cond_2e

    goto :goto_b

    :cond_2e
    check-cast v4, Lt7/a;

    iget-object v5, v4, Lt7/a;->v:Lcom/google/android/gms/common/internal/zzj;

    if-eqz v5, :cond_49

    invoke-virtual {v4}, Lt7/a;->c()Z

    move-result v5

    if-nez v5, :cond_49

    invoke-static {v2, v4, p2}, Lcom/google/android/gms/common/api/internal/h0;->a(Lcom/google/android/gms/common/api/internal/a0;Lt7/a;I)Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;

    move-result-object p3

    if-nez p3, :cond_41

    goto :goto_b

    :cond_41
    iget v0, v2, Lcom/google/android/gms/common/api/internal/a0;->l:I

    add-int/2addr v0, v1

    iput v0, v2, Lcom/google/android/gms/common/api/internal/a0;->l:I

    iget-boolean v1, p3, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;->c:Z

    goto :goto_4a

    :cond_49
    move v1, p3

    :cond_4a
    :goto_4a
    new-instance v0, Lcom/google/android/gms/common/api/internal/h0;

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_55

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    goto :goto_56

    :cond_55
    move-wide v6, v4

    :goto_56
    if-eqz v1, :cond_5c

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    :cond_5c
    move-wide v1, v6

    move-wide v6, v4

    move-wide v4, v1

    move-object v1, p0

    move v2, p2

    invoke-direct/range {v0 .. v7}, Lcom/google/android/gms/common/api/internal/h0;-><init>(Lcom/google/android/gms/common/api/internal/e;ILcom/google/android/gms/common/api/internal/a;JJ)V

    :goto_64
    if-eqz v0, :cond_79

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    iget-object p2, v1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p3, Lcom/google/android/gms/common/api/internal/u;

    invoke-direct {p3, p2}, Lcom/google/android/gms/common/api/internal/u;-><init>(Lf8/f;)V

    invoke-virtual {p1, p3, v0}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Ljava/util/concurrent/Executor;Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void

    :cond_78
    move-object v1, p0

    :cond_79
    return-void
.end method

.method public final g(Lcom/google/android/gms/common/ConnectionResult;I)V
    .registers 6

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/common/api/internal/e;->b(Lcom/google/android/gms/common/ConnectionResult;I)Z

    move-result v0

    if-nez v0, :cond_11

    const/4 v0, 0x5

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-virtual {v2, v0, p2, v1, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_11
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 13

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    const-wide/32 v2, 0x493e0

    const/16 v4, 0x11

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    packed-switch v0, :pswitch_data_486

    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v1, 0x1f

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Unknown message id: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "GoogleApiManager"

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    :pswitch_27
    iput-boolean v5, p0, Lcom/google/android/gms/common/api/internal/e;->b:Z

    return v7

    :pswitch_2a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/common/api/internal/i0;

    iget-wide v2, p1, Lcom/google/android/gms/common/api/internal/i0;->c:J

    const-wide/16 v8, 0x0

    cmp-long v0, v2, v8

    if-nez v0, :cond_7c

    new-instance v0, Lcom/google/android/gms/common/internal/TelemetryData;

    iget v2, p1, Lcom/google/android/gms/common/api/internal/i0;->b:I

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/i0;->a:Lcom/google/android/gms/common/internal/MethodInvocation;

    new-array v3, v7, [Lcom/google/android/gms/common/internal/MethodInvocation;

    aput-object p1, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Lcom/google/android/gms/common/internal/TelemetryData;-><init>(ILjava/util/List;)V

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->d:Lv7/c;

    if-nez p1, :cond_5a

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    sget-object v2, Lt7/i;->b:Lt7/i;

    new-instance v3, Lv7/c;

    sget-object v4, Lv7/c;->j:Lr7/a;

    sget-object v6, Lr7/c$a;->c:Lr7/c$a;

    invoke-direct {v3, p1, v4, v2, v6}, Lr7/c;-><init>(Landroid/content/Context;Lr7/a;Lr7/a$c;Lr7/c$a;)V

    iput-object v3, p0, Lcom/google/android/gms/common/api/internal/e;->d:Lv7/c;

    :cond_5a
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->d:Lv7/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v2

    new-array v3, v7, [Lcom/google/android/gms/common/Feature;

    sget-object v4, Lf8/d;->a:Lcom/google/android/gms/common/Feature;

    aput-object v4, v3, v5

    iput-object v3, v2, Lcom/google/android/gms/common/api/internal/m$a;->c:[Lcom/google/android/gms/common/Feature;

    iput-boolean v5, v2, Lcom/google/android/gms/common/api/internal/m$a;->b:Z

    new-instance v3, Led/z;

    invoke-direct {v3, v0, v1}, Led/z;-><init>(Ljava/lang/Object;I)V

    iput-object v3, v2, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    return v7

    :cond_7c
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->c:Lcom/google/android/gms/common/internal/TelemetryData;

    if-eqz v0, :cond_f1

    iget-object v2, v0, Lcom/google/android/gms/common/internal/TelemetryData;->b:Ljava/util/List;

    iget v0, v0, Lcom/google/android/gms/common/internal/TelemetryData;->a:I

    iget v3, p1, Lcom/google/android/gms/common/api/internal/i0;->b:I

    if-ne v0, v3, :cond_a8

    if-eqz v2, :cond_93

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    iget v2, p1, Lcom/google/android/gms/common/api/internal/i0;->d:I

    if-lt v0, v2, :cond_93

    goto :goto_a8

    :cond_93
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->c:Lcom/google/android/gms/common/internal/TelemetryData;

    iget-object v1, p1, Lcom/google/android/gms/common/api/internal/i0;->a:Lcom/google/android/gms/common/internal/MethodInvocation;

    iget-object v2, v0, Lcom/google/android/gms/common/internal/TelemetryData;->b:Ljava/util/List;

    if-nez v2, :cond_a2

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/google/android/gms/common/internal/TelemetryData;->b:Ljava/util/List;

    :cond_a2
    iget-object v0, v0, Lcom/google/android/gms/common/internal/TelemetryData;->b:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f1

    :cond_a8
    :goto_a8
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->c:Lcom/google/android/gms/common/internal/TelemetryData;

    if-eqz v0, :cond_f1

    iget v2, v0, Lcom/google/android/gms/common/internal/TelemetryData;->a:I

    if-gtz v2, :cond_bb

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/internal/e;->a()Z

    move-result v2

    if-eqz v2, :cond_ef

    :cond_bb
    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->d:Lv7/c;

    if-nez v2, :cond_ce

    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    sget-object v3, Lt7/i;->b:Lt7/i;

    new-instance v8, Lv7/c;

    sget-object v9, Lv7/c;->j:Lr7/a;

    sget-object v10, Lr7/c$a;->c:Lr7/c$a;

    invoke-direct {v8, v2, v9, v3, v10}, Lr7/c;-><init>(Landroid/content/Context;Lr7/a;Lr7/a$c;Lr7/c$a;)V

    iput-object v8, p0, Lcom/google/android/gms/common/api/internal/e;->d:Lv7/c;

    :cond_ce
    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->d:Lv7/c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v3

    new-array v8, v7, [Lcom/google/android/gms/common/Feature;

    sget-object v9, Lf8/d;->a:Lcom/google/android/gms/common/Feature;

    aput-object v9, v8, v5

    iput-object v8, v3, Lcom/google/android/gms/common/api/internal/m$a;->c:[Lcom/google/android/gms/common/Feature;

    iput-boolean v5, v3, Lcom/google/android/gms/common/api/internal/m$a;->b:Z

    new-instance v5, Led/z;

    invoke-direct {v5, v0, v1}, Led/z;-><init>(Ljava/lang/Object;I)V

    iput-object v5, v3, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    invoke-virtual {v3}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    :cond_ef
    iput-object v6, p0, Lcom/google/android/gms/common/api/internal/e;->c:Lcom/google/android/gms/common/internal/TelemetryData;

    :cond_f1
    :goto_f1
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->c:Lcom/google/android/gms/common/internal/TelemetryData;

    if-nez v0, :cond_485

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p1, Lcom/google/android/gms/common/api/internal/i0;->a:Lcom/google/android/gms/common/internal/MethodInvocation;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/google/android/gms/common/internal/TelemetryData;

    iget v2, p1, Lcom/google/android/gms/common/api/internal/i0;->b:I

    invoke-direct {v1, v2, v0}, Lcom/google/android/gms/common/internal/TelemetryData;-><init>(ILjava/util/List;)V

    iput-object v1, p0, Lcom/google/android/gms/common/api/internal/e;->c:Lcom/google/android/gms/common/internal/TelemetryData;

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iget-wide v2, p1, Lcom/google/android/gms/common/api/internal/i0;->c:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return v7

    :pswitch_114
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->c:Lcom/google/android/gms/common/internal/TelemetryData;

    if-eqz p1, :cond_485

    iget v0, p1, Lcom/google/android/gms/common/internal/TelemetryData;->a:I

    if-gtz v0, :cond_122

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/internal/e;->a()Z

    move-result v0

    if-eqz v0, :cond_156

    :cond_122
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->d:Lv7/c;

    if-nez v0, :cond_135

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    sget-object v2, Lt7/i;->b:Lt7/i;

    new-instance v3, Lv7/c;

    sget-object v4, Lv7/c;->j:Lr7/a;

    sget-object v8, Lr7/c$a;->c:Lr7/c$a;

    invoke-direct {v3, v0, v4, v2, v8}, Lr7/c;-><init>(Landroid/content/Context;Lr7/a;Lr7/a$c;Lr7/c$a;)V

    iput-object v3, p0, Lcom/google/android/gms/common/api/internal/e;->d:Lv7/c;

    :cond_135
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->d:Lv7/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v2

    new-array v3, v7, [Lcom/google/android/gms/common/Feature;

    sget-object v4, Lf8/d;->a:Lcom/google/android/gms/common/Feature;

    aput-object v4, v3, v5

    iput-object v3, v2, Lcom/google/android/gms/common/api/internal/m$a;->c:[Lcom/google/android/gms/common/Feature;

    iput-boolean v5, v2, Lcom/google/android/gms/common/api/internal/m$a;->b:Z

    new-instance v3, Led/z;

    invoke-direct {v3, p1, v1}, Led/z;-><init>(Ljava/lang/Object;I)V

    iput-object v3, v2, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    :cond_156
    iput-object v6, p0, Lcom/google/android/gms/common/api/internal/e;->c:Lcom/google/android/gms/common/internal/TelemetryData;

    return v7

    :pswitch_159
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/common/api/internal/b0;

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lcom/google/android/gms/common/api/internal/b0;->a:Lcom/google/android/gms/common/api/internal/a;

    invoke-virtual {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_485

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lcom/google/android/gms/common/api/internal/b0;->a:Lcom/google/android/gms/common/api/internal/a;

    invoke-virtual {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/api/internal/a0;

    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/a0;->j:Ljava/util/ArrayList;

    iget-object v2, v0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v3, v0, Lcom/google/android/gms/common/api/internal/a0;->a:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_485

    iget-object v1, v2, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    const/16 v4, 0xf

    invoke-virtual {v1, v4, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v1, v2, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    const/16 v2, 0x10

    invoke-virtual {v1, v2, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/b0;->b:Lcom/google/android/gms/common/Feature;

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_19a
    :goto_19a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1c8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/common/api/internal/x0;

    instance-of v6, v4, Lcom/google/android/gms/common/api/internal/g0;

    if-eqz v6, :cond_19a

    move-object v6, v4

    check-cast v6, Lcom/google/android/gms/common/api/internal/g0;

    invoke-virtual {v6, v0}, Lcom/google/android/gms/common/api/internal/g0;->g(Lcom/google/android/gms/common/api/internal/a0;)[Lcom/google/android/gms/common/Feature;

    move-result-object v6

    if-eqz v6, :cond_19a

    array-length v8, v6

    const/4 v9, 0x0

    :goto_1b5
    if-ge v9, v8, :cond_19a

    aget-object v10, v6, v9

    invoke-static {v10, p1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1c5

    if-ltz v9, :cond_19a

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19a

    :cond_1c5
    add-int/lit8 v9, v9, 0x1

    goto :goto_1b5

    :cond_1c8
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_1cc
    if-ge v5, v0, :cond_485

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/api/internal/x0;

    invoke-virtual {v3, v2}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    new-instance v4, Lr7/j;

    invoke-direct {v4, p1}, Lr7/j;-><init>(Lcom/google/android/gms/common/Feature;)V

    invoke-virtual {v2, v4}, Lcom/google/android/gms/common/api/internal/x0;->b(Ljava/lang/Exception;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1cc

    :pswitch_1e2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/common/api/internal/b0;

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lcom/google/android/gms/common/api/internal/b0;->a:Lcom/google/android/gms/common/api/internal/a;

    invoke-virtual {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_485

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lcom/google/android/gms/common/api/internal/b0;->a:Lcom/google/android/gms/common/api/internal/a;

    invoke-virtual {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/api/internal/a0;

    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/a0;->j:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_204

    goto/16 :goto_485

    :cond_204
    iget-boolean p1, v0, Lcom/google/android/gms/common/api/internal/a0;->i:Z

    if-nez p1, :cond_485

    iget-object p1, v0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {p1}, Lr7/a$e;->m()Z

    move-result p1

    if-nez p1, :cond_214

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/a0;->l()V

    return v7

    :cond_214
    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/a0;->e()V

    return v7

    :pswitch_218
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/common/api/internal/s;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, v6}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_228

    throw v6

    :cond_228
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, v6}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/internal/a0;

    invoke-virtual {p1, v5}, Lcom/google/android/gms/common/api/internal/a0;->k(Z)Z

    throw v6

    :pswitch_234
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_485

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/internal/a0;

    invoke-virtual {p1, v7}, Lcom/google/android/gms/common/api/internal/a0;->k(Z)Z

    return v7

    :pswitch_24c
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_485

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/internal/a0;

    iget-object v0, p1, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v1}, Lt7/g;->a(Landroid/os/Handler;)V

    iget-boolean v1, p1, Lcom/google/android/gms/common/api/internal/a0;->i:Z

    if-eqz v1, :cond_485

    iget-object v2, p1, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    iget-object v3, p1, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v3, v3, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    if-eqz v1, :cond_27f

    const/16 v1, 0xb

    invoke-virtual {v3, v1, v2}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    const/16 v1, 0x9

    invoke-virtual {v3, v1, v2}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iput-boolean v5, p1, Lcom/google/android/gms/common/api/internal/a0;->i:Z

    :cond_27f
    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/e;->f:Lq7/c;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    sget v2, Lq7/d;->a:I

    invoke-virtual {v1, v2, v0}, Lq7/d;->b(ILandroid/content/Context;)I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_297

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const/16 v1, 0x15

    const-string v2, "Connection timed out waiting for Google Play services update to complete."

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    goto :goto_2a0

    :cond_297
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const/16 v1, 0x16

    const-string v2, "API failed to connect while resuming due to an unknown error."

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    :goto_2a0
    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/internal/a0;->c(Lcom/google/android/gms/common/api/Status;)V

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    const-string v0, "Timing out connection while resuming."

    invoke-interface {p1, v0}, Lr7/a$e;->a(Ljava/lang/String;)V

    return v7

    :pswitch_2ab
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->l:Lv/b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lv/b$a;

    invoke-direct {v0, p1}, Lv/b$a;-><init>(Lv/b;)V

    :cond_2b5
    :goto_2b5
    invoke-virtual {v0}, Lv/c;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2cf

    invoke-virtual {v0}, Lv/c;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/internal/a;

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/internal/a0;

    if-eqz p1, :cond_2b5

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/internal/a0;->o()V

    goto :goto_2b5

    :cond_2cf
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->l:Lv/b;

    invoke-virtual {p1}, Lv/b;->clear()V

    return v7

    :pswitch_2d5
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_485

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/internal/a0;

    iget-object v0, p1, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0}, Lt7/g;->a(Landroid/os/Handler;)V

    iget-boolean v0, p1, Lcom/google/android/gms/common/api/internal/a0;->i:Z

    if-eqz v0, :cond_485

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/internal/a0;->l()V

    return v7

    :pswitch_2f8
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lr7/c;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/e;->d(Lr7/c;)Lcom/google/android/gms/common/api/internal/a0;

    return v7

    :pswitch_300
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Landroid/app/Application;

    if-eqz p1, :cond_485

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Application;

    sget-object v0, Lcom/google/android/gms/common/api/internal/b;->e:Lcom/google/android/gms/common/api/internal/b;

    monitor-enter v0

    :try_start_315
    iget-boolean v1, v0, Lcom/google/android/gms/common/api/internal/b;->d:Z

    if-nez v1, :cond_324

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    iput-boolean v7, v0, Lcom/google/android/gms/common/api/internal/b;->d:Z

    goto :goto_324

    :catchall_322
    move-exception p1

    goto :goto_357

    :cond_324
    :goto_324
    monitor-exit v0
    :try_end_325
    .catchall {:try_start_315 .. :try_end_325} :catchall_322

    new-instance p1, Lcom/google/android/gms/common/api/internal/v;

    invoke-direct {p1, p0}, Lcom/google/android/gms/common/api/internal/v;-><init>(Lcom/google/android/gms/common/api/internal/e;)V

    invoke-virtual {v0, p1}, Lcom/google/android/gms/common/api/internal/b;->a(Lcom/google/android/gms/common/api/internal/v;)V

    iget-object p1, v0, Lcom/google/android/gms/common/api/internal/b;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/b;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_34e

    new-instance v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    invoke-static {v1}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    invoke-virtual {v0, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_34e

    iget v0, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v1, 0x64

    if-le v0, v1, :cond_34e

    invoke-virtual {p1, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_34e
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_485

    iput-wide v2, p0, Lcom/google/android/gms/common/api/internal/e;->a:J

    return v7

    :goto_357
    :try_start_357
    monitor-exit v0
    :try_end_358
    .catchall {:try_start_357 .. :try_end_358} :catchall_322

    throw p1

    :pswitch_359
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/common/ConnectionResult;

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_369
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/api/internal/a0;

    iget v3, v2, Lcom/google/android/gms/common/api/internal/a0;->g:I

    if-ne v3, v0, :cond_369

    move-object v6, v2

    :cond_37a
    if-eqz v6, :cond_3c4

    iget v0, p1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_3ba

    new-instance v0, Lcom/google/android/gms/common/api/Status;

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/e;->f:Lq7/c;

    iget v2, p1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lq7/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {v2}, Lcom/google/android/gms/common/ConnectionResult;->f(I)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Lcom/google/android/gms/common/ConnectionResult;->d:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x45

    add-int/2addr v2, v3

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "Error resolution was canceled by the user, original error message: "

    const-string v3, ": "

    invoke-static {v5, v2, v1, v3, p1}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v4, p1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    invoke-virtual {v6, v0}, Lcom/google/android/gms/common/api/internal/a0;->c(Lcom/google/android/gms/common/api/Status;)V

    return v7

    :cond_3ba
    iget-object v0, v6, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-static {v0, p1}, Lcom/google/android/gms/common/api/internal/e;->c(Lcom/google/android/gms/common/api/internal/a;Lcom/google/android/gms/common/ConnectionResult;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {v6, p1}, Lcom/google/android/gms/common/api/internal/a0;->c(Lcom/google/android/gms/common/api/Status;)V

    return v7

    :cond_3c4
    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v1, 0x4c

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Could not find API instance "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " while trying to fail enqueued calls."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    const-string v1, "GoogleApiManager"

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v7

    :pswitch_3e7
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/common/api/internal/j0;

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v1, p1, Lcom/google/android/gms/common/api/internal/j0;->c:Lr7/c;

    iget-object v1, v1, Lr7/c;->e:Lcom/google/android/gms/common/api/internal/a;

    invoke-virtual {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/api/internal/a0;

    if-nez v0, :cond_3ff

    iget-object v0, p1, Lcom/google/android/gms/common/api/internal/j0;->c:Lr7/c;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/internal/e;->d(Lr7/c;)Lcom/google/android/gms/common/api/internal/a0;

    move-result-object v0

    :cond_3ff
    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v1}, Lr7/a$e;->f()Z

    move-result v1

    if-eqz v1, :cond_41c

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/e;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget v2, p1, Lcom/google/android/gms/common/api/internal/j0;->b:I

    if-eq v1, v2, :cond_41c

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/j0;->a:Lcom/google/android/gms/common/api/internal/g0;

    sget-object v1, Lcom/google/android/gms/common/api/internal/e;->o:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p1, v1}, Lcom/google/android/gms/common/api/internal/x0;->a(Lcom/google/android/gms/common/api/Status;)V

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/a0;->o()V

    return v7

    :cond_41c
    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/j0;->a:Lcom/google/android/gms/common/api/internal/g0;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/common/api/internal/a0;->m(Lcom/google/android/gms/common/api/internal/g0;)V

    return v7

    :pswitch_422
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_42c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_485

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/api/internal/a0;

    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v1}, Lt7/g;->a(Landroid/os/Handler;)V

    iput-object v6, v0, Lcom/google/android/gms/common/api/internal/a0;->k:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/a0;->l()V

    goto :goto_42c

    :pswitch_445
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/common/api/internal/y0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v6

    :pswitch_44d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eq v7, p1, :cond_458

    goto :goto_45a

    :cond_458
    const-wide/16 v2, 0x2710

    :goto_45a
    iput-wide v2, p0, Lcom/google/android/gms/common/api/internal/e;->a:J

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lj$/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_46d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_485

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/common/api/internal/a;

    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-virtual {v2, v0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    iget-wide v3, p0, Lcom/google/android/gms/common/api/internal/e;->a:J

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_46d

    :cond_485
    :goto_485
    return v7

    :pswitch_data_486
    .packed-switch 0x1
        :pswitch_44d
        :pswitch_445
        :pswitch_422
        :pswitch_3e7
        :pswitch_359
        :pswitch_300
        :pswitch_2f8
        :pswitch_3e7
        :pswitch_2d5
        :pswitch_2ab
        :pswitch_24c
        :pswitch_234
        :pswitch_3e7
        :pswitch_218
        :pswitch_1e2
        :pswitch_159
        :pswitch_114
        :pswitch_2a
        :pswitch_27
    .end packed-switch
.end method

###### Class com.google.android.gms.common.api.internal.u (com.google.android.gms.common.api.internal.u)
.class public final synthetic Lcom/google/android/gms/common/api/internal/u;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;


# instance fields
.field public final synthetic a:Landroid/os/Handler;


# direct methods
.method public synthetic constructor <init>(Lf8/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/u;->a:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/u;->a:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
