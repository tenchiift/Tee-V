###### Class androidx.transition.g (androidx.transition.g)
.class public abstract Landroidx/transition/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field public static final A:[I

.field public static final B:Landroidx/transition/g$a;

.field public static final C:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lv/a<",
            "Landroid/animation/Animator;",
            "Landroidx/transition/g$b;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final z:[Landroid/animation/Animator;


# instance fields
.field public final a:Ljava/lang/String;

.field public b:J

.field public c:J

.field public d:Landroid/animation/TimeInterpolator;

.field public final e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public h:Landroidx/transition/p;

.field public i:Landroidx/transition/p;

.field public j:Landroidx/transition/m;

.field public final k:[I

.field public l:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/transition/o;",
            ">;"
        }
    .end annotation
.end field

.field public m:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/transition/o;",
            ">;"
        }
    .end annotation
.end field

.field public n:[Landroidx/transition/g$f;

.field public final o:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/animation/Animator;",
            ">;"
        }
    .end annotation
.end field

.field public p:[Landroid/animation/Animator;

.field public q:I

.field public r:Z

.field public s:Z

.field public t:Landroidx/transition/g;

.field public u:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/transition/g$f;",
            ">;"
        }
    .end annotation
.end field

.field public v:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/animation/Animator;",
            ">;"
        }
    .end annotation
.end field

.field public w:Lk7/c;

.field public x:J

