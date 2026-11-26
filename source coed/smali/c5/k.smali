###### Class c5.k (c5.k)
.class public final Lc5/k;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/r;


# instance fields
.field public final a:Ld7/c0;

.field public final b:Lc5/m0;

.field public c:Lc5/j1;

.field public d:Ld7/r;

.field public e:Z

.field public f:Z


# direct methods
.method public constructor <init>(Lc5/m0;Ld7/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/k;->b:Lc5/m0;

    new-instance p1, Ld7/c0;

    invoke-direct {p1, p2}, Ld7/c0;-><init>(Ld7/b;)V

    iput-object p1, p0, Lc5/k;->a:Ld7/c0;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lc5/k;->e:Z

    return-void
.end method


# virtual methods
.method public final getPlaybackParameters()Lc5/f1;
    .registers 2

    iget-object v0, p0, Lc5/k;->d:Ld7/r;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Ld7/r;->getPlaybackParameters()Lc5/f1;

    move-result-object v0

    return-object v0

    :cond_9
    iget-object v0, p0, Lc5/k;->a:Ld7/c0;

    iget-object v0, v0, Ld7/c0;->e:Lc5/f1;

    return-object v0
.end method

.method public final getPositionUs()J
    .registers 3

    iget-boolean v0, p0, Lc5/k;->e:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lc5/k;->a:Ld7/c0;

    invoke-virtual {v0}, Ld7/c0;->getPositionUs()J

    move-result-wide v0

    return-wide v0

    :cond_b
    iget-object v0, p0, Lc5/k;->d:Ld7/r;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Ld7/r;->getPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public final setPlaybackParameters(Lc5/f1;)V
    .registers 3

    iget-object v0, p0, Lc5/k;->d:Ld7/r;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1}, Ld7/r;->setPlaybackParameters(Lc5/f1;)V

    iget-object p1, p0, Lc5/k;->d:Ld7/r;

    invoke-interface {p1}, Ld7/r;->getPlaybackParameters()Lc5/f1;

    move-result-object p1

    :cond_d
    iget-object v0, p0, Lc5/k;->a:Ld7/c0;

    invoke-virtual {v0, p1}, Ld7/c0;->setPlaybackParameters(Lc5/f1;)V

    return-void
.end method
