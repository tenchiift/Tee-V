###### Class cd.h0 (cd.h0)
.class public final Lcd/h0;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/r0;
.implements Lcd/d;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcd/h0;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(IZ)V
    .registers 5

    iget-object p1, p0, Lcd/h0;->a:Ljava/lang/Object;

    check-cast p1, Lm7/b;

    if-eqz p2, :cond_22

    iget-object p2, p1, Lm7/b;->d:Ljava/util/HashSet;

    invoke-virtual {p2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/cast/w;

    iget-object v1, p1, Lm7/b;->e:Lbg/g;

    invoke-virtual {v1}, Lbg/g;->g()J

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/w;->g()V

    goto :goto_c

    :cond_21
    return-void

    :cond_22
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public b(Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;)V
    .registers 9

    iget-object v0, p0, Lcd/h0;->a:Ljava/lang/Object;

    check-cast v0, Lm7/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->getProgress()I

    move-result p1

    iget-object v1, v0, Lm7/b;->e:Lbg/g;

    iget-object v2, v0, Lm7/b;->d:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/cast/w;

    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/cast/w;->f(Z)V

    goto :goto_13

    :cond_24
    invoke-virtual {v0}, Lm7/b;->p()Lk7/d;

    move-result-object v0

    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v2

    if-eqz v2, :cond_4d

    int-to-long v2, p1

    invoke-virtual {v1}, Lbg/g;->g()J

    move-result-wide v5

    add-long/2addr v5, v2

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_44

    invoke-virtual {v1, v5, v6}, Lbg/g;->n(J)Z

    move-result p1

    if-eqz p1, :cond_44

    goto :goto_45

    :cond_44
    const/4 v4, 0x0

    :goto_45
    new-instance p1, Li7/e;

    invoke-direct {p1, v5, v6, v4}, Li7/e;-><init>(JZ)V

    invoke-virtual {v0, p1}, Lk7/d;->s(Li7/e;)Lcom/google/android/gms/common/api/internal/BasePendingResult;

    :cond_4d
    return-void
.end method

.method public collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcd/h0;->a:Ljava/lang/Object;

    check-cast v0, Lcd/s0;

    invoke-virtual {v0, p1, p2}, Lcd/s0;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method

.method public getValue()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcd/h0;->a:Ljava/lang/Object;

    check-cast v0, Lcd/s0;

    invoke-virtual {v0}, Lcd/s0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
