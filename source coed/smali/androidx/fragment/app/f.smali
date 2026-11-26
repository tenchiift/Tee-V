###### Class androidx.fragment.app.f (androidx.fragment.app.f)
.class public final Landroidx/fragment/app/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lj1/j;

.field public final b:Lj1/s;

.field public final c:Landroidx/fragment/app/c;

.field public d:Z

.field public e:I


# direct methods
.method public constructor <init>(Lj1/j;Lj1/s;Landroidx/fragment/app/c;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/f;->d:Z

    const/4 v0, -0x1

    iput v0, p0, Landroidx/fragment/app/f;->e:I

    iput-object p1, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    iput-object p2, p0, Landroidx/fragment/app/f;->b:Lj1/s;

    iput-object p3, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    return-void
.end method

.method public constructor <init>(Lj1/j;Lj1/s;Landroidx/fragment/app/c;Landroid/os/Bundle;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/f;->d:Z

    const/4 v1, -0x1

    iput v1, p0, Landroidx/fragment/app/f;->e:I

    iput-object p1, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    iput-object p2, p0, Landroidx/fragment/app/f;->b:Lj1/s;

    iput-object p3, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    const/4 p1, 0x0

    iput-object p1, p3, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;

    iput-object p1, p3, Landroidx/fragment/app/c;->d:Landroid/os/Bundle;

    iput v0, p3, Landroidx/fragment/app/c;->s:I

    iput-boolean v0, p3, Landroidx/fragment/app/c;->o:Z

    iput-boolean v0, p3, Landroidx/fragment/app/c;->k:Z

    iget-object p2, p3, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    if-eqz p2, :cond_21

    iget-object p2, p2, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    goto :goto_22

    :cond_21
    move-object p2, p1

    :goto_22
    iput-object p2, p3, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    iput-object p1, p3, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    iput-object p4, p3, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const-string p1, "arguments"

    invoke-virtual {p4, p1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, p3, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    return-void
.end method

.method public constructor <init>(Lj1/j;Lj1/s;Ljava/lang/ClassLoader;Landroidx/fragment/app/e;Landroid/os/Bundle;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/f;->d:Z

    const/4 v0, -0x1

    iput v0, p0, Landroidx/fragment/app/f;->e:I

    iput-object p1, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    iput-object p2, p0, Landroidx/fragment/app/f;->b:Lj1/s;

    const-string p1, "state"

    invoke-virtual {p5, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentState;

    iget-object p2, p1, Landroidx/fragment/app/FragmentState;->a:Ljava/lang/String;

    invoke-virtual {p4, p2}, Landroidx/fragment/app/e;->a(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object p2

    iget-object p4, p1, Landroidx/fragment/app/FragmentState;->b:Ljava/lang/String;

    iput-object p4, p2, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iget-boolean p4, p1, Landroidx/fragment/app/FragmentState;->c:Z

    iput-boolean p4, p2, Landroidx/fragment/app/c;->n:Z

    iget-boolean p4, p1, Landroidx/fragment/app/FragmentState;->d:Z

    iput-boolean p4, p2, Landroidx/fragment/app/c;->p:Z

    const/4 p4, 0x1

    iput-boolean p4, p2, Landroidx/fragment/app/c;->q:Z

    iget p4, p1, Landroidx/fragment/app/FragmentState;->e:I

    iput p4, p2, Landroidx/fragment/app/c;->x:I

    iget p4, p1, Landroidx/fragment/app/FragmentState;->f:I

    iput p4, p2, Landroidx/fragment/app/c;->y:I

    iget-object p4, p1, Landroidx/fragment/app/FragmentState;->g:Ljava/lang/String;

    iput-object p4, p2, Landroidx/fragment/app/c;->z:Ljava/lang/String;

    iget-boolean p4, p1, Landroidx/fragment/app/FragmentState;->h:Z

    iput-boolean p4, p2, Landroidx/fragment/app/c;->C:Z

    iget-boolean p4, p1, Landroidx/fragment/app/FragmentState;->i:Z

    iput-boolean p4, p2, Landroidx/fragment/app/c;->l:Z

    iget-boolean p4, p1, Landroidx/fragment/app/FragmentState;->j:Z

    iput-boolean p4, p2, Landroidx/fragment/app/c;->B:Z

    iget-boolean p4, p1, Landroidx/fragment/app/FragmentState;->k:Z

    iput-boolean p4, p2, Landroidx/fragment/app/c;->A:Z

    invoke-static {}, Landroidx/lifecycle/k$b;->values()[Landroidx/lifecycle/k$b;

    move-result-object p4

    iget v0, p1, Landroidx/fragment/app/FragmentState;->l:I

    aget-object p4, p4, v0

    iput-object p4, p2, Landroidx/fragment/app/c;->N:Landroidx/lifecycle/k$b;

    iget-object p4, p1, Landroidx/fragment/app/FragmentState;->m:Ljava/lang/String;

    iput-object p4, p2, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    iget p4, p1, Landroidx/fragment/app/FragmentState;->n:I

    iput p4, p2, Landroidx/fragment/app/c;->i:I

    iget-boolean p1, p1, Landroidx/fragment/app/FragmentState;->o:Z

    iput-boolean p1, p2, Landroidx/fragment/app/c;->I:Z

    iput-object p2, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iput-object p5, p2, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const-string p1, "arguments"

    invoke-virtual {p5, p1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_6b

    invoke-virtual {p1, p3}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    :cond_6b
    invoke-virtual {p2, p1}, Landroidx/fragment/app/c;->O(Landroid/os/Bundle;)V

    const/4 p1, 0x2

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_88

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Instantiated fragment "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FragmentManager"

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_88
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 8

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    iget-object v2, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v1, :cond_c

    invoke-static {v2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v1, v2, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const-string v3, "savedInstanceState"

    if-eqz v1, :cond_15

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    :cond_15
    iget-object v1, v2, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->R()V

    iput v0, v2, Landroidx/fragment/app/c;->a:I

    const/4 v1, 0x0

    iput-boolean v1, v2, Landroidx/fragment/app/c;->E:Z

    invoke-virtual {v2}, Landroidx/fragment/app/c;->t()V

    iget-boolean v4, v2, Landroidx/fragment/app/c;->E:Z

    const-string v5, "Fragment "

    if-eqz v4, :cond_8d

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-virtual {v2}, Landroidx/fragment/app/c;->toString()Ljava/lang/String;

    :cond_31
    iget-object v0, v2, Landroidx/fragment/app/c;->G:Landroid/view/View;

    const/4 v4, 0x0

    if-eqz v0, :cond_77

    iget-object v0, v2, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    if-eqz v0, :cond_3f

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    goto :goto_40

    :cond_3f
    move-object v0, v4

    :goto_40
    iget-object v3, v2, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;

    if-eqz v3, :cond_4b

    iget-object v6, v2, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v6, v3}, Landroid/view/View;->restoreHierarchyState(Landroid/util/SparseArray;)V

    iput-object v4, v2, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;

    :cond_4b
    iput-boolean v1, v2, Landroidx/fragment/app/c;->E:Z

    invoke-virtual {v2, v0}, Landroidx/fragment/app/c;->I(Landroid/os/Bundle;)V

    iget-boolean v0, v2, Landroidx/fragment/app/c;->E:Z

    if-eqz v0, :cond_60

    iget-object v0, v2, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v0, :cond_77

    iget-object v0, v2, Landroidx/fragment/app/c;->P:Lj1/t;

    sget-object v3, Landroidx/lifecycle/k$a;->ON_CREATE:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v3}, Lj1/t;->a(Landroidx/lifecycle/k$a;)V

    goto :goto_77

    :cond_60
    new-instance v0, Lj1/w;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onViewStateRestored()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_77
    :goto_77
    iput-object v4, v2, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    iget-object v0, v2, Landroidx/fragment/app/c;->v:Lj1/p;

    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v2, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v1, v2, Lj1/q;->i:Z

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v0, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v0, v1}, Lj1/j;->a(Z)V

    return-void

    :cond_8d
    new-instance v0, Lj1/w;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onActivityCreated()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b()V
    .registers 9

    iget-object v0, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-object v1, v0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    :goto_4
    const/4 v2, 0x0

    if-eqz v1, :cond_27

    const v3, 0x7f0a08be

    invoke-virtual {v1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Landroidx/fragment/app/c;

    if-eqz v4, :cond_15

    check-cast v3, Landroidx/fragment/app/c;

    goto :goto_16

    :cond_15
    move-object v3, v2

    :goto_16
    if-eqz v3, :cond_1a

    move-object v2, v3

    goto :goto_27

    :cond_1a
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v3, v1, Landroid/view/View;

    if-eqz v3, :cond_25

    check-cast v1, Landroid/view/View;

    goto :goto_4

    :cond_25
    move-object v1, v2

    goto :goto_4

    :cond_27
    :goto_27
    iget-object v1, v0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    if-eqz v2, :cond_61

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_61

    iget v1, v0, Landroidx/fragment/app/c;->y:I

    sget-object v3, Lk1/b;->a:Lk1/b$a;

    new-instance v3, Lk1/g;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Attempting to nest fragment "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " within the view of parent fragment "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " via container with ID "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " without using parent\'s childFragmentManager"

    invoke-static {v4, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v0, v1}, Lk1/e;-><init>(Landroidx/fragment/app/c;Ljava/lang/String;)V

    invoke-static {v3}, Lk1/b;->b(Lk1/e;)V

    invoke-static {v0}, Lk1/b;->a(Landroidx/fragment/app/c;)Lk1/b$a;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_61
    iget-object v1, p0, Landroidx/fragment/app/f;->b:Lj1/s;

    iget-object v1, v1, Lj1/s;->a:Ljava/util/ArrayList;

    iget-object v2, v0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    const/4 v3, -0x1

    if-nez v2, :cond_6b

    goto :goto_a7

    :cond_6b
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v4

    add-int/lit8 v5, v4, -0x1

    :goto_71
    if-ltz v5, :cond_8b

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/fragment/app/c;

    iget-object v7, v6, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-ne v7, v2, :cond_88

    iget-object v6, v6, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v6, :cond_88

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v3, v1, 0x1

    goto :goto_a7

    :cond_88
    add-int/lit8 v5, v5, -0x1

    goto :goto_71

    :cond_8b
    :goto_8b
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_a7

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/fragment/app/c;

    iget-object v6, v5, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-ne v6, v2, :cond_a6

    iget-object v5, v5, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v5, :cond_a6

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    goto :goto_a7

    :cond_a6
    goto :goto_8b

    :cond_a7
    :goto_a7
    iget-object v1, v0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    iget-object v0, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v1, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public final c()V
    .registers 9

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v0, :cond_c

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    const/4 v2, 0x0

    const-string v3, " that does not belong to this FragmentManager!"

    const-string v4, " declared target fragment "

    iget-object v5, p0, Landroidx/fragment/app/f;->b:Lj1/s;

    const-string v6, "Fragment "

    if-eqz v0, :cond_4c

    iget-object v0, v0, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iget-object v5, v5, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {v5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/f;

    if-eqz v0, :cond_2f

    iget-object v3, v1, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    iget-object v3, v3, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iput-object v3, v1, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    iput-object v2, v1, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    move-object v2, v0

    goto :goto_73

    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4c
    iget-object v0, v1, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    if-eqz v0, :cond_73

    iget-object v2, v5, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroidx/fragment/app/f;

    if-eqz v2, :cond_5c

    goto :goto_73

    :cond_5c
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    invoke-static {v2, v1, v3}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_73
    :goto_73
    if-eqz v2, :cond_78

    invoke-virtual {v2}, Landroidx/fragment/app/f;->k()V

    :cond_78
    iget-object v0, v1, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-object v2, v0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iput-object v2, v1, Landroidx/fragment/app/c;->u:Lj1/h;

    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    iput-object v0, v1, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    iget-object v0, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lj1/j;->g(Z)V

    iget-object v3, v1, Landroidx/fragment/app/c;->S:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_8f
    if-ge v5, v4, :cond_9d

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    check-cast v7, Landroidx/fragment/app/c$f;

    invoke-virtual {v7}, Landroidx/fragment/app/c$f;->a()V

    goto :goto_8f

    :cond_9d
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    iget-object v3, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    iget-object v4, v1, Landroidx/fragment/app/c;->u:Lj1/h;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->e()Lk7/c;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v1}, Landroidx/fragment/app/FragmentManager;->b(Lj1/h;Lk7/c;Landroidx/fragment/app/c;)V

    iput v2, v1, Landroidx/fragment/app/c;->a:I

    iput-boolean v2, v1, Landroidx/fragment/app/c;->E:Z

    iget-object v3, v1, Landroidx/fragment/app/c;->u:Lj1/h;

    iget-object v3, v3, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v1, v3}, Landroidx/fragment/app/c;->v(Landroid/content/Context;)V

    iget-boolean v3, v1, Landroidx/fragment/app/c;->E:Z

    if-eqz v3, :cond_e3

    iget-object v3, v1, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-object v3, v3, Landroidx/fragment/app/FragmentManager;->o:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_c2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lj1/r;

    invoke-interface {v4}, Lj1/r;->a()V

    goto :goto_c2

    :cond_d2
    iget-object v1, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    iput-boolean v2, v1, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v2, v1, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v3, v1, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v2, v3, Lj1/q;->i:Z

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->u(I)V

    invoke-virtual {v0, v2}, Lj1/j;->b(Z)V

    return-void

    :cond_e3
    new-instance v0, Lj1/w;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " did not call through to super.onAttach()"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final d()I
    .registers 15

    iget-object v0, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-object v1, v0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-nez v1, :cond_9

    iget v0, v0, Landroidx/fragment/app/c;->a:I

    return v0

    :cond_9
    iget v1, p0, Landroidx/fragment/app/f;->e:I

    iget-object v2, v0, Landroidx/fragment/app/c;->N:Landroidx/lifecycle/k$b;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const/4 v3, 0x5

    const/4 v4, -0x1

    const/4 v5, 0x3

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v2, v8, :cond_2e

    if-eq v2, v7, :cond_29

    if-eq v2, v5, :cond_24

    if-eq v2, v6, :cond_33

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_33

    :cond_24
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_33

    :cond_29
    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_33

    :cond_2e
    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_33
    :goto_33
    iget-boolean v2, v0, Landroidx/fragment/app/c;->n:Z

    if-eqz v2, :cond_5f

    iget-boolean v2, v0, Landroidx/fragment/app/c;->o:Z

    if-eqz v2, :cond_50

    iget v1, p0, Landroidx/fragment/app/f;->e:I

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object v2, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v2, :cond_5f

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-nez v2, :cond_5f

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_5f

    :cond_50
    iget v2, p0, Landroidx/fragment/app/f;->e:I

    if-ge v2, v6, :cond_5b

    iget v2, v0, Landroidx/fragment/app/c;->a:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_5f

    :cond_5b
    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_5f
    :goto_5f
    iget-boolean v2, v0, Landroidx/fragment/app/c;->p:Z

    if-eqz v2, :cond_6b

    iget-object v2, v0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-nez v2, :cond_6b

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_6b
    iget-boolean v2, v0, Landroidx/fragment/app/c;->k:Z

    if-nez v2, :cond_73

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_73
    iget-object v2, v0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    const/4 v9, 0x0

    if-eqz v2, :cond_be

    invoke-virtual {v0}, Landroidx/fragment/app/c;->l()Landroidx/fragment/app/FragmentManager;

    move-result-object v10

    invoke-virtual {v10}, Landroidx/fragment/app/FragmentManager;->J()Lj1/v;

    move-result-object v10

    const v11, 0x7f0a10ee

    invoke-virtual {v2, v11}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v12

    instance-of v13, v12, Landroidx/fragment/app/h;

    if-eqz v13, :cond_8e

    check-cast v12, Landroidx/fragment/app/h;

    goto :goto_9b

    :cond_8e
    check-cast v10, Landroidx/fragment/app/FragmentManager$e;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v12, Landroidx/fragment/app/b;

    invoke-direct {v12, v2}, Landroidx/fragment/app/h;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {v2, v11, v12}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :goto_9b
    invoke-virtual {v12, v0}, Landroidx/fragment/app/h;->f(Landroidx/fragment/app/c;)Landroidx/fragment/app/h$c;

    move-result-object v2

    if-eqz v2, :cond_a4

    iget-object v2, v2, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    goto :goto_a5

    :cond_a4
    move-object v2, v9

    :goto_a5
    invoke-virtual {v12, v0}, Landroidx/fragment/app/h;->g(Landroidx/fragment/app/c;)Landroidx/fragment/app/h$c;

    move-result-object v10

    if-eqz v10, :cond_ad

    iget-object v9, v10, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    :cond_ad
    if-nez v2, :cond_b1

    const/4 v10, -0x1

    goto :goto_b9

    :cond_b1
    sget-object v10, Landroidx/fragment/app/h$d;->a:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v11

    aget v10, v10, v11

    :goto_b9
    if-eq v10, v4, :cond_be

    if-eq v10, v8, :cond_be

    move-object v9, v2

    :cond_be
    sget-object v2, Landroidx/fragment/app/h$c$a;->b:Landroidx/fragment/app/h$c$a;

    if-ne v9, v2, :cond_c8

    const/4 v2, 0x6

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_e4

    :cond_c8
    sget-object v2, Landroidx/fragment/app/h$c$a;->c:Landroidx/fragment/app/h$c$a;

    if-ne v9, v2, :cond_d1

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_e4

    :cond_d1
    iget-boolean v2, v0, Landroidx/fragment/app/c;->l:Z

    if-eqz v2, :cond_e4

    invoke-virtual {v0}, Landroidx/fragment/app/c;->s()Z

    move-result v2

    if-eqz v2, :cond_e0

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_e4

    :cond_e0
    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_e4
    :goto_e4
    iget-boolean v2, v0, Landroidx/fragment/app/c;->H:Z

    if-eqz v2, :cond_f0

    iget v2, v0, Landroidx/fragment/app/c;->a:I

    if-ge v2, v3, :cond_f0

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_f0
    iget-boolean v2, v0, Landroidx/fragment/app/c;->m:Z

    if-eqz v2, :cond_f8

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_f8
    invoke-static {v7}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v2

    if-eqz v2, :cond_119

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "computeExpectedState() of "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FragmentManager"

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_119
    return v1
.end method

.method public final e()V
    .registers 8

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v0, :cond_c

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    if-eqz v0, :cond_17

    const-string v2, "savedInstanceState"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    iget-boolean v2, v1, Landroidx/fragment/app/c;->L:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_63

    iget-object v2, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v2, v4}, Lj1/j;->h(Z)V

    iget-object v5, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v5}, Landroidx/fragment/app/FragmentManager;->R()V

    iput v3, v1, Landroidx/fragment/app/c;->a:I

    iput-boolean v4, v1, Landroidx/fragment/app/c;->E:Z

    iget-object v5, v1, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    new-instance v6, Lj1/b;

    invoke-direct {v6, v1}, Lj1/b;-><init>(Landroidx/fragment/app/c;)V

    invoke-virtual {v5, v6}, Landroidx/lifecycle/t;->a(Landroidx/lifecycle/q;)V

    invoke-virtual {v1, v0}, Landroidx/fragment/app/c;->w(Landroid/os/Bundle;)V

    iput-boolean v3, v1, Landroidx/fragment/app/c;->L:Z

    iget-boolean v0, v1, Landroidx/fragment/app/c;->E:Z

    if-eqz v0, :cond_4a

    iget-object v0, v1, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_CREATE:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    invoke-virtual {v2, v4}, Lj1/j;->c(Z)V

    return-void

    :cond_4a
    new-instance v0, Lj1/w;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " did not call through to super.onCreate()"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_63
    iput v3, v1, Landroidx/fragment/app/c;->a:I

    iget-object v0, v1, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    if-eqz v0, :cond_83

    const-string v2, "childFragmentManager"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_83

    iget-object v2, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v2, v0}, Landroidx/fragment/app/FragmentManager;->X(Landroid/os/Bundle;)V

    iget-object v0, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    iput-boolean v4, v0, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v4, v0, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v1, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v4, v1, Lj1/q;->i:Z

    invoke-virtual {v0, v3}, Landroidx/fragment/app/FragmentManager;->u(I)V

    :cond_83
    return-void
.end method

.method public final f()V
    .registers 10

    iget-object v0, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-boolean v1, v0, Landroidx/fragment/app/c;->n:Z

    if-eqz v1, :cond_7

    return-void

    :cond_7
    const/4 v1, 0x3

    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_11
    iget-object v2, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const-string v3, "savedInstanceState"

    const/4 v4, 0x0

    if-eqz v2, :cond_1d

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    goto :goto_1e

    :cond_1d
    move-object v2, v4

    :goto_1e
    invoke-virtual {v0, v2}, Landroidx/fragment/app/c;->B(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object v5

    iget-object v6, v0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v6, :cond_29

    move-object v4, v6

    goto/16 :goto_c7

    :cond_29
    iget v6, v0, Landroidx/fragment/app/c;->y:I

    if-eqz v6, :cond_c7

    const/4 v4, -0x1

    if-eq v6, v4, :cond_ae

    iget-object v4, v0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-object v4, v4, Landroidx/fragment/app/FragmentManager;->w:Lk7/c;

    invoke-virtual {v4, v6}, Lk7/c;->n(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    if-nez v4, :cond_7d

    iget-boolean v6, v0, Landroidx/fragment/app/c;->q:Z

    if-nez v6, :cond_c7

    iget-boolean v6, v0, Landroidx/fragment/app/c;->p:Z

    if-eqz v6, :cond_46

    goto/16 :goto_c7

    :cond_46
    :try_start_46
    invoke-virtual {v0}, Landroidx/fragment/app/c;->m()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, v0, Landroidx/fragment/app/c;->y:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v1
    :try_end_50
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_46 .. :try_end_50} :catch_51

    goto :goto_53

    :catch_51
    const-string v1, "unknown"

    :goto_53
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "No view found for id 0x"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Landroidx/fragment/app/c;->y:I

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") for fragment "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_7d
    instance-of v6, v4, Landroidx/fragment/app/FragmentContainerView;

    if-nez v6, :cond_c7

    sget-object v6, Lk1/b;->a:Lk1/b$a;

    new-instance v6, Lk1/f;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Attempting to add fragment "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " to container "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " which is not a FragmentContainerView"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v0, v7}, Lk1/e;-><init>(Landroidx/fragment/app/c;Ljava/lang/String;)V

    invoke-static {v6}, Lk1/b;->b(Lk1/e;)V

    invoke-static {v0}, Lk1/b;->a(Landroidx/fragment/app/c;)Lk1/b$a;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_c7

    :cond_ae
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot create fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for a container view with no id"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_c7
    :goto_c7
    iput-object v4, v0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    invoke-virtual {v0, v5, v4, v2}, Landroidx/fragment/app/c;->J(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    iget-object v2, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    const/4 v5, 0x2

    if-eqz v2, :cond_175

    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_da

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_da
    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    const v6, 0x7f0a08be

    invoke-virtual {v1, v6, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    if-eqz v4, :cond_ed

    invoke-virtual {p0}, Landroidx/fragment/app/f;->b()V

    :cond_ed
    iget-boolean v1, v0, Landroidx/fragment/app/c;->A:Z

    if-eqz v1, :cond_f8

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_f8
    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_108

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    sget-object v4, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Lt0/i0$c;->c(Landroid/view/View;)V

    goto :goto_112

    :cond_108
    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    new-instance v4, Landroidx/fragment/app/f$a;

    invoke-direct {v4, v1}, Landroidx/fragment/app/f$a;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v4}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :goto_112
    iget-object v1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    if-eqz v1, :cond_119

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    :cond_119
    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/c;->H(Landroid/view/View;)V

    iget-object v1, v0, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v1, v5}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v1, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v1, v2}, Lj1/j;->m(Z)V

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    iget-object v2, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v2

    invoke-virtual {v0}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object v3

    iput v2, v3, Landroidx/fragment/app/c$d;->j:F

    iget-object v2, v0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v2, :cond_175

    if-nez v1, :cond_175

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_16f

    invoke-virtual {v0}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object v2

    iput-object v1, v2, Landroidx/fragment/app/c$d;->k:Landroid/view/View;

    invoke-static {v5}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v2

    if-eqz v2, :cond_16f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "requestFocus: Saved focused view "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " for Fragment "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FragmentManager"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_16f
    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_175
    iput v5, v0, Landroidx/fragment/app/c;->a:I

    return-void
.end method

.method public final g()V
    .registers 11

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    iget-object v2, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v1, :cond_c

    invoke-static {v2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-boolean v1, v2, Landroidx/fragment/app/c;->l:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_1a

    invoke-virtual {v2}, Landroidx/fragment/app/c;->s()Z

    move-result v1

    if-nez v1, :cond_1a

    const/4 v1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    const/4 v5, 0x0

    iget-object v6, p0, Landroidx/fragment/app/f;->b:Lj1/s;

    if-eqz v1, :cond_25

    iget-object v7, v2, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v6, v5, v7}, Lj1/s;->i(Landroid/os/Bundle;Ljava/lang/String;)Landroid/os/Bundle;

    :cond_25
    if-nez v1, :cond_52

    iget-object v7, v6, Lj1/s;->d:Lj1/q;

    iget-object v8, v7, Lj1/q;->d:Ljava/util/HashMap;

    iget-object v9, v2, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_34

    goto :goto_3b

    :cond_34
    iget-boolean v8, v7, Lj1/q;->g:Z

    if-eqz v8, :cond_3b

    iget-boolean v7, v7, Lj1/q;->h:Z

    goto :goto_3c

    :cond_3b
    :goto_3b
    const/4 v7, 0x1

    :goto_3c
    if-eqz v7, :cond_3f

    goto :goto_52

    :cond_3f
    iget-object v0, v2, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    if-eqz v0, :cond_4f

    invoke-virtual {v6, v0}, Lj1/s;->b(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v0

    if-eqz v0, :cond_4f

    iget-boolean v1, v0, Landroidx/fragment/app/c;->C:Z

    if-eqz v1, :cond_4f

    iput-object v0, v2, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    :cond_4f
    iput v4, v2, Landroidx/fragment/app/c;->a:I

    return-void

    :cond_52
    :goto_52
    iget-object v7, v2, Landroidx/fragment/app/c;->u:Lj1/h;

    instance-of v8, v7, Landroidx/lifecycle/x0;

    if-eqz v8, :cond_5d

    iget-object v3, v6, Lj1/s;->d:Lj1/q;

    iget-boolean v3, v3, Lj1/q;->h:Z

    goto :goto_6a

    :cond_5d
    iget-object v7, v7, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    invoke-static {v7}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6a

    invoke-virtual {v7}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v7

    xor-int/2addr v3, v7

    :cond_6a
    :goto_6a
    if-eqz v1, :cond_6d

    goto :goto_6f

    :cond_6d
    if-eqz v3, :cond_82

    :goto_6f
    iget-object v1, v6, Lj1/s;->d:Lj1/q;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_7d

    invoke-static {v2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_7d
    iget-object v0, v2, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v1, v0, v4}, Lj1/q;->d(Ljava/lang/String;Z)V

    :cond_82
    iget-object v0, v2, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->l()V

    iget-object v0, v2, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    iput v4, v2, Landroidx/fragment/app/c;->a:I

    iput-boolean v4, v2, Landroidx/fragment/app/c;->E:Z

    iput-boolean v4, v2, Landroidx/fragment/app/c;->L:Z

    invoke-virtual {v2}, Landroidx/fragment/app/c;->y()V

    iget-boolean v0, v2, Landroidx/fragment/app/c;->E:Z

    if-eqz v0, :cond_d3

    iget-object v0, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v0, v4}, Lj1/j;->d(Z)V

    invoke-virtual {v6}, Lj1/s;->d()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_a8
    :goto_a8
    if-ge v4, v1, :cond_c5

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v4, 0x1

    check-cast v3, Landroidx/fragment/app/f;

    if-eqz v3, :cond_a8

    iget-object v3, v3, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-object v7, v2, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iget-object v8, v3, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a8

    iput-object v2, v3, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    iput-object v5, v3, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    goto :goto_a8

    :cond_c5
    iget-object v0, v2, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    if-eqz v0, :cond_cf

    invoke-virtual {v6, v0}, Lj1/s;->b(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v0

    iput-object v0, v2, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    :cond_cf
    invoke-virtual {v6, p0}, Lj1/s;->h(Landroidx/fragment/app/f;)V

    return-void

    :cond_d3
    new-instance v0, Lj1/w;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onDestroy()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final h()V
    .registers 11

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v0, :cond_c

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v0, :cond_17

    iget-object v2, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v2, :cond_17

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_17
    iget-object v0, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v0, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v0, :cond_39

    iget-object v0, v1, Landroidx/fragment/app/c;->P:Lj1/t;

    invoke-virtual {v0}, Lj1/t;->b()V

    iget-object v0, v0, Lj1/t;->d:Landroidx/lifecycle/t;

    iget-object v0, v0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    sget-object v3, Landroidx/lifecycle/k$b;->c:Landroidx/lifecycle/k$b;

    invoke-virtual {v0, v3}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, v1, Landroidx/fragment/app/c;->P:Lj1/t;

    sget-object v3, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v3}, Lj1/t;->a(Landroidx/lifecycle/k$a;)V

    :cond_39
    iput v2, v1, Landroidx/fragment/app/c;->a:I

    const/4 v0, 0x0

    iput-boolean v0, v1, Landroidx/fragment/app/c;->E:Z

    invoke-virtual {v1}, Landroidx/fragment/app/c;->z()V

    iget-boolean v2, v1, Landroidx/fragment/app/c;->E:Z

    if-eqz v2, :cond_c1

    invoke-interface {v1}, Landroidx/lifecycle/x0;->getViewModelStore()Landroidx/lifecycle/w0;

    move-result-object v2

    sget-object v3, Lm1/a$a;->b:Lm1/a$a;

    const-class v4, Ln1/a$b;

    invoke-virtual {v4}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_b9

    const-string v6, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v2, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/lifecycle/p0;

    invoke-virtual {v4, v6}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x0

    sget-object v9, Ln1/a$b;->e:Ln1/a$b$a;

    if-eqz v7, :cond_6b

    goto :goto_8d

    :cond_6b
    new-instance v6, Lm1/b;

    invoke-direct {v6, v3}, Lm1/b;-><init>(Lm1/a;)V

    sget-object v3, Landroidx/lifecycle/t0;->a:Landroidx/lifecycle/t0;

    invoke-virtual {v6, v3, v5}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    :try_start_75
    invoke-interface {v9, v4, v6}, Landroidx/lifecycle/s0;->a(Ljava/lang/Class;Lm1/b;)Landroidx/lifecycle/p0;

    move-result-object v3
    :try_end_79
    .catch Ljava/lang/AbstractMethodError; {:try_start_75 .. :try_end_79} :catch_7b

    :goto_79
    move-object v6, v3

    goto :goto_80

    :catch_7b
    invoke-interface {v9, v4}, Landroidx/lifecycle/s0;->b(Ljava/lang/Class;)Landroidx/lifecycle/p0;

    move-result-object v3

    goto :goto_79

    :goto_80
    iget-object v2, v2, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/p0;

    if-eqz v2, :cond_8d

    invoke-virtual {v2}, Landroidx/lifecycle/p0;->b()V

    :cond_8d
    :goto_8d
    check-cast v6, Ln1/a$b;

    iget-object v2, v6, Ln1/a$b;->d:Lv/h;

    invoke-virtual {v2}, Lv/h;->f()I

    move-result v3

    const/4 v4, 0x0

    :goto_96
    if-ge v4, v3, :cond_a4

    invoke-virtual {v2, v4}, Lv/h;->g(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ln1/a$a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v4, v4, 0x1

    goto :goto_96

    :cond_a4
    iput-boolean v0, v1, Landroidx/fragment/app/c;->r:Z

    iget-object v2, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v2, v0}, Lj1/j;->n(Z)V

    iput-object v8, v1, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    iput-object v8, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    iput-object v8, v1, Landroidx/fragment/app/c;->P:Lj1/t;

    iget-object v2, v1, Landroidx/fragment/app/c;->Q:Landroidx/lifecycle/x;

    invoke-virtual {v2, v8}, Landroidx/lifecycle/x;->i(Ljava/lang/Object;)V

    iput-boolean v0, v1, Landroidx/fragment/app/c;->o:Z

    return-void

    :cond_b9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Local and anonymous classes can not be ViewModels"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c1
    new-instance v0, Lj1/w;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " did not call through to super.onDestroyView()"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final i()V
    .registers 7

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    iget-object v2, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v1, :cond_c

    invoke-static {v2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    const/4 v1, -0x1

    iput v1, v2, Landroidx/fragment/app/c;->a:I

    const/4 v3, 0x0

    iput-boolean v3, v2, Landroidx/fragment/app/c;->E:Z

    invoke-virtual {v2}, Landroidx/fragment/app/c;->A()V

    iget-boolean v4, v2, Landroidx/fragment/app/c;->E:Z

    if-eqz v4, :cond_68

    iget-object v4, v2, Landroidx/fragment/app/c;->v:Lj1/p;

    iget-boolean v5, v4, Landroidx/fragment/app/FragmentManager;->I:Z

    if-nez v5, :cond_29

    invoke-virtual {v4}, Landroidx/fragment/app/FragmentManager;->l()V

    new-instance v4, Lj1/p;

    invoke-direct {v4}, Landroidx/fragment/app/FragmentManager;-><init>()V

    iput-object v4, v2, Landroidx/fragment/app/c;->v:Lj1/p;

    :cond_29
    iget-object v4, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v4, v3}, Lj1/j;->e(Z)V

    iput v1, v2, Landroidx/fragment/app/c;->a:I

    const/4 v1, 0x0

    iput-object v1, v2, Landroidx/fragment/app/c;->u:Lj1/h;

    iput-object v1, v2, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    iput-object v1, v2, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-boolean v1, v2, Landroidx/fragment/app/c;->l:Z

    if-eqz v1, :cond_42

    invoke-virtual {v2}, Landroidx/fragment/app/c;->s()Z

    move-result v1

    if-nez v1, :cond_42

    goto :goto_5b

    :cond_42
    iget-object v1, p0, Landroidx/fragment/app/f;->b:Lj1/s;

    iget-object v1, v1, Lj1/s;->d:Lj1/q;

    iget-object v3, v1, Lj1/q;->d:Ljava/util/HashMap;

    iget-object v4, v2, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_51

    goto :goto_58

    :cond_51
    iget-boolean v3, v1, Lj1/q;->g:Z

    if-eqz v3, :cond_58

    iget-boolean v1, v1, Lj1/q;->h:Z

    goto :goto_59

    :cond_58
    :goto_58
    const/4 v1, 0x1

    :goto_59
    if-eqz v1, :cond_67

    :goto_5b
    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-static {v2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_64
    invoke-virtual {v2}, Landroidx/fragment/app/c;->p()V

    :cond_67
    return-void

    :cond_68
    new-instance v0, Lj1/w;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not call through to super.onDetach()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final j()V
    .registers 6

    iget-object v0, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-boolean v1, v0, Landroidx/fragment/app/c;->n:Z

    if-eqz v1, :cond_60

    iget-boolean v1, v0, Landroidx/fragment/app/c;->o:Z

    if-eqz v1, :cond_60

    iget-boolean v1, v0, Landroidx/fragment/app/c;->r:Z

    if-nez v1, :cond_60

    const/4 v1, 0x3

    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_18
    iget-object v1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const-string v2, "savedInstanceState"

    const/4 v3, 0x0

    if-eqz v1, :cond_24

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    goto :goto_25

    :cond_24
    move-object v1, v3

    :goto_25
    invoke-virtual {v0, v1}, Landroidx/fragment/app/c;->B(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object v4

    invoke-virtual {v0, v4, v3, v1}, Landroidx/fragment/app/c;->J(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v1, :cond_60

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    const v4, 0x7f0a08be

    invoke-virtual {v1, v4, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-boolean v1, v0, Landroidx/fragment/app/c;->A:Z

    if-eqz v1, :cond_47

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_47
    iget-object v1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    if-eqz v1, :cond_4e

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    :cond_4e
    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/c;->H(Landroid/view/View;)V

    iget-object v1, v0, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v1, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v1, v3}, Lj1/j;->m(Z)V

    iput v2, v0, Landroidx/fragment/app/c;->a:I

    :cond_60
    return-void
.end method

.method public final k()V
    .registers 15

    iget-object v0, p0, Landroidx/fragment/app/f;->b:Lj1/s;

    iget-boolean v1, p0, Landroidx/fragment/app/f;->d:Z

    const-string v2, "FragmentManager"

    const/4 v3, 0x2

    iget-object v4, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v1, :cond_23

    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring re-entrant call to moveToExpectedState() for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_22
    return-void

    :cond_23
    const/4 v1, 0x0

    const/4 v5, 0x1

    :try_start_25
    iput-boolean v5, p0, Landroidx/fragment/app/f;->d:Z

    const/4 v6, 0x0

    :goto_28
    invoke-virtual {p0}, Landroidx/fragment/app/f;->d()I

    move-result v7

    iget v8, v4, Landroidx/fragment/app/c;->a:I
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_46

    sget-object v9, Landroidx/fragment/app/h$c$b;->b:Landroidx/fragment/app/h$c$b;

    sget-object v10, Landroidx/fragment/app/h$c$b;->c:Landroidx/fragment/app/h$c$b;

    const v11, 0x7f0a10ee

    const/4 v12, 0x3

    if-eq v7, v8, :cond_161

    if-le v7, v8, :cond_d9

    add-int/lit8 v8, v8, 0x1

    packed-switch v8, :pswitch_data_220

    goto/16 :goto_15e

    :pswitch_41
    :try_start_41
    invoke-virtual {p0}, Landroidx/fragment/app/f;->n()V

    goto/16 :goto_15e

    :catchall_46
    move-exception v0

    goto/16 :goto_21c

    :pswitch_49
    const/4 v6, 0x6

    iput v6, v4, Landroidx/fragment/app/c;->a:I

    goto/16 :goto_15e

    :pswitch_4e
    invoke-virtual {p0}, Landroidx/fragment/app/f;->p()V

    goto/16 :goto_15e

    :pswitch_53
    iget-object v6, v4, Landroidx/fragment/app/c;->G:Landroid/view/View;

    const/4 v7, 0x4

    if-eqz v6, :cond_be

    iget-object v6, v4, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v6, :cond_be

    invoke-virtual {v4}, Landroidx/fragment/app/c;->l()Landroidx/fragment/app/FragmentManager;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/fragment/app/FragmentManager;->J()Lj1/v;

    move-result-object v8

    invoke-virtual {v6, v11}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v12

    instance-of v13, v12, Landroidx/fragment/app/h;

    if-eqz v13, :cond_6f

    check-cast v12, Landroidx/fragment/app/h;

    goto :goto_7c

    :cond_6f
    check-cast v8, Landroidx/fragment/app/FragmentManager$e;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v12, Landroidx/fragment/app/b;

    invoke-direct {v12, v6}, Landroidx/fragment/app/h;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {v6, v11, v12}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :goto_7c
    iget-object v6, v4, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_a2

    if-eq v6, v7, :cond_a0

    const/16 v8, 0x8

    if-ne v6, v8, :cond_8c

    move-object v9, v10

    goto :goto_a2

    :cond_8c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown visibility "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a0
    sget-object v9, Landroidx/fragment/app/h$c$b;->d:Landroidx/fragment/app/h$c$b;

    :cond_a2
    :goto_a2
    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v6

    if-eqz v6, :cond_b9

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "SpecialEffectsController: Enqueuing add operation for fragment "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b9
    sget-object v6, Landroidx/fragment/app/h$c$a;->b:Landroidx/fragment/app/h$c$a;

    invoke-virtual {v12, v9, v6, p0}, Landroidx/fragment/app/h;->d(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;Landroidx/fragment/app/f;)V

    :cond_be
    iput v7, v4, Landroidx/fragment/app/c;->a:I

    goto/16 :goto_15e

    :pswitch_c2
    invoke-virtual {p0}, Landroidx/fragment/app/f;->a()V

    goto/16 :goto_15e

    :pswitch_c7
    invoke-virtual {p0}, Landroidx/fragment/app/f;->j()V

    invoke-virtual {p0}, Landroidx/fragment/app/f;->f()V

    goto/16 :goto_15e

    :pswitch_cf
    invoke-virtual {p0}, Landroidx/fragment/app/f;->e()V

    goto/16 :goto_15e

    :pswitch_d4
    invoke-virtual {p0}, Landroidx/fragment/app/f;->c()V

    goto/16 :goto_15e

    :cond_d9
    add-int/lit8 v8, v8, -0x1

    packed-switch v8, :pswitch_data_234

    goto/16 :goto_15e

    :pswitch_e0
    invoke-virtual {p0}, Landroidx/fragment/app/f;->l()V

    goto/16 :goto_15e

    :pswitch_e5
    const/4 v6, 0x5

    iput v6, v4, Landroidx/fragment/app/c;->a:I

    goto/16 :goto_15e

    :pswitch_ea
    invoke-virtual {p0}, Landroidx/fragment/app/f;->q()V

    goto/16 :goto_15e

    :pswitch_ef
    invoke-static {v12}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v6

    if-eqz v6, :cond_f8

    invoke-static {v4}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_f8
    iget-object v6, v4, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v6, :cond_103

    iget-object v6, v4, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;

    if-nez v6, :cond_103

    invoke-virtual {p0}, Landroidx/fragment/app/f;->o()V

    :cond_103
    iget-object v6, v4, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v6, :cond_149

    iget-object v6, v4, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v6, :cond_149

    invoke-virtual {v4}, Landroidx/fragment/app/c;->l()Landroidx/fragment/app/FragmentManager;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/fragment/app/FragmentManager;->J()Lj1/v;

    move-result-object v7

    invoke-virtual {v6, v11}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Landroidx/fragment/app/h;

    if-eqz v9, :cond_11e

    check-cast v8, Landroidx/fragment/app/h;

    goto :goto_12b

    :cond_11e
    check-cast v7, Landroidx/fragment/app/FragmentManager$e;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v8, Landroidx/fragment/app/b;

    invoke-direct {v8, v6}, Landroidx/fragment/app/h;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {v6, v11, v8}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :goto_12b
    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v6

    if-eqz v6, :cond_142

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "SpecialEffectsController: Enqueuing remove operation for fragment "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_142
    sget-object v6, Landroidx/fragment/app/h$c$b;->a:Landroidx/fragment/app/h$c$b;

    sget-object v7, Landroidx/fragment/app/h$c$a;->c:Landroidx/fragment/app/h$c$a;

    invoke-virtual {v8, v6, v7, p0}, Landroidx/fragment/app/h;->d(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;Landroidx/fragment/app/f;)V

    :cond_149
    iput v12, v4, Landroidx/fragment/app/c;->a:I

    goto :goto_15e

    :pswitch_14c
    iput-boolean v1, v4, Landroidx/fragment/app/c;->o:Z

    iput v3, v4, Landroidx/fragment/app/c;->a:I

    goto :goto_15e

    :pswitch_151
    invoke-virtual {p0}, Landroidx/fragment/app/f;->h()V

    iput v5, v4, Landroidx/fragment/app/c;->a:I

    goto :goto_15e

    :pswitch_157
    invoke-virtual {p0}, Landroidx/fragment/app/f;->g()V

    goto :goto_15e

    :pswitch_15b
    invoke-virtual {p0}, Landroidx/fragment/app/f;->i()V

    :goto_15e
    const/4 v6, 0x1

    goto/16 :goto_28

    :cond_161
    if-nez v6, :cond_19b

    const/4 v6, -0x1

    if-ne v8, v6, :cond_19b

    iget-boolean v6, v4, Landroidx/fragment/app/c;->l:Z

    if-eqz v6, :cond_19b

    invoke-virtual {v4}, Landroidx/fragment/app/c;->s()Z

    move-result v6

    if-nez v6, :cond_19b

    invoke-static {v12}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v6

    if-eqz v6, :cond_179

    invoke-static {v4}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_179
    iget-object v6, v0, Lj1/s;->d:Lj1/q;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v7

    if-eqz v7, :cond_187

    invoke-static {v4}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_187
    iget-object v7, v4, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v6, v7, v5}, Lj1/q;->d(Ljava/lang/String;Z)V

    invoke-virtual {v0, p0}, Lj1/s;->h(Landroidx/fragment/app/f;)V

    invoke-static {v12}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_198

    invoke-static {v4}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_198
    invoke-virtual {v4}, Landroidx/fragment/app/c;->p()V

    :cond_19b
    iget-boolean v0, v4, Landroidx/fragment/app/c;->K:Z

    if-eqz v0, :cond_219

    iget-object v0, v4, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v0, :cond_202

    iget-object v0, v4, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v0, :cond_202

    invoke-virtual {v4}, Landroidx/fragment/app/c;->l()Landroidx/fragment/app/FragmentManager;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/fragment/app/FragmentManager;->J()Lj1/v;

    move-result-object v6

    invoke-virtual {v0, v11}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Landroidx/fragment/app/h;

    if-eqz v8, :cond_1ba

    check-cast v7, Landroidx/fragment/app/h;

    goto :goto_1c7

    :cond_1ba
    check-cast v6, Landroidx/fragment/app/FragmentManager$e;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Landroidx/fragment/app/b;

    invoke-direct {v7, v0}, Landroidx/fragment/app/h;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v11, v7}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :goto_1c7
    iget-boolean v0, v4, Landroidx/fragment/app/c;->A:Z
    :try_end_1c9
    .catchall {:try_start_41 .. :try_end_1c9} :catchall_46

    sget-object v6, Landroidx/fragment/app/h$c$a;->a:Landroidx/fragment/app/h$c$a;

    if-eqz v0, :cond_1e8

    :try_start_1cd
    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_1e4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "SpecialEffectsController: Enqueuing hide operation for fragment "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1e4
    invoke-virtual {v7, v10, v6, p0}, Landroidx/fragment/app/h;->d(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;Landroidx/fragment/app/f;)V

    goto :goto_202

    :cond_1e8
    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_1ff

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "SpecialEffectsController: Enqueuing show operation for fragment "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1ff
    invoke-virtual {v7, v9, v6, p0}, Landroidx/fragment/app/h;->d(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;Landroidx/fragment/app/f;)V

    :cond_202
    :goto_202
    iget-object v0, v4, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-eqz v0, :cond_212

    iget-boolean v2, v4, Landroidx/fragment/app/c;->k:Z

    if-eqz v2, :cond_212

    invoke-static {v4}, Landroidx/fragment/app/FragmentManager;->M(Landroidx/fragment/app/c;)Z

    move-result v2

    if-eqz v2, :cond_212

    iput-boolean v5, v0, Landroidx/fragment/app/FragmentManager;->F:Z

    :cond_212
    iput-boolean v1, v4, Landroidx/fragment/app/c;->K:Z

    iget-object v0, v4, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->o()V
    :try_end_219
    .catchall {:try_start_1cd .. :try_end_219} :catchall_46

    :cond_219
    iput-boolean v1, p0, Landroidx/fragment/app/f;->d:Z

    return-void

    :goto_21c
    iput-boolean v1, p0, Landroidx/fragment/app/f;->d:Z

    throw v0

    nop

    :pswitch_data_220
    .packed-switch 0x0
        :pswitch_d4
        :pswitch_cf
        :pswitch_c7
        :pswitch_c2
        :pswitch_53
        :pswitch_4e
        :pswitch_49
        :pswitch_41
    .end packed-switch

    :pswitch_data_234
    .packed-switch -0x1
        :pswitch_15b
        :pswitch_157
        :pswitch_151
        :pswitch_14c
        :pswitch_ef
        :pswitch_ea
        :pswitch_e5
        :pswitch_e0
    .end packed-switch
.end method

.method public final l()V
    .registers 5

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v0, :cond_c

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v0, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v0, :cond_1d

    iget-object v0, v1, Landroidx/fragment/app/c;->P:Lj1/t;

    sget-object v2, Landroidx/lifecycle/k$a;->ON_PAUSE:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v2}, Lj1/t;->a(Landroidx/lifecycle/k$a;)V

    :cond_1d
    iget-object v0, v1, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    sget-object v2, Landroidx/lifecycle/k$a;->ON_PAUSE:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    const/4 v0, 0x6

    iput v0, v1, Landroidx/fragment/app/c;->a:I

    const/4 v0, 0x0

    iput-boolean v0, v1, Landroidx/fragment/app/c;->E:Z

    invoke-virtual {v1}, Landroidx/fragment/app/c;->C()V

    iget-boolean v2, v1, Landroidx/fragment/app/c;->E:Z

    if-eqz v2, :cond_37

    iget-object v1, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v1, v0}, Lj1/j;->f(Z)V

    return-void

    :cond_37
    new-instance v0, Lj1/w;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " did not call through to super.onPause()"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final m(Ljava/lang/ClassLoader;)V
    .registers 6

    iget-object v0, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-object v1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    if-nez v1, :cond_7

    goto :goto_51

    :cond_7
    invoke-virtual {v1, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    iget-object p1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const-string v1, "savedInstanceState"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_1e

    iget-object p1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_1e
    :try_start_1e
    iget-object p1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const-string v1, "viewState"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object p1

    iput-object p1, v0, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;
    :try_end_28
    .catch Landroid/os/BadParcelableException; {:try_start_1e .. :try_end_28} :catch_52

    iget-object p1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const-string v1, "viewRegistryState"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, v0, Landroidx/fragment/app/c;->d:Landroid/os/Bundle;

    iget-object p1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const-string v1, "state"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentState;

    if-eqz p1, :cond_4a

    iget-object v1, p1, Landroidx/fragment/app/FragmentState;->m:Ljava/lang/String;

    iput-object v1, v0, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    iget v1, p1, Landroidx/fragment/app/FragmentState;->n:I

    iput v1, v0, Landroidx/fragment/app/c;->i:I

    iget-boolean p1, p1, Landroidx/fragment/app/FragmentState;->o:Z

    iput-boolean p1, v0, Landroidx/fragment/app/c;->I:Z

    :cond_4a
    iget-boolean p1, v0, Landroidx/fragment/app/c;->I:Z

    if-nez p1, :cond_51

    const/4 p1, 0x1

    iput-boolean p1, v0, Landroidx/fragment/app/c;->H:Z

    :cond_51
    :goto_51
    return-void

    :catch_52
    move-exception p1

    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to restore view hierarchy state for fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public final n()V
    .registers 7

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v0, :cond_c

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    const/4 v2, 0x0

    if-nez v0, :cond_13

    move-object v0, v2

    goto :goto_15

    :cond_13
    iget-object v0, v0, Landroidx/fragment/app/c$d;->k:Landroid/view/View;

    :goto_15
    if-eqz v0, :cond_6f

    iget-object v3, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-ne v0, v3, :cond_1c

    goto :goto_26

    :cond_1c
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    :goto_20
    if-eqz v3, :cond_6f

    iget-object v4, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-ne v3, v4, :cond_6a

    :goto_26
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-result v3

    const/4 v4, 0x2

    invoke-static {v4}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v4

    if-eqz v4, :cond_6f

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "requestFocus: Restoring focused view "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_45

    const-string v0, "succeeded"

    goto :goto_47

    :cond_45
    const-string v0, "failed"

    :goto_47
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " on Fragment "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " resulting in focused view "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "FragmentManager"

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6f

    :cond_6a
    invoke-interface {v3}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    goto :goto_20

    :cond_6f
    :goto_6f
    invoke-virtual {v1}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object v0

    iput-object v2, v0, Landroidx/fragment/app/c$d;->k:Landroid/view/View;

    iget-object v0, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->R()V

    iget-object v0, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    const/4 v0, 0x7

    iput v0, v1, Landroidx/fragment/app/c;->a:I

    const/4 v3, 0x0

    iput-boolean v3, v1, Landroidx/fragment/app/c;->E:Z

    invoke-virtual {v1}, Landroidx/fragment/app/c;->D()V

    iget-boolean v4, v1, Landroidx/fragment/app/c;->E:Z

    if-eqz v4, :cond_bd

    iget-object v4, v1, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    sget-object v5, Landroidx/lifecycle/k$a;->ON_RESUME:Landroidx/lifecycle/k$a;

    invoke-virtual {v4, v5}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    iget-object v4, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v4, :cond_9d

    iget-object v4, v1, Landroidx/fragment/app/c;->P:Lj1/t;

    invoke-virtual {v4, v5}, Lj1/t;->a(Landroidx/lifecycle/k$a;)V

    :cond_9d
    iget-object v4, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    iput-boolean v3, v4, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v3, v4, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v5, v4, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v3, v5, Lj1/q;->i:Z

    invoke-virtual {v4, v0}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v0, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v0, v3}, Lj1/j;->i(Z)V

    iget-object v0, p0, Landroidx/fragment/app/f;->b:Lj1/s;

    iget-object v3, v1, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lj1/s;->i(Landroid/os/Bundle;Ljava/lang/String;)Landroid/os/Bundle;

    iput-object v2, v1, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    iput-object v2, v1, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;

    iput-object v2, v1, Landroidx/fragment/app/c;->d:Landroid/os/Bundle;

    return-void

    :cond_bd
    new-instance v0, Lj1/w;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " did not call through to super.onResume()"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final o()V
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-nez v1, :cond_7

    goto :goto_51

    :cond_7
    const/4 v1, 0x2

    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_2b

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Saving view state for fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " with view "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FragmentManager"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2b
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iget-object v2, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->saveHierarchyState(Landroid/util/SparseArray;)V

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-lez v2, :cond_3d

    iput-object v1, v0, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;

    :cond_3d
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, v0, Landroidx/fragment/app/c;->P:Lj1/t;

    iget-object v2, v2, Lj1/t;->e:Ly1/d;

    invoke-virtual {v2, v1}, Ly1/d;->c(Landroid/os/Bundle;)V

    invoke-virtual {v1}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_51

    iput-object v1, v0, Landroidx/fragment/app/c;->d:Landroid/os/Bundle;

    :cond_51
    :goto_51
    return-void
.end method

.method public final p()V
    .registers 6

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v0, :cond_c

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->R()V

    iget-object v0, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    const/4 v0, 0x5

    iput v0, v1, Landroidx/fragment/app/c;->a:I

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroidx/fragment/app/c;->E:Z

    invoke-virtual {v1}, Landroidx/fragment/app/c;->F()V

    iget-boolean v3, v1, Landroidx/fragment/app/c;->E:Z

    if-eqz v3, :cond_47

    iget-object v3, v1, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    sget-object v4, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    invoke-virtual {v3, v4}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    iget-object v3, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v3, :cond_34

    iget-object v3, v1, Landroidx/fragment/app/c;->P:Lj1/t;

    invoke-virtual {v3, v4}, Lj1/t;->a(Landroidx/lifecycle/k$a;)V

    :cond_34
    iget-object v1, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    iput-boolean v2, v1, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v2, v1, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v3, v1, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v2, v3, Lj1/q;->i:Z

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v0, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v0, v2}, Lj1/j;->k(Z)V

    return-void

    :cond_47
    new-instance v0, Lj1/w;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " did not call through to super.onStart()"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final q()V
    .registers 5

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    if-eqz v0, :cond_c

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v2, 0x1

    iput-boolean v2, v0, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v3, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v2, v3, Lj1/q;->i:Z

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v0, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v0, :cond_24

    iget-object v0, v1, Landroidx/fragment/app/c;->P:Lj1/t;

    sget-object v3, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v3}, Lj1/t;->a(Landroidx/lifecycle/k$a;)V

    :cond_24
    iget-object v0, v1, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    sget-object v3, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v3}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    iput v2, v1, Landroidx/fragment/app/c;->a:I

    const/4 v0, 0x0

    iput-boolean v0, v1, Landroidx/fragment/app/c;->E:Z

    invoke-virtual {v1}, Landroidx/fragment/app/c;->G()V

    iget-boolean v2, v1, Landroidx/fragment/app/c;->E:Z

    if-eqz v2, :cond_3d

    iget-object v1, p0, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v1, v0}, Lj1/j;->l(Z)V

    return-void

    :cond_3d
    new-instance v0, Lj1/w;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fragment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " did not call through to super.onStop()"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class androidx.fragment.app.f.a (androidx.fragment.app.f$a)
.class public final Landroidx/fragment/app/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/f$a;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Landroidx/fragment/app/f$a;->a:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    sget-object v0, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Lt0/i0$c;->c(Landroid/view/View;)V

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method
