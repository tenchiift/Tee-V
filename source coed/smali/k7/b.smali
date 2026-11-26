###### Class k7.b (k7.b)
.class public final Lk7/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lo7/b;

.field public b:J

.field public final c:Lk7/d;

.field public d:Ljava/util/ArrayList;

.field public final e:Landroid/util/SparseIntArray;

.field public final f:Lk7/z0;

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayDeque;

.field public final i:Lcom/google/android/gms/internal/cast/i0;

.field public final j:Lk7/y0;

.field public k:Lcom/google/android/gms/common/api/internal/BasePendingResult;

.field public l:Lcom/google/android/gms/common/api/internal/BasePendingResult;

.field public final m:Ljava/util/HashSet;


# direct methods
.method public constructor <init>(Lk7/d;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lk7/b;->m:Ljava/util/HashSet;

    new-instance v0, Lo7/b;

    const-string v1, "MediaQueue"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lk7/b;->a:Lo7/b;

    iput-object p1, p0, Lk7/b;->c:Lk7/d;

    const/4 v0, 0x1

    const/16 v1, 0x14

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lk7/b;->d:Ljava/util/ArrayList;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lk7/b;->e:Landroid/util/SparseIntArray;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lk7/b;->g:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Lk7/b;->h:Ljava/util/ArrayDeque;

    new-instance v0, Lcom/google/android/gms/internal/cast/i0;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lk7/b;->i:Lcom/google/android/gms/internal/cast/i0;

    new-instance v0, Lk7/y0;

    invoke-direct {v0, p0}, Lk7/y0;-><init>(Lk7/b;)V

    iput-object v0, p0, Lk7/b;->j:Lk7/y0;

    new-instance v0, Lk7/a1;

    invoke-direct {v0, p0}, Lk7/a1;-><init>(Lk7/b;)V

    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object p1, p1, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    new-instance p1, Lk7/z0;

    invoke-direct {p1, p0}, Lk7/z0;-><init>(Lk7/b;)V

    iput-object p1, p0, Lk7/b;->f:Lk7/z0;

    invoke-virtual {p0}, Lk7/b;->d()J

    move-result-wide v0

    iput-wide v0, p0, Lk7/b;->b:J

    invoke-virtual {p0}, Lk7/b;->c()V

    return-void
.end method

.method public static bridge synthetic a(Lk7/b;)V
    .registers 4

    iget-object v0, p0, Lk7/b;->e:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    const/4 v1, 0x0

    :goto_6
    iget-object v2, p0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_20

    iget-object v2, p0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_20
    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    invoke-virtual {p0}, Lk7/b;->f()V

    iget-object v0, p0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lk7/b;->e:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, p0, Lk7/b;->f:Lk7/z0;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    iget-object v0, p0, Lk7/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lk7/b;->i:Lcom/google/android/gms/internal/cast/i0;

    iget-object v1, p0, Lk7/b;->j:Lk7/y0;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lk7/b;->h:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    iget-object v0, p0, Lk7/b;->l:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->a()V

    iput-object v1, p0, Lk7/b;->l:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    :cond_2d
    iget-object v0, p0, Lk7/b;->k:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->a()V

    iput-object v1, p0, Lk7/b;->k:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    :cond_36
    iget-object v0, p0, Lk7/b;->m:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/b$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_3c

    :cond_4c
    invoke-virtual {p0}, Lk7/b;->e()V

    return-void
.end method

.method public final c()V
    .registers 7

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-wide v1, p0, Lk7/b;->b:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_e

    goto :goto_12

    :cond_e
    iget-object v1, p0, Lk7/b;->l:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    if-eqz v1, :cond_13

    :goto_12
    return-void

    :cond_13
    const/4 v2, 0x0

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->a()V

    iput-object v2, p0, Lk7/b;->l:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    :cond_1b
    iget-object v1, p0, Lk7/b;->k:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    if-eqz v1, :cond_24

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->a()V

    iput-object v2, p0, Lk7/b;->k:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    :cond_24
    iget-object v1, p0, Lk7/b;->c:Lk7/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v1}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_37

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    move-result-object v0

    goto :goto_3f

    :cond_37
    new-instance v0, Lk7/p;

    invoke-direct {v0, v1}, Lk7/p;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    :goto_3f
    iput-object v0, p0, Lk7/b;->l:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    new-instance v1, Lk7/w0;

    invoke-direct {v1, p0}, Lk7/w0;-><init>(Lk7/b;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->g(Lr7/i;)V

    return-void
.end method

.method public final d()J
    .registers 7

    iget-object v0, p0, Lk7/b;->c:Lk7/d;

    invoke-virtual {v0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_2c

    iget-object v1, v0, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    if-nez v1, :cond_e

    const/4 v1, -0x1

    goto :goto_10

    :cond_e
    iget v1, v1, Lcom/google/android/gms/cast/MediaInfo;->b:I

    :goto_10
    iget v2, v0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    iget v3, v0, Lcom/google/android/gms/cast/MediaStatus;->f:I

    iget v4, v0, Lcom/google/android/gms/cast/MediaStatus;->l:I

    const/4 v5, 0x1

    if-eq v2, v5, :cond_1a

    goto :goto_29

    :cond_1a
    if-eq v3, v5, :cond_26

    const/4 v2, 0x2

    if-eq v3, v2, :cond_23

    const/4 v1, 0x3

    if-eq v3, v1, :cond_26

    goto :goto_2c

    :cond_23
    if-eq v1, v2, :cond_29

    goto :goto_2c

    :cond_26
    if-nez v4, :cond_29

    goto :goto_2c

    :cond_29
    :goto_29
    iget-wide v0, v0, Lcom/google/android/gms/cast/MediaStatus;->b:J

    return-wide v0

    :cond_2c
    :goto_2c
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Lk7/b;->m:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/b$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_6

    :cond_16
    return-void
.end method

.method public final f()V
    .registers 3

    iget-object v0, p0, Lk7/b;->m:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/b$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_6

    :cond_16
    return-void
.end method

###### Class k7.b.a (k7.b$a)
.class public abstract Lk7/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class k7.w0 (k7.w0)
.class public final synthetic Lk7/w0;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/i;


# instance fields
.field public final synthetic a:Lk7/b;


# direct methods
.method public synthetic constructor <init>(Lk7/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/w0;->a:Lk7/b;

    return-void
.end method


# virtual methods
.method public final a(Lr7/h;)V
    .registers 7

    check-cast p1, Lk7/d$c;

    invoke-interface {p1}, Lr7/h;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    iget v0, p1, Lcom/google/android/gms/common/api/Status;->b:I

    iget-object v1, p0, Lk7/w0;->a:Lk7/b;

    if-eqz v0, :cond_32

    iget-object v2, v1, Lk7/b;->a:Lo7/b;

    iget-object p1, p1, Lcom/google/android/gms/common/api/Status;->c:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error fetching queue item ids, statusCode="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", statusMessage="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v3, v2, Lo7/b;->a:Ljava/lang/String;

    invoke-virtual {v2, p1, v0}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    const/4 p1, 0x0

    iput-object p1, v1, Lk7/b;->l:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    iget-object p1, v1, Lk7/b;->h:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_49

    iget-object p1, v1, Lk7/b;->i:Lcom/google/android/gms/internal/cast/i0;

    iget-object v0, v1, Lk7/b;->j:Lk7/y0;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_49
    return-void
.end method
