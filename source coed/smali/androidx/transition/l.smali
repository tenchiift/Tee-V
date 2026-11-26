###### Class androidx.transition.l (androidx.transition.l)
.class public final Landroidx/transition/l;
.super Ljava/lang/Object;


# static fields
.field public static final a:Landroidx/transition/a;

.field public static final b:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/ref/WeakReference<",
            "Lv/a<",
            "Landroid/view/ViewGroup;",
            "Ljava/util/ArrayList<",
            "Landroidx/transition/g;",
            ">;>;>;>;"
        }
    .end annotation
.end field

.field public static final c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Landroidx/transition/a;

    invoke-direct {v0}, Landroidx/transition/m;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/transition/m;->M(I)V

    new-instance v2, Landroidx/transition/d;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Landroidx/transition/d;-><init>(I)V

    invoke-virtual {v0, v2}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    new-instance v2, Landroidx/transition/c;

    invoke-direct {v2}, Landroidx/transition/g;-><init>()V

    invoke-virtual {v0, v2}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    new-instance v2, Landroidx/transition/d;

    invoke-direct {v2, v1}, Landroidx/transition/d;-><init>(I)V

    invoke-virtual {v0, v2}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    sput-object v0, Landroidx/transition/l;->a:Landroidx/transition/a;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Landroidx/transition/l;->b:Ljava/lang/ThreadLocal;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Landroidx/transition/l;->c:Ljava/util/ArrayList;

    return-void
.end method

.method public static a(Landroid/view/ViewGroup;Landroidx/transition/g;)V
    .registers 6

    sget-object v0, Landroidx/transition/l;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_66

    invoke-virtual {p0}, Landroid/view/View;->isLaidOut()Z

    move-result v1

    if-eqz v1, :cond_66

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez p1, :cond_15

    sget-object p1, Landroidx/transition/l;->a:Landroidx/transition/a;

    :cond_15
    invoke-virtual {p1}, Landroidx/transition/g;->j()Landroidx/transition/g;

    move-result-object p1

    invoke-static {}, Landroidx/transition/l;->b()Lv/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_3e

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_30
    if-ge v2, v1, :cond_3e

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroidx/transition/g;

    invoke-virtual {v3, p0}, Landroidx/transition/g;->x(Landroid/view/View;)V

    goto :goto_30

    :cond_3e
    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Landroidx/transition/g;->h(Landroid/view/ViewGroup;Z)V

    const v0, 0x7f0a1266

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/transition/f;

    const/4 v2, 0x0

    if-nez v1, :cond_65

    invoke-virtual {p0, v0, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v0, Landroidx/transition/l$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p1, v0, Landroidx/transition/l$a;->a:Landroidx/transition/g;

    iput-object p0, v0, Landroidx/transition/l$a;->b:Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void

    :cond_65
    throw v2

    :cond_66
    return-void
.end method

.method public static b()Lv/a;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lv/a<",
            "Landroid/view/ViewGroup;",
            "Ljava/util/ArrayList<",
            "Landroidx/transition/g;",
            ">;>;"
        }
    .end annotation

    sget-object v0, Landroidx/transition/l;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv/a;

    if-eqz v1, :cond_13

    return-object v1

    :cond_13
    new-instance v1, Lv/a;

    invoke-direct {v1}, Lv/a;-><init>()V

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v1
.end method

###### Class androidx.transition.l.a (androidx.transition.l$a)
.class public final Landroidx/transition/l$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Landroidx/transition/g;

.field public b:Landroid/view/ViewGroup;


