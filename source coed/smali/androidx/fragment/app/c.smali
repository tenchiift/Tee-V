###### Class androidx.fragment.app.c (androidx.fragment.app.c)
.class public Landroidx/fragment/app/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ComponentCallbacks;
.implements Landroid/view/View$OnCreateContextMenuListener;
.implements Landroidx/lifecycle/r;
.implements Landroidx/lifecycle/x0;
.implements Landroidx/lifecycle/h;
.implements Ly1/e;


# static fields
.field public static final U:Ljava/lang/Object;


# instance fields
.field public A:Z

.field public B:Z

.field public C:Z

.field public final D:Z

.field public E:Z

.field public F:Landroid/view/ViewGroup;

.field public G:Landroid/view/View;

.field public H:Z

.field public I:Z

.field public J:Landroidx/fragment/app/c$d;

.field public K:Z

.field public L:Z

.field public M:Ljava/lang/String;

.field public N:Landroidx/lifecycle/k$b;

.field public O:Landroidx/lifecycle/t;

.field public P:Lj1/t;

.field public final Q:Landroidx/lifecycle/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/x<",
            "Landroidx/lifecycle/r;",
            ">;"
        }
    .end annotation
.end field

.field public R:Ly1/d;

.field public final S:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/c$f;",
            ">;"
        }
    .end annotation
.end field

.field public final T:Landroidx/fragment/app/c$b;

.field public a:I

.field public b:Landroid/os/Bundle;

.field public c:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation
.end field

.field public d:Landroid/os/Bundle;

.field public e:Ljava/lang/String;

.field public f:Landroid/os/Bundle;

.field public g:Landroidx/fragment/app/c;

.field public h:Ljava/lang/String;

.field public i:I

.field public j:Ljava/lang/Boolean;

.field public k:Z

.field public l:Z

.field public m:Z

.field public n:Z

.field public o:Z

.field public p:Z

.field public q:Z

.field public r:Z

.field public s:I

.field public t:Landroidx/fragment/app/FragmentManager;

.field public u:Lj1/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/h<",
            "*>;"
        }
    .end annotation
.end field

.field public v:Lj1/p;

.field public w:Landroidx/fragment/app/c;

.field public x:I

.field public y:I

.field public z:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/fragment/app/c;->U:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Landroidx/fragment/app/c;->a:I

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    iput-object v0, p0, Landroidx/fragment/app/c;->j:Ljava/lang/Boolean;

    new-instance v0, Lj1/p;

    invoke-direct {v0}, Landroidx/fragment/app/FragmentManager;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->D:Z

    iput-boolean v0, p0, Landroidx/fragment/app/c;->I:Z

    new-instance v0, Landroidx/fragment/app/c$a;

    invoke-direct {v0, p0}, Landroidx/fragment/app/c$a;-><init>(Landroidx/fragment/app/c;)V

    sget-object v0, Landroidx/lifecycle/k$b;->e:Landroidx/lifecycle/k$b;

    iput-object v0, p0, Landroidx/fragment/app/c;->N:Landroidx/lifecycle/k$b;

    new-instance v0, Landroidx/lifecycle/x;

    invoke-direct {v0}, Landroidx/lifecycle/x;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/c;->Q:Landroidx/lifecycle/x;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/c;->S:Ljava/util/ArrayList;

    new-instance v0, Landroidx/fragment/app/c$b;

    invoke-direct {v0, p0}, Landroidx/fragment/app/c$b;-><init>(Landroidx/fragment/app/c;)V

    iput-object v0, p0, Landroidx/fragment/app/c;->T:Landroidx/fragment/app/c$b;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->o()V

    return-void
.end method


