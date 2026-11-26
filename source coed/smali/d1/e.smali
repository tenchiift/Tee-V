###### Class d1.e (d1.e)
.class public final Ld1/e;
.super Ld1/d;


# instance fields
.field public s:Ld1/f;

.field public t:F

.field public u:Z


# direct methods
.method public constructor <init>(Ll9/o;Lk7/c;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ld1/d;-><init>(Ll9/o;Lk7/c;)V

    const/4 p1, 0x0

    iput-object p1, p0, Ld1/e;->s:Ld1/f;

    const p1, 0x7f7fffff    # Float.MAX_VALUE

    iput p1, p0, Ld1/e;->t:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Ld1/e;->u:Z

    return-void
.end method


# virtual methods
.method public final d(F)V
    .registers 7

    iget-boolean v0, p0, Ld1/d;->f:Z

    if-eqz v0, :cond_7

    iput p1, p0, Ld1/e;->t:F

    return-void

    :cond_7
    iget-object v0, p0, Ld1/e;->s:Ld1/f;

    if-nez v0, :cond_12

    new-instance v0, Ld1/f;

    invoke-direct {v0, p1}, Ld1/f;-><init>(F)V

    iput-object v0, p0, Ld1/e;->s:Ld1/f;

    :cond_12
    iget-object v0, p0, Ld1/e;->s:Ld1/f;

    float-to-double v1, p1

    iput-wide v1, v0, Ld1/f;->i:D

    double-to-float p1, v1

    float-to-double v1, p1

    iget p1, p0, Ld1/d;->g:F

    float-to-double v3, p1

    cmpl-double p1, v1, v3

    if-gtz p1, :cond_98

    iget p1, p0, Ld1/d;->h:F

    float-to-double v3, p1

    cmpg-double p1, v1, v3

    if-ltz p1, :cond_90

    iget p1, p0, Ld1/d;->j:F

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float p1, p1, v1

    float-to-double v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    iput-wide v1, v0, Ld1/f;->d:D

    const-wide v3, 0x404f400000000000L    # 62.5

    mul-double v1, v1, v3

    iput-wide v1, v0, Ld1/f;->e:D

    invoke-static {}, Ld1/d;->b()Ld1/a;

    move-result-object p1

    iget-object p1, p1, Ld1/a;->e:Ld1/a$d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object p1, p1, Ld1/a$d;->b:Landroid/os/Looper;

    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    if-ne v0, p1, :cond_88

    iget-boolean p1, p0, Ld1/d;->f:Z

    if-nez p1, :cond_87

    if-nez p1, :cond_87

    const/4 p1, 0x1

    iput-boolean p1, p0, Ld1/d;->f:Z

    iget-boolean p1, p0, Ld1/d;->c:Z

    if-nez p1, :cond_69

    iget-object p1, p0, Ld1/d;->e:Lk7/c;

    iget-object v0, p0, Ld1/d;->d:Ll9/o;

    invoke-virtual {p1, v0}, Lk7/c;->l(Ll9/o;)F

    move-result p1

    iput p1, p0, Ld1/d;->b:F

    :cond_69
    iget p1, p0, Ld1/d;->b:F

    iget v0, p0, Ld1/d;->g:F

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_7f

    iget v0, p0, Ld1/d;->h:F

    cmpg-float p1, p1, v0

    if-ltz p1, :cond_7f

    invoke-static {}, Ld1/d;->b()Ld1/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Ld1/a;->a(Ld1/e;)V

    return-void

    :cond_7f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Starting value need to be in between min value and max value"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_87
    return-void

    :cond_88
    new-instance p1, Landroid/util/AndroidRuntimeException;

    const-string v0, "Animations may only be started on the same thread as the animation handler"

    invoke-direct {p1, v0}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_90
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Final position of the spring cannot be less than the min value."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_98
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Final position of the spring cannot be greater than the max value."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e()V
    .registers 6

    iget-object v0, p0, Ld1/e;->s:Ld1/f;

    iget-wide v0, v0, Ld1/f;->b:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_2f

    invoke-static {}, Ld1/d;->b()Ld1/a;

    move-result-object v0

    iget-object v0, v0, Ld1/a;->e:Ld1/a$d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    iget-object v0, v0, Ld1/a$d;->b:Landroid/os/Looper;

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne v1, v0, :cond_27

    iget-boolean v0, p0, Ld1/d;->f:Z

    if-eqz v0, :cond_26

    const/4 v0, 0x1

    iput-boolean v0, p0, Ld1/e;->u:Z

    :cond_26
    return-void

    :cond_27
    new-instance v0, Landroid/util/AndroidRuntimeException;

    const-string v1, "Animations may only be started on the same thread as the animation handler"

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2f
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Spring animations can only come to an end when there is damping"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
