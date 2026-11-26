###### Class gd.i (gd.i)
.class public final Lgd/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String;

.field public static final b:J

.field public static final c:I

.field public static final d:I

.field public static final e:J

.field public static final f:Lgd/e;

.field public static final g:Lcom/unity3d/scar/adapter/common/a;

.field public static final h:Lcom/unity3d/scar/adapter/common/a;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const-string v0, "kotlinx.coroutines.scheduler.default.name"

    sget v1, Led/a0;->a:I

    :try_start_4
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_8} :catch_9

    goto :goto_a

    :catch_9
    const/4 v0, 0x0

    :goto_a
    if-nez v0, :cond_e

    const-string v0, "DefaultDispatcher"

    :cond_e
    sput-object v0, Lgd/i;->a:Ljava/lang/String;

    const-wide/16 v4, 0x1

    const-wide v6, 0x7fffffffffffffffL

    const-string v1, "kotlinx.coroutines.scheduler.resolution.ns"

    const-wide/32 v2, 0x186a0

    invoke-static/range {v1 .. v7}, Lcom/google/android/gms/common/api/internal/n;->h(Ljava/lang/String;JJJ)J

    move-result-wide v0

    sput-wide v0, Lgd/i;->b:J

    sget v0, Led/a0;->a:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_28

    const/4 v0, 0x2

    :cond_28
    const/16 v1, 0x8

    const-string v2, "kotlinx.coroutines.scheduler.core.pool.size"

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/common/api/internal/n;->i(IILjava/lang/String;)I

    move-result v0

    sput v0, Lgd/i;->c:I

    const v0, 0x1ffffe

    const/4 v1, 0x4

    const-string v2, "kotlinx.coroutines.scheduler.max.pool.size"

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/common/api/internal/n;->i(IILjava/lang/String;)I

    move-result v0

    sput v0, Lgd/i;->d:I

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x1

    const-wide v6, 0x7fffffffffffffffL

    const-string v1, "kotlinx.coroutines.scheduler.keep.alive.sec"

    const-wide/16 v2, 0x3c

    invoke-static/range {v1 .. v7}, Lcom/google/android/gms/common/api/internal/n;->h(Ljava/lang/String;JJJ)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v0

    sput-wide v0, Lgd/i;->e:J

    sget-object v0, Lgd/e;->a:Lgd/e;

    sput-object v0, Lgd/i;->f:Lgd/e;

    new-instance v0, Lcom/unity3d/scar/adapter/common/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/unity3d/scar/adapter/common/a;-><init>(I)V

    sput-object v0, Lgd/i;->g:Lcom/unity3d/scar/adapter/common/a;

    new-instance v0, Lcom/unity3d/scar/adapter/common/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/unity3d/scar/adapter/common/a;-><init>(I)V

    sput-object v0, Lgd/i;->h:Lcom/unity3d/scar/adapter/common/a;

    return-void
.end method
