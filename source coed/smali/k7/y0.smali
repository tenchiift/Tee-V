###### Class k7.y0 (k7.y0)
.class public final Lk7/y0;
.super Ljava/util/TimerTask;


# instance fields
.field public final synthetic a:Lk7/b;


# direct methods
.method public constructor <init>(Lk7/b;)V
    .registers 2

    iput-object p1, p0, Lk7/y0;->a:Lk7/b;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lk7/y0;->a:Lk7/b;

    iget-object v1, v0, Lk7/b;->h:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_46

    :cond_b
    iget-object v2, v0, Lk7/b;->k:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    if-nez v2, :cond_46

    iget-wide v2, v0, Lk7/b;->b:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_46

    iget-object v2, v0, Lk7/b;->c:Lk7/d;

    invoke-static {v1}, Lo7/a;->e(Ljava/util/AbstractCollection;)[I

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "Must be called from the main thread."

    invoke-static {v4}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v2}, Lk7/d;->A()Z

    move-result v4

    if-nez v4, :cond_30

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    move-result-object v2

    goto :goto_39

    :cond_30
    new-instance v4, Lk7/q;

    invoke-direct {v4, v2, v3}, Lk7/q;-><init>(Lk7/d;[I)V

    invoke-static {v4}, Lk7/d;->B(Lk7/d0;)V

    move-object v2, v4

    :goto_39
    iput-object v2, v0, Lk7/b;->k:Lcom/google/android/gms/common/api/internal/BasePendingResult;

    new-instance v3, Lk7/x0;

    invoke-direct {v3, v0}, Lk7/x0;-><init>(Lk7/b;)V

    invoke-virtual {v2, v3}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->g(Lr7/i;)V

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    :cond_46
    :goto_46
    return-void
.end method

###### Class k7.x0 (k7.x0)
.class public final synthetic Lk7/x0;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/i;


# instance fields
.field public final synthetic a:Lk7/b;


# direct methods
.method public synthetic constructor <init>(Lk7/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/x0;->a:Lk7/b;

    return-void
.end method


# virtual methods
.method public final a(Lr7/h;)V
    .registers 7

    check-cast p1, Lk7/d$c;

    invoke-interface {p1}, Lr7/h;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    iget v0, p1, Lcom/google/android/gms/common/api/Status;->b:I

    iget-object v1, p0, Lk7/x0;->a:Lk7/b;

    if-eqz v0, :cond_32

    iget-object v2, v1, Lk7/b;->a:Lo7/b;

    iget-object p1, p1, Lcom/google/android/gms/common/api/Status;->c:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error fetching queue items, statusCode="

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

    iput-object p1, v1, Lk7/b;->k:Lcom/google/android/gms/common/api/internal/BasePendingResult;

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
