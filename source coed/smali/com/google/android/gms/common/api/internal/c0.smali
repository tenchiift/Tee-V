###### Class com.google.android.gms.common.api.internal.c0 (com.google.android.gms.common.api.internal.c0)
.class public final Lcom/google/android/gms/common/api/internal/c0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/common/ConnectionResult;

.field public final synthetic b:Lcom/google/android/gms/common/api/internal/d0;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/internal/d0;Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/c0;->b:Lcom/google/android/gms/common/api/internal/d0;

    iput-object p2, p0, Lcom/google/android/gms/common/api/internal/c0;->a:Lcom/google/android/gms/common/ConnectionResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/c0;->b:Lcom/google/android/gms/common/api/internal/d0;

    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/d0;->a:Lr7/a$e;

    iget-object v2, v0, Lcom/google/android/gms/common/api/internal/d0;->f:Lcom/google/android/gms/common/api/internal/e;

    iget-object v2, v2, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v3, v0, Lcom/google/android/gms/common/api/internal/d0;->b:Lcom/google/android/gms/common/api/internal/a;

    invoke-virtual {v2, v3}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/api/internal/a0;

    if-nez v2, :cond_13

    goto :goto_30

    :cond_13
    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/c0;->a:Lcom/google/android/gms/common/ConnectionResult;

    iget v4, v3, Lcom/google/android/gms/common/ConnectionResult;->b:I

    const/4 v5, 0x0

    if-nez v4, :cond_51

    const/4 v3, 0x1

    iput-boolean v3, v0, Lcom/google/android/gms/common/api/internal/d0;->e:Z

    invoke-interface {v1}, Lr7/a$e;->f()Z

    move-result v3

    if-eqz v3, :cond_31

    iget-boolean v2, v0, Lcom/google/android/gms/common/api/internal/d0;->e:Z

    if-eqz v2, :cond_30

    iget-object v2, v0, Lcom/google/android/gms/common/api/internal/d0;->c:Lcom/google/android/gms/common/internal/b;

    if-eqz v2, :cond_30

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/d0;->d:Ljava/util/Set;

    invoke-interface {v1, v2, v0}, Lr7/a$e;->j(Lcom/google/android/gms/common/internal/b;Ljava/util/Set;)V

    :cond_30
    :goto_30
    return-void

    :cond_31
    :try_start_31
    invoke-interface {v1}, Lr7/a$e;->i()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v1, v5, v0}, Lr7/a$e;->j(Lcom/google/android/gms/common/internal/b;Ljava/util/Set;)V
    :try_end_38
    .catch Ljava/lang/SecurityException; {:try_start_31 .. :try_end_38} :catch_39

    return-void

    :catch_39
    move-exception v0

    const-string v3, "GoogleApiManager"

    const-string v4, "Failed to get service from broker. "

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "Failed to get service from broker."

    invoke-interface {v1, v0}, Lr7/a$e;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    invoke-virtual {v2, v0, v5}, Lcom/google/android/gms/common/api/internal/a0;->n(Lcom/google/android/gms/common/ConnectionResult;Ljava/lang/RuntimeException;)V

    return-void

    :cond_51
    invoke-virtual {v2, v3, v5}, Lcom/google/android/gms/common/api/internal/a0;->n(Lcom/google/android/gms/common/ConnectionResult;Ljava/lang/RuntimeException;)V

    return-void
.end method
