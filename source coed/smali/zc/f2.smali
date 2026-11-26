###### Class zc.f2 (zc.f2)
.class public final Lzc/f2;
.super Led/w;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final e:J


# direct methods
.method public constructor <init>(JLic/c;)V
    .registers 5

    invoke-interface {p3}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    invoke-direct {p0, p3, v0}, Led/w;-><init>(Lgc/d;Lgc/f;)V

    iput-wide p1, p0, Lzc/f2;->e:J

    return-void
.end method


# virtual methods
.method public final a0()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lzc/p1;->a0()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "(timeMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lzc/f2;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final run()V
    .registers 5

    iget-object v0, p0, Lzc/a;->c:Lgc/f;

    invoke-static {v0}, Lzc/m0;->b(Lgc/f;)Lzc/l0;

    move-result-object v0

    instance-of v1, v0, Lzc/n0;

    if-eqz v1, :cond_d

    check-cast v0, Lzc/n0;

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    iget-wide v1, p0, Lzc/f2;->e:J

    if-eqz v0, :cond_1f

    sget v3, Lyc/b;->d:I

    sget-object v3, Lyc/d;->c:Lyc/d;

    invoke-static {v1, v2, v3}, Landroidx/appcompat/widget/i;->s(JLyc/d;)J

    invoke-interface {v0}, Lzc/n0;->b()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_27

    :cond_1f
    const-string v0, "Timed out waiting for "

    const-string v3, " ms"

    invoke-static {v0, v1, v2, v3}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_27
    new-instance v1, Lzc/e2;

    invoke-direct {v1, v0, p0}, Lzc/e2;-><init>(Ljava/lang/String;Lzc/j1;)V

    invoke-virtual {p0, v1}, Lzc/p1;->C(Ljava/lang/Object;)Z

    return-void
.end method
