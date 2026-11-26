###### Class r4.a (r4.a)
.class public final Lr4/a;
.super Lc4/e0;

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lc4/e0;",
        "Landroid/os/Handler$Callback;"
    }
.end annotation


# instance fields
.field public final h:Ls4/d;

.field public final i:Lr4/a$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr4/a$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final j:Landroid/os/Handler;

.field public final k:Lc4/a0;

.field public final l:Lc4/c0;

.field public m:Z

.field public n:J

.field public o:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lq4/p;Ls4/d;Lr4/a$a;Landroid/os/Looper;)V
    .registers 8

    const/4 v0, 0x1

    new-array v1, v0, [Lc4/d0;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-direct {p0, v1}, Lc4/e0;-><init>([Lc4/d0;)V

    iput-object p2, p0, Lr4/a;->h:Ls4/d;

    iput-object p3, p0, Lr4/a;->i:Lr4/a$a;

    if-nez p4, :cond_11

    const/4 p1, 0x0

    goto :goto_16

    :cond_11
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p4, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    :goto_16
    iput-object p1, p0, Lr4/a;->j:Landroid/os/Handler;

    new-instance p1, Lc4/a0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr4/a;->k:Lc4/a0;

    new-instance p1, Lc4/c0;

    invoke-direct {p1, v0}, Lc4/c0;-><init>(I)V

    iput-object p1, p0, Lr4/a;->l:Lc4/c0;

    return-void
.end method


# virtual methods
.method public final c()J
    .registers 3

    const-wide/16 v0, -0x3

    return-wide v0
.end method

.method public final h()Z
    .registers 2

    iget-boolean v0, p0, Lr4/a;->m:Z

    return v0
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 3

    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v0, p0, Lr4/a;->i:Lr4/a$a;

    invoke-interface {v0, p1}, Lr4/a$a;->n(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final i()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final k()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lr4/a;->o:Ljava/lang/Object;

    invoke-super {p0}, Lc4/e0;->k()V

    return-void
.end method

.method public final q(JJZ)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-boolean p3, p0, Lr4/a;->m:Z

    if-nez p3, :cond_3f

    iget-object p3, p0, Lr4/a;->o:Ljava/lang/Object;

    if-nez p3, :cond_3f

    iget-object v5, p0, Lr4/a;->l:Lc4/c0;

    invoke-virtual {v5}, Lc4/c0;->a()V

    iget-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    iget v1, p0, Lc4/e0;->f:I

    iget-object v4, p0, Lr4/a;->k:Lc4/a0;

    move-wide v2, p1

    invoke-interface/range {v0 .. v5}, Lc4/d0$a;->p(IJLc4/a0;Lc4/c0;)I

    move-result p1

    const/4 p2, -0x3

    if-ne p1, p2, :cond_38

    iget-wide p1, v5, Lc4/c0;->e:J

    iput-wide p1, p0, Lr4/a;->n:J

    :try_start_1f
    iget-object p1, p0, Lr4/a;->h:Ls4/d;

    iget-object p2, v5, Lc4/c0;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    iget p3, v5, Lc4/c0;->c:I

    invoke-virtual {p1, p3, p2}, Ls4/d;->d(I[B)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lr4/a;->o:Ljava/lang/Object;
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_2f} :catch_30

    goto :goto_40

    :catch_30
    move-exception v0

    move-object p1, v0

    new-instance p2, Lc4/h;

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_38
    const/4 p2, -0x1

    if-ne p1, p2, :cond_40

    const/4 p1, 0x1

    iput-boolean p1, p0, Lr4/a;->m:Z

    goto :goto_40

    :cond_3f
    move-wide v2, p1

    :cond_40
    :goto_40
    iget-object p1, p0, Lr4/a;->o:Ljava/lang/Object;

    if-eqz p1, :cond_5f

    iget-wide p2, p0, Lr4/a;->n:J

    cmp-long p4, p2, v2

    if-gtz p4, :cond_5f

    iget-object p2, p0, Lr4/a;->j:Landroid/os/Handler;

    if-eqz p2, :cond_57

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_5c

    :cond_57
    iget-object p2, p0, Lr4/a;->i:Lr4/a$a;

    invoke-interface {p2, p1}, Lr4/a$a;->n(Ljava/lang/Object;)V

    :goto_5c
    const/4 p1, 0x0

    iput-object p1, p0, Lr4/a;->o:Ljava/lang/Object;

    :cond_5f
    return-void
.end method

.method public final r(Lcom/google/android/exoplayer/MediaFormat;)Z
    .registers 3

    iget-object p1, p1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget-object v0, p0, Lr4/a;->h:Ls4/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "application/id3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final s(J)V
    .registers 3

    const/4 p1, 0x0

    iput-object p1, p0, Lr4/a;->o:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lr4/a;->m:Z

    return-void
.end method

###### Class r4.a.InterfaceC0326a (r4.a$a)
.class public interface abstract Lr4/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract n(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method
