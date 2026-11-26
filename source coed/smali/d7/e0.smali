###### Class d7.e0 (d7.e0)
.class public final Ld7/e0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/k;


# static fields
.field public static final b:Ljava/util/ArrayList;


# instance fields
.field public final a:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Ld7/e0;->b:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld7/e0;->a:Landroid/os/Handler;

    return-void
.end method

.method public static l()Ld7/e0$a;
    .registers 2

    sget-object v0, Ld7/e0;->b:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    new-instance v1, Ld7/e0$a;

    invoke-direct {v1}, Ld7/e0$a;-><init>()V

    goto :goto_1d

    :catchall_f
    move-exception v1

    goto :goto_1f

    :cond_11
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ld7/e0$a;

    :goto_1d
    monitor-exit v0

    return-object v1

    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_f

    throw v1
.end method


# virtual methods
.method public final a()Z
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    return v0
.end method

.method public final b(I)Ld7/e0$a;
    .registers 4

    invoke-static {}, Ld7/e0;->l()Ld7/e0$a;

    move-result-object v0

    iget-object v1, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v1, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    iput-object p1, v0, Ld7/e0$a;->a:Landroid/os/Message;

    return-object v0
.end method

.method public final c()V
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public final d(ILjava/lang/Object;)Ld7/e0$a;
    .registers 5

    invoke-static {}, Ld7/e0;->l()Ld7/e0$a;

    move-result-object v0

    iget-object v1, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v1, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iput-object p1, v0, Ld7/e0$a;->a:Landroid/os/Message;

    return-object v0
.end method

.method public final e(III)Ld7/e0$a;
    .registers 6

    invoke-static {}, Ld7/e0;->l()Ld7/e0$a;

    move-result-object v0

    iget-object v1, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v1, p1, p2, p3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    iput-object p1, v0, Ld7/e0$a;->a:Landroid/os/Message;

    return-object v0
.end method

.method public final f(ILjava/lang/Object;)Ld7/e0$a;
    .registers 7

    invoke-static {}, Ld7/e0;->l()Ld7/e0$a;

    move-result-object v0

    iget-object v1, p0, Ld7/e0;->a:Landroid/os/Handler;

    const/16 v2, 0x14

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, p1, p2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iput-object p1, v0, Ld7/e0$a;->a:Landroid/os/Message;

    return-object v0
.end method

.method public final g(Ld7/k$a;)Z
    .registers 4

    check-cast p1, Ld7/e0$a;

    iget-object v0, p1, Ld7/e0$a;->a:Landroid/os/Message;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    move-result v0

    invoke-virtual {p1}, Ld7/e0$a;->a()V

    return v0
.end method

.method public final h()V
    .registers 3

    const/4 v0, 0x2

    iget-object v1, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public final i(Ljava/lang/Runnable;)Z
    .registers 3

    iget-object v0, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method public final j(J)Z
    .registers 5

    const/4 v0, 0x2

    iget-object v1, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->sendEmptyMessageAtTime(IJ)Z

    move-result p1

    return p1
.end method

.method public final k(I)Z
    .registers 3

    iget-object v0, p0, Ld7/e0;->a:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    move-result p1

    return p1
.end method

###### Class d7.e0.a (d7.e0$a)
.class public final Ld7/e0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/k$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Landroid/os/Message;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, Ld7/e0$a;->a:Landroid/os/Message;

    sget-object v0, Ld7/e0;->b:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0x32

    if-ge v1, v2, :cond_14

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :catchall_12
    move-exception v1

    goto :goto_16

    :cond_14
    :goto_14
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_12

    throw v1
.end method

.method public final b()V
    .registers 2

    iget-object v0, p0, Ld7/e0$a;->a:Landroid/os/Message;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    invoke-virtual {p0}, Ld7/e0$a;->a()V

    return-void
.end method