# virtual methods
.method public final onPreDraw()Z
    .registers 20

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/transition/l$a;->a:Landroidx/transition/g;

    iget-object v2, v0, Landroidx/transition/l$a;->b:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {v2, v0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    sget-object v3, Landroidx/transition/l;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v3

    const/4 v7, 0x1

    if-nez v3, :cond_1a

    return v7

    :cond_1a
    invoke-static {}, Landroidx/transition/l;->b()Lv/a;

    move-result-object v3

    invoke-virtual {v3, v2}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    if-nez v4, :cond_30

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3, v2, v4}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2e
    const/4 v6, 0x0

    goto :goto_3b

    :cond_30
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_2e

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_3b
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Landroidx/transition/l$a$a;

    invoke-direct {v4, v0, v3}, Landroidx/transition/l$a$a;-><init>(Landroidx/transition/l$a;Lv/a;)V

    invoke-virtual {v1, v4}, Landroidx/transition/g;->a(Landroidx/transition/g$f;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroidx/transition/g;->h(Landroid/view/ViewGroup;Z)V

    if-eqz v6, :cond_5f

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v8, 0x0

    :goto_51
    if-ge v8, v4, :cond_5f

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Landroidx/transition/g;

    invoke-virtual {v9, v2}, Landroidx/transition/g;->A(Landroid/view/View;)V

    goto :goto_51

    :cond_5f
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v1, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v1, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    iget-object v4, v1, Landroidx/transition/g;->h:Landroidx/transition/p;

    iget-object v6, v1, Landroidx/transition/g;->i:Landroidx/transition/p;

    new-instance v8, Lv/a;

    iget-object v9, v4, Landroidx/transition/p;->a:Lv/a;

    invoke-direct {v8, v9}, Lv/a;-><init>(Lv/g;)V

    new-instance v9, Lv/a;

    iget-object v10, v6, Landroidx/transition/p;->a:Lv/a;

    invoke-direct {v9, v10}, Lv/a;-><init>(Lv/g;)V

    const/4 v10, 0x0

    :goto_80
    iget-object v11, v1, Landroidx/transition/g;->k:[I

    array-length v12, v11

    if-ge v10, v12, :cond_1e3

    aget v11, v11, v10

    if-eq v11, v7, :cond_1a0

    const/4 v12, 0x2

    if-eq v11, v12, :cond_151

    const/4 v12, 0x3

    if-eq v11, v12, :cond_fb

    const/4 v12, 0x4

    if-eq v11, v12, :cond_97

    move-object v5, v6

    const/16 v18, 0x1

    goto/16 :goto_1da

    :cond_97
    iget-object v11, v4, Landroidx/transition/p;->c:Lv/d;

    iget-object v12, v6, Landroidx/transition/p;->c:Lv/d;

    invoke-virtual {v11}, Lv/d;->h()I

    move-result v13

    const/4 v14, 0x0

    :goto_a0
    if-ge v14, v13, :cond_f6

    invoke-virtual {v11, v14}, Lv/d;->i(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/view/View;

    if-eqz v15, :cond_ec

    invoke-virtual {v1, v15}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v16

    if-eqz v16, :cond_ec

    move-object/from16 v17, v6

    invoke-virtual {v11, v14}, Lv/d;->f(I)J

    move-result-wide v5

    invoke-virtual {v12, v5, v6}, Lv/d;->d(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    if-eqz v5, :cond_e9

    invoke-virtual {v1, v5}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_e9

    invoke-virtual {v8, v15}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/transition/o;

    invoke-virtual {v9, v5}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v3, v18

    check-cast v3, Landroidx/transition/o;

    if-eqz v6, :cond_e9

    if-eqz v3, :cond_e9

    const/16 v18, 0x1

    iget-object v7, v1, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, v1, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8, v15}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v9, v5}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ef

    :cond_e9
    :goto_e9
    const/16 v18, 0x1

    goto :goto_ef

    :cond_ec
    move-object/from16 v17, v6

    goto :goto_e9

    :goto_ef
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v6, v17

    const/4 v3, 0x0

    const/4 v7, 0x1

    goto :goto_a0

    :cond_f6
    const/16 v18, 0x1

    move-object v5, v6

    goto/16 :goto_1da

    :cond_fb
    move-object/from16 v17, v6

    const/16 v18, 0x1

    iget-object v3, v4, Landroidx/transition/p;->b:Landroid/util/SparseArray;

    move-object/from16 v5, v17

    iget-object v6, v5, Landroidx/transition/p;->b:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v7

    const/4 v11, 0x0

    :goto_10a
    if-ge v11, v7, :cond_1da

    invoke-virtual {v3, v11}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    if-eqz v12, :cond_14c

    invoke-virtual {v1, v12}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v13

    if-eqz v13, :cond_14c

    invoke-virtual {v3, v11}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v13

    invoke-virtual {v6, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/view/View;

    if-eqz v13, :cond_14c

    invoke-virtual {v1, v13}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v14

    if-eqz v14, :cond_14c

    invoke-virtual {v8, v12}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/transition/o;

    invoke-virtual {v9, v13}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroidx/transition/o;

    if-eqz v14, :cond_14c

    if-eqz v15, :cond_14c

    iget-object v0, v1, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8, v12}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v9, v13}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14c
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    goto :goto_10a

    :cond_151
    move-object v5, v6

    const/16 v18, 0x1

    iget-object v0, v4, Landroidx/transition/p;->d:Lv/a;

    iget-object v3, v5, Landroidx/transition/p;->d:Lv/a;

    iget v6, v0, Lv/g;->c:I

    const/4 v7, 0x0

    :goto_15b
    if-ge v7, v6, :cond_1da

    invoke-virtual {v0, v7}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/View;

    if-eqz v11, :cond_19d

    invoke-virtual {v1, v11}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v12

    if-eqz v12, :cond_19d

    invoke-virtual {v0, v7}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v3, v12}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    if-eqz v12, :cond_19d

    invoke-virtual {v1, v12}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v13

    if-eqz v13, :cond_19d

    invoke-virtual {v8, v11}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/transition/o;

    invoke-virtual {v9, v12}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/transition/o;

    if-eqz v13, :cond_19d

    if-eqz v14, :cond_19d

    iget-object v15, v1, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v13, v1, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8, v11}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v9, v12}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19d
    add-int/lit8 v7, v7, 0x1

    goto :goto_15b

    :cond_1a0
    move-object v5, v6

    const/16 v18, 0x1

    iget v0, v8, Lv/g;->c:I

    add-int/lit8 v0, v0, -0x1

    :goto_1a7
    if-ltz v0, :cond_1da

    invoke-virtual {v8, v0}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_1d7

    invoke-virtual {v1, v3}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_1d7

    invoke-virtual {v9, v3}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/transition/o;

    if-eqz v3, :cond_1d7

    iget-object v6, v3, Landroidx/transition/o;->b:Landroid/view/View;

    invoke-virtual {v1, v6}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_1d7

    invoke-virtual {v8, v0}, Lv/g;->g(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/transition/o;

    iget-object v7, v1, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, v1, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1d7
    add-int/lit8 v0, v0, -0x1

    goto :goto_1a7

    :cond_1da
    :goto_1da
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move-object v6, v5

    const/4 v3, 0x0

    const/4 v7, 0x1

    goto/16 :goto_80

    :cond_1e3
    const/16 v18, 0x1

    const/4 v0, 0x0

    :goto_1e6
    iget v3, v8, Lv/g;->c:I

    if-ge v0, v3, :cond_206

    invoke-virtual {v8, v0}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/transition/o;

    iget-object v4, v3, Landroidx/transition/o;->b:Landroid/view/View;

    invoke-virtual {v1, v4}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_203

    iget-object v4, v1, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v3, v1, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_203
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e6

    :cond_206
    const/4 v3, 0x0

    :goto_207
    iget v0, v9, Lv/g;->c:I

    if-ge v3, v0, :cond_229

    invoke-virtual {v9, v3}, Lv/g;->i(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/transition/o;

    iget-object v4, v0, Landroidx/transition/o;->b:Landroid/view/View;

    invoke-virtual {v1, v4}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_225

    iget-object v4, v1, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_226

    :cond_225
    const/4 v4, 0x0

    :goto_226
    add-int/lit8 v3, v3, 0x1

    goto :goto_207

    :cond_229
    invoke-static {}, Landroidx/transition/g;->q()Lv/a;

    move-result-object v0

    iget v3, v0, Lv/g;->c:I

    invoke-virtual {v2}, Landroid/view/View;->getWindowId()Landroid/view/WindowId;

    move-result-object v4

    add-int/lit8 v3, v3, -0x1

    :goto_235
    if-ltz v3, :cond_299

    invoke-virtual {v0, v3}, Lv/g;->f(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/animation/Animator;

    if-eqz v5, :cond_294

    invoke-virtual {v0, v5}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/transition/g$b;

    if-eqz v6, :cond_294

    iget-object v7, v6, Landroidx/transition/g$b;->e:Landroidx/transition/g;

    iget-object v8, v6, Landroidx/transition/g$b;->a:Landroid/view/View;

    if-eqz v8, :cond_294

    iget-object v9, v6, Landroidx/transition/g$b;->d:Landroid/view/WindowId;

    invoke-virtual {v4, v9}, Landroid/view/WindowId;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_294

    iget-object v6, v6, Landroidx/transition/g$b;->c:Landroidx/transition/o;

    const/4 v9, 0x1

    invoke-virtual {v1, v8, v9}, Landroidx/transition/g;->s(Landroid/view/View;Z)Landroidx/transition/o;

    move-result-object v10

    invoke-virtual {v1, v8, v9}, Landroidx/transition/g;->o(Landroid/view/View;Z)Landroidx/transition/o;

    move-result-object v11

    if-nez v10, :cond_26f

    if-nez v11, :cond_26f

    iget-object v9, v1, Landroidx/transition/g;->i:Landroidx/transition/p;

    iget-object v9, v9, Landroidx/transition/p;->a:Lv/a;

    invoke-virtual {v9, v8}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Landroidx/transition/o;

    :cond_26f
    if-nez v10, :cond_273

    if-eqz v11, :cond_294

    :cond_273
    invoke-virtual {v7, v6, v11}, Landroidx/transition/g;->u(Landroidx/transition/o;Landroidx/transition/o;)Z

    move-result v6

    if-eqz v6, :cond_294

    invoke-virtual {v7}, Landroidx/transition/g;->p()Landroidx/transition/g;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Landroid/animation/Animator;->isRunning()Z

    move-result v6

    if-nez v6, :cond_291

    invoke-virtual {v5}, Landroid/animation/Animator;->isStarted()Z

    move-result v6

    if-eqz v6, :cond_28d

    goto :goto_291

    :cond_28d
    invoke-virtual {v0, v5}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_294

    :cond_291
    :goto_291
    invoke-virtual {v5}, Landroid/animation/Animator;->cancel()V

    :cond_294
    :goto_294
    add-int/lit8 v3, v3, -0x1

    const/16 v18, 0x1

    goto :goto_235

    :cond_299
    iget-object v3, v1, Landroidx/transition/g;->h:Landroidx/transition/p;

    iget-object v4, v1, Landroidx/transition/g;->i:Landroidx/transition/p;

    iget-object v5, v1, Landroidx/transition/g;->l:Ljava/util/ArrayList;

    iget-object v6, v1, Landroidx/transition/g;->m:Ljava/util/ArrayList;

    invoke-virtual/range {v1 .. v6}, Landroidx/transition/g;->l(Landroid/view/ViewGroup;Landroidx/transition/p;Landroidx/transition/p;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-virtual {v1}, Landroidx/transition/g;->B()V

    const/16 v18, 0x1

    return v18
.end method

.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 6

    iget-object p1, p0, Landroidx/transition/l$a;->b:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    sget-object v0, Landroidx/transition/l;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-static {}, Landroidx/transition/l;->b()Lv/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_36

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_28
    if-ge v2, v1, :cond_36

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroidx/transition/g;

    invoke-virtual {v3, p1}, Landroidx/transition/g;->A(Landroid/view/View;)V

    goto :goto_28

    :cond_36
    iget-object p1, p0, Landroidx/transition/l$a;->a:Landroidx/transition/g;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/transition/g;->i(Z)V

    return-void
.end method

###### Class androidx.transition.l.a.C0041a (androidx.transition.l$a$a)
.class public final Landroidx/transition/l$a$a;
.super Landroidx/transition/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lv/a;

.field public final synthetic b:Landroidx/transition/l$a;


# direct methods
.method public constructor <init>(Landroidx/transition/l$a;Lv/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/transition/l$a$a;->b:Landroidx/transition/l$a;

    iput-object p2, p0, Landroidx/transition/l$a$a;->a:Lv/a;

    return-void
.end method


# virtual methods
.method public final f(Landroidx/transition/g;)V
    .registers 4

    iget-object v0, p0, Landroidx/transition/l$a$a;->b:Landroidx/transition/l$a;

    iget-object v0, v0, Landroidx/transition/l$a;->b:Landroid/view/ViewGroup;

    iget-object v1, p0, Landroidx/transition/l$a$a;->a:Lv/a;

    invoke-virtual {v1, v0}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p1, p0}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    return-void
.end method
