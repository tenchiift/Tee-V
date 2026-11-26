###### Class t7.a (t7.a)
.class public abstract Lt7/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/os/IInterface;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final x:[Lcom/google/android/gms/common/Feature;


# instance fields
.field public volatile a:Ljava/lang/String;

.field public b:Lt7/s0;

.field public final c:Landroid/content/Context;

.field public final d:Landroid/os/Looper;

.field public final e:Lt7/d;

.field public final f:Lt7/d0;

.field public final g:Ljava/lang/Object;

.field public final h:Ljava/lang/Object;

.field public i:Lt7/e;
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "mServiceBrokerLock"
    .end annotation
.end field

.field public j:Lt7/a$c;

.field public k:Landroid/os/IInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation

    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field public final l:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lt7/e0<",
            "*>;>;"
        }
    .end annotation
.end field

.field public m:Lt7/g0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt7/g0;"
        }
    .end annotation

    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field public n:I
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "mLock"
    .end annotation
.end field

.field public final o:Lt7/a$a;

.field public final p:Lt7/a$b;

.field public final q:I

.field public final r:Ljava/lang/String;

.field public volatile s:Ljava/lang/String;

.field public t:Lcom/google/android/gms/common/ConnectionResult;

.field public u:Z

.field public volatile v:Lcom/google/android/gms/common/internal/zzj;

