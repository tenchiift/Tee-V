###### Class bb.a (bb.a)
.class public final Lbb/a;
.super Ljava/lang/Object;

# interfaces
.implements Lj7/h;
.implements Lu4/e;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    packed-switch p1, :pswitch_data_1a

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lbb/a;->a:Ljava/lang/Object;

    return-void

    :pswitch_e
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lbb/a;->a:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_1a
    .packed-switch 0x2
        :pswitch_e
    .end packed-switch
.end method

.method public synthetic constructor <init>(Lcom/google/android/gms/internal/cast/z1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbb/a;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lbb/a;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(J)I
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    const/4 p1, -0x1

    return p1
.end method

.method public b(J)Ljava/util/List;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_b

    iget-object p1, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    return-object p1

    :cond_b
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1
.end method

.method public c(Lj7/f;)V
    .registers 7

    check-cast p1, Lj7/c;

    iget-object v0, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/cast/z1;

    iget-object v1, v0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    if-eqz v1, :cond_1a

    sget-object v1, Lcom/google/android/gms/internal/cast/z1;->g:Lo7/b;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, v1, Lo7/b;->a:Ljava/lang/String;

    const-string v4, "Start a session while there\'s already an active session. Create a new one."

    invoke-virtual {v1, v4, v2}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z1;->e(Lj7/c;)V

    iget-object p1, v0, Lcom/google/android/gms/internal/cast/z1;->b:Lcom/google/android/gms/internal/cast/b2;

    iget-object v1, v0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/cast/b2;->b(Lcom/google/android/gms/internal/cast/a2;)Lcom/google/android/gms/internal/cast/w2;

    move-result-object p1

    iget v1, v1, Lcom/google/android/gms/internal/cast/a2;->h:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_44

    iget-object v1, p1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v1, Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/x2;->i()Lcom/google/android/gms/internal/cast/p2;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/cast/p2;->j(Lcom/google/android/gms/internal/cast/p2;)Lcom/google/android/gms/internal/cast/o2;

    move-result-object v1

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/cast/o2;->g(I)V

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/cast/p2;

    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/cast/w2;->g(Lcom/google/android/gms/internal/cast/p2;)V

    :cond_44
    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/cast/x2;

    iget-object v0, v0, Lcom/google/android/gms/internal/cast/z1;->a:Lcom/google/android/gms/internal/cast/j0;

    const/16 v1, 0xdd

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/internal/cast/j0;->a(Lcom/google/android/gms/internal/cast/x2;I)V

    return-void
.end method

.method public d(I)J
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    invoke-static {p1}, La1/h;->d(Z)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public e()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public f(Lj7/f;I)V
    .registers 5

    check-cast p1, Lj7/c;

    iget-object v0, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/cast/z1;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z1;->d(Lj7/c;)V

    iget-object p1, v0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object p1, v0, Lcom/google/android/gms/internal/cast/z1;->b:Lcom/google/android/gms/internal/cast/b2;

    iget-object v1, v0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-virtual {p1, v1, p2}, Lcom/google/android/gms/internal/cast/b2;->a(Lcom/google/android/gms/internal/cast/a2;I)Lcom/google/android/gms/internal/cast/x2;

    move-result-object p1

    iget-object p2, v0, Lcom/google/android/gms/internal/cast/z1;->a:Lcom/google/android/gms/internal/cast/j0;

    const/16 v1, 0xe1

    invoke-virtual {p2, p1, v1}, Lcom/google/android/gms/internal/cast/j0;->a(Lcom/google/android/gms/internal/cast/x2;I)V

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/z1;->b(Lcom/google/android/gms/internal/cast/z1;)V

    iget-object p1, v0, Lcom/google/android/gms/internal/cast/z1;->d:Lcom/google/android/gms/internal/cast/i0;

    iget-object p2, v0, Lcom/google/android/gms/internal/cast/z1;->c:Lcom/google/android/gms/internal/cast/x0;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public synthetic g(Lj7/f;I)V
    .registers 4

    check-cast p1, Lj7/c;

    iget-object v0, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/cast/z1;

    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/cast/z1;->a(Lcom/google/android/gms/internal/cast/z1;Lj7/c;I)V

    return-void
.end method

.method public h(Lj7/f;Ljava/lang/String;)V
    .registers 5

    check-cast p1, Lj7/c;

    iget-object v0, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/cast/z1;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z1;->d(Lj7/c;)V

    iget-object p1, v0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    iput-object p2, p1, Lcom/google/android/gms/internal/cast/a2;->e:Ljava/lang/String;

    iget-object p2, v0, Lcom/google/android/gms/internal/cast/z1;->b:Lcom/google/android/gms/internal/cast/b2;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/cast/b2;->b(Lcom/google/android/gms/internal/cast/a2;)Lcom/google/android/gms/internal/cast/w2;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/cast/x2;

    iget-object p2, v0, Lcom/google/android/gms/internal/cast/z1;->a:Lcom/google/android/gms/internal/cast/j0;

    const/16 v1, 0xde

    invoke-virtual {p2, p1, v1}, Lcom/google/android/gms/internal/cast/j0;->a(Lcom/google/android/gms/internal/cast/x2;I)V

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/z1;->b(Lcom/google/android/gms/internal/cast/z1;)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/z1;->f()V

    return-void
.end method

.method public synthetic i(Lj7/f;I)V
    .registers 4

    check-cast p1, Lj7/c;

    iget-object v0, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/cast/z1;

    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/cast/z1;->a(Lcom/google/android/gms/internal/cast/z1;Lj7/c;I)V

    return-void
.end method

.method public j(Lj7/f;Z)V
    .registers 7

    check-cast p1, Lj7/c;

    iget-object v0, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/cast/z1;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z1;->d(Lj7/c;)V

    iget-object p1, v0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object p1, v0, Lcom/google/android/gms/internal/cast/z1;->b:Lcom/google/android/gms/internal/cast/b2;

    iget-object v1, v0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/cast/b2;->b(Lcom/google/android/gms/internal/cast/a2;)Lcom/google/android/gms/internal/cast/w2;

    move-result-object p1

    iget-object v1, p1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v1, Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/x2;->i()Lcom/google/android/gms/internal/cast/p2;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/cast/p2;->j(Lcom/google/android/gms/internal/cast/p2;)Lcom/google/android/gms/internal/cast/o2;

    move-result-object v1

    iget-boolean v2, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_2c

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v3, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_2c
    iget-object v2, v1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v2, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {v2, p2}, Lcom/google/android/gms/internal/cast/p2;->p(Lcom/google/android/gms/internal/cast/p2;Z)V

    iget-boolean p2, p1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz p2, :cond_3c

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v3, p1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_3c
    iget-object p2, p1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast p2, Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {p2, v1}, Lcom/google/android/gms/internal/cast/x2;->p(Lcom/google/android/gms/internal/cast/x2;Lcom/google/android/gms/internal/cast/p2;)V

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/cast/x2;

    iget-object p2, v0, Lcom/google/android/gms/internal/cast/z1;->a:Lcom/google/android/gms/internal/cast/j0;

    const/16 v1, 0xe3

    invoke-virtual {p2, p1, v1}, Lcom/google/android/gms/internal/cast/j0;->a(Lcom/google/android/gms/internal/cast/x2;I)V

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/z1;->b(Lcom/google/android/gms/internal/cast/z1;)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/z1;->f()V

    return-void
.end method

.method public bridge synthetic k(Lj7/f;)V
    .registers 2

    check-cast p1, Lj7/c;

    return-void
.end method

.method public l(Landroid/view/View;Landroid/view/View;Lza/r;ZZ)I
    .registers 12

    iget-object v0, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    if-eqz p4, :cond_b7

    if-ne p2, p1, :cond_1c

    invoke-virtual {p1}, Landroid/view/View;->isLaidOut()Z

    move-result p4

    if-eqz p4, :cond_17

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p4

    goto :goto_20

    :cond_17
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    goto :goto_20

    :cond_1c
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p4

    :goto_20
    invoke-interface {p3}, Lza/r;->e()Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-virtual {p2}, Landroid/view/View;->getBaseline()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_31

    invoke-virtual {p2}, Landroid/view/View;->getBaseline()I

    move-result v1

    :cond_31
    if-nez p5, :cond_74

    invoke-interface {p3}, Lza/r;->a()Z

    move-result p5

    if-eqz p5, :cond_41

    int-to-float p4, p4

    invoke-interface {p3}, Lza/r;->f()F

    move-result p5

    mul-float p5, p5, p4

    float-to-int v1, p5

    :cond_41
    invoke-interface {p3}, Lza/r;->c()Z

    move-result p4

    if-eqz p4, :cond_62

    invoke-interface {p3}, Lza/r;->f()F

    move-result p4

    cmpg-float p4, p4, v3

    if-nez p4, :cond_55

    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result p4

    add-int/2addr v1, p4

    goto :goto_62

    :cond_55
    invoke-interface {p3}, Lza/r;->f()F

    move-result p4

    cmpg-float p4, p4, v2

    if-nez p4, :cond_62

    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result p4

    sub-int/2addr v1, p4

    :cond_62
    :goto_62
    invoke-interface {p3}, Lza/r;->getOffset()I

    move-result p3

    add-int/2addr p3, v1

    if-eq p1, p2, :cond_73

    iput p3, v0, Landroid/graphics/Rect;->top:I

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, p2, v0}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    iget p1, v0, Landroid/graphics/Rect;->top:I

    return p1

    :cond_73
    return p3

    :cond_74
    invoke-interface {p3}, Lza/r;->a()Z

    move-result p5

    if-eqz p5, :cond_84

    int-to-float p4, p4

    invoke-interface {p3}, Lza/r;->f()F

    move-result p5

    sub-float p5, v2, p5

    mul-float p5, p5, p4

    float-to-int v1, p5

    :cond_84
    invoke-interface {p3}, Lza/r;->c()Z

    move-result p4

    if-eqz p4, :cond_a5

    invoke-interface {p3}, Lza/r;->f()F

    move-result p4

    cmpg-float p4, p4, v3

    if-nez p4, :cond_98

    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result p4

    sub-int/2addr v1, p4

    goto :goto_a5

    :cond_98
    invoke-interface {p3}, Lza/r;->f()F

    move-result p4

    cmpg-float p4, p4, v2

    if-nez p4, :cond_a5

    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result p4

    add-int/2addr v1, p4

    :cond_a5
    :goto_a5
    invoke-interface {p3}, Lza/r;->getOffset()I

    move-result p3

    sub-int/2addr v1, p3

    if-eq p1, p2, :cond_b6

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, p2, v0}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    iget p1, v0, Landroid/graphics/Rect;->bottom:I

    return p1

    :cond_b6
    return v1

    :cond_b7
    if-ne p2, p1, :cond_c9

    invoke-virtual {p1}, Landroid/view/View;->isLaidOut()Z

    move-result p4

    if-eqz p4, :cond_c4

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p4

    goto :goto_cd

    :cond_c4
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    goto :goto_cd

    :cond_c9
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p4

    :goto_cd
    if-nez p5, :cond_110

    invoke-interface {p3}, Lza/r;->a()Z

    move-result p5

    if-eqz p5, :cond_dd

    int-to-float p4, p4

    invoke-interface {p3}, Lza/r;->f()F

    move-result p5

    mul-float p5, p5, p4

    float-to-int v1, p5

    :cond_dd
    invoke-interface {p3}, Lza/r;->c()Z

    move-result p4

    if-eqz p4, :cond_fe

    invoke-interface {p3}, Lza/r;->f()F

    move-result p4

    cmpg-float p4, p4, v3

    if-nez p4, :cond_f1

    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result p4

    add-int/2addr v1, p4

    goto :goto_fe

    :cond_f1
    invoke-interface {p3}, Lza/r;->f()F

    move-result p4

    cmpg-float p4, p4, v2

    if-nez p4, :cond_fe

    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result p4

    sub-int/2addr v1, p4

    :cond_fe
    :goto_fe
    invoke-interface {p3}, Lza/r;->getOffset()I

    move-result p3

    add-int/2addr p3, v1

    if-eq p1, p2, :cond_10f

    iput p3, v0, Landroid/graphics/Rect;->left:I

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, p2, v0}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    iget p1, v0, Landroid/graphics/Rect;->left:I

    return p1

    :cond_10f
    return p3

    :cond_110
    invoke-interface {p3}, Lza/r;->a()Z

    move-result p5

    if-eqz p5, :cond_120

    int-to-float p4, p4

    invoke-interface {p3}, Lza/r;->f()F

    move-result p5

    sub-float p5, v2, p5

    mul-float p5, p5, p4

    float-to-int v1, p5

    :cond_120
    invoke-interface {p3}, Lza/r;->c()Z

    move-result p4

    if-eqz p4, :cond_141

    invoke-interface {p3}, Lza/r;->f()F

    move-result p4

    cmpg-float p4, p4, v3

    if-nez p4, :cond_134

    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result p4

    sub-int/2addr v1, p4

    goto :goto_141

    :cond_134
    invoke-interface {p3}, Lza/r;->f()F

    move-result p4

    cmpg-float p4, p4, v2

    if-nez p4, :cond_141

    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result p4

    add-int/2addr v1, p4

    :cond_141
    :goto_141
    invoke-interface {p3}, Lza/r;->getOffset()I

    move-result p3

    sub-int/2addr v1, p3

    if-eq p1, p2, :cond_152

    iput v1, v0, Landroid/graphics/Rect;->right:I

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, p2, v0}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    iget p1, v0, Landroid/graphics/Rect;->right:I

    return p1

    :cond_152
    return v1
