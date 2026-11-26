###### Class i7.b0 (i7.b0)
.class public final Li7/b0;
.super Lo7/f;


# instance fields
.field public final synthetic a:Li7/c0;


# direct methods
.method public constructor <init>(Li7/c0;)V
    .registers 2

    iput-object p1, p0, Li7/b0;->a:Li7/c0;

    invoke-direct {p0}, Lo7/f;-><init>()V

    return-void
.end method


# virtual methods
.method public final E0(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    sget-object v0, Li7/c0;->F:Lo7/b;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    const-string v2, "Receive (type=text, ns=%s) %s"

    invoke-virtual {v0, v2, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0}, Li7/c0;->k(Li7/c0;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Li7/a0;

    invoke-direct {v1, p0, p1, p2}, Li7/a0;-><init>(Li7/b0;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final F0()V
    .registers 4

    sget-object v0, Li7/c0;->F:Lo7/b;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Deprecated callback: \"onStatusReceived\""

    invoke-virtual {v0, v2, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final I0(J)V
    .registers 5

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Li7/c0;->d(Li7/c0;JI)V

    return-void
.end method

.method public final K(I)V
    .registers 3

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-virtual {v0, p1}, Li7/c0;->i(I)V

    return-void
.end method

.method public final L0(Lcom/google/android/gms/cast/ApplicationMetadata;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 13

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    iput-object p1, v0, Li7/c0;->s:Lcom/google/android/gms/cast/ApplicationMetadata;

    iput-object p2, v0, Li7/c0;->t:Ljava/lang/String;

    new-instance v1, Lo7/b0;

    new-instance v2, Lcom/google/android/gms/common/api/Status;

    const/4 v3, 0x0

    const/4 v7, 0x0

    invoke-direct {v2, v3, v7}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lo7/b0;-><init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/cast/ApplicationMetadata;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object p1, v0, Li7/c0;->q:Ljava/lang/Object;

    monitor-enter p1

    :try_start_19
    iget-object p2, v0, Li7/c0;->n:Lcom/google/android/gms/tasks/TaskCompletionSource;

    if-eqz p2, :cond_24

    invoke-virtual {p2, v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    goto :goto_24

    :catchall_21
    move-exception v0

    move-object p2, v0

    goto :goto_28

    :cond_24
    :goto_24
    iput-object v7, v0, Li7/c0;->n:Lcom/google/android/gms/tasks/TaskCompletionSource;

    monitor-exit p1

    return-void

    :goto_28
    monitor-exit p1
    :try_end_29
    .catchall {:try_start_19 .. :try_end_29} :catchall_21

    throw p2
.end method

.method public final R0(Lcom/google/android/gms/cast/internal/zza;)V
    .registers 4

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0}, Li7/c0;->k(Li7/c0;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Li7/z;

    invoke-direct {v1, p0, p1}, Li7/z;-><init>(Li7/b0;Lcom/google/android/gms/cast/internal/zza;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final S(I)V
    .registers 4

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0}, Li7/c0;->k(Li7/c0;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Li7/x;

    invoke-direct {v1, p0, p1}, Li7/x;-><init>(Li7/b0;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final a(I)V
    .registers 4

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0, p1}, Li7/c0;->e(Li7/c0;I)V

    iget-object v1, v0, Li7/c0;->C:Lj7/e0;

    if-eqz v1, :cond_15

    invoke-static {v0}, Li7/c0;->k(Li7/c0;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Li7/w;

    invoke-direct {v1, p0, p1}, Li7/w;-><init>(Li7/b0;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_15
    return-void
.end method

.method public final c(I)V
    .registers 3

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0, p1}, Li7/c0;->e(Li7/c0;I)V

    return-void
.end method

.method public final d1(I)V
    .registers 5

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0}, Li7/c0;->k(Li7/c0;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/google/android/material/datepicker/f;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2, p0}, Lcom/google/android/material/datepicker/f;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final e0(Lcom/google/android/gms/cast/internal/zzy;)V
    .registers 5

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0}, Li7/c0;->k(Li7/c0;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lha/c0;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0, p1}, Lha/c0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final k1(IJ)V
    .registers 5

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0, p2, p3, p1}, Li7/c0;->d(Li7/c0;JI)V

    return-void
.end method

.method public final n1(Ljava/lang/String;[B)V
    .registers 6

    sget-object v0, Li7/c0;->F:Lo7/b;

    array-length p2, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const-string p1, "IGNORING: Receive (type=binary, ns=%s) <%d bytes>"

    invoke-virtual {v0, p1, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final o(I)V
    .registers 4

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0}, Li7/c0;->k(Li7/c0;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Li7/y;

    invoke-direct {v1, p0, p1}, Li7/y;-><init>(Li7/b0;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final r(I)V
    .registers 3

    iget-object v0, p0, Li7/b0;->a:Li7/c0;

    invoke-static {v0, p1}, Li7/c0;->e(Li7/c0;I)V

    return-void
.end method

###### Class i7.a0 (i7.a0)
.class public final synthetic Li7/a0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Li7/b0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Li7/b0;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/a0;->a:Li7/b0;

    iput-object p2, p0, Li7/a0;->b:Ljava/lang/String;

    iput-object p3, p0, Li7/a0;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Li7/a0;->a:Li7/b0;

    iget-object v1, p0, Li7/a0;->b:Ljava/lang/String;

    iget-object v2, p0, Li7/a0;->c:Ljava/lang/String;

    iget-object v3, v0, Li7/b0;->a:Li7/c0;

    iget-object v3, v3, Li7/c0;->B:Ljava/util/HashMap;

    monitor-enter v3

    :try_start_b
    iget-object v0, v0, Li7/b0;->a:Li7/c0;

    iget-object v0, v0, Li7/c0;->B:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li7/a$d;

    monitor-exit v3
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_2a

    if-eqz v0, :cond_1c

    invoke-interface {v0, v2}, Li7/a$d;->a(Ljava/lang/String;)V

    return-void

    :cond_1c
    sget-object v0, Li7/c0;->F:Lo7/b;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "Discarded message for unknown namespace \'%s\'"

    invoke-virtual {v0, v1, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :catchall_2a
    move-exception v0

    :try_start_2b
    monitor-exit v3
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw v0
.end method

###### Class i7.w (i7.w)
.class public final synthetic Li7/w;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Li7/b0;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Li7/b0;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/w;->a:Li7/b0;

    iput p2, p0, Li7/w;->b:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Li7/w;->a:Li7/b0;

    iget-object v0, v0, Li7/b0;->a:Li7/c0;

    iget-object v0, v0, Li7/c0;->C:Lj7/e0;

    iget v1, p0, Li7/w;->b:I

    invoke-virtual {v0, v1}, Lj7/e0;->b(I)V

    return-void
.end method

###### Class i7.x (i7.x)
.class public final synthetic Li7/x;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Li7/b0;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Li7/b0;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/x;->a:Li7/b0;

    iput p2, p0, Li7/x;->b:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Li7/x;->a:Li7/b0;

    iget v1, p0, Li7/x;->b:I

    const/4 v2, 0x1

    if-nez v1, :cond_31

    iget-object v1, v0, Li7/b0;->a:Li7/c0;

    const/4 v3, 0x2

    iput v3, v1, Li7/c0;->E:I

    iput-boolean v2, v1, Li7/c0;->l:Z

    iput-boolean v2, v1, Li7/c0;->m:Z

    iget-object v3, v1, Li7/c0;->D:Ljava/util/List;

    monitor-enter v3

    :try_start_13
    iget-object v0, v0, Li7/b0;->a:Li7/c0;

    iget-object v0, v0, Li7/c0;->D:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li7/w0;

    invoke-virtual {v1}, Li7/w0;->a()V

    goto :goto_1b

    :catchall_2b
    move-exception v0

    goto :goto_2f

    :cond_2d
    monitor-exit v3

    return-void

    :goto_2f
    monitor-exit v3
    :try_end_30
    .catchall {:try_start_13 .. :try_end_30} :catchall_2b

    throw v0

    :cond_31
    iget-object v3, v0, Li7/b0;->a:Li7/c0;

    iput v2, v3, Li7/c0;->E:I

    iget-object v2, v3, Li7/c0;->D:Ljava/util/List;

    monitor-enter v2

    :try_start_38
    iget-object v3, v0, Li7/b0;->a:Li7/c0;

    iget-object v3, v3, Li7/c0;->D:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_40
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_52

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Li7/w0;

    invoke-virtual {v4, v1}, Li7/w0;->b(I)V

    goto :goto_40

    :catchall_50
    move-exception v0

    goto :goto_59

    :cond_52
    monitor-exit v2
    :try_end_53
    .catchall {:try_start_38 .. :try_end_53} :catchall_50

    iget-object v0, v0, Li7/b0;->a:Li7/c0;

    invoke-virtual {v0}, Li7/c0;->h()V

    return-void

    :goto_59
    :try_start_59
    monitor-exit v2
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_50

    throw v0
.end method

###### Class i7.y (i7.y)
.class public final synthetic Li7/y;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Li7/b0;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Li7/b0;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/y;->a:Li7/b0;

    iput p2, p0, Li7/y;->b:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Li7/y;->a:Li7/b0;

    iget v1, p0, Li7/y;->b:I

    iget-object v2, v0, Li7/b0;->a:Li7/c0;

    const/4 v3, -0x1

    iput v3, v2, Li7/c0;->w:I

    iput v3, v2, Li7/c0;->x:I

    const/4 v3, 0x0

    iput-object v3, v2, Li7/c0;->s:Lcom/google/android/gms/cast/ApplicationMetadata;

    iput-object v3, v2, Li7/c0;->t:Ljava/lang/String;

    const-wide/16 v4, 0x0

    iput-wide v4, v2, Li7/c0;->u:D

    invoke-virtual {v2}, Li7/c0;->j()V

    const/4 v4, 0x0

    iput-boolean v4, v2, Li7/c0;->v:Z

    iput-object v3, v2, Li7/c0;->y:Lcom/google/android/gms/cast/zzar;

    iget-object v2, v0, Li7/b0;->a:Li7/c0;

    const/4 v3, 0x1

    iput v3, v2, Li7/c0;->E:I

    iget-object v2, v2, Li7/c0;->D:Ljava/util/List;

    monitor-enter v2

    :try_start_24
    iget-object v3, v0, Li7/b0;->a:Li7/c0;

    iget-object v3, v3, Li7/c0;->D:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Li7/w0;

    invoke-virtual {v4, v1}, Li7/w0;->d(I)V

    goto :goto_2c

    :catchall_3c
    move-exception v0

    goto :goto_4c

    :cond_3e
    monitor-exit v2
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_3c

    iget-object v1, v0, Li7/b0;->a:Li7/c0;

    invoke-virtual {v1}, Li7/c0;->h()V

    iget-object v0, v0, Li7/b0;->a:Li7/c0;

    iget-object v1, v0, Li7/c0;->j:Li7/b0;

    invoke-virtual {v0, v1}, Li7/c0;->f(Lo7/g;)Lcom/google/android/gms/tasks/Task;

    return-void

    :goto_4c
    :try_start_4c
    monitor-exit v2
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_3c

    throw v0
.end method

###### Class i7.z (i7.z)
.class public final synthetic Li7/z;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Li7/b0;

.field public final synthetic b:Lcom/google/android/gms/cast/internal/zza;


# direct methods
.method public synthetic constructor <init>(Li7/b0;Lcom/google/android/gms/cast/internal/zza;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/z;->a:Li7/b0;

    iput-object p2, p0, Li7/z;->b:Lcom/google/android/gms/cast/internal/zza;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Li7/z;->a:Li7/b0;

    iget-object v0, v0, Li7/b0;->a:Li7/c0;

    sget-object v1, Li7/c0;->F:Lo7/b;

    iget-object v1, p0, Li7/z;->b:Lcom/google/android/gms/cast/internal/zza;

    iget-object v1, v1, Lcom/google/android/gms/cast/internal/zza;->a:Ljava/lang/String;

    iget-object v2, v0, Li7/c0;->t:Ljava/lang/String;

    invoke-static {v1, v2}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_18

    iput-object v1, v0, Li7/c0;->t:Ljava/lang/String;

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    sget-object v2, Li7/c0;->F:Lo7/b;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-boolean v6, v0, Li7/c0;->m:Z

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v4

    aput-object v6, v7, v3

    const-string v3, "hasChanged=%b, mFirstApplicationStatusUpdate=%b"

    invoke-virtual {v2, v3, v7}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v0, Li7/c0;->C:Lj7/e0;

    if-eqz v2, :cond_3e

    if-nez v1, :cond_3b

    iget-boolean v1, v0, Li7/c0;->m:Z

    if-eqz v1, :cond_3e

    :cond_3b
    invoke-virtual {v2}, Lj7/e0;->d()V

    :cond_3e
    iput-boolean v4, v0, Li7/c0;->m:Z

    return-void
.end method