.field public y:J


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/4 v0, 0x0

    new-array v0, v0, [Landroid/animation/Animator;

    sput-object v0, Landroidx/transition/g;->z:[Landroid/animation/Animator;

    const/4 v0, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroidx/transition/g;->A:[I

    new-instance v0, Landroidx/transition/g$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/transition/g;->B:Landroidx/transition/g$a;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Landroidx/transition/g;->C:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroidx/transition/g;->a:Ljava/lang/String;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroidx/transition/g;->b:J

    iput-wide v0, p0, Landroidx/transition/g;->c:J

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/transition/g;->d:Landroid/animation/TimeInterpolator;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroidx/transition/g;->e:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroidx/transition/g;->f:Ljava/util/ArrayList;

    iput-object v0, p0, Landroidx/transition/g;->g:Ljava/util/ArrayList;

    new-instance v1, Landroidx/transition/p;

    invoke-direct {v1}, Landroidx/transition/p;-><init>()V

    iput-object v1, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    new-instance v1, Landroidx/transition/p;

    invoke-direct {v1}, Landroidx/transition/p;-><init>()V

    iput-object v1, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    iput-object v0, p0, Landroidx/transition/g;->j:Landroidx/transition/m;

    sget-object v1, Landroidx/transition/g;->A:[I

    iput-object v1, p0, Landroidx/transition/g;->k:[I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroidx/transition/g;->o:Ljava/util/ArrayList;

    sget-object v1, Landroidx/transition/g;->z:[Landroid/animation/Animator;

    iput-object v1, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    const/4 v1, 0x0

    iput v1, p0, Landroidx/transition/g;->q:I

    iput-boolean v1, p0, Landroidx/transition/g;->r:Z

    iput-boolean v1, p0, Landroidx/transition/g;->s:Z

    iput-object v0, p0, Landroidx/transition/g;->t:Landroidx/transition/g;

    iput-object v0, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/transition/g;->v:Ljava/util/ArrayList;

    sget-object v0, Landroidx/transition/g;->B:Landroidx/transition/g$a;

    iput-object v0, p0, Landroidx/transition/g;->w:Lk7/c;

    return-void
.end method

.method public static c(Landroidx/transition/p;Landroid/view/View;Landroidx/transition/o;)V
    .registers 14

    iget-object v0, p0, Landroidx/transition/p;->a:Lv/a;

    iget-object v1, p0, Landroidx/transition/p;->d:Lv/a;

    iget-object v2, p0, Landroidx/transition/p;->b:Landroid/util/SparseArray;

    iget-object p0, p0, Landroidx/transition/p;->c:Lv/d;

    invoke-virtual {v0, p1, p2}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p2

    const/4 v0, 0x0

    if-ltz p2, :cond_1f

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v3

    if-ltz v3, :cond_1c

    invoke-virtual {v2, p2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1f

    :cond_1c
    invoke-virtual {v2, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1f
    :goto_1f
    sget-object p2, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Lt0/i0$d;->g(Landroid/view/View;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_34

    invoke-virtual {v1, p2}, Lv/g;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-virtual {v1, p2, v0}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_34

    :cond_31
    invoke-virtual {v1, p2, p1}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_34
    :goto_34
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of p2, p2, Landroid/widget/ListView;

    if-eqz p2, :cond_9c

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    invoke-virtual {p2}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    invoke-interface {v1}, Landroid/widget/Adapter;->hasStableIds()Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-virtual {p2, p1}, Landroid/widget/AdapterView;->getPositionForView(Landroid/view/View;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/AdapterView;->getItemIdAtPosition(I)J

    move-result-wide v1

    iget-boolean p2, p0, Lv/d;->a:Z

    const/4 v3, 0x0

    if-eqz p2, :cond_7c

    iget p2, p0, Lv/d;->d:I

    iget-object v4, p0, Lv/d;->b:[J

    iget-object v5, p0, Lv/d;->c:[Ljava/lang/Object;

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_61
    if-ge v6, p2, :cond_78

    aget-object v8, v5, v6

    sget-object v9, Lv/e;->a:Ljava/lang/Object;

    if-eq v8, v9, :cond_75

    if-eq v6, v7, :cond_73

    aget-wide v9, v4, v6

    aput-wide v9, v4, v7

    aput-object v8, v5, v7

    aput-object v0, v5, v6

    :cond_73
    add-int/lit8 v7, v7, 0x1

    :cond_75
    add-int/lit8 v6, v6, 0x1

    goto :goto_61

    :cond_78
    iput-boolean v3, p0, Lv/d;->a:Z

    iput v7, p0, Lv/d;->d:I

    :cond_7c
    iget-object p2, p0, Lv/d;->b:[J

    iget v4, p0, Lv/d;->d:I

    invoke-static {p2, v4, v1, v2}, Lw/a;->b([JIJ)I

    move-result p2

    if-ltz p2, :cond_95

    invoke-virtual {p0, v1, v2}, Lv/d;->d(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-eqz p1, :cond_9c

    invoke-virtual {p1, v3}, Landroid/view/View;->setHasTransientState(Z)V

    invoke-virtual {p0, v0, v1, v2}, Lv/d;->g(Ljava/lang/Object;J)V

    return-void

    :cond_95
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->setHasTransientState(Z)V

    invoke-virtual {p0, p1, v1, v2}, Lv/d;->g(Ljava/lang/Object;J)V

    :cond_9c
    return-void
.end method

.method public static q()Lv/a;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lv/a<",
            "Landroid/animation/Animator;",
            "Landroidx/transition/g$b;",
            ">;"
        }
    .end annotation

    sget-object v0, Landroidx/transition/g;->C:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv/a;

    if-nez v1, :cond_12

    new-instance v1, Lv/a;

    invoke-direct {v1}, Lv/a;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_12
    return-object v1
.end method


# virtual methods
.method public A(Landroid/view/View;)V
    .registers 6

    iget-boolean p1, p0, Landroidx/transition/g;->r:Z

    if-eqz p1, :cond_33

    iget-boolean p1, p0, Landroidx/transition/g;->s:Z

    const/4 v0, 0x0

    if-nez p1, :cond_31

    iget-object p1, p0, Landroidx/transition/g;->o:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/animation/Animator;

    sget-object v2, Landroidx/transition/g;->z:[Landroid/animation/Animator;

    iput-object v2, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    add-int/lit8 v1, v1, -0x1

    :goto_1d
    if-ltz v1, :cond_2a

    aget-object v2, p1, v1

    const/4 v3, 0x0

    aput-object v3, p1, v1

    invoke-virtual {v2}, Landroid/animation/Animator;->resume()V

    add-int/lit8 v1, v1, -0x1

    goto :goto_1d

    :cond_2a
    iput-object p1, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    sget-object p1, Landroidx/transition/g$g;->W8:Landroidx/transition/j;

    invoke-virtual {p0, p0, p1, v0}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    :cond_31
    iput-boolean v0, p0, Landroidx/transition/g;->r:Z

    :cond_33
    return-void
.end method

.method public B()V
    .registers 11

    invoke-virtual {p0}, Landroidx/transition/g;->J()V

    invoke-static {}, Landroidx/transition/g;->q()Lv/a;

    move-result-object v0

    iget-object v1, p0, Landroidx/transition/g;->v:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_e
    :goto_e
    if-ge v3, v2, :cond_57

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroid/animation/Animator;

    invoke-virtual {v0, v4}, Lv/g;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-virtual {p0}, Landroidx/transition/g;->J()V

    if-eqz v4, :cond_e

    new-instance v5, Landroidx/transition/h;

    invoke-direct {v5, p0, v0}, Landroidx/transition/h;-><init>(Landroidx/transition/g;Lv/a;)V

    invoke-virtual {v4, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-wide v5, p0, Landroidx/transition/g;->c:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-ltz v9, :cond_36

    invoke-virtual {v4, v5, v6}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    :cond_36
    iget-wide v5, p0, Landroidx/transition/g;->b:J

    cmp-long v9, v5, v7

    if-ltz v9, :cond_44

    invoke-virtual {v4}, Landroid/animation/Animator;->getStartDelay()J

    move-result-wide v7

    add-long/2addr v7, v5

    invoke-virtual {v4, v7, v8}, Landroid/animation/Animator;->setStartDelay(J)V

    :cond_44
    iget-object v5, p0, Landroidx/transition/g;->d:Landroid/animation/TimeInterpolator;

    if-eqz v5, :cond_4b

    invoke-virtual {v4, v5}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_4b
    new-instance v5, Landroidx/transition/i;

    invoke-direct {v5, p0}, Landroidx/transition/i;-><init>(Landroidx/transition/g;)V

    invoke-virtual {v4, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v4}, Landroid/animation/Animator;->start()V

    goto :goto_e

    :cond_57
    iget-object v0, p0, Landroidx/transition/g;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0}, Landroidx/transition/g;->m()V

    return-void
.end method

.method public C(JJ)V
    .registers 22

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-wide v3, v0, Landroidx/transition/g;->x:J

    const/4 v5, 0x0

    cmp-long v7, v1, p3

    if-gez v7, :cond_d

    const/4 v7, 0x1

    goto :goto_e

    :cond_d
    const/4 v7, 0x0

    :goto_e
    const-wide/16 v8, 0x0

    cmp-long v10, p3, v8

    if-gez v10, :cond_18

    cmp-long v11, v1, v8

    if-gez v11, :cond_20

    :cond_18
    cmp-long v11, p3, v3

    if-lez v11, :cond_27

    cmp-long v11, v1, v3

    if-gtz v11, :cond_27

    :cond_20
    iput-boolean v5, v0, Landroidx/transition/g;->s:Z

    sget-object v11, Landroidx/transition/g$g;->S8:Landroidx/appcompat/app/r;

    invoke-virtual {v0, v0, v11, v7}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    :cond_27
    iget-object v11, v0, Landroidx/transition/g;->o:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v12

    iget-object v13, v0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Landroid/animation/Animator;

    sget-object v13, Landroidx/transition/g;->z:[Landroid/animation/Animator;

    iput-object v13, v0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    :goto_39
    if-ge v5, v12, :cond_56

    aget-object v13, v11, v5

    const/4 v14, 0x0

    aput-object v14, v11, v5

    invoke-static {v13}, Landroidx/transition/g$d;->a(Landroid/animation/Animator;)J

    move-result-wide v14

    move/from16 v16, v7

    invoke-static {v8, v9, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-static {v13, v6, v7}, Landroidx/transition/g$d;->b(Landroid/animation/Animator;J)V

    add-int/lit8 v5, v5, 0x1

    move/from16 v7, v16

    goto :goto_39

    :cond_56
    move/from16 v16, v7

    iput-object v11, v0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    cmp-long v5, v1, v3

    if-lez v5, :cond_62

    cmp-long v6, p3, v3

    if-lez v6, :cond_68

    :cond_62
    cmp-long v3, v1, v8

    if-gez v3, :cond_74

    if-ltz v10, :cond_74

    :cond_68
    if-lez v5, :cond_6d

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroidx/transition/g;->s:Z

    :cond_6d
    sget-object v1, Landroidx/transition/g$g;->T8:Landroidx/appcompat/app/s;

    move/from16 v5, v16

    invoke-virtual {v0, v0, v1, v5}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    :cond_74
    return-void
.end method

.method public D(J)V
    .registers 3

    iput-wide p1, p0, Landroidx/transition/g;->c:J

    return-void
.end method

.method public E(Landroidx/transition/g$c;)V
    .registers 2

    return-void
.end method

.method public F(Landroid/animation/TimeInterpolator;)V
    .registers 2

    iput-object p1, p0, Landroidx/transition/g;->d:Landroid/animation/TimeInterpolator;

    return-void
.end method

.method public G(Lk7/c;)V
    .registers 2

    if-nez p1, :cond_7

    sget-object p1, Landroidx/transition/g;->B:Landroidx/transition/g$a;

    iput-object p1, p0, Landroidx/transition/g;->w:Lk7/c;

    return-void

    :cond_7
    iput-object p1, p0, Landroidx/transition/g;->w:Lk7/c;

    return-void
.end method

.method public H()V
    .registers 1

    return-void
.end method

.method public I(J)V
    .registers 3

    iput-wide p1, p0, Landroidx/transition/g;->b:J

    return-void
.end method

.method public final J()V
    .registers 3

    iget v0, p0, Landroidx/transition/g;->q:I

    if-nez v0, :cond_c

    sget-object v0, Landroidx/transition/g$g;->S8:Landroidx/appcompat/app/r;

    const/4 v1, 0x0

    invoke-virtual {p0, p0, v0, v1}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    iput-boolean v1, p0, Landroidx/transition/g;->s:Z

    :cond_c
    iget v0, p0, Landroidx/transition/g;->q:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroidx/transition/g;->q:I

    return-void
.end method

.method public K(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "@"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroidx/transition/g;->c:J

    const-string p1, ") "

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_3c

    const-string v1, "dur("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroidx/transition/g;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3c
    iget-wide v1, p0, Landroidx/transition/g;->b:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_4f

    const-string v1, "dly("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroidx/transition/g;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4f
    iget-object v1, p0, Landroidx/transition/g;->d:Landroid/animation/TimeInterpolator;

    if-eqz v1, :cond_60

    const-string v1, "interp("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/transition/g;->d:Landroid/animation/TimeInterpolator;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_60
    iget-object p1, p0, Landroidx/transition/g;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Landroidx/transition/g;->f:Ljava/util/ArrayList;

    if-gtz v1, :cond_70

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_b4

    :cond_70
    const-string v1, "tgts("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v3, ", "

    const/4 v4, 0x0

    if-lez v1, :cond_94

    const/4 v1, 0x0

    :goto_7f
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_94

    if-lez v1, :cond_8a

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8a
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_7f

    :cond_94
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_af

    :goto_9a
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v4, p1, :cond_af

    if-lez v4, :cond_a5

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a5
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_9a

    :cond_af
    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroidx/transition/g$f;)V
    .registers 3

    iget-object v0, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    :cond_b
    iget-object v0, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Landroidx/transition/g;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public cancel()V
    .registers 5

    iget-object v0, p0, Landroidx/transition/g;->o:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/animation/Animator;

    sget-object v2, Landroidx/transition/g;->z:[Landroid/animation/Animator;

    iput-object v2, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    add-int/lit8 v1, v1, -0x1

    :goto_14
    if-ltz v1, :cond_21

    aget-object v2, v0, v1

    const/4 v3, 0x0

    aput-object v3, v0, v1

    invoke-virtual {v2}, Landroid/animation/Animator;->cancel()V

    add-int/lit8 v1, v1, -0x1

    goto :goto_14

    :cond_21
    iput-object v0, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    sget-object v0, Landroidx/transition/g$g;->U8:Landroidx/appcompat/app/t;

    const/4 v1, 0x0

    invoke-virtual {p0, p0, v0, v1}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    return-void
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-virtual {p0}, Landroidx/transition/g;->j()Landroidx/transition/g;

    move-result-object v0

    return-object v0
.end method

.method public abstract d(Landroidx/transition/o;)V
.end method

.method public final e(Landroid/view/View;Z)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_53

    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    iget-object v0, p0, Landroidx/transition/g;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_53

    :cond_11
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3c

    new-instance v0, Landroidx/transition/o;

    invoke-direct {v0, p1}, Landroidx/transition/o;-><init>(Landroid/view/View;)V

    if-eqz p2, :cond_24

    invoke-virtual {p0, v0}, Landroidx/transition/g;->g(Landroidx/transition/o;)V

    goto :goto_27

    :cond_24
    invoke-virtual {p0, v0}, Landroidx/transition/g;->d(Landroidx/transition/o;)V

    :goto_27
    iget-object v1, v0, Landroidx/transition/o;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v0}, Landroidx/transition/g;->f(Landroidx/transition/o;)V

    if-eqz p2, :cond_37

    iget-object v1, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    invoke-static {v1, p1, v0}, Landroidx/transition/g;->c(Landroidx/transition/p;Landroid/view/View;Landroidx/transition/o;)V

    goto :goto_3c

    :cond_37
    iget-object v1, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    invoke-static {v1, p1, v0}, Landroidx/transition/g;->c(Landroidx/transition/p;Landroid/view/View;Landroidx/transition/o;)V

    :cond_3c
    :goto_3c
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_53

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_43
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_53

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1, p2}, Landroidx/transition/g;->e(Landroid/view/View;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_43

    :cond_53
    :goto_53
    return-void
.end method

.method public f(Landroidx/transition/o;)V
    .registers 2

    return-void
.end method

.method public abstract g(Landroidx/transition/o;)V
.end method

.method public final h(Landroid/view/ViewGroup;Z)V
    .registers 10

    invoke-virtual {p0, p2}, Landroidx/transition/g;->i(Z)V

    iget-object v0, p0, Landroidx/transition/g;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Landroidx/transition/g;->f:Ljava/util/ArrayList;

    if-gtz v1, :cond_18

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_14

    goto :goto_18

    :cond_14
    invoke-virtual {p0, p1, p2}, Landroidx/transition/g;->e(Landroid/view/View;Z)V

    return-void

    :cond_18
    :goto_18
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_1a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_56

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_53

    new-instance v5, Landroidx/transition/o;

    invoke-direct {v5, v4}, Landroidx/transition/o;-><init>(Landroid/view/View;)V

    if-eqz p2, :cond_3b

    invoke-virtual {p0, v5}, Landroidx/transition/g;->g(Landroidx/transition/o;)V

    goto :goto_3e

    :cond_3b
    invoke-virtual {p0, v5}, Landroidx/transition/g;->d(Landroidx/transition/o;)V

    :goto_3e
    iget-object v6, v5, Landroidx/transition/o;->c:Ljava/util/ArrayList;

    invoke-virtual {v6, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v5}, Landroidx/transition/g;->f(Landroidx/transition/o;)V

    if-eqz p2, :cond_4e

    iget-object v6, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    invoke-static {v6, v4, v5}, Landroidx/transition/g;->c(Landroidx/transition/p;Landroid/view/View;Landroidx/transition/o;)V

    goto :goto_53

    :cond_4e
    iget-object v6, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    invoke-static {v6, v4, v5}, Landroidx/transition/g;->c(Landroidx/transition/p;Landroid/view/View;Landroidx/transition/o;)V

    :cond_53
    :goto_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_56
    :goto_56
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v1, p1, :cond_88

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    new-instance v0, Landroidx/transition/o;

    invoke-direct {v0, p1}, Landroidx/transition/o;-><init>(Landroid/view/View;)V

    if-eqz p2, :cond_6d

    invoke-virtual {p0, v0}, Landroidx/transition/g;->g(Landroidx/transition/o;)V

    goto :goto_70

    :cond_6d
    invoke-virtual {p0, v0}, Landroidx/transition/g;->d(Landroidx/transition/o;)V

    :goto_70
    iget-object v3, v0, Landroidx/transition/o;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v0}, Landroidx/transition/g;->f(Landroidx/transition/o;)V

    if-eqz p2, :cond_80

    iget-object v3, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    invoke-static {v3, p1, v0}, Landroidx/transition/g;->c(Landroidx/transition/p;Landroid/view/View;Landroidx/transition/o;)V

    goto :goto_85

    :cond_80
    iget-object v3, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    invoke-static {v3, p1, v0}, Landroidx/transition/g;->c(Landroidx/transition/p;Landroid/view/View;Landroidx/transition/o;)V

    :goto_85
    add-int/lit8 v1, v1, 0x1

    goto :goto_56

    :cond_88
    return-void
.end method

.method public final i(Z)V
    .registers 2

    if-eqz p1, :cond_18

    iget-object p1, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    iget-object p1, p1, Landroidx/transition/p;->a:Lv/a;

    invoke-virtual {p1}, Lv/g;->clear()V

    iget-object p1, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    iget-object p1, p1, Landroidx/transition/p;->b:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->clear()V

    iget-object p1, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    iget-object p1, p1, Landroidx/transition/p;->c:Lv/d;

    invoke-virtual {p1}, Lv/d;->b()V

    return-void

    :cond_18
    iget-object p1, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    iget-object p1, p1, Landroidx/transition/p;->a:Lv/a;

    invoke-virtual {p1}, Lv/g;->clear()V

    iget-object p1, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    iget-object p1, p1, Landroidx/transition/p;->b:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->clear()V

    iget-object p1, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    iget-object p1, p1, Landroidx/transition/p;->c:Lv/d;

    invoke-virtual {p1}, Lv/d;->b()V

    return-void
.end method

.method public j()Landroidx/transition/g;
    .registers 3

    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/transition/g;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Landroidx/transition/g;->v:Ljava/util/ArrayList;

    new-instance v1, Landroidx/transition/p;

    invoke-direct {v1}, Landroidx/transition/p;-><init>()V

    iput-object v1, v0, Landroidx/transition/g;->h:Landroidx/transition/p;

    new-instance v1, Landroidx/transition/p;

    invoke-direct {v1}, Landroidx/transition/p;-><init>()V

    iput-object v1, v0, Landroidx/transition/g;->i:Landroidx/transition/p;

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    iput-object v1, v0, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    iput-object p0, v0, Landroidx/transition/g;->t:Landroidx/transition/g;

    iput-object v1, v0, Landroidx/transition/g;->u:Ljava/util/ArrayList;
    :try_end_24
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_24} :catch_25

    return-object v0

    :catch_25
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public k(Landroid/view/ViewGroup;Landroidx/transition/o;Landroidx/transition/o;)Landroid/animation/Animator;
    .registers 4

    const/4 p1, 0x0

    return-object p1
.end method

.method public l(Landroid/view/ViewGroup;Landroidx/transition/p;Landroidx/transition/p;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Landroidx/transition/p;",
            "Landroidx/transition/p;",
            "Ljava/util/ArrayList<",
            "Landroidx/transition/o;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroidx/transition/o;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-static {}, Landroidx/transition/g;->q()Lv/a;

    move-result-object v1

    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v0}, Landroidx/transition/g;->p()Landroidx/transition/g;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x0

    :goto_17
    if-ge v5, v3, :cond_108

    move-object/from16 v6, p4

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/transition/o;

    move-object/from16 v8, p5

    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/transition/o;

    if-eqz v7, :cond_34

    iget-object v11, v7, Landroidx/transition/o;->c:Ljava/util/ArrayList;

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_34

    const/4 v7, 0x0

    :cond_34
    if-eqz v9, :cond_3f

    iget-object v11, v9, Landroidx/transition/o;->c:Ljava/util/ArrayList;

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3f

    const/4 v9, 0x0

    :cond_3f
    if-nez v7, :cond_4d

    if-nez v9, :cond_4d

    :cond_43
    move-object/from16 v11, p1

    :cond_45
    move-object/from16 v15, p3

    move/from16 v16, v3

    move/from16 v17, v5

    goto/16 :goto_102

    :cond_4d
    if-eqz v7, :cond_57

    if-eqz v9, :cond_57

    invoke-virtual {v0, v7, v9}, Landroidx/transition/g;->u(Landroidx/transition/o;Landroidx/transition/o;)Z

    move-result v11

    if-eqz v11, :cond_43

    :cond_57
    move-object/from16 v11, p1

    invoke-virtual {v0, v11, v7, v9}, Landroidx/transition/g;->k(Landroid/view/ViewGroup;Landroidx/transition/o;Landroidx/transition/o;)Landroid/animation/Animator;

    move-result-object v12

    if-eqz v12, :cond_45

    iget-object v13, v0, Landroidx/transition/g;->a:Ljava/lang/String;

    if-eqz v9, :cond_da

    iget-object v7, v9, Landroidx/transition/o;->b:Landroid/view/View;

    invoke-virtual {v0}, Landroidx/transition/g;->r()[Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_cf

    array-length v14, v9

    if-lez v14, :cond_cf

    new-instance v14, Landroidx/transition/o;

    invoke-direct {v14, v7}, Landroidx/transition/o;-><init>(Landroid/view/View;)V

    move-object/from16 v15, p3

    iget-object v4, v15, Landroidx/transition/p;->a:Lv/a;

    invoke-virtual {v4, v7}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/transition/o;

    move/from16 v16, v3

    if-eqz v4, :cond_9d

    const/4 v10, 0x0

    :goto_82
    array-length v3, v9

    if-ge v10, v3, :cond_9d

    aget-object v3, v9, v10

    move/from16 v17, v5

    iget-object v5, v4, Landroidx/transition/o;->a:Ljava/util/HashMap;

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v18, v4

    iget-object v4, v14, Landroidx/transition/o;->a:Ljava/util/HashMap;

    invoke-virtual {v4, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v10, v10, 0x1

    move/from16 v5, v17

    move-object/from16 v4, v18

    goto :goto_82

    :cond_9d
    move/from16 v17, v5

    iget v3, v1, Lv/g;->c:I

    const/4 v4, 0x0

    :goto_a2
    if-ge v4, v3, :cond_cd

    invoke-virtual {v1, v4}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/animation/Animator;

    invoke-virtual {v1, v5}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/transition/g$b;

    iget-object v9, v5, Landroidx/transition/g$b;->c:Landroidx/transition/o;

    if-eqz v9, :cond_ca

    iget-object v9, v5, Landroidx/transition/g$b;->a:Landroid/view/View;

    if-ne v9, v7, :cond_ca

    iget-object v9, v5, Landroidx/transition/g$b;->b:Ljava/lang/String;

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ca

    iget-object v5, v5, Landroidx/transition/g$b;->c:Landroidx/transition/o;

    invoke-virtual {v5, v14}, Landroidx/transition/o;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ca

    const/4 v10, 0x0

    goto :goto_d7

    :cond_ca
    add-int/lit8 v4, v4, 0x1

    goto :goto_a2

    :cond_cd
    move-object v10, v12

    goto :goto_d7

    :cond_cf
    move-object/from16 v15, p3

    move/from16 v16, v3

    move/from16 v17, v5

    move-object v10, v12

    const/4 v14, 0x0

    :goto_d7
    move-object v12, v10

    move-object v10, v14

    goto :goto_e3

    :cond_da
    move-object/from16 v15, p3

    move/from16 v16, v3

    move/from16 v17, v5

    iget-object v7, v7, Landroidx/transition/o;->b:Landroid/view/View;

    const/4 v10, 0x0

    :goto_e3
    if-eqz v12, :cond_102

    new-instance v3, Landroidx/transition/g$b;

    invoke-virtual {v11}, Landroid/view/View;->getWindowId()Landroid/view/WindowId;

    move-result-object v4

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v7, v3, Landroidx/transition/g$b;->a:Landroid/view/View;

    iput-object v13, v3, Landroidx/transition/g$b;->b:Ljava/lang/String;

    iput-object v10, v3, Landroidx/transition/g$b;->c:Landroidx/transition/o;

    iput-object v4, v3, Landroidx/transition/g$b;->d:Landroid/view/WindowId;

    iput-object v0, v3, Landroidx/transition/g$b;->e:Landroidx/transition/g;

    iput-object v12, v3, Landroidx/transition/g$b;->f:Landroid/animation/Animator;

    invoke-virtual {v1, v12, v3}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v0, Landroidx/transition/g;->v:Ljava/util/ArrayList;

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_102
    :goto_102
    add-int/lit8 v5, v17, 0x1

    move/from16 v3, v16

    goto/16 :goto_17

    :cond_108
    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-eqz v3, :cond_141

    const/4 v4, 0x0

    :goto_10f
    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-ge v4, v3, :cond_141

    invoke-virtual {v2, v4}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    iget-object v5, v0, Landroidx/transition/g;->v:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/animation/Animator;

    invoke-virtual {v1, v3}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/transition/g$b;

    invoke-virtual {v2, v4}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    int-to-long v5, v5

    const-wide v7, 0x7fffffffffffffffL

    sub-long/2addr v5, v7

    iget-object v7, v3, Landroidx/transition/g$b;->f:Landroid/animation/Animator;

    invoke-virtual {v7}, Landroid/animation/Animator;->getStartDelay()J

    move-result-wide v7

    add-long/2addr v7, v5

    iget-object v3, v3, Landroidx/transition/g$b;->f:Landroid/animation/Animator;

    invoke-virtual {v3, v7, v8}, Landroid/animation/Animator;->setStartDelay(J)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_10f

    :cond_141
    return-void
.end method

.method public final m()V
    .registers 5

    iget v0, p0, Landroidx/transition/g;->q:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Landroidx/transition/g;->q:I

    if-nez v0, :cond_4a

    sget-object v0, Landroidx/transition/g$g;->T8:Landroidx/appcompat/app/s;

    const/4 v2, 0x0

    invoke-virtual {p0, p0, v0, v2}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    const/4 v0, 0x0

    :goto_f
    iget-object v3, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    iget-object v3, v3, Landroidx/transition/p;->c:Lv/d;

    invoke-virtual {v3}, Lv/d;->h()I

    move-result v3

    if-ge v0, v3, :cond_2b

    iget-object v3, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    iget-object v3, v3, Landroidx/transition/p;->c:Lv/d;

    invoke-virtual {v3, v0}, Lv/d;->i(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_28

    invoke-virtual {v3, v2}, Landroid/view/View;->setHasTransientState(Z)V

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    iget-object v3, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    iget-object v3, v3, Landroidx/transition/p;->c:Lv/d;

    invoke-virtual {v3}, Lv/d;->h()I

    move-result v3

    if-ge v0, v3, :cond_48

    iget-object v3, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    iget-object v3, v3, Landroidx/transition/p;->c:Lv/d;

    invoke-virtual {v3, v0}, Lv/d;->i(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_45

    invoke-virtual {v3, v2}, Landroid/view/View;->setHasTransientState(Z)V

    :cond_45
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    :cond_48
    iput-boolean v1, p0, Landroidx/transition/g;->s:Z

    :cond_4a
    return-void
.end method

.method public n(Landroid/view/View;)Landroidx/transition/g;
    .registers 4

    iget-object v0, p0, Landroidx/transition/g;->g:Ljava/util/ArrayList;

    if-eqz p1, :cond_14

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_b
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_14
    iput-object v0, p0, Landroidx/transition/g;->g:Ljava/util/ArrayList;

    return-object p0
.end method

.method public final o(Landroid/view/View;Z)Landroidx/transition/o;
    .registers 7

    iget-object v0, p0, Landroidx/transition/g;->j:Landroidx/transition/m;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1, p2}, Landroidx/transition/g;->o(Landroid/view/View;Z)Landroidx/transition/o;

    move-result-object p1

    return-object p1

    :cond_9
    if-eqz p2, :cond_e

    iget-object v0, p0, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    goto :goto_10

    :cond_e
    iget-object v0, p0, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    :goto_10
    if-nez v0, :cond_13

    goto :goto_3c

    :cond_13
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_18
    if-ge v2, v1, :cond_2b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/transition/o;

    if-nez v3, :cond_23

    goto :goto_3c

    :cond_23
    iget-object v3, v3, Landroidx/transition/o;->b:Landroid/view/View;

    if-ne v3, p1, :cond_28

    goto :goto_2c

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_2b
    const/4 v2, -0x1

    :goto_2c
    if-ltz v2, :cond_3c

    if-eqz p2, :cond_33

    iget-object p1, p0, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    goto :goto_35

    :cond_33
    iget-object p1, p0, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    :goto_35
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/transition/o;

    return-object p1

    :cond_3c
    :goto_3c
    const/4 p1, 0x0

    return-object p1
.end method

.method public final p()Landroidx/transition/g;
    .registers 2

    iget-object v0, p0, Landroidx/transition/g;->j:Landroidx/transition/m;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroidx/transition/g;->p()Landroidx/transition/g;

    move-result-object v0

    return-object v0

    :cond_9
    return-object p0
.end method

.method public r()[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final s(Landroid/view/View;Z)Landroidx/transition/o;
    .registers 4

    iget-object v0, p0, Landroidx/transition/g;->j:Landroidx/transition/m;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1, p2}, Landroidx/transition/g;->s(Landroid/view/View;Z)Landroidx/transition/o;

    move-result-object p1

    return-object p1

    :cond_9
    if-eqz p2, :cond_e

    iget-object p2, p0, Landroidx/transition/g;->h:Landroidx/transition/p;

    goto :goto_10

    :cond_e
    iget-object p2, p0, Landroidx/transition/g;->i:Landroidx/transition/p;

    :goto_10
    iget-object p2, p2, Landroidx/transition/p;->a:Lv/a;

    invoke-virtual {p2, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/transition/o;

    return-object p1
.end method

.method public t()Z
    .registers 2

    iget-object v0, p0, Landroidx/transition/g;->o:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    invoke-virtual {p0, v0}, Landroidx/transition/g;->K(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public u(Landroidx/transition/o;Landroidx/transition/o;)Z
    .registers 10

    const/4 v0, 0x0

    if-eqz p1, :cond_67

    iget-object p1, p1, Landroidx/transition/o;->a:Ljava/util/HashMap;

    if-eqz p2, :cond_67

    iget-object p2, p2, Landroidx/transition/o;->a:Ljava/util/HashMap;

    invoke-virtual {p0}, Landroidx/transition/g;->r()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_36

    array-length v3, v1

    const/4 v4, 0x0

    :goto_12
    if-ge v4, v3, :cond_67

    aget-object v5, v1, v4

    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v6, :cond_24

    if-nez v5, :cond_24

    const/4 v5, 0x0

    goto :goto_30

    :cond_24
    if-eqz v6, :cond_2f

    if-nez v5, :cond_29

    goto :goto_2f

    :cond_29
    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    xor-int/2addr v5, v2

    goto :goto_30

    :cond_2f
    :goto_2f
    const/4 v5, 0x1

    :goto_30
    if-eqz v5, :cond_33

    goto :goto_66

    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_36
    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_67

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v4, :cond_58

    if-nez v3, :cond_58

    const/4 v3, 0x0

    goto :goto_64

    :cond_58
    if-eqz v4, :cond_63

    if-nez v3, :cond_5d

    goto :goto_63

    :cond_5d
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v3, v2

    goto :goto_64

    :cond_63
    :goto_63
    const/4 v3, 0x1

    :goto_64
    if-eqz v3, :cond_3e

    :goto_66
    return v2

    :cond_67
    return v0
.end method

.method public final v(Landroid/view/View;)Z
    .registers 8

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget-object v1, p0, Landroidx/transition/g;->g:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    return v2

    :cond_10
    iget-object v1, p0, Landroidx/transition/g;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    iget-object v5, p0, Landroidx/transition/g;->f:Ljava/util/ArrayList;

    if-nez v3, :cond_22

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_22

    return v4

    :cond_22
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_33

    goto :goto_34

    :cond_33
    return v2

    :cond_34
    :goto_34
    return v4
.end method

.method public final w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V
    .registers 9

    iget-object v0, p0, Landroidx/transition/g;->t:Landroidx/transition/g;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2, p3}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    :cond_7
    iget-object v0, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_37

    iget-object v0, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Landroidx/transition/g;->n:[Landroidx/transition/g$f;

    if-nez v1, :cond_1d

    new-array v1, v0, [Landroidx/transition/g$f;

    :cond_1d
    const/4 v2, 0x0

    iput-object v2, p0, Landroidx/transition/g;->n:[Landroidx/transition/g$f;

    iget-object v3, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroidx/transition/g$f;

    const/4 v3, 0x0

    :goto_29
    if-ge v3, v0, :cond_35

    aget-object v4, v1, v3

    invoke-interface {p2, v4, p1, p3}, Landroidx/transition/g$g;->c(Landroidx/transition/g$f;Landroidx/transition/g;Z)V

    aput-object v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    :cond_35
    iput-object v1, p0, Landroidx/transition/g;->n:[Landroidx/transition/g$f;

    :cond_37
    return-void
.end method

.method public x(Landroid/view/View;)V
    .registers 6

    iget-boolean p1, p0, Landroidx/transition/g;->s:Z

    if-nez p1, :cond_2f

    iget-object p1, p0, Landroidx/transition/g;->o:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/animation/Animator;

    sget-object v1, Landroidx/transition/g;->z:[Landroid/animation/Animator;

    iput-object v1, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_18
    if-ltz v0, :cond_25

    aget-object v2, p1, v0

    const/4 v3, 0x0

    aput-object v3, p1, v0

    invoke-virtual {v2}, Landroid/animation/Animator;->pause()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_18

    :cond_25
    iput-object p1, p0, Landroidx/transition/g;->p:[Landroid/animation/Animator;

    sget-object p1, Landroidx/transition/g$g;->V8:La3/c;

    const/4 v0, 0x0

    invoke-virtual {p0, p0, p1, v0}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    iput-boolean v1, p0, Landroidx/transition/g;->r:Z

    :cond_2f
    return-void
.end method

.method public y()V
    .registers 11

    invoke-static {}, Landroidx/transition/g;->q()Lv/a;

    move-result-object v0

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Landroidx/transition/g;->x:J

    const/4 v3, 0x0

    :goto_9
    iget-object v4, p0, Landroidx/transition/g;->v:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_57

    iget-object v4, p0, Landroidx/transition/g;->v:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/animation/Animator;

    invoke-virtual {v0, v4}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/transition/g$b;

    if-eqz v4, :cond_54

    if-eqz v5, :cond_54

    iget-object v5, v5, Landroidx/transition/g$b;->f:Landroid/animation/Animator;

    iget-wide v6, p0, Landroidx/transition/g;->c:J

    cmp-long v8, v6, v1

    if-ltz v8, :cond_2e

    invoke-virtual {v5, v6, v7}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    :cond_2e
    iget-wide v6, p0, Landroidx/transition/g;->b:J

    cmp-long v8, v6, v1

    if-ltz v8, :cond_3c

    invoke-virtual {v5}, Landroid/animation/Animator;->getStartDelay()J

    move-result-wide v8

    add-long/2addr v8, v6

    invoke-virtual {v5, v8, v9}, Landroid/animation/Animator;->setStartDelay(J)V

    :cond_3c
    iget-object v6, p0, Landroidx/transition/g;->d:Landroid/animation/TimeInterpolator;

    if-eqz v6, :cond_43

    invoke-virtual {v5, v6}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_43
    iget-object v5, p0, Landroidx/transition/g;->o:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-wide v5, p0, Landroidx/transition/g;->x:J

    invoke-static {v4}, Landroidx/transition/g$d;->a(Landroid/animation/Animator;)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, p0, Landroidx/transition/g;->x:J

    :cond_54
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_57
    iget-object v0, p0, Landroidx/transition/g;->v:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public z(Landroidx/transition/g$f;)Landroidx/transition/g;
    .registers 3

    iget-object v0, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    if-nez v0, :cond_5

    goto :goto_1d

    :cond_5
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Landroidx/transition/g;->t:Landroidx/transition/g;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    :cond_12
    iget-object p1, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_1d

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/transition/g;->u:Ljava/util/ArrayList;

    :cond_1d
    :goto_1d
    return-object p0
.end method

###### Class androidx.transition.g.a (androidx.transition.g$a)
.class public final Landroidx/transition/g$a;
.super Lk7/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final k(FFFF)Landroid/graphics/Path;
    .registers 6

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v0, p3, p4}, Landroid/graphics/Path;->lineTo(FF)V

    return-object v0
.end method

###### Class androidx.transition.g.b (androidx.transition.g$b)
.class public final Landroidx/transition/g$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:Landroid/view/View;

.field public b:Ljava/lang/String;

.field public c:Landroidx/transition/o;

.field public d:Landroid/view/WindowId;

.field public e:Landroidx/transition/g;

.field public f:Landroid/animation/Animator;

###### Class androidx.transition.g.c (androidx.transition.g$c)
.class public abstract Landroidx/transition/g$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation

###### Class androidx.transition.g.d (androidx.transition.g$d)
.class public final Landroidx/transition/g$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# direct methods
.method public static a(Landroid/animation/Animator;)J
    .registers 3

    invoke-virtual {p0}, Landroid/animation/Animator;->getTotalDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public static b(Landroid/animation/Animator;J)V
    .registers 3

    check-cast p0, Landroid/animation/AnimatorSet;

    invoke-virtual {p0, p1, p2}, Landroid/animation/AnimatorSet;->setCurrentPlayTime(J)V

    return-void
.end method

###### Class androidx.transition.g.e (androidx.transition.g$e)
.class public final Landroidx/transition/g$e;
.super Landroidx/transition/k;

# interfaces
.implements Ld1/d$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public a:J

###### Class androidx.transition.g.f (androidx.transition.g$f)
.class public interface abstract Landroidx/transition/g$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract b(Landroidx/transition/g;)V
.end method

.method public abstract c(Landroidx/transition/g;)V
.end method

.method public abstract d()V
.end method

.method public abstract e(Landroidx/transition/g;)V
.end method

.method public abstract f(Landroidx/transition/g;)V
.end method

.method public abstract g(Landroidx/transition/g;)V
.end method

###### Class androidx.transition.g.InterfaceC0040g (androidx.transition.g$g)
.class public interface abstract Landroidx/transition/g$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "g"
.end annotation


# static fields
.field public static final S8:Landroidx/appcompat/app/r;

.field public static final T8:Landroidx/appcompat/app/s;

.field public static final U8:Landroidx/appcompat/app/t;

.field public static final V8:La3/c;

.field public static final W8:Landroidx/transition/j;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroidx/appcompat/app/r;

    invoke-direct {v0}, Landroidx/appcompat/app/r;-><init>()V

    sput-object v0, Landroidx/transition/g$g;->S8:Landroidx/appcompat/app/r;

    new-instance v0, Landroidx/appcompat/app/s;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/s;-><init>(I)V

    sput-object v0, Landroidx/transition/g$g;->T8:Landroidx/appcompat/app/s;

    new-instance v0, Landroidx/appcompat/app/t;

    invoke-direct {v0}, Landroidx/appcompat/app/t;-><init>()V

    sput-object v0, Landroidx/transition/g$g;->U8:Landroidx/appcompat/app/t;

    new-instance v0, La3/c;

    invoke-direct {v0, v1}, La3/c;-><init>(I)V

    sput-object v0, Landroidx/transition/g$g;->V8:La3/c;

    new-instance v0, Landroidx/transition/j;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/transition/j;-><init>(I)V

    sput-object v0, Landroidx/transition/g$g;->W8:Landroidx/transition/j;

    return-void
.end method


# virtual methods
.method public abstract c(Landroidx/transition/g$f;Landroidx/transition/g;Z)V
.end method