.end method

.method public synthetic m(Lj7/f;I)V
    .registers 4

    check-cast p1, Lj7/c;

    iget-object v0, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/cast/z1;

    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/cast/z1;->a(Lcom/google/android/gms/internal/cast/z1;Lj7/c;I)V

    return-void
.end method

.method public n(IJZ)Ln4/m;
    .registers 7

    iget-object v0, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln4/m;

    if-eqz p4, :cond_1a

    if-nez v0, :cond_1a

    new-instance v0, Ln4/m;

    invoke-direct {v0, p2, p3}, Ln4/m;-><init>(J)V

    iget-object p2, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast p2, Landroid/util/SparseArray;

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1a
    if-nez p4, :cond_29

    if-eqz v0, :cond_27

    iget-wide p1, v0, Ln4/m;->c:J

    const-wide/high16 p3, -0x8000000000000000L

    cmp-long v1, p1, p3

    if-eqz v1, :cond_27

    return-object v0

    :cond_27
    const/4 p1, 0x0

    return-object p1

    :cond_29
    return-object v0
.end method

.method public o(Lj7/f;Ljava/lang/String;)V
    .registers 12

    check-cast p1, Lj7/c;

    iget-object p1, p0, Lbb/a;->a:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/internal/cast/z1;

    iget-object v0, p1, Lcom/google/android/gms/internal/cast/z1;->e:Landroid/content/SharedPreferences;

    sget-object v1, Lcom/google/android/gms/internal/cast/z1;->g:Lo7/b;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cast/z1;->h(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1f

    const-string p2, "Use the existing ApplicationAnalyticsSession if it is available and valid."

    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p2, v0}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p1, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {p2}, Lt7/g;->f(Ljava/lang/Object;)V

    goto/16 :goto_c8

    :cond_1f
    new-instance v2, Lcom/google/android/gms/internal/cast/a2;

    invoke-direct {v2}, Lcom/google/android/gms/internal/cast/a2;-><init>()V

    const-string v4, "application_id"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_2f

    :goto_2d
    move-object v2, v6

    goto :goto_8d

    :cond_2f
    const-string v5, ""

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/google/android/gms/internal/cast/a2;->a:Ljava/lang/String;

    const-string v4, "receiver_metrics_id"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_40

    goto :goto_2d

    :cond_40
    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/google/android/gms/internal/cast/a2;->b:Ljava/lang/String;

    const-string v4, "analytics_session_id"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4f

    goto :goto_2d

    :cond_4f
    const-wide/16 v7, 0x0

    invoke-interface {v0, v4, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    iput-wide v7, v2, Lcom/google/android/gms/internal/cast/a2;->c:J

    const-string v4, "event_sequence_number"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_60

    goto :goto_2d

    :cond_60
    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v2, Lcom/google/android/gms/internal/cast/a2;->d:I

    const-string v4, "receiver_session_id"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6f

    goto :goto_2d

    :cond_6f
    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/google/android/gms/internal/cast/a2;->e:Ljava/lang/String;

    const-string v4, "device_capabilities"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v2, Lcom/google/android/gms/internal/cast/a2;->f:I

    const-string v4, "device_model_name"

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/google/android/gms/internal/cast/a2;->g:Ljava/lang/String;

    const-string v4, "analytics_session_start_type"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v2, Lcom/google/android/gms/internal/cast/a2;->h:I

    :goto_8d
    iput-object v2, p1, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cast/z1;->h(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v4, 0x1

    if-eqz v0, :cond_ab

    const-string p2, "Use the restored ApplicationAnalyticsSession if it is valid."

    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p2, v0}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p1, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {p2}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object p2, p1, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    iget-wide v0, p2, Lcom/google/android/gms/internal/cast/a2;->c:J

    add-long/2addr v0, v4

    sput-wide v0, Lcom/google/android/gms/internal/cast/a2;->j:J

    goto :goto_c8

    :cond_ab
    const-string v0, "The restored ApplicationAnalyticsSession is not valid, create a new one."

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/google/android/gms/internal/cast/a2;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/a2;-><init>()V

    sget-wide v1, Lcom/google/android/gms/internal/cast/a2;->j:J

    add-long/2addr v1, v4

    sput-wide v1, Lcom/google/android/gms/internal/cast/a2;->j:J

    iput-object v0, p1, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {}, Lcom/google/android/gms/internal/cast/z1;->c()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/gms/internal/cast/a2;->a:Ljava/lang/String;

    iget-object v0, p1, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    iput-object p2, v0, Lcom/google/android/gms/internal/cast/a2;->e:Ljava/lang/String;

    :goto_c8
    iget-object p2, p1, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {p2}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object p2, p1, Lcom/google/android/gms/internal/cast/z1;->b:Lcom/google/android/gms/internal/cast/b2;

    iget-object v0, p1, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/cast/b2;->b(Lcom/google/android/gms/internal/cast/a2;)Lcom/google/android/gms/internal/cast/w2;

    move-result-object p2

    iget-object v0, p2, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v0, Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/x2;->i()Lcom/google/android/gms/internal/cast/p2;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p2;->j(Lcom/google/android/gms/internal/cast/p2;)Lcom/google/android/gms/internal/cast/o2;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/o2;->g(I)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/cast/p2;

    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/cast/w2;->g(Lcom/google/android/gms/internal/cast/p2;)V

    iget-object v0, p2, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v0, Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/x2;->i()Lcom/google/android/gms/internal/cast/p2;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p2;->j(Lcom/google/android/gms/internal/cast/p2;)Lcom/google/android/gms/internal/cast/o2;

    move-result-object v0

    iget-boolean v1, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v1, :cond_104

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v3, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_104
    iget-object v1, v0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v1, Lcom/google/android/gms/internal/cast/p2;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/cast/p2;->p(Lcom/google/android/gms/internal/cast/p2;Z)V

    iget-boolean v1, p2, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v1, :cond_115

    invoke-virtual {p2}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v3, p2, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_115
    iget-object v1, p2, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v1, Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cast/x2;->p(Lcom/google/android/gms/internal/cast/x2;Lcom/google/android/gms/internal/cast/p2;)V

    invoke-virtual {p2}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/internal/cast/x2;

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/z1;->a:Lcom/google/android/gms/internal/cast/j0;

    const/16 v0, 0xe2

    invoke-virtual {p1, p2, v0}, Lcom/google/android/gms/internal/cast/j0;->a(Lcom/google/android/gms/internal/cast/x2;I)V

    return-void
.end method
