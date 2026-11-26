###### Class com.google.android.gms.common.api.internal.v0 (com.google.android.gms.common.api.internal.v0)
.class public final Lcom/google/android/gms/common/api/internal/v0;
.super Lcom/google/android/gms/common/api/internal/g0;


# instance fields
.field public final b:Lcom/google/android/gms/common/api/internal/r0;

.field public final c:Lcom/google/android/gms/tasks/TaskCompletionSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/tasks/TaskCompletionSource<",
            "TResultT;>;"
        }
    .end annotation
.end field

.field public final d:Lah/s0;


# direct methods
.method public constructor <init>(ILcom/google/android/gms/common/api/internal/r0;Lcom/google/android/gms/tasks/TaskCompletionSource;Lah/s0;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/google/android/gms/common/api/internal/x0;-><init>(I)V

    iput-object p3, p0, Lcom/google/android/gms/common/api/internal/v0;->c:Lcom/google/android/gms/tasks/TaskCompletionSource;

    iput-object p2, p0, Lcom/google/android/gms/common/api/internal/v0;->b:Lcom/google/android/gms/common/api/internal/r0;

    iput-object p4, p0, Lcom/google/android/gms/common/api/internal/v0;->d:Lah/s0;

    const/4 p3, 0x2

    if-ne p1, p3, :cond_19

    iget-boolean p1, p2, Lcom/google/android/gms/common/api/internal/m;->b:Z

    if-nez p1, :cond_11

    goto :goto_19

    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Best-effort write calls cannot pass methods that should auto-resolve missing features."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_19
    :goto_19
    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/common/api/Status;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/v0;->d:Lah/s0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lcom/google/android/gms/common/api/Status;->d:Landroid/app/PendingIntent;

    if-eqz v0, :cond_f

    new-instance v0, Lr7/g;

    invoke-direct {v0, p1}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    goto :goto_14

    :cond_f
    new-instance v0, Lr7/b;

    invoke-direct {v0, p1}, Lr7/b;-><init>(Lcom/google/android/gms/common/api/Status;)V

    :goto_14
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/v0;->c:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->trySetException(Ljava/lang/Exception;)Z

    return-void
.end method

.method public final b(Ljava/lang/Exception;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/v0;->c:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->trySetException(Ljava/lang/Exception;)Z

    return-void
.end method

.method public final c(Lcom/google/android/gms/common/api/internal/a0;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/internal/a0<",
            "*>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/DeadObjectException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/v0;->c:Lcom/google/android/gms/tasks/TaskCompletionSource;

    :try_start_2
    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/v0;->b:Lcom/google/android/gms/common/api/internal/r0;

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/r0;->d:Lcom/google/android/gms/common/api/internal/m$a;

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    invoke-interface {v1, p1, v0}, Lcom/google/android/gms/common/api/internal/l;->accept(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_d
    .catch Landroid/os/DeadObjectException; {:try_start_2 .. :try_end_d} :catch_12
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_d} :catch_10
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p1

    goto :goto_14

    :catch_10
    move-exception p1

    goto :goto_18

    :catch_12
    move-exception p1

    goto :goto_20

    :goto_14
    invoke-virtual {v0, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->trySetException(Ljava/lang/Exception;)Z

    return-void

    :goto_18
    invoke-static {p1}, Lcom/google/android/gms/common/api/internal/x0;->e(Landroid/os/RemoteException;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/v0;->a(Lcom/google/android/gms/common/api/Status;)V

    return-void

    :goto_20
    throw p1
.end method

.method public final d(Lcom/google/android/gms/common/api/internal/q;Z)V
    .registers 5

    iget-object v0, p1, Lcom/google/android/gms/common/api/internal/q;->b:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/v0;->c:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    move-result-object p2

    new-instance v0, Lcom/google/android/gms/common/api/internal/p;

    invoke-direct {v0, p1, v1}, Lcom/google/android/gms/common/api/internal/p;-><init>(Lcom/google/android/gms/common/api/internal/q;Lcom/google/android/gms/tasks/TaskCompletionSource;)V

    invoke-virtual {p2, v0}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public final f(Lcom/google/android/gms/common/api/internal/a0;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/internal/a0<",
            "*>;)Z"
        }
    .end annotation

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/v0;->b:Lcom/google/android/gms/common/api/internal/r0;

    iget-boolean p1, p1, Lcom/google/android/gms/common/api/internal/m;->b:Z

    return p1
.end method

.method public final g(Lcom/google/android/gms/common/api/internal/a0;)[Lcom/google/android/gms/common/Feature;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/internal/a0<",
            "*>;)[",
            "Lcom/google/android/gms/common/Feature;"
        }
    .end annotation

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/v0;->b:Lcom/google/android/gms/common/api/internal/r0;

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/m;->a:[Lcom/google/android/gms/common/Feature;

    return-object p1
.end method
