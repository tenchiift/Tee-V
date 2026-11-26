###### Class androidx.recyclerview.widget.m (androidx.recyclerview.widget.m)
.class public final Landroidx/recyclerview/widget/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final e:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroidx/recyclerview/widget/m;",
            ">;"
        }
    .end annotation
.end field

.field public static final f:Landroidx/recyclerview/widget/m$a;


# instance fields
.field public final a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/recyclerview/widget/RecyclerView;",
            ">;"
        }
    .end annotation
.end field

.field public b:J

.field public c:J

.field public final d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/recyclerview/widget/m$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Landroidx/recyclerview/widget/m;->e:Ljava/lang/ThreadLocal;

    new-instance v0, Landroidx/recyclerview/widget/m$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/recyclerview/widget/m;->f:Landroidx/recyclerview/widget/m$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/m;->a:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/m;->d:Ljava/util/ArrayList;

    return-void
.end method

.method public static c(Landroidx/recyclerview/widget/RecyclerView;IJ)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 9

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/d;->h()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_23

    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/d;->g(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Landroidx/recyclerview/widget/RecyclerView;->O(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v3

    iget v4, v3, Landroidx/recyclerview/widget/RecyclerView$d0;->mPosition:I

    if-ne v4, p1, :cond_20

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$d0;->isInvalid()Z

    move-result v3

    if-nez v3, :cond_20

    const/4 p0, 0x0

    return-object p0

    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_23
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->c:Landroidx/recyclerview/widget/RecyclerView$v;

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v4, p2, v2

    if-nez v4, :cond_3c

    :try_start_2e
    invoke-static {}, Lp0/j;->a()Z

    move-result v2

    if-eqz v2, :cond_3c

    const-string v2, "RV Prefetch forced - needed next frame"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    goto :goto_3c

    :catchall_3a
    move-exception p1

    goto :goto_61

    :cond_3c
    :goto_3c
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->V()V

    invoke-virtual {v0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$v;->l(IJ)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object p1

    if-eqz p1, :cond_5a

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$d0;->isBound()Z

    move-result p2

    if-eqz p2, :cond_57

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$d0;->isInvalid()Z

    move-result p2

    if-nez p2, :cond_57

    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v0, p2}, Landroidx/recyclerview/widget/RecyclerView$v;->i(Landroid/view/View;)V

    goto :goto_5a

    :cond_57
    invoke-virtual {v0, p1, v1}, Landroidx/recyclerview/widget/RecyclerView$v;->a(Landroidx/recyclerview/widget/RecyclerView$d0;Z)V
    :try_end_5a
    .catchall {:try_start_2e .. :try_end_5a} :catchall_3a

    :cond_5a
    :goto_5a
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->W(Z)V

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p1

    :goto_61
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->W(Z)V

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p1
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView;II)V
    .registers 9

    iget-boolean v0, p1, Landroidx/recyclerview/widget/RecyclerView;->t:Z

    if-eqz v0, :cond_2a

    sget-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Landroidx/recyclerview/widget/m;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_19

    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "attempting to post unregistered view!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_19
    :goto_19
    iget-wide v0, p0, Landroidx/recyclerview/widget/m;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_2a

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/recyclerview/widget/m;->b:J

    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_2a
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->h0:Landroidx/recyclerview/widget/m$b;

    iput p2, p1, Landroidx/recyclerview/widget/m$b;->a:I

    iput p3, p1, Landroidx/recyclerview/widget/m$b;->b:I

    return-void
.end method

.method public final b(J)V
    .registers 20

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    iget-object v0, v1, Landroidx/recyclerview/widget/m;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_d
    if-ge v6, v4, :cond_26

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v8}, Landroid/view/View;->getWindowVisibility()I

    move-result v9

    iget-object v10, v8, Landroidx/recyclerview/widget/RecyclerView;->h0:Landroidx/recyclerview/widget/m$b;

    if-nez v9, :cond_23

    invoke-virtual {v10, v8, v5}, Landroidx/recyclerview/widget/m$b;->b(Landroidx/recyclerview/widget/RecyclerView;Z)V

    iget v8, v10, Landroidx/recyclerview/widget/m$b;->d:I

    add-int/2addr v7, v8

    :cond_23
    add-int/lit8 v6, v6, 0x1

    goto :goto_d

    :cond_26
    iget-object v6, v1, Landroidx/recyclerview/widget/m;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->ensureCapacity(I)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_2d
    if-ge v7, v4, :cond_88

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v10}, Landroid/view/View;->getWindowVisibility()I

    move-result v11

    if-eqz v11, :cond_3c

    goto :goto_84

    :cond_3c
    iget-object v11, v10, Landroidx/recyclerview/widget/RecyclerView;->h0:Landroidx/recyclerview/widget/m$b;

    iget v12, v11, Landroidx/recyclerview/widget/m$b;->a:I

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    iget v13, v11, Landroidx/recyclerview/widget/m$b;->b:I

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    add-int/2addr v13, v12

    const/4 v12, 0x0

    :goto_4c
    iget v14, v11, Landroidx/recyclerview/widget/m$b;->d:I

    mul-int/lit8 v14, v14, 0x2

    if-ge v12, v14, :cond_84

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-lt v8, v14, :cond_61

    new-instance v14, Landroidx/recyclerview/widget/m$c;

    invoke-direct {v14}, Landroidx/recyclerview/widget/m$c;-><init>()V

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_67

    :cond_61
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/recyclerview/widget/m$c;

    :goto_67
    iget-object v15, v11, Landroidx/recyclerview/widget/m$b;->c:[I

    add-int/lit8 v16, v12, 0x1

    aget v5, v15, v16

    if-gt v5, v13, :cond_71

    const/4 v9, 0x1

    goto :goto_72

    :cond_71
    const/4 v9, 0x0

    :goto_72
    iput-boolean v9, v14, Landroidx/recyclerview/widget/m$c;->a:Z

    iput v13, v14, Landroidx/recyclerview/widget/m$c;->b:I

    iput v5, v14, Landroidx/recyclerview/widget/m$c;->c:I

    iput-object v10, v14, Landroidx/recyclerview/widget/m$c;->d:Landroidx/recyclerview/widget/RecyclerView;

    aget v5, v15, v12

    iput v5, v14, Landroidx/recyclerview/widget/m$c;->e:I

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v12, v12, 0x2

    const/4 v5, 0x0

    goto :goto_4c

    :cond_84
    :goto_84
    add-int/lit8 v7, v7, 0x1

    const/4 v5, 0x0

    goto :goto_2d

    :cond_88
    sget-object v0, Landroidx/recyclerview/widget/m;->f:Landroidx/recyclerview/widget/m$a;

    invoke-static {v6, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v0, 0x0

    :goto_8e
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v0, v4, :cond_14e

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/m$c;

    iget-object v5, v4, Landroidx/recyclerview/widget/m$c;->d:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v5, :cond_a0

    goto/16 :goto_14e

    :cond_a0
    iget-boolean v7, v4, Landroidx/recyclerview/widget/m$c;->a:Z

    const-wide v8, 0x7fffffffffffffffL

    if-eqz v7, :cond_ab

    move-wide v10, v8

    goto :goto_ac

    :cond_ab
    move-wide v10, v2

    :goto_ac
    iget v7, v4, Landroidx/recyclerview/widget/m$c;->e:I

    invoke-static {v5, v7, v10, v11}, Landroidx/recyclerview/widget/m;->c(Landroidx/recyclerview/widget/RecyclerView;IJ)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v5

    if-eqz v5, :cond_ce

    iget-object v7, v5, Landroidx/recyclerview/widget/RecyclerView$d0;->mNestedRecyclerView:Ljava/lang/ref/WeakReference;

    if-eqz v7, :cond_ce

    invoke-virtual {v5}, Landroidx/recyclerview/widget/RecyclerView$d0;->isBound()Z

    move-result v7

    if-eqz v7, :cond_ce

    invoke-virtual {v5}, Landroidx/recyclerview/widget/RecyclerView$d0;->isInvalid()Z

    move-result v7

    if-nez v7, :cond_ce

    iget-object v5, v5, Landroidx/recyclerview/widget/RecyclerView$d0;->mNestedRecyclerView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    if-nez v5, :cond_d0

    :cond_ce
    const/4 v10, 0x1

    goto :goto_139

    :cond_d0
    iget-boolean v7, v5, Landroidx/recyclerview/widget/RecyclerView;->E:Z

    if-eqz v7, :cond_f9

    iget-object v7, v5, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v7}, Landroidx/recyclerview/widget/d;->h()I

    move-result v7

    if-eqz v7, :cond_f9

    iget-object v7, v5, Landroidx/recyclerview/widget/RecyclerView;->c:Landroidx/recyclerview/widget/RecyclerView$v;

    iget-object v10, v5, Landroidx/recyclerview/widget/RecyclerView;->N:Landroidx/recyclerview/widget/RecyclerView$l;

    if-eqz v10, :cond_e5

    invoke-virtual {v10}, Landroidx/recyclerview/widget/RecyclerView$l;->e()V

    :cond_e5
    iget-object v10, v5, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    if-eqz v10, :cond_f1

    invoke-virtual {v10, v7}, Landroidx/recyclerview/widget/RecyclerView$o;->v0(Landroidx/recyclerview/widget/RecyclerView$v;)V

    iget-object v10, v5, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    invoke-virtual {v10, v7}, Landroidx/recyclerview/widget/RecyclerView$o;->w0(Landroidx/recyclerview/widget/RecyclerView$v;)V

    :cond_f1
    iget-object v10, v7, Landroidx/recyclerview/widget/RecyclerView$v;->a:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v7}, Landroidx/recyclerview/widget/RecyclerView$v;->g()V

    :cond_f9
    iget-object v7, v5, Landroidx/recyclerview/widget/RecyclerView;->h0:Landroidx/recyclerview/widget/m$b;

    const/4 v10, 0x1

    invoke-virtual {v7, v5, v10}, Landroidx/recyclerview/widget/m$b;->b(Landroidx/recyclerview/widget/RecyclerView;Z)V

    iget v10, v7, Landroidx/recyclerview/widget/m$b;->d:I

    if-eqz v10, :cond_ce

    cmp-long v10, v2, v8

    if-nez v10, :cond_10c

    :try_start_107
    const-string v8, "RV Nested Prefetch"

    goto :goto_10e

    :catchall_10a
    move-exception v0

    goto :goto_13b

    :cond_10c
    const-string v8, "RV Nested Prefetch forced - needed next frame"

    :goto_10e
    invoke-static {v8}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-object v8, v5, Landroidx/recyclerview/widget/RecyclerView;->i0:Landroidx/recyclerview/widget/RecyclerView$z;

    iget-object v9, v5, Landroidx/recyclerview/widget/RecyclerView;->m:Landroidx/recyclerview/widget/RecyclerView$f;

    const/4 v10, 0x1

    iput v10, v8, Landroidx/recyclerview/widget/RecyclerView$z;->d:I

    invoke-virtual {v9}, Landroidx/recyclerview/widget/RecyclerView$f;->getItemCount()I

    move-result v9

    iput v9, v8, Landroidx/recyclerview/widget/RecyclerView$z;->e:I

    const/4 v9, 0x0

    iput-boolean v9, v8, Landroidx/recyclerview/widget/RecyclerView$z;->g:Z

    iput-boolean v9, v8, Landroidx/recyclerview/widget/RecyclerView$z;->h:Z

    iput-boolean v9, v8, Landroidx/recyclerview/widget/RecyclerView$z;->i:Z

    const/4 v9, 0x0

    :goto_126
    iget v8, v7, Landroidx/recyclerview/widget/m$b;->d:I

    mul-int/lit8 v8, v8, 0x2

    if-ge v9, v8, :cond_136

    iget-object v8, v7, Landroidx/recyclerview/widget/m$b;->c:[I

    aget v8, v8, v9

    invoke-static {v5, v8, v2, v3}, Landroidx/recyclerview/widget/m;->c(Landroidx/recyclerview/widget/RecyclerView;IJ)Landroidx/recyclerview/widget/RecyclerView$d0;
    :try_end_133
    .catchall {:try_start_107 .. :try_end_133} :catchall_10a

    add-int/lit8 v9, v9, 0x2

    goto :goto_126

    :cond_136
    invoke-static {}, Landroid/os/Trace;->endSection()V

    :goto_139
    const/4 v9, 0x0

    goto :goto_13f

    :goto_13b
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :goto_13f
    iput-boolean v9, v4, Landroidx/recyclerview/widget/m$c;->a:Z

    iput v9, v4, Landroidx/recyclerview/widget/m$c;->b:I

    iput v9, v4, Landroidx/recyclerview/widget/m$c;->c:I

    const/4 v5, 0x0

    iput-object v5, v4, Landroidx/recyclerview/widget/m$c;->d:Landroidx/recyclerview/widget/RecyclerView;

    iput v9, v4, Landroidx/recyclerview/widget/m$c;->e:I

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_8e

    :cond_14e
    :goto_14e
    return-void
.end method

.method public final run()V
    .registers 10

    iget-object v0, p0, Landroidx/recyclerview/widget/m;->a:Ljava/util/ArrayList;

    const-wide/16 v1, 0x0

    :try_start_4
    const-string v3, "RV Prefetch"

    invoke-static {v3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_32

    if-eqz v3, :cond_15

    :goto_f
    iput-wide v1, p0, Landroidx/recyclerview/widget/m;->b:J

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :cond_15
    :try_start_15
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    move-wide v5, v1

    :goto_1b
    if-ge v4, v3, :cond_37

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v7}, Landroid/view/View;->getWindowVisibility()I

    move-result v8

    if-nez v8, :cond_34

    invoke-virtual {v7}, Landroid/view/View;->getDrawingTime()J

    move-result-wide v7

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    goto :goto_34

    :catchall_32
    move-exception v0

    goto :goto_49

    :cond_34
    :goto_34
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_37
    cmp-long v0, v5, v1

    if-nez v0, :cond_3c

    goto :goto_f

    :cond_3c
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v5, v6}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v3

    iget-wide v5, p0, Landroidx/recyclerview/widget/m;->c:J

    add-long/2addr v3, v5

    invoke-virtual {p0, v3, v4}, Landroidx/recyclerview/widget/m;->b(J)V
    :try_end_48
    .catchall {:try_start_15 .. :try_end_48} :catchall_32

    goto :goto_f

    :goto_49
    iput-wide v1, p0, Landroidx/recyclerview/widget/m;->b:J

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
.end method