# virtual methods
.method public A()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public B(Landroid/os/Bundle;)Landroid/view/LayoutInflater;
    .registers 3

    iget-object p1, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Lj1/h;->u()Landroid/view/LayoutInflater;

    move-result-object p1

    iget-object v0, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->f:Lj1/i;

    invoke-virtual {p1, v0}, Landroid/view/LayoutInflater;->setFactory2(Landroid/view/LayoutInflater$Factory2;)V

    return-object p1

    :cond_10
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "onGetLayoutInflater() cannot be executed until the Fragment is attached to the FragmentManager."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public C()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public D()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public E(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

.method public F()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public G()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public H(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public I(Landroid/os/Bundle;)V
    .registers 2

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public J(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V
    .registers 8

    iget-object v0, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->R()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->r:Z

    new-instance v0, Lj1/t;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->getViewModelStore()Landroidx/lifecycle/w0;

    move-result-object v1

    new-instance v2, Lcom/applovin/impl/adview/r;

    const/16 v3, 0xa

    invoke-direct {v2, p0, v3}, Lcom/applovin/impl/adview/r;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, p0, v1, v2}, Lj1/t;-><init>(Landroidx/fragment/app/c;Landroidx/lifecycle/w0;Lcom/applovin/impl/adview/r;)V

    iput-object v0, p0, Landroidx/fragment/app/c;->P:Lj1/t;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/fragment/app/c;->x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz p1, :cond_5c

    iget-object p1, p0, Landroidx/fragment/app/c;->P:Lj1/t;

    invoke-virtual {p1}, Lj1/t;->b()V

    const/4 p1, 0x3

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_36

    iget-object p1, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->toString()Ljava/lang/String;

    :cond_36
    iget-object p1, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    iget-object p2, p0, Landroidx/fragment/app/c;->P:Lj1/t;

    const p3, 0x7f0a1323

    invoke-virtual {p1, p3, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object p1, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    iget-object p2, p0, Landroidx/fragment/app/c;->P:Lj1/t;

    const p3, 0x7f0a1326

    invoke-virtual {p1, p3, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object p1, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    iget-object p2, p0, Landroidx/fragment/app/c;->P:Lj1/t;

    const p3, 0x7f0a1325

    invoke-virtual {p1, p3, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object p1, p0, Landroidx/fragment/app/c;->Q:Landroidx/lifecycle/x;

    iget-object p2, p0, Landroidx/fragment/app/c;->P:Lj1/t;

    invoke-virtual {p1, p2}, Landroidx/lifecycle/x;->i(Ljava/lang/Object;)V

    return-void

    :cond_5c
    iget-object p1, p0, Landroidx/fragment/app/c;->P:Lj1/t;

    iget-object p1, p1, Lj1/t;->d:Landroidx/lifecycle/t;

    if-nez p1, :cond_66

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/fragment/app/c;->P:Lj1/t;

    return-void

    :cond_66
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Called getViewLifecycleOwner() but onCreateView() returned null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final K()Landroidx/fragment/app/FragmentActivity;
    .registers 4

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " not attached to an activity."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final L()Landroid/content/Context;
    .registers 4

    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " not attached to a context."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final M()Landroid/view/View;
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " did not return a View from onCreateView() or this was called before onCreateView()."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final N(IIII)V
    .registers 6

    iget-object v0, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v0, :cond_d

    if-nez p1, :cond_d

    if-nez p2, :cond_d

    if-nez p3, :cond_d

    if-nez p4, :cond_d

    return-void

    :cond_d
    invoke-virtual {p0}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object v0

    iput p1, v0, Landroidx/fragment/app/c$d;->b:I

    invoke-virtual {p0}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object p1

    iput p2, p1, Landroidx/fragment/app/c$d;->c:I

    invoke-virtual {p0}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object p1

    iput p3, p1, Landroidx/fragment/app/c$d;->d:I

    invoke-virtual {p0}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object p1

    iput p4, p1, Landroidx/fragment/app/c$d;->e:I

    return-void
.end method

.method public final O(Landroid/os/Bundle;)V
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-eqz v0, :cond_15

    iget-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->G:Z

    if-nez v1, :cond_d

    iget-boolean v0, v0, Landroidx/fragment/app/FragmentManager;->H:Z

    if-nez v0, :cond_d

    goto :goto_15

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Fragment already added and state has been saved"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_15
    :goto_15
    iput-object p1, p0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    return-void
.end method

.method public synthetic d()Landroid/app/Activity;
    .registers 2

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    return-object v0
.end method

.method public e()Lk7/c;
    .registers 2

    new-instance v0, Landroidx/fragment/app/c$c;

    invoke-direct {v0, p0}, Landroidx/fragment/app/c$c;-><init>(Landroidx/fragment/app/c;)V

    return-object v0
.end method

.method public f(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mFragmentId=#"

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Landroidx/fragment/app/c;->x:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, " mContainerId=#"

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Landroidx/fragment/app/c;->y:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, " mTag="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/c;->z:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mState="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Landroidx/fragment/app/c;->a:I

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(I)V

    const-string v0, " mWho="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, " mBackStackNesting="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Landroidx/fragment/app/c;->s:I

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(I)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mAdded="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroidx/fragment/app/c;->k:Z

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Z)V

    const-string v0, " mRemoving="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroidx/fragment/app/c;->l:Z

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Z)V

    const-string v0, " mFromLayout="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroidx/fragment/app/c;->n:Z

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Z)V

    const-string v0, " mInLayout="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroidx/fragment/app/c;->o:Z

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Z)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mHidden="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroidx/fragment/app/c;->A:Z

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Z)V

    const-string v0, " mDetached="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroidx/fragment/app/c;->B:Z

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Z)V

    const-string v0, " mMenuVisible="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroidx/fragment/app/c;->D:Z

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Z)V

    const-string v0, " mHasMenu="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Z)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mRetainInstance="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroidx/fragment/app/c;->C:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    const-string v1, " mUserVisibleHint="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroidx/fragment/app/c;->I:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Z)V

    iget-object v1, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-eqz v1, :cond_c7

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mFragmentManager="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_c7
    iget-object v1, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    if-eqz v1, :cond_d8

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mHost="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_d8
    iget-object v1, p0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    if-eqz v1, :cond_e9

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mParentFragment="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_e9
    iget-object v1, p0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    if-eqz v1, :cond_fa

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mArguments="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_fa
    iget-object v1, p0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    if-eqz v1, :cond_10b

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mSavedFragmentState="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_10b
    iget-object v1, p0, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;

    if-eqz v1, :cond_11c

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mSavedViewState="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_11c
    iget-object v1, p0, Landroidx/fragment/app/c;->d:Landroid/os/Bundle;

    if-eqz v1, :cond_12d

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mSavedViewRegistryState="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->d:Landroid/os/Bundle;

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_12d
    iget-object v1, p0, Landroidx/fragment/app/c;->g:Landroidx/fragment/app/c;

    if-eqz v1, :cond_132

    goto :goto_142

    :cond_132
    iget-object v1, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-eqz v1, :cond_141

    iget-object v2, p0, Landroidx/fragment/app/c;->h:Ljava/lang/String;

    if-eqz v2, :cond_141

    iget-object v1, v1, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v1, v2}, Lj1/s;->b(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v1

    goto :goto_142

    :cond_141
    const/4 v1, 0x0

    :goto_142
    if-eqz v1, :cond_159

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v2, "mTarget="

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    const-string v1, " mTargetRequestCode="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v1, p0, Landroidx/fragment/app/c;->i:I

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(I)V

    :cond_159
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mPopDirection="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v1, :cond_167

    const/4 v1, 0x0

    goto :goto_169

    :cond_167
    iget-boolean v1, v1, Landroidx/fragment/app/c$d;->a:Z

    :goto_169
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Z)V

    iget-object v1, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v1, :cond_172

    const/4 v1, 0x0

    goto :goto_174

    :cond_172
    iget v1, v1, Landroidx/fragment/app/c$d;->b:I

    :goto_174
    if-eqz v1, :cond_189

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "getEnterAnim="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v1, :cond_184

    const/4 v1, 0x0

    goto :goto_186

    :cond_184
    iget v1, v1, Landroidx/fragment/app/c$d;->b:I

    :goto_186
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(I)V

    :cond_189
    iget-object v1, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v1, :cond_18f

    const/4 v1, 0x0

    goto :goto_191

    :cond_18f
    iget v1, v1, Landroidx/fragment/app/c$d;->c:I

    :goto_191
    if-eqz v1, :cond_1a6

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "getExitAnim="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v1, :cond_1a1

    const/4 v1, 0x0

    goto :goto_1a3

    :cond_1a1
    iget v1, v1, Landroidx/fragment/app/c$d;->c:I

    :goto_1a3
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(I)V

    :cond_1a6
    iget-object v1, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v1, :cond_1ac

    const/4 v1, 0x0

    goto :goto_1ae

    :cond_1ac
    iget v1, v1, Landroidx/fragment/app/c$d;->d:I

    :goto_1ae
    if-eqz v1, :cond_1c3

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "getPopEnterAnim="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v1, :cond_1be

    const/4 v1, 0x0

    goto :goto_1c0

    :cond_1be
    iget v1, v1, Landroidx/fragment/app/c$d;->d:I

    :goto_1c0
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(I)V

    :cond_1c3
    iget-object v1, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v1, :cond_1c9

    const/4 v1, 0x0

    goto :goto_1cb

    :cond_1c9
    iget v1, v1, Landroidx/fragment/app/c$d;->e:I

    :goto_1cb
    if-eqz v1, :cond_1df

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "getPopExitAnim="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v1, :cond_1da

    goto :goto_1dc

    :cond_1da
    iget v0, v1, Landroidx/fragment/app/c$d;->e:I

    :goto_1dc
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(I)V

    :cond_1df
    iget-object v0, p0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1f0

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mContainer="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_1f0
    iget-object v0, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v0, :cond_201

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mView="

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_201
    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_213

    new-instance v0, Ln1/a;

    invoke-interface {p0}, Landroidx/lifecycle/x0;->getViewModelStore()Landroidx/lifecycle/w0;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ln1/a;-><init>(Landroidx/lifecycle/r;Landroidx/lifecycle/w0;)V

    invoke-virtual {v0, p1, p3}, Ln1/a;->s(Ljava/lang/String;Ljava/io/PrintWriter;)V

    :cond_213
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Child "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    const-string v1, "  "

    invoke-static {p1, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2, p3, p4}, Landroidx/fragment/app/FragmentManager;->w(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public final g()Landroidx/fragment/app/c$d;
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v0, :cond_1a

    new-instance v0, Landroidx/fragment/app/c$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Landroidx/fragment/app/c;->U:Ljava/lang/Object;

    iput-object v1, v0, Landroidx/fragment/app/c$d;->g:Ljava/lang/Object;

    iput-object v1, v0, Landroidx/fragment/app/c$d;->h:Ljava/lang/Object;

    iput-object v1, v0, Landroidx/fragment/app/c$d;->i:Ljava/lang/Object;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Landroidx/fragment/app/c$d;->j:F

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/fragment/app/c$d;->k:Landroid/view/View;

    iput-object v0, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    :cond_1a
    iget-object v0, p0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    return-object v0
.end method

.method public final getDefaultViewModelCreationExtras()Lm1/a;
    .registers 4

    invoke-virtual {p0}, Landroidx/fragment/app/c;->L()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    :goto_8
    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1a

    instance-of v1, v0, Landroid/app/Application;

    if-eqz v1, :cond_13

    check-cast v0, Landroid/app/Application;

    goto :goto_1b

    :cond_13
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_8

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    if-nez v0, :cond_2f

    const/4 v1, 0x3

    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-virtual {p0}, Landroidx/fragment/app/c;->L()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_2f
    new-instance v1, Lm1/b;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lm1/b;-><init>(I)V

    if-eqz v0, :cond_3c

    sget-object v2, Landroidx/lifecycle/q0;->a:Landroidx/lifecycle/q0;

    invoke-virtual {v1, v2, v0}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    :cond_3c
    sget-object v0, Landroidx/lifecycle/i0;->a:Landroidx/lifecycle/i0$b;

    invoke-virtual {v1, v0, p0}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    sget-object v0, Landroidx/lifecycle/i0;->b:Landroidx/lifecycle/i0$c;

    invoke-virtual {v1, v0, p0}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    iget-object v0, p0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    if-eqz v0, :cond_4f

    sget-object v2, Landroidx/lifecycle/i0;->c:Landroidx/lifecycle/i0$a;

    invoke-virtual {v1, v2, v0}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    :cond_4f
    return-object v1
.end method

.method public final getLifecycle()Landroidx/lifecycle/k;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    return-object v0
.end method

.method public final getSavedStateRegistry()Ly1/c;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/c;->R:Ly1/d;

    iget-object v0, v0, Ly1/d;->b:Ly1/c;

    return-object v0
.end method

.method public final getViewModelStore()Landroidx/lifecycle/w0;
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Landroidx/fragment/app/c;->k()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_26

    iget-object v0, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iget-object v0, v0, Lj1/q;->f:Ljava/util/HashMap;

    iget-object v1, p0, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/w0;

    if-nez v1, :cond_25

    new-instance v1, Landroidx/lifecycle/w0;

    invoke-direct {v1}, Landroidx/lifecycle/w0;-><init>()V

    iget-object v2, p0, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-object v1

    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Calling getViewModelStore() before a Fragment reaches onCreate() when using setMaxLifecycle(INITIALIZED) is not supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can\'t access ViewModels from detached fragment"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final h()Landroidx/fragment/app/FragmentActivity;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    iget-object v0, v0, Lj1/h;->a:Landroidx/fragment/app/FragmentActivity;

    return-object v0
.end method

.method public final i()Landroidx/fragment/app/FragmentManager;
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    if-eqz v0, :cond_7

    iget-object v0, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " has not been attached yet."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final j()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    iget-object v0, v0, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    return-object v0
.end method

.method public final k()I
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/c;->N:Landroidx/lifecycle/k$b;

    sget-object v1, Landroidx/lifecycle/k$b;->b:Landroidx/lifecycle/k$b;

    if-eq v0, v1, :cond_1a

    iget-object v1, p0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    if-nez v1, :cond_b

    goto :goto_1a

    :cond_b
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->k()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    :cond_1a
    :goto_1a
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    return v0
.end method

.method public final l()Landroidx/fragment/app/FragmentManager;
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " not associated with a fragment manager."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final m()Landroid/content/res/Resources;
    .registers 2

    invoke-virtual {p0}, Landroidx/fragment/app/c;->L()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    return-object v0
.end method

.method public final n()Lj1/t;
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/c;->P:Lj1/t;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t access the Fragment View\'s LifecycleOwner for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " when getView() is null i.e., before onCreateView() or after onDestroyView()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final o()V
    .registers 4

    new-instance v0, Landroidx/lifecycle/t;

    invoke-direct {v0, p0}, Landroidx/lifecycle/t;-><init>(Landroidx/lifecycle/r;)V

    iput-object v0, p0, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    new-instance v0, Ly1/d;

    invoke-direct {v0, p0}, Ly1/d;-><init>(Ly1/e;)V

    iput-object v0, p0, Landroidx/fragment/app/c;->R:Ly1/d;

    iget-object v0, p0, Landroidx/fragment/app/c;->S:Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/fragment/app/c;->T:Landroidx/fragment/app/c$b;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_23

    iget v2, p0, Landroidx/fragment/app/c;->a:I

    if-ltz v2, :cond_20

    invoke-virtual {v1}, Landroidx/fragment/app/c$b;->a()V

    return-void

    :cond_20
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public final onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .registers 5

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroid/app/Activity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    return-void
.end method

.method public final onLowMemory()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public final p()V
    .registers 4

    invoke-virtual {p0}, Landroidx/fragment/app/c;->o()V

    iget-object v0, p0, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iput-object v0, p0, Landroidx/fragment/app/c;->M:Ljava/lang/String;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/c;->k:Z

    iput-boolean v0, p0, Landroidx/fragment/app/c;->l:Z

    iput-boolean v0, p0, Landroidx/fragment/app/c;->n:Z

    iput-boolean v0, p0, Landroidx/fragment/app/c;->o:Z

    iput-boolean v0, p0, Landroidx/fragment/app/c;->q:Z

    iput v0, p0, Landroidx/fragment/app/c;->s:I

    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    new-instance v2, Lj1/p;

    invoke-direct {v2}, Landroidx/fragment/app/FragmentManager;-><init>()V

    iput-object v2, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    iput-object v1, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    iput v0, p0, Landroidx/fragment/app/c;->x:I

    iput v0, p0, Landroidx/fragment/app/c;->y:I

    iput-object v1, p0, Landroidx/fragment/app/c;->z:Ljava/lang/String;

    iput-boolean v0, p0, Landroidx/fragment/app/c;->A:Z

    iput-boolean v0, p0, Landroidx/fragment/app/c;->B:Z

    return-void
.end method

.method public final q()Z
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Landroidx/fragment/app/c;->k:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final r()Z
    .registers 4

    iget-boolean v0, p0, Landroidx/fragment/app/c;->A:Z

    if-nez v0, :cond_1a

    iget-object v0, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    iget-object v2, p0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v2, :cond_12

    const/4 v0, 0x0

    goto :goto_16

    :cond_12
    invoke-virtual {v2}, Landroidx/fragment/app/c;->r()Z

    move-result v0

    :goto_16
    if-eqz v0, :cond_19

    goto :goto_1a

    :cond_19
    return v1

    :cond_1a
    :goto_1a
    const/4 v0, 0x1

    return v0
.end method

.method public final s()Z
    .registers 2

    iget v0, p0, Landroidx/fragment/app/c;->s:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final startActivityForResult(Landroid/content/Intent;I)V
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    if-eqz v0, :cond_39

    invoke-virtual {p0}, Landroidx/fragment/app/c;->l()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v1, v0, Landroidx/fragment/app/FragmentManager;->B:Lg/g;

    if-eqz v1, :cond_22

    new-instance v1, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;

    iget-object v2, p0, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->a:Ljava/lang/String;

    iput p2, v1, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->b:I

    iget-object p2, v0, Landroidx/fragment/app/FragmentManager;->E:Ljava/util/ArrayDeque;

    invoke-virtual {p2, v1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    iget-object p2, v0, Landroidx/fragment/app/FragmentManager;->B:Lg/g;

    invoke-virtual {p2, p1}, Lg/g;->a(Landroid/content/Intent;)V

    return-void

    :cond_22
    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    const/4 v1, -0x1

    if-ne p2, v1, :cond_2e

    iget-object p2, v0, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void

    :cond_2e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Starting activity with a requestCode requires a FragmentActivity host"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_39
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Fragment "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " not attached to Activity"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public t()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "} ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/fragment/app/c;->x:I

    if-eqz v1, :cond_3e

    const-string v1, " id=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/fragment/app/c;->x:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3e
    iget-object v1, p0, Landroidx/fragment/app/c;->z:Ljava/lang/String;

    if-eqz v1, :cond_4c

    const-string v1, " tag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/fragment/app/c;->z:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4c
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public u(IILandroid/content/Intent;)V
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_32

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fragment "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " received the following in onActivityResult(): requestCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " resultCode: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " data: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FragmentManager"

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    return-void
.end method

.method public v(Landroid/content/Context;)V
    .registers 3

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/c;->E:Z

    iget-object v0, p0, Landroidx/fragment/app/c;->u:Lj1/h;

    if-nez v0, :cond_9

    const/4 v0, 0x0

    goto :goto_b

    :cond_9
    iget-object v0, v0, Lj1/h;->a:Landroidx/fragment/app/FragmentActivity;

    :goto_b
    if-eqz v0, :cond_f

    iput-boolean p1, p0, Landroidx/fragment/app/c;->E:Z

    :cond_f
    return-void
.end method

.method public w(Landroid/os/Bundle;)V
    .registers 5

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/c;->E:Z

    iget-object v0, p0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    const-string v2, "childFragmentManager"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_22

    iget-object v2, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v2, v0}, Landroidx/fragment/app/FragmentManager;->X(Landroid/os/Bundle;)V

    iget-object v0, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v2, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v1, v2, Lj1/q;->i:Z

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->u(I)V

    :cond_22
    iget-object v0, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    iget v2, v0, Landroidx/fragment/app/FragmentManager;->u:I

    if-lt v2, p1, :cond_29

    return-void

    :cond_29
    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v2, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v1, v2, Lj1/q;->i:Z

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->u(I)V

    return-void
