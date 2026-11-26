###### Class n.g (n.g)
.class public final Ln/g;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lt0/p0;",
            ">;"
        }
    .end annotation
.end field

.field public b:J

.field public c:Landroid/view/animation/Interpolator;

.field public d:Lt0/q0;

.field public e:Z

.field public final f:Ln/g$a;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ln/g;->b:J

    new-instance v0, Ln/g$a;

    invoke-direct {v0, p0}, Ln/g$a;-><init>(Ln/g;)V

    iput-object v0, p0, Ln/g;->f:Ln/g$a;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ln/g;->a:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6

    iget-boolean v0, p0, Ln/g;->e:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Ln/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v1, :cond_1b

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lt0/p0;

    invoke-virtual {v4}, Lt0/p0;->b()V

    goto :goto_d

    :cond_1b
    iput-boolean v2, p0, Ln/g;->e:Z

    return-void
.end method

.method public final b()V
    .registers 10

    iget-boolean v0, p0, Ln/g;->e:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Ln/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_c
    :goto_c
    if-ge v2, v1, :cond_51

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lt0/p0;

    iget-wide v4, p0, Ln/g;->b:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-ltz v8, :cond_21

    invoke-virtual {v3, v4, v5}, Lt0/p0;->c(J)V

    :cond_21
    iget-object v4, p0, Ln/g;->c:Landroid/view/animation/Interpolator;

    if-eqz v4, :cond_36

    iget-object v5, v3, Lt0/p0;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    if-eqz v5, :cond_36

    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    :cond_36
    iget-object v4, p0, Ln/g;->d:Lt0/q0;

    if-eqz v4, :cond_3f

    iget-object v4, p0, Ln/g;->f:Ln/g$a;

    invoke-virtual {v3, v4}, Lt0/p0;->d(Lt0/q0;)V

    :cond_3f
    iget-object v3, v3, Lt0/p0;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_c

    :cond_51
    const/4 v0, 0x1

    iput-boolean v0, p0, Ln/g;->e:Z

    return-void
.end method

###### Class n.g.a (n.g$a)
.class public final Ln/g$a;
.super Lag/w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public a:Z

.field public b:I

.field public final synthetic c:Ln/g;


# direct methods
.method public constructor <init>(Ln/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln/g$a;->c:Ln/g;

    const/4 p1, 0x0

    iput-boolean p1, p0, Ln/g$a;->a:Z

    iput p1, p0, Ln/g$a;->b:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-boolean v0, p0, Ln/g$a;->a:Z

    if-eqz v0, :cond_5

    goto :goto_11

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Ln/g$a;->a:Z

    iget-object v0, p0, Ln/g$a;->c:Ln/g;

    iget-object v0, v0, Ln/g;->d:Lt0/q0;

    if-eqz v0, :cond_11

    invoke-interface {v0}, Lt0/q0;->a()V

    :cond_11
    :goto_11
    return-void
.end method

.method public final b()V
    .registers 4

    iget v0, p0, Ln/g$a;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ln/g$a;->b:I

    iget-object v1, p0, Ln/g$a;->c:Ln/g;

    iget-object v2, v1, Ln/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v0, v2, :cond_1e

    iget-object v0, v1, Ln/g;->d:Lt0/q0;

    if-eqz v0, :cond_17

    invoke-interface {v0}, Lt0/q0;->b()V

    :cond_17
    const/4 v0, 0x0

    iput v0, p0, Ln/g$a;->b:I

    iput-boolean v0, p0, Ln/g$a;->a:Z

    iput-boolean v0, v1, Ln/g;->e:Z

    :cond_1e
    return-void
.end method