###### Class androidx.recyclerview.widget.m.a (androidx.recyclerview.widget.m$a)
.class public final Landroidx/recyclerview/widget/m$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroidx/recyclerview/widget/m$c;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 8

    check-cast p1, Landroidx/recyclerview/widget/m$c;

    check-cast p2, Landroidx/recyclerview/widget/m$c;

    iget-object v0, p1, Landroidx/recyclerview/widget/m$c;->d:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_c

    const/4 v3, 0x1

    goto :goto_d

    :cond_c
    const/4 v3, 0x0

    :goto_d
    iget-object v4, p2, Landroidx/recyclerview/widget/m$c;->d:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v4, :cond_13

    const/4 v4, 0x1

    goto :goto_14

    :cond_13
    const/4 v4, 0x0

    :goto_14
    if-eq v3, v4, :cond_19

    if-nez v0, :cond_21

    goto :goto_23

    :cond_19
    iget-boolean v0, p1, Landroidx/recyclerview/widget/m$c;->a:Z

    iget-boolean v3, p2, Landroidx/recyclerview/widget/m$c;->a:Z

    if-eq v0, v3, :cond_24

    if-eqz v0, :cond_23

    :cond_21
    const/4 p1, -0x1

    return p1

    :cond_23
    :goto_23
    return v2

    :cond_24
    iget v0, p2, Landroidx/recyclerview/widget/m$c;->b:I

    iget v2, p1, Landroidx/recyclerview/widget/m$c;->b:I

    sub-int/2addr v0, v2

    if-eqz v0, :cond_2c

    return v0

    :cond_2c
    iget p1, p1, Landroidx/recyclerview/widget/m$c;->c:I

    iget p2, p2, Landroidx/recyclerview/widget/m$c;->c:I

    sub-int/2addr p1, p2

    if-eqz p1, :cond_34

    return p1

    :cond_34
    return v1