.end method

.method public x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 4

    const/4 p1, 0x0

    return-object p1
.end method

.method public y()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public z()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

###### Class androidx.fragment.app.c.a (androidx.fragment.app.c$a)
.class public final Landroidx/fragment/app/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/c;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/c$a;->a:Landroidx/fragment/app/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/c$a;->a:Landroidx/fragment/app/c;

    iget-object v1, v0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-eqz v1, :cond_d

    invoke-virtual {v0}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_d
    return-void
.end method

###### Class androidx.fragment.app.c.b (androidx.fragment.app.c$b)
.class public final Landroidx/fragment/app/c$b;
.super Landroidx/fragment/app/c$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/c;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/c;)V
    .registers 2

    iput-object p1, p0, Landroidx/fragment/app/c$b;->a:Landroidx/fragment/app/c;

    invoke-direct {p0}, Landroidx/fragment/app/c$f;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/c$b;->a:Landroidx/fragment/app/c;

    iget-object v1, v0, Landroidx/fragment/app/c;->R:Ly1/d;

    invoke-virtual {v1}, Ly1/d;->a()V

    invoke-static {v0}, Landroidx/lifecycle/i0;->b(Ly1/e;)V

    iget-object v1, v0, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    if-eqz v1, :cond_15

    const-string v2, "registryState"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    iget-object v0, v0, Landroidx/fragment/app/c;->R:Ly1/d;

    invoke-virtual {v0, v1}, Ly1/d;->b(Landroid/os/Bundle;)V

    return-void
.end method

###### Class androidx.fragment.app.c.C0024c (androidx.fragment.app.c$c)
.class public final Landroidx/fragment/app/c$c;
.super Lk7/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/c;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/c$c;->a:Landroidx/fragment/app/c;

    return-void
.end method


# virtual methods
.method public final n(I)Landroid/view/View;
    .registers 5

    iget-object v0, p0, Landroidx/fragment/app/c$c;->a:Landroidx/fragment/app/c;

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v1, :cond_b

    invoke-virtual {v1, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " does not have a view"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final q()Z
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/c$c;->a:Landroidx/fragment/app/c;

    iget-object v0, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class androidx.fragment.app.c.d (androidx.fragment.app.c$d)
.class public final Landroidx/fragment/app/c$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public a:Z

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:F

.field public k:Landroid/view/View;

###### Class androidx.fragment.app.c.e (androidx.fragment.app.c$e)
.class public final Landroidx/fragment/app/c$e;
.super Ljava/lang/RuntimeException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation

###### Class androidx.fragment.app.c.f (androidx.fragment.app.c$f)
.class public abstract Landroidx/fragment/app/c$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "f"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method
