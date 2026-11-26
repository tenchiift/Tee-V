###### Class rh.j (rh.j)
.class public final Lrh/j;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;


# instance fields
.field public final synthetic a:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field public final synthetic c:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lkg/e3;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic e:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic f:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lpc/a;Lpc/a;Lpc/l;Lpc/l;Lpc/a;Lpc/l;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lpc/a<",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;",
            "Lpc/l<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lpc/l<",
            "-",
            "Lkg/e3;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lpc/a<",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lrh/j;->a:Lpc/a;

    iput-object p2, p0, Lrh/j;->b:Lpc/a;

    iput-object p3, p0, Lrh/j;->c:Lpc/l;

    iput-object p4, p0, Lrh/j;->d:Lpc/l;

    iput-object p5, p0, Lrh/j;->e:Lpc/a;

    iput-object p6, p0, Lrh/j;->f:Lpc/l;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDoubleTap(Landroid/view/MotionEvent;)Z
    .registers 5

    iget-object v0, p0, Lrh/j;->b:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    iget-object v1, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    sget v2, Lrh/k;->a:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {v2, p1, v1, v0}, Lrh/k;->c(Ljava/lang/Float;Ljava/lang/Float;II)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lrh/j;->f:Lpc/l;

    if-eqz v0, :cond_3d

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_3d
    invoke-static {p1}, Lrh/k;->b(Ljava/lang/String;)Lkg/e3;

    move-result-object p1

    if-nez p1, :cond_45

    const/4 p1, 0x0

    return p1

    :cond_45
    iget-object v0, p0, Lrh/j;->d:Lpc/l;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public final onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 14

    const/4 v0, 0x0

    if-nez p1, :cond_5

    goto/16 :goto_172

    :cond_5
    iget-object v1, p0, Lrh/j;->b:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    sget v3, Lrh/k;->a:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v3, v4, v2, v1}, Lrh/k;->c(Ljava/lang/Float;Ljava/lang/Float;II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-static {v4, v5, v2, v1}, Lrh/k;->c(Ljava/lang/Float;Ljava/lang/Float;II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_be

    const-string v2, "tl"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "bl"

    const-string v7, "l"

    if-nez v5, :cond_69

    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_69

    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_67

    goto :goto_69

    :cond_67
    const/4 v5, 0x0

    goto :goto_6a

    :cond_69
    :goto_69
    const/4 v5, 0x1

    :goto_6a
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7f

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7f

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7d

    goto :goto_7f

    :cond_7d
    const/4 v2, 0x0

    goto :goto_80

    :cond_7f
    :goto_7f
    const/4 v2, 0x1

    :goto_80
    if-eqz v5, :cond_86

    if-eqz v2, :cond_86

    move-object v1, v7

    move-object v3, v1

    :cond_86
    const-string v2, "tr"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "br"

    const-string v7, "r"

    if-nez v5, :cond_a1

    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a1

    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9f

    goto :goto_a1

    :cond_9f
    const/4 v5, 0x0

    goto :goto_a2

    :cond_a1
    :goto_a1
    const/4 v5, 0x1

    :goto_a2
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b7

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b7

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b5

    goto :goto_b7

    :cond_b5
    const/4 v2, 0x0

    goto :goto_b8

    :cond_b7
    :goto_b7
    const/4 v2, 0x1

    :goto_b8
    if-eqz v5, :cond_be

    if-eqz v2, :cond_be

    move-object v1, v7

    move-object v3, v1

    :cond_be
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c7

    sget-object p1, Lag/g0;->c:Lcc/n;

    return v0

    :cond_c7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/16 p2, 0xa

    int-to-float p2, p2

    div-float/2addr v5, p2

    cmpg-float v5, v1, v5

    if-gez v5, :cond_109

    div-float/2addr p1, p2

    cmpg-float p1, v2, p1

    if-gez p1, :cond_109

    sget-object p1, Lag/g0;->c:Lcc/n;

    return v0

    :cond_109
    div-float/2addr v1, p2

    div-float/2addr v2, p2

    iget-object p1, p0, Lrh/j;->d:Lpc/l;

    const/4 p2, 0x0

    const-wide v5, 0x3fe999999999999aL    # 0.8

    cmpl-float v7, v1, v2

    if-lez v7, :cond_143

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p4

    float-to-double v1, p4

    sget p4, Lrh/k;->a:I

    int-to-double v7, p4

    mul-double v7, v7, v5

    cmpg-double p4, v1, v7

    if-gez p4, :cond_128

    sget-object p1, Lag/g0;->c:Lcc/n;

    return v0

    :cond_128
    cmpl-float p2, p3, p2

    if-lez p2, :cond_12e

    const/4 p2, 0x1

    goto :goto_12f

    :cond_12e
    const/4 p2, 0x0

    :goto_12f
    invoke-static {v3, v4, p2}, Lrh/k;->d(Ljava/lang/String;ZZ)Lkg/e3;

    move-result-object p2

    if-nez p2, :cond_136

    goto :goto_172

    :cond_136
    sget-object p3, Lag/g0;->c:Lcc/n;

    invoke-interface {p1, p2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_143
    cmpl-float p3, v2, v1

    if-lez p3, :cond_172

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p3

    float-to-double v1, p3

    sget p3, Lrh/k;->a:I

    int-to-double v7, p3

    mul-double v7, v7, v5

    cmpg-double p3, v1, v7

    if-gez p3, :cond_158

    sget-object p1, Lag/g0;->c:Lcc/n;

    return v0

    :cond_158
    cmpl-float p2, p4, p2

    if-lez p2, :cond_15d

    goto :goto_15e

    :cond_15d
    const/4 v4, 0x0

    :goto_15e
    invoke-static {v3, v0, v4}, Lrh/k;->d(Ljava/lang/String;ZZ)Lkg/e3;

    move-result-object p2

    if-nez p2, :cond_165

    goto :goto_172

    :cond_165
    sget-object p3, Lag/g0;->c:Lcc/n;

    invoke-interface {p1, p2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_172
    :goto_172
    return v0
.end method

.method public final onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x1

    iget-object v1, p0, Lrh/j;->a:Lpc/a;

    if-eqz v1, :cond_12

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-ne v1, v0, :cond_12

    goto :goto_64

    :cond_12
    iget-object v1, p0, Lrh/j;->b:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    sget v3, Lrh/k;->a:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {v3, p1, v2, v1}, Lrh/k;->c(Ljava/lang/Float;Ljava/lang/Float;II)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lrh/j;->c:Lpc/l;

    if-eqz v1, :cond_4f

    invoke-interface {v1, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_4f
    invoke-static {p1}, Lrh/k;->e(Ljava/lang/String;)Lkg/e3;

    move-result-object p1

    if-eqz p1, :cond_65

    iget-object v1, p0, Lrh/j;->d:Lpc/l;

    invoke-interface {v1, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_64

    goto :goto_65

    :cond_64
    :goto_64
    return v0

    :cond_65
    :goto_65
    iget-object p1, p0, Lrh/j;->e:Lpc/a;

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    return v0
.end method