.end method

###### Class androidx.recyclerview.widget.m.b (androidx.recyclerview.widget.m$b)
.class public final Landroidx/recyclerview/widget/m$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/recyclerview/widget/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:[I

.field public d:I


# virtual methods
.method public final a(II)V
    .registers 8

    if-ltz p1, :cond_3b

    if-ltz p2, :cond_33

    iget v0, p0, Landroidx/recyclerview/widget/m$b;->d:I

    mul-int/lit8 v1, v0, 0x2

    iget-object v2, p0, Landroidx/recyclerview/widget/m$b;->c:[I

    const/4 v3, 0x4

    if-nez v2, :cond_16

    new-array v0, v3, [I

    iput-object v0, p0, Landroidx/recyclerview/widget/m$b;->c:[I

    const/4 v2, -0x1

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    goto :goto_24

    :cond_16
    array-length v4, v2

    if-lt v1, v4, :cond_24

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Landroidx/recyclerview/widget/m$b;->c:[I

    array-length v3, v2

    const/4 v4, 0x0

    invoke-static {v2, v4, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_24
    :goto_24
    iget-object v0, p0, Landroidx/recyclerview/widget/m$b;->c:[I

    aput p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    aput p2, v0, v1

    iget p1, p0, Landroidx/recyclerview/widget/m$b;->d:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroidx/recyclerview/widget/m$b;->d:I

    return-void

    :cond_33
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Pixel distance must be non-negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Layout positions must be non-negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Landroidx/recyclerview/widget/RecyclerView;Z)V
    .registers 7

    const/4 v0, 0x0

    iput v0, p0, Landroidx/recyclerview/widget/m$b;->d:I

    iget-object v0, p0, Landroidx/recyclerview/widget/m$b;->c:[I

    if-eqz v0, :cond_b

    const/4 v1, -0x1

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    :cond_b
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView;->m:Landroidx/recyclerview/widget/RecyclerView$f;

    if-eqz v1, :cond_49

    if-eqz v0, :cond_49

    iget-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$o;->i:Z

    if-eqz v1, :cond_49

    if-eqz p2, :cond_2b

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView;->e:Landroidx/recyclerview/widget/a;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/a;->g()Z

    move-result v1

    if-nez v1, :cond_3a

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView;->m:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$f;->getItemCount()I

    move-result v1

    invoke-virtual {v0, v1, p0}, Landroidx/recyclerview/widget/RecyclerView$o;->j(ILandroidx/recyclerview/widget/m$b;)V

    goto :goto_3a

    :cond_2b
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->Q()Z

    move-result v1

    if-nez v1, :cond_3a

    iget v1, p0, Landroidx/recyclerview/widget/m$b;->a:I

    iget v2, p0, Landroidx/recyclerview/widget/m$b;->b:I

    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView;->i0:Landroidx/recyclerview/widget/RecyclerView$z;

    invoke-virtual {v0, v1, v2, v3, p0}, Landroidx/recyclerview/widget/RecyclerView$o;->i(IILandroidx/recyclerview/widget/RecyclerView$z;Landroidx/recyclerview/widget/m$b;)V

    :cond_3a
    :goto_3a
    iget v1, p0, Landroidx/recyclerview/widget/m$b;->d:I

    iget v2, v0, Landroidx/recyclerview/widget/RecyclerView$o;->j:I

    if-le v1, v2, :cond_49

    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$o;->j:I

    iput-boolean p2, v0, Landroidx/recyclerview/widget/RecyclerView$o;->k:Z

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->c:Landroidx/recyclerview/widget/RecyclerView$v;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$v;->n()V

    :cond_49
    return-void
.end method

###### Class androidx.recyclerview.widget.m.c (androidx.recyclerview.widget.m$c)
.class public final Landroidx/recyclerview/widget/m$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public a:Z

.field public b:I

.field public c:I

.field public d:Landroidx/recyclerview/widget/RecyclerView;

.field public e:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
