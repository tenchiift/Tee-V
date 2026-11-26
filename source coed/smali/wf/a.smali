###### Class wf.a (wf.a)
.class public final Lwf/a;
.super Lag/w;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lwf/d;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lwf/d;",
            ">;"
        }
    .end annotation
.end field

.field public c:Landroid/content/Context;

.field public d:Z

.field public e:Z

.field public f:Ljava/lang/Object;

.field public g:Lwf/b;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lwf/d;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Lwf/d;",
            ">;)V"
        }
    .end annotation

    const-wide/16 v0, 0x0

    sget-object v2, Lxa/c;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Lag/w;-><init>()V

    iput-object p1, p0, Lwf/a;->a:Ljava/util/List;

    iput-object p2, p0, Lwf/a;->b:Ljava/util/List;

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Lwf/a;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final f(Landroid/content/Context;)V
    .registers 6

    const-wide v0, 0x900000000L

    sget-object v2, Lxa/c;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v0, p0, Lwf/a;->d:Z

    if-eqz v0, :cond_f

    return-void

    :cond_f
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lwf/a;->c:Landroid/content/Context;

    iget-object p1, p0, Lwf/a;->a:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    iget-object v0, p0, Lwf/a;->b:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->y0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    invoke-static {v0, p1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_36
    if-ge v2, v1, :cond_48

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lwf/d;

    invoke-interface {v3}, Lwf/d;->a()Lwf/c;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_36

    :cond_48
    iput-object v0, p0, Lwf/a;->f:Ljava/lang/Object;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lwf/a;->d:Z

    return-void
.end method

.method public final j()V
    .registers 5

    const-wide v0, 0x2a00000000L

    sget-object v2, Lxa/c;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lwf/a;->g:Lwf/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v2, v0, Lwf/b;->d:Landroidx/appcompat/widget/s0;

    if-eqz v2, :cond_1c

    iget-object v3, v0, Lwf/b;->c:Landroid/os/Handler;

    if-eqz v3, :cond_1c

    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1c
    iput-object v1, v0, Lwf/b;->d:Landroidx/appcompat/widget/s0;

    iget-object v2, v0, Lwf/b;->g:Lcom/applovin/impl/yb;

    if-eqz v2, :cond_2c

    iget-object v3, v0, Lwf/b;->c:Landroid/os/Handler;

    if-eqz v3, :cond_29

    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_29
    invoke-virtual {v2}, Lcom/applovin/impl/yb;->run()V

    :cond_2c
    iput-object v1, v0, Lwf/b;->c:Landroid/os/Handler;

    :cond_2e
    iput-object v1, p0, Lwf/a;->g:Lwf/b;

    return-void
.end method

.method public final k(Landroid/view/View;Landroidx/fragment/app/FragmentActivity;Z)V
    .registers 9

    const-wide v0, 0x2100000000L

    sget-object p2, Lxa/c;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    if-nez p1, :cond_e

    goto/16 :goto_c1

    :cond_e
    iget-object v0, p0, Lwf/a;->g:Lwf/b;

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lwf/a;->j()V

    :cond_15
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_19
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_22

    const/4 v2, 0x1

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    const/16 v4, 0x8

    if-eqz v2, :cond_3a

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_34

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    move v1, v2

    goto :goto_19

    :cond_34
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1

    :cond_3a
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    if-eqz p3, :cond_c1

    iget-boolean p3, p0, Lwf/a;->e:Z

    if-nez p3, :cond_6c

    iget-object p3, p0, Lwf/a;->c:Landroid/content/Context;

    if-nez p3, :cond_48

    goto :goto_6c

    :cond_48
    sget-object v1, Lag/g0;->c:Lcc/n;

    const-wide v1, 0xd00000000L

    invoke-static {v1, v2, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p2, p0, Lwf/a;->f:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_5a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lwf/c;

    invoke-virtual {v1, p3}, Lwf/c;->b(Landroid/content/Context;)V

    goto :goto_5a

    :cond_6a
    iput-boolean v3, p0, Lwf/a;->e:Z

    :cond_6c
    :goto_6c
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iget-object p3, p0, Lwf/a;->f:Ljava/lang/Object;

    check-cast p3, Ljava/util/Collection;

    invoke-virtual {p2, p3}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    new-instance p3, Lwf/b;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-direct {p3, v1, p2}, Lwf/b;-><init>(Ljava/lang/ref/WeakReference;Ljava/util/LinkedList;)V

    sget-object p1, Lag/g0;->c:Lcc/n;

    iput-boolean v0, p3, Lwf/b;->f:Z

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_a7

    :goto_8e
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    if-ge v0, p2, :cond_a7

    add-int/lit8 p2, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_a1

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    move v0, p2

    goto :goto_8e

    :cond_a1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1

    :cond_a7
    new-instance p1, Landroidx/appcompat/widget/s0;

    const/4 p2, 0x4

    invoke-direct {p1, p3, p2}, Landroidx/appcompat/widget/s0;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p3, Lwf/b;->d:Landroidx/appcompat/widget/s0;

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v0, 0x14

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iput-object p2, p3, Lwf/b;->c:Landroid/os/Handler;

    iput-object p3, p0, Lwf/a;->g:Lwf/b;

    :cond_c1
    :goto_c1
    return-void
.end method

.method public final o(Landroid/view/ViewGroup;Landroidx/fragment/app/FragmentActivity;)Landroid/view/View;
    .registers 6

    const-wide v0, 0x1100000000L

    sget-object v2, Lxa/c;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x1800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v0, p0, Lwf/a;->d:Z

    if-nez v0, :cond_19

    invoke-virtual {p0, p2}, Lwf/a;->f(Landroid/content/Context;)V

    :cond_19
    iget-object p2, p0, Lwf/a;->f:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_21
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwf/c;

    invoke-virtual {v0, p1}, Lwf/c;->a(Landroid/view/ViewGroup;)V

    goto :goto_21

    :cond_31
    return-object p1
.end method

.method public final r(Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 5

    const-wide v0, 0x3300000000L

    sget-object v2, Lxa/c;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iget-object v1, p0, Lwf/a;->f:Ljava/lang/Object;

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, Lc4/a0;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-direct {v1, v2, v0}, Lc4/a0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwf/c;

    if-nez p1, :cond_29

    return-void

    :cond_29
    iput-object v1, p1, Lwf/c;->b:Lc4/a0;

    invoke-virtual {p1}, Lwf/c;->d()V

    return-void
.end method