.field public final w:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/google/android/gms/common/Feature;

    sput-object v0, Lt7/a;->x:[Lcom/google/android/gms/common/Feature;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lt7/q0;ILt7/p;Lt7/q;Ljava/lang/String;)V
    .registers 10

    sget-object v0, Lq7/c;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lt7/a;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lt7/a;->g:Ljava/lang/Object;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lt7/a;->h:Ljava/lang/Object;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lt7/a;->l:Ljava/util/ArrayList;

    const/4 v1, 0x1

    iput v1, p0, Lt7/a;->n:I

    iput-object v0, p0, Lt7/a;->t:Lcom/google/android/gms/common/ConnectionResult;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lt7/a;->u:Z

    iput-object v0, p0, Lt7/a;->v:Lcom/google/android/gms/common/internal/zzj;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    const-string v0, "Context must not be null"

    invoke-static {p1, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lt7/a;->c:Landroid/content/Context;

    const-string p1, "Looper must not be null"

    invoke-static {p2, p1}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lt7/a;->d:Landroid/os/Looper;

    const-string p1, "Supervisor must not be null"

    invoke-static {p3, p1}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p3, p0, Lt7/a;->e:Lt7/d;

    new-instance p1, Lt7/d0;

    invoke-direct {p1, p0, p2}, Lt7/d0;-><init>(Lt7/a;Landroid/os/Looper;)V

    iput-object p1, p0, Lt7/a;->f:Lt7/d0;

    iput p4, p0, Lt7/a;->q:I

    iput-object p5, p0, Lt7/a;->o:Lt7/a$a;

    iput-object p6, p0, Lt7/a;->p:Lt7/a$b;

    iput-object p7, p0, Lt7/a;->r:Ljava/lang/String;

    return-void
.end method

.method public static bridge synthetic C(Lt7/a;)V
    .registers 4

    iget-object v0, p0, Lt7/a;->g:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lt7/a;->n:I

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_21

    const/4 v0, 0x3

    if-ne v1, v0, :cond_e

    const/4 v0, 0x1

    iput-boolean v0, p0, Lt7/a;->u:Z

    const/4 v0, 0x5

    goto :goto_f

    :cond_e
    const/4 v0, 0x4

    :goto_f
    iget-object v1, p0, Lt7/a;->f:Lt7/d0;

    iget-object p0, p0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    const/16 v2, 0x10

    invoke-virtual {v1, v0, p0, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_21
    move-exception p0

    :try_start_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw p0
.end method

.method public static bridge synthetic D(Lt7/a;IILandroid/os/IInterface;)Z
    .registers 6

    iget-object v0, p0, Lt7/a;->g:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lt7/a;->n:I

    if-eq v1, p1, :cond_c

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    :cond_c
    invoke-virtual {p0, p2, p3}, Lt7/a;->E(ILandroid/os/IInterface;)V

    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method


# virtual methods
.method public A(ILandroid/os/IBinder;Landroid/os/Bundle;I)V
    .registers 6

    new-instance v0, Lt7/h0;

    invoke-direct {v0, p0, p1, p2, p3}, Lt7/h0;-><init>(Lt7/a;ILandroid/os/IBinder;Landroid/os/Bundle;)V

    const/4 p1, 0x1

    const/4 p2, -0x1

    iget-object p3, p0, Lt7/a;->f:Lt7/d0;

    invoke-virtual {p3, p1, p4, p2, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public B()Z
    .registers 2

    instance-of v0, p0, Lo7/a0;

    return v0
.end method

.method public final E(ILandroid/os/IInterface;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    const-string v0, " on com.google.android.gms"

    const-string v1, " on com.google.android.gms"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x4

    if-eq p1, v4, :cond_b

    const/4 v5, 0x0

    goto :goto_c

    :cond_b
    const/4 v5, 0x1

    :goto_c
    if-nez p2, :cond_f

    goto :goto_10

    :cond_f
    const/4 v2, 0x1

    :goto_10
    if-ne v5, v2, :cond_16a

    iget-object v2, p0, Lt7/a;->g:Ljava/lang/Object;

    monitor-enter v2

    :try_start_15
    iput p1, p0, Lt7/a;->n:I

    iput-object p2, p0, Lt7/a;->k:Landroid/os/IInterface;

    const/4 v5, 0x0

    if-eq p1, v3, :cond_142

    const/4 v3, 0x2

    if-eq p1, v3, :cond_31

    const/4 v3, 0x3

    if-eq p1, v3, :cond_31

    if-eq p1, v4, :cond_26

    goto/16 :goto_166

    :cond_26
    invoke-static {p2}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    goto/16 :goto_166

    :catchall_2e
    move-exception p1

    goto/16 :goto_168

    :cond_31
    iget-object p1, p0, Lt7/a;->m:Lt7/g0;

    if-eqz p1, :cond_88

    iget-object p2, p0, Lt7/a;->b:Lt7/s0;

    if-eqz p2, :cond_88

    const-string v3, "GmsClient"

    iget-object p2, p2, Lt7/s0;->a:Ljava/lang/String;

    const-string v4, "com.google.android.gms"

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x46

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v6, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v6, "Calling connect() while still connected, missing disconnect() for "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p2, p0, Lt7/a;->e:Lt7/d;

    iget-object v1, p0, Lt7/a;->b:Lt7/s0;

    iget-object v1, v1, Lt7/s0;->a:Ljava/lang/String;

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v3, p0, Lt7/a;->b:Lt7/s0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lt7/a;->r:Ljava/lang/String;

    if-nez v3, :cond_7c

    iget-object v3, p0, Lt7/a;->c:Landroid/content/Context;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_7c
    iget-object v3, p0, Lt7/a;->b:Lt7/s0;

    iget-boolean v3, v3, Lt7/s0;->b:Z

    invoke-virtual {p2, v1, p1, v3}, Lt7/d;->b(Ljava/lang/String;Landroid/content/ServiceConnection;Z)V

    iget-object p1, p0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_88
    new-instance p1, Lt7/g0;

    iget-object p2, p0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    invoke-direct {p1, p0, p2}, Lt7/g0;-><init>(Lt7/a;I)V

    iput-object p1, p0, Lt7/a;->m:Lt7/g0;

    new-instance p2, Lt7/s0;

    invoke-virtual {p0}, Lt7/a;->x()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lt7/a;->y()Z

    move-result v3

    invoke-direct {p2, v1, v3}, Lt7/s0;-><init>(Ljava/lang/String;Z)V

    iput-object p2, p0, Lt7/a;->b:Lt7/s0;

    if-eqz v3, :cond_d0

    invoke-virtual {p0}, Lt7/a;->n()I

    move-result p2

    const v1, 0x1110e58

    if-ge p2, v1, :cond_d0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Internal Error, the minimum apk version of this BaseGmsClient is too low to support dynamic lookup. Start service action: "

    iget-object v0, p0, Lt7/a;->b:Lt7/s0;

    iget-object v0, v0, Lt7/s0;->a:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_c6

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_cc

    :cond_c6
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object p2, v0

    :goto_cc
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_d0
    iget-object p2, p0, Lt7/a;->e:Lt7/d;

    iget-object v1, p0, Lt7/a;->b:Lt7/s0;

    iget-object v1, v1, Lt7/s0;->a:Ljava/lang/String;

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v3, p0, Lt7/a;->b:Lt7/s0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lt7/a;->r:Ljava/lang/String;

    if-nez v3, :cond_ec

    iget-object v3, p0, Lt7/a;->c:Landroid/content/Context;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    :cond_ec
    iget-object v4, p0, Lt7/a;->b:Lt7/s0;

    iget-boolean v4, v4, Lt7/s0;->b:Z

    new-instance v6, Lt7/n0;

    invoke-direct {v6, v1, v4}, Lt7/n0;-><init>(Ljava/lang/String;Z)V

    invoke-virtual {p2, v6, p1, v3, v5}, Lt7/d;->c(Lt7/n0;Lt7/g0;Ljava/lang/String;Ljava/util/concurrent/Executor;)Z

    move-result p1

    if-nez p1, :cond_166

    const-string p1, "GmsClient"

    iget-object p2, p0, Lt7/a;->b:Lt7/s0;

    iget-object p2, p2, Lt7/s0;->a:Ljava/lang/String;

    const-string v1, "com.google.android.gms"

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x22

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v3, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "unable to connect to service: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    iget-object p2, p0, Lt7/a;->f:Lt7/d0;

    new-instance v0, Lt7/i0;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Lt7/i0;-><init>(Lt7/a;I)V

    const/4 v1, 0x7

    const/4 v3, -0x1

    invoke-virtual {p2, v1, p1, v3, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_166

    :cond_142
    iget-object p1, p0, Lt7/a;->m:Lt7/g0;

    if-eqz p1, :cond_166

    iget-object p2, p0, Lt7/a;->e:Lt7/d;

    iget-object v0, p0, Lt7/a;->b:Lt7/s0;

    iget-object v0, v0, Lt7/s0;->a:Ljava/lang/String;

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v1, p0, Lt7/a;->b:Lt7/s0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lt7/a;->r:Ljava/lang/String;

    if-nez v1, :cond_15d

    iget-object v1, p0, Lt7/a;->c:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_15d
    iget-object v1, p0, Lt7/a;->b:Lt7/s0;

    iget-boolean v1, v1, Lt7/s0;->b:Z

    invoke-virtual {p2, v0, p1, v1}, Lt7/d;->b(Ljava/lang/String;Landroid/content/ServiceConnection;Z)V

    iput-object v5, p0, Lt7/a;->m:Lt7/g0;

    :cond_166
    :goto_166
    monitor-exit v2

    return-void

    :goto_168
    monitor-exit v2
    :try_end_169
    .catchall {:try_start_15 .. :try_end_169} :catchall_2e

    throw p1

    :cond_16a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public final a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lt7/a;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lt7/a;->l()V

    return-void
.end method

.method public final b(Lt7/a$c;)V
    .registers 3

    iput-object p1, p0, Lt7/a;->j:Lt7/a$c;

    const/4 p1, 0x2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lt7/a;->E(ILandroid/os/IInterface;)V

    return-void
.end method

.method public final c()Z
    .registers 5

    iget-object v0, p0, Lt7/a;->g:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lt7/a;->n:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_e

    const/4 v2, 0x3

    if-ne v1, v2, :cond_d

    goto :goto_e

    :cond_d
    const/4 v3, 0x0

    :cond_e
    :goto_e
    monitor-exit v0

    return v3

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final d()Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lt7/a;->m()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lt7/a;->b:Lt7/s0;

    if-eqz v0, :cond_d

    const-string v0, "com.google.android.gms"

    return-object v0

    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Failed to connect when checking package"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final e()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public f()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final j(Lcom/google/android/gms/common/internal/b;Ljava/util/Set;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/internal/b;",
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/Scope;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lt7/a;->u()Landroid/os/Bundle;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/common/internal/GetServiceRequest;

    iget v2, p0, Lt7/a;->q:I

    iget-object v3, p0, Lt7/a;->s:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/common/internal/GetServiceRequest;-><init>(ILjava/lang/String;)V

    iget-object v2, p0, Lt7/a;->c:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/gms/common/internal/GetServiceRequest;->d:Ljava/lang/String;

    iput-object v0, v1, Lcom/google/android/gms/common/internal/GetServiceRequest;->g:Landroid/os/Bundle;

    if-eqz p2, :cond_27

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Lcom/google/android/gms/common/api/Scope;

    invoke-interface {p2, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/google/android/gms/common/api/Scope;

    iput-object p2, v1, Lcom/google/android/gms/common/internal/GetServiceRequest;->f:[Lcom/google/android/gms/common/api/Scope;

    :cond_27
    invoke-virtual {p0}, Lt7/a;->f()Z

    move-result p2

    if-eqz p2, :cond_46

    invoke-virtual {p0}, Lt7/a;->r()Landroid/accounts/Account;

    move-result-object p2

    if-nez p2, :cond_3c

    new-instance p2, Landroid/accounts/Account;

    const-string v0, "<<default account>>"

    const-string v2, "com.google"

    invoke-direct {p2, v0, v2}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3c
    iput-object p2, v1, Lcom/google/android/gms/common/internal/GetServiceRequest;->h:Landroid/accounts/Account;

    if-eqz p1, :cond_46

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    iput-object p1, v1, Lcom/google/android/gms/common/internal/GetServiceRequest;->e:Landroid/os/IBinder;

    :cond_46
    sget-object p1, Lt7/a;->x:[Lcom/google/android/gms/common/Feature;

    iput-object p1, v1, Lcom/google/android/gms/common/internal/GetServiceRequest;->i:[Lcom/google/android/gms/common/Feature;

    invoke-virtual {p0}, Lt7/a;->s()[Lcom/google/android/gms/common/Feature;

    move-result-object p1

    iput-object p1, v1, Lcom/google/android/gms/common/internal/GetServiceRequest;->j:[Lcom/google/android/gms/common/Feature;

    invoke-virtual {p0}, Lt7/a;->B()Z

    move-result p1

    if-eqz p1, :cond_59

    const/4 p1, 0x1

    iput-boolean p1, v1, Lcom/google/android/gms/common/internal/GetServiceRequest;->m:Z

    :cond_59
    :try_start_59
    iget-object p1, p0, Lt7/a;->h:Ljava/lang/Object;

    monitor-enter p1
    :try_end_5c
    .catch Landroid/os/DeadObjectException; {:try_start_59 .. :try_end_5c} :catch_82
    .catch Ljava/lang/SecurityException; {:try_start_59 .. :try_end_5c} :catch_80
    .catch Landroid/os/RemoteException; {:try_start_59 .. :try_end_5c} :catch_7e
    .catch Ljava/lang/RuntimeException; {:try_start_59 .. :try_end_5c} :catch_7c

    :try_start_5c
    iget-object p2, p0, Lt7/a;->i:Lt7/e;

    if-eqz p2, :cond_71

    new-instance v0, Lt7/f0;

    iget-object v2, p0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    invoke-direct {v0, p0, v2}, Lt7/f0;-><init>(Lt7/a;I)V

    invoke-interface {p2, v0, v1}, Lt7/e;->X0(Lt7/f0;Lcom/google/android/gms/common/internal/GetServiceRequest;)V

    goto :goto_78

    :catchall_6f
    move-exception p2

    goto :goto_7a

    :cond_71
    const-string p2, "GmsClient"

    const-string v0, "mServiceBroker is null, client disconnected"

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_78
    monitor-exit p1

    return-void

    :goto_7a
    monitor-exit p1
    :try_end_7b
    .catchall {:try_start_5c .. :try_end_7b} :catchall_6f

    :try_start_7b
    throw p2
    :try_end_7c
    .catch Landroid/os/DeadObjectException; {:try_start_7b .. :try_end_7c} :catch_82
    .catch Ljava/lang/SecurityException; {:try_start_7b .. :try_end_7c} :catch_80
    .catch Landroid/os/RemoteException; {:try_start_7b .. :try_end_7c} :catch_7e
    .catch Ljava/lang/RuntimeException; {:try_start_7b .. :try_end_7c} :catch_7c

    :catch_7c
    move-exception p1

    goto :goto_84

    :catch_7e
    move-exception p1

    goto :goto_84

    :catch_80
    move-exception p1

    goto :goto_98

    :catch_82
    move-exception p1

    goto :goto_99

    :goto_84
    const-string p2, "GmsClient"

    const-string v0, "IGmsServiceBroker.getService failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object p1, p0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    const/16 p2, 0x8

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0, v0, p1}, Lt7/a;->A(ILandroid/os/IBinder;Landroid/os/Bundle;I)V

    return-void

    :goto_98
    throw p1

    :goto_99
    const-string p2, "GmsClient"

    const-string v0, "IGmsServiceBroker.getService failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object p1, p0, Lt7/a;->f:Lt7/d0;

    iget-object p2, p0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    const/4 v0, 0x6

    const/4 v1, 0x3

    invoke-virtual {p1, v0, p2, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final k(Lcom/google/android/gms/common/api/internal/z;)V
    .registers 4

    iget-object v0, p1, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/common/api/internal/a0;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    new-instance v1, Lcom/google/android/gms/common/api/internal/y;

    invoke-direct {v1, p1}, Lcom/google/android/gms/common/api/internal/y;-><init>(Lcom/google/android/gms/common/api/internal/z;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public l()V
    .registers 5

    iget-object v0, p0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v0, p0, Lt7/a;->l:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_8
    iget-object v1, p0, Lt7/a;->l:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_21

    iget-object v3, p0, Lt7/a;->l:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lt7/e0;

    invoke-virtual {v3}, Lt7/e0;->b()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :catchall_1f
    move-exception v1

    goto :goto_36

    :cond_21
    iget-object v1, p0, Lt7/a;->l:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_1f

    iget-object v1, p0, Lt7/a;->h:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_2b
    iput-object v0, p0, Lt7/a;->i:Lt7/e;

    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_33

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lt7/a;->E(ILandroid/os/IInterface;)V

    return-void

    :catchall_33
    move-exception v0

    :try_start_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    throw v0

    :goto_36
    :try_start_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_1f

    throw v1
.end method

.method public final m()Z
    .registers 4

    iget-object v0, p0, Lt7/a;->g:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lt7/a;->n:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    monitor-exit v0

    return v1

    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public n()I
    .registers 2

    sget v0, Lq7/d;->a:I

    return v0
.end method

.method public final o()[Lcom/google/android/gms/common/Feature;
    .registers 2

    iget-object v0, p0, Lt7/a;->v:Lcom/google/android/gms/common/internal/zzj;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    iget-object v0, v0, Lcom/google/android/gms/common/internal/zzj;->b:[Lcom/google/android/gms/common/Feature;

    return-object v0
.end method

.method public final p()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lt7/a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public abstract q(Landroid/os/IBinder;)Landroid/os/IInterface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            ")TT;"
        }
    .end annotation
.end method

.method public r()Landroid/accounts/Account;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public s()[Lcom/google/android/gms/common/Feature;
    .registers 2

    sget-object v0, Lt7/a;->x:[Lcom/google/android/gms/common/Feature;

    return-object v0
.end method

.method public t()Landroid/os/Bundle;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public u()Landroid/os/Bundle;
    .registers 2

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    return-object v0
.end method

.method public final v()Landroid/os/IInterface;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/DeadObjectException;
        }
    .end annotation

    iget-object v0, p0, Lt7/a;->g:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lt7/a;->n:I

    const/4 v2, 0x5

    if-eq v1, v2, :cond_21

    invoke-virtual {p0}, Lt7/a;->m()Z

    move-result v1

    if-eqz v1, :cond_19

    iget-object v1, p0, Lt7/a;->k:Landroid/os/IInterface;

    const-string v2, "Client is connected but service is null"

    invoke-static {v1, v2}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    monitor-exit v0

    return-object v1

    :catchall_17
    move-exception v1

    goto :goto_27

    :cond_19
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Not connected. Call connect() and wait for onConnected() to be called."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_21
    new-instance v1, Landroid/os/DeadObjectException;

    invoke-direct {v1}, Landroid/os/DeadObjectException;-><init>()V

    throw v1

    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_17

    throw v1
.end method

.method public abstract w()Ljava/lang/String;
.end method

.method public abstract x()Ljava/lang/String;
.end method

.method public y()Z
    .registers 3

    invoke-virtual {p0}, Lt7/a;->n()I

    move-result v0

    const v1, 0xc9e4920

    if-lt v0, v1, :cond_b

    const/4 v0, 0x1

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method public z(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    return-void
.end method

###### Class t7.a.InterfaceC0363a (t7.a$a)
.class public interface abstract Lt7/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

###### Class t7.a.b (t7.a$b)
.class public interface abstract Lt7/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

###### Class t7.a.c (t7.a$c)
.class public interface abstract Lt7/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a(Lcom/google/android/gms/common/ConnectionResult;)V
.end method

###### Class t7.a.d (t7.a$d)
.class public final Lt7/a$d;
.super Ljava/lang/Object;

# interfaces
.implements Lt7/a$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final synthetic a:Lm8/a;


# direct methods
.method public constructor <init>(Lm8/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt7/a$d;->a:Lm8/a;

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 4

    iget v0, p1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    iget-object v1, p0, Lt7/a$d;->a:Lm8/a;

    if-nez v0, :cond_d

    const/4 p1, 0x0

    iget-object v0, v1, Lt7/c;->y:Ljava/util/Set;

    invoke-virtual {v1, p1, v0}, Lt7/a;->j(Lcom/google/android/gms/common/internal/b;Ljava/util/Set;)V

    return-void

    :cond_d
    iget-object v0, v1, Lt7/a;->p:Lt7/a$b;

    if-eqz v0, :cond_18

    check-cast v0, Lt7/q;

    iget-object v0, v0, Lt7/q;->a:Lcom/google/android/gms/common/api/internal/i;

    invoke-interface {v0, p1}, Lcom/google/android/gms/common/api/internal/i;->e1(Lcom/google/android/gms/common/ConnectionResult;)V

    :cond_18
    return-void
.end method
