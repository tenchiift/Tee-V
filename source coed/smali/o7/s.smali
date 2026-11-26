###### Class o7.s (o7.s)
.class public Lo7/s;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lo7/b;

.field public final b:Ljava/lang/String;

.field public c:Lk7/y;

.field public final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lo7/q;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lo7/a;->b(Ljava/lang/String;)V

    iput-object p1, p0, Lo7/s;->b:Ljava/lang/String;

    new-instance p1, Lo7/b;

    const-string v0, "MediaControlChannel"

    invoke-direct {p1, v0}, Lo7/b;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lo7/s;->a:Lo7/b;

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_23

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_21

    :cond_1f
    const-string v0, "[null] "

    :goto_21
    iput-object v0, p1, Lo7/b;->c:Ljava/lang/String;

    :cond_23
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Lj$/util/DesugarCollections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lo7/s;->d:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Lo7/q;)V
    .registers 3

    iget-object v0, p0, Lo7/s;->d:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b()J
    .registers 5

    iget-object v0, p0, Lo7/s;->c:Lk7/y;

    if-nez v0, :cond_17

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lo7/s;->a:Lo7/b;

    iget-object v2, v1, Lo7/b;->a:Ljava/lang/String;

    const-string v3, "Attempt to generate requestId without a sink"

    invoke-virtual {v1, v3, v0}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_17
    iget-object v0, v0, Lk7/y;->b:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    return-wide v0
.end method

.method public final c(JLjava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    iget-object v0, p0, Lo7/s;->c:Lk7/y;

    const/4 v1, 0x0

    if-nez v0, :cond_15

    new-array p1, v1, [Ljava/lang/Object;

    iget-object p2, p0, Lo7/s;->a:Lo7/b;

    iget-object p3, p2, Lo7/b;->a:Ljava/lang/String;

    const-string v0, "Attempt to send text message without a sink"

    invoke-virtual {p2, v0, p1}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_15
    iget-object v2, v0, Lk7/y;->a:Li7/x0;

    if-eqz v2, :cond_6e

    check-cast v2, Li7/c0;

    iget-object v3, p0, Lo7/s;->b:Ljava/lang/String;

    invoke-static {v3}, Lo7/a;->b(Ljava/lang/String;)V

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_66

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v4

    const/high16 v5, 0x80000

    if-gt v4, v5, :cond_4f

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v1

    new-instance v4, Li7/u;

    invoke-direct {v4, v2, v3, p3}, Li7/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v4, v1, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/16 p3, 0x20d5

    iput p3, v1, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object p3

    const/4 v1, 0x1

    invoke-virtual {v2, v1, p3}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    move-result-object p3

    new-instance v1, Lk7/x;

    invoke-direct {v1, v0, p1, p2}, Lk7/x;-><init>(Lk7/y;J)V

    invoke-virtual {p3, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    return-void

    :cond_4f
    sget-object p1, Li7/c0;->F:Lo7/b;

    new-array p2, v1, [Ljava/lang/Object;

    iget-object p3, p1, Lo7/b;->a:Ljava/lang/String;

    const-string v0, "Message send failed. Message exceeds maximum size"

    invoke-virtual {p1, v0, p2}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Message exceeds maximum size524288"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_66
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The message payload cannot be null or empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Device is not connected"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class k7.x (k7.x)
.class public final synthetic Lk7/x;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# instance fields
.field public final synthetic a:Lk7/y;

.field public final synthetic b:J


# direct methods
.method public synthetic constructor <init>(Lk7/y;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/x;->a:Lk7/y;

    iput-wide p2, p0, Lk7/x;->b:J

    return-void
.end method


# virtual methods
.method public final onFailure(Ljava/lang/Exception;)V
    .registers 7

    instance-of v0, p1, Lr7/b;

    if-eqz v0, :cond_b

    check-cast p1, Lr7/b;

    iget-object p1, p1, Lr7/b;->a:Lcom/google/android/gms/common/api/Status;

    iget p1, p1, Lcom/google/android/gms/common/api/Status;->b:I

    goto :goto_d

    :cond_b
    const/16 p1, 0xd

    :goto_d
    iget-object v0, p0, Lk7/x;->a:Lk7/y;

    iget-object v0, v0, Lk7/y;->c:Lk7/d;

    iget-object v0, v0, Lk7/d;->c:Lo7/n;

    iget-object v0, v0, Lo7/s;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo7/q;

    const/4 v2, 0x0

    iget-wide v3, p0, Lk7/x;->b:J

    invoke-virtual {v1, v3, v4, p1, v2}, Lo7/q;->b(JILo7/m;)V

    goto :goto_19

    :cond_2c
    return-void
.end method
