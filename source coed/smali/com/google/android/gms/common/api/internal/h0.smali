###### Class com.google.android.gms.common.api.internal.h0 (com.google.android.gms.common.api.internal.h0)
.class public final Lcom/google/android/gms/common/api/internal/h0;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# instance fields
.field public final a:Lcom/google/android/gms/common/api/internal/e;

.field public final b:I

.field public final c:Lcom/google/android/gms/common/api/internal/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/internal/a<",
            "*>;"
        }
    .end annotation
.end field

.field public final d:J

.field public final e:J


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/internal/e;ILcom/google/android/gms/common/api/internal/a;JJ)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/h0;->a:Lcom/google/android/gms/common/api/internal/e;

    iput p2, p0, Lcom/google/android/gms/common/api/internal/h0;->b:I

    iput-object p3, p0, Lcom/google/android/gms/common/api/internal/h0;->c:Lcom/google/android/gms/common/api/internal/a;

    iput-wide p4, p0, Lcom/google/android/gms/common/api/internal/h0;->d:J

    iput-wide p6, p0, Lcom/google/android/gms/common/api/internal/h0;->e:J

    return-void
.end method

.method public static a(Lcom/google/android/gms/common/api/internal/a0;Lt7/a;I)Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/api/internal/a0<",
            "*>;",
            "Lt7/a<",
            "*>;I)",
            "Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;"
        }
    .end annotation

    iget-object p1, p1, Lt7/a;->v:Lcom/google/android/gms/common/internal/zzj;

    const/4 v0, 0x0

    if-nez p1, :cond_7

    move-object p1, v0

    goto :goto_9

    :cond_7
    iget-object p1, p1, Lcom/google/android/gms/common/internal/zzj;->d:Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;

    :goto_9
    if-eqz p1, :cond_35

    iget-boolean v1, p1, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;->b:Z

    if-eqz v1, :cond_35

    iget-object v1, p1, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;->d:[I

    const/4 v2, 0x0

    if-nez v1, :cond_24

    iget-object v1, p1, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;->f:[I

    if-nez v1, :cond_19

    goto :goto_2b

    :cond_19
    array-length v3, v1

    :goto_1a
    if-ge v2, v3, :cond_2b

    aget v4, v1, v2

    if-ne v4, p2, :cond_21

    goto :goto_35

    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_24
    array-length v3, v1

    :goto_25
    if-ge v2, v3, :cond_35

    aget v4, v1, v2

    if-ne v4, p2, :cond_32

    :cond_2b
    :goto_2b
    iget p0, p0, Lcom/google/android/gms/common/api/internal/a0;->l:I

    iget p2, p1, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;->e:I

    if-ge p0, p2, :cond_35

    return-object p1

    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    :cond_35
    :goto_35
    return-object v0
.end method


# virtual methods
.method public final onComplete(Lcom/google/android/gms/tasks/Task;)V
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/tasks/Task<",
            "TT;>;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/google/android/gms/common/api/internal/h0;->d:J

    iget-object v3, v0, Lcom/google/android/gms/common/api/internal/h0;->a:Lcom/google/android/gms/common/api/internal/e;

    invoke-virtual {v3}, Lcom/google/android/gms/common/api/internal/e;->a()Z

    move-result v4

    if-nez v4, :cond_e

    goto/16 :goto_e8

    :cond_e
    invoke-static {}, Lt7/h;->a()Lt7/h;

    move-result-object v4

    iget-object v4, v4, Lt7/h;->a:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    if-eqz v4, :cond_1a

    iget-boolean v5, v4, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->b:Z

    if-eqz v5, :cond_e8

    :cond_1a
    iget-object v5, v0, Lcom/google/android/gms/common/api/internal/h0;->c:Lcom/google/android/gms/common/api/internal/a;

    iget-object v6, v3, Lcom/google/android/gms/common/api/internal/e;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6, v5}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/common/api/internal/a0;

    if-eqz v5, :cond_e8

    iget-object v6, v5, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    instance-of v7, v6, Lt7/a;

    if-nez v7, :cond_2e

    goto/16 :goto_e8

    :cond_2e
    check-cast v6, Lt7/a;

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    cmp-long v11, v1, v8

    if-lez v11, :cond_39

    const/4 v12, 0x1

    goto :goto_3a

    :cond_39
    const/4 v12, 0x0

    :goto_3a
    iget v13, v6, Lt7/a;->q:I

    const/16 v14, 0x64

    if-eqz v4, :cond_70

    iget-boolean v15, v4, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->c:Z

    and-int/2addr v12, v15

    iget v15, v4, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->d:I

    iget v7, v4, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->e:I

    iget v4, v4, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;->a:I

    iget-object v8, v6, Lt7/a;->v:Lcom/google/android/gms/common/internal/zzj;

    if-eqz v8, :cond_6d

    invoke-virtual {v6}, Lt7/a;->c()Z

    move-result v8

    if-nez v8, :cond_6d

    iget v7, v0, Lcom/google/android/gms/common/api/internal/h0;->b:I

    invoke-static {v5, v6, v7}, Lcom/google/android/gms/common/api/internal/h0;->a(Lcom/google/android/gms/common/api/internal/a0;Lt7/a;I)Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;

    move-result-object v5

    if-nez v5, :cond_5d

    goto/16 :goto_e8

    :cond_5d
    iget-boolean v6, v5, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;->c:Z

    if-eqz v6, :cond_65

    if-lez v11, :cond_65

    const/4 v7, 0x1

    goto :goto_66

    :cond_65
    const/4 v7, 0x0

    :goto_66
    iget v5, v5, Lcom/google/android/gms/common/internal/ConnectionTelemetryConfiguration;->e:I

    move v6, v4

    move v9, v5

    move v12, v7

    :goto_6b
    move v4, v15

    goto :goto_77

    :cond_6d
    move v6, v4

    move v9, v7

    goto :goto_6b

    :cond_70
    const/16 v15, 0x1388

    const/16 v4, 0x1388

    const/4 v6, 0x0

    const/16 v9, 0x64

    :goto_77
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v5

    const/4 v7, -0x1

    if-eqz v5, :cond_82

    const/4 v15, 0x0

    const/16 v16, 0x0

    goto :goto_ac

    :cond_82
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/tasks/Task;->isCanceled()Z

    move-result v5

    if-eqz v5, :cond_8d

    const/16 v15, 0x64

    :goto_8a
    const/16 v16, -0x1

    goto :goto_ac

    :cond_8d
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object v5

    instance-of v8, v5, Lr7/b;

    if-eqz v8, :cond_a7

    check-cast v5, Lr7/b;

    iget-object v5, v5, Lr7/b;->a:Lcom/google/android/gms/common/api/Status;

    iget v10, v5, Lcom/google/android/gms/common/api/Status;->b:I

    iget-object v5, v5, Lcom/google/android/gms/common/api/Status;->e:Lcom/google/android/gms/common/ConnectionResult;

    if-nez v5, :cond_a1

    const/4 v5, -0x1

    goto :goto_a3

    :cond_a1
    iget v5, v5, Lcom/google/android/gms/common/ConnectionResult;->b:I

    :goto_a3
    move/from16 v16, v5

    move v15, v10

    goto :goto_ac

    :cond_a7
    const/16 v10, 0x65

    const/16 v15, 0x65

    goto :goto_8a

    :goto_ac
    if-eqz v12, :cond_c3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lcom/google/android/gms/common/api/internal/h0;->e:J

    sub-long/2addr v10, v1

    long-to-int v1, v10

    move/from16 v24, v1

    move-wide/from16 v17, v19

    move-wide/from16 v19, v7

    goto :goto_c9

    :cond_c3
    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    const/16 v24, -0x1

    :goto_c9
    new-instance v5, Lcom/google/android/gms/common/internal/MethodInvocation;

    iget v14, v0, Lcom/google/android/gms/common/api/internal/h0;->b:I

    const/16 v21, 0x0

    const/16 v22, 0x0

    move/from16 v23, v13

    move-object v13, v5

    invoke-direct/range {v13 .. v24}, Lcom/google/android/gms/common/internal/MethodInvocation;-><init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V

    int-to-long v7, v4

    iget-object v1, v3, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    new-instance v4, Lcom/google/android/gms/common/api/internal/i0;

    invoke-direct/range {v4 .. v9}, Lcom/google/android/gms/common/api/internal/i0;-><init>(Lcom/google/android/gms/common/internal/MethodInvocation;IJI)V

    const/16 v2, 0x12

    invoke-virtual {v1, v2, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_e8
    :goto_e8
    return-void
.end method
