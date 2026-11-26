###### Class sh.r2 (sh.r2)
.class public final Lsh/r2;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Z

.field public final c:Z

.field public final d:Z

.field public final e:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Landroid/app/Dialog;

.field public final h:Lsh/r2$c;

.field public final i:Ljava/util/concurrent/atomic/AtomicInteger;

.field public j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public k:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Lag/y<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field public l:Z

.field public m:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V
    .registers 13

    and-int/lit8 v0, p5, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p2, v1

    :cond_6
    and-int/lit8 v0, p5, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    goto :goto_f

    :cond_e
    const/4 v0, 0x1

    :goto_f
    and-int/lit8 v4, p5, 0x8

    if-eqz v4, :cond_15

    const/4 v4, 0x0

    goto :goto_16

    :cond_15
    const/4 v4, 0x1

    :goto_16
    and-int/lit8 v5, p5, 0x10

    if-eqz v5, :cond_1c

    const/4 v5, 0x0

    goto :goto_1d

    :cond_1c
    const/4 v5, 0x1

    :goto_1d
    and-int/lit8 v6, p5, 0x20

    if-eqz v6, :cond_22

    move-object p3, v1

    :cond_22
    and-int/lit8 p5, p5, 0x40

    if-eqz p5, :cond_27

    move-object p4, v1

    :cond_27
    const/4 p5, -0x1

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/r2;->a:Landroid/app/Activity;

    iput-boolean v0, p0, Lsh/r2;->b:Z

    iput-boolean v4, p0, Lsh/r2;->c:Z

    iput-boolean v5, p0, Lsh/r2;->d:Z

    iput-object p3, p0, Lsh/r2;->e:Lpc/a;

    iput-object p4, p0, Lsh/r2;->f:Lpc/l;

    new-instance p3, Landroid/app/Dialog;

    invoke-direct {p3, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p4

    if-eqz p4, :cond_4a

    const/4 v0, 0x2

    invoke-virtual {p4, v0}, Landroid/view/Window;->clearFlags(I)V

    :cond_4a
    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p4

    if-eqz p4, :cond_58

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p4, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_58
    invoke-virtual {p3, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {p3, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    sget-boolean p4, Lvh/m1;->a:Z

    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p4

    invoke-static {p4}, Lvh/m1;->b(Landroid/view/Window;)V

    invoke-static {p1}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result p4

    if-eqz p4, :cond_71

    const p4, 0x7f0d0071

    goto :goto_74

    :cond_71
    const p4, 0x7f0d006f

    :goto_74
    invoke-virtual {p3, p4}, Landroid/app/Dialog;->setContentView(I)V

    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p4

    if-eqz p4, :cond_80

    invoke-virtual {p4, p5, p5}, Landroid/view/Window;->setLayout(II)V

    :cond_80
    sget-object p4, Llh/q;->b:Ljava/lang/Float;

    if-eqz p4, :cond_a4

    invoke-virtual {p4}, Ljava/lang/Number;->floatValue()F

    move-result p4

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p4, v0

    if-ltz v0, :cond_8f

    goto :goto_a4

    :cond_8f
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p1, -0x1000000

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v0, p4}, Landroid/view/View;->setAlpha(F)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, p5, p5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v0, p1}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a4
    :goto_a4
    new-instance p1, Ldh/h;

    const/16 p4, 0xf

    invoke-direct {p1, p3, p4}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1}, Lvh/e;->b(Lpc/a;)V

    invoke-virtual {p3}, Landroid/app/Dialog;->show()V

    iput-object p3, p0, Lsh/r2;->g:Landroid/app/Dialog;

    new-instance p1, Lsh/r2$c;

    invoke-direct {p1, p0}, Lsh/r2$c;-><init>(Lsh/r2;)V

    iput-object p1, p0, Lsh/r2;->h:Lsh/r2$c;

    new-instance p3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object p3, p0, Lsh/r2;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    sget-object p3, Ldc/u;->a:Ldc/u;

    iput-object p3, p0, Lsh/r2;->j:Ljava/util/List;

    new-instance p4, Lag/z;

    const/4 p5, 0x3

    invoke-direct {p4, p5}, Lag/z;-><init>(I)V

    iput-object p4, p0, Lsh/r2;->k:Lag/z;

    iput-object p3, p0, Lsh/r2;->m:Ljava/util/List;

    iget-object p3, p1, Lsh/r2$c;->b:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->requestFocus()Z

    iget-object p1, p1, Lsh/r2$c;->c:Landroid/view/View;

    const/4 p3, 0x4

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    move-object p1, p2

    check-cast p1, Ljava/util/Collection;

    const-wide/16 p3, 0x0

    if-eqz p1, :cond_10f

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e8

    goto :goto_10f

    :cond_e8
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p1, Lsh/v2;

    invoke-direct {p1, p0, p2}, Lsh/v2;-><init>(Lsh/r2;Ljava/util/List;)V

    cmp-long p2, v0, p3

    if-gtz p2, :cond_103

    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_135

    :cond_103
    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_135

    :cond_10f
    :goto_10f
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance p5, Lsh/w2;

    invoke-direct {p5, p0}, Lsh/w2;-><init>(Lsh/r2;)V

    cmp-long v0, p1, p3

    if-gtz v0, :cond_12a

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, p5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_135

    :cond_12a
    sget-object p3, Lag/g0;->c:Lcc/n;

    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/Handler;

    invoke-virtual {p3, p5, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_135
    sget-object p1, Lkg/g3;->l3:Lkg/g3;

    invoke-virtual {p1, v2}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_147

    new-instance p1, Lah/m2;

    const/16 p2, 0x11

    invoke-direct {p1, p0, p2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1}, Lag/g0;->d(Lpc/a;)V

    :cond_147
    return-void
.end method

.method public static final a(Lsh/r2;Ljava/lang/Object;)V
    .registers 9

    instance-of v0, p1, Lng/e;

    if-eqz v0, :cond_12

    move-object v1, p1

    check-cast v1, Lng/e;

    iget-object v2, p0, Lsh/r2;->a:Landroid/app/Activity;

    const/4 v5, 0x0

    const/16 v6, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    goto :goto_36

    :cond_12
    instance-of v0, p1, Lng/h;

    if-eqz v0, :cond_25

    sget-object v0, Lsh/q1;->j:Lsh/q1$c;

    iget-object v0, p0, Lsh/r2;->a:Landroid/app/Activity;

    move-object v1, p1

    check-cast v1, Lng/h;

    invoke-virtual {v1}, Lng/h;->A()Lfg/c;

    move-result-object v1

    invoke-static {v0, v1}, Lsh/q1$a;->b(Landroid/app/Activity;Lfg/c;)V

    goto :goto_36

    :cond_25
    instance-of v0, p1, Ljh/j;

    if-eqz v0, :cond_36

    iget-object v1, p0, Lsh/r2;->a:Landroid/app/Activity;

    move-object v2, p1

    check-cast v2, Ljh/j;

    const/4 v5, 0x0

    const/16 v6, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    :cond_36
    :goto_36
    iget-object p0, p0, Lsh/r2;->h:Lsh/r2$c;

    iget-object p0, p0, Lsh/r2$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz p0, :cond_42

    const/4 v0, 0x0

    const/16 v1, 0xe

    invoke-static {p0, p1, v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_42
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;)V
    .registers 13

    sget-object v0, Lkg/g3;->l3:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_16

    :cond_a
    iget-object v0, p0, Lsh/r2;->m:Ljava/util/List;

    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    :goto_16
    return-void

    :cond_17
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    iget-object v1, p0, Lsh/r2;->m:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    const/16 v2, 0xf

    invoke-static {v1, v2}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_32
    :goto_32
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    invoke-static {v4, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_32

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_32

    :cond_49
    invoke-static {v2, v0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    sget-object p1, Lcg/l;->h:Lcg/l;

    new-instance v0, Lcg/w;

    const/4 v9, 0x0

    const/16 v10, 0x3e

    const-string v6, "^"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "list"

    invoke-static {v2, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    const/16 v2, 0xb

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v3, v2}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {p1, v0}, Lcg/l;->a(Lcg/w;)V

    iput-object v5, p0, Lsh/r2;->m:Ljava/util/List;

    return-void
.end method

.method public final c(Ljava/lang/String;Z)V
    .registers 30

    move-object/from16 v0, p0

    iget-object v1, v0, Lsh/r2;->k:Lag/z;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lag/y;

    if-eqz v1, :cond_148

    invoke-virtual {v1}, Lag/y;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_16

    goto :goto_17

    :cond_16
    move-object v1, v3

    :goto_17
    if-nez v1, :cond_1b

    goto/16 :goto_148

    :cond_1b
    new-instance v2, Lch/m;

    const/4 v4, 0x7

    invoke-direct {v2, v0, v4}, Lch/m;-><init>(Ljava/lang/Object;I)V

    if-eqz p2, :cond_145

    sget-object v4, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v4

    if-eqz v4, :cond_145

    sget-boolean v4, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v4, :cond_145

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_38
    :goto_38
    move-object v6, v5

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_73

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lng/e;

    if-eqz v7, :cond_50

    move-object v7, v6

    check-cast v7, Lng/e;

    iget v8, v7, Lng/e;->m:I

    goto :goto_59

    :cond_50
    instance-of v7, v6, Ljh/j;

    if-eqz v7, :cond_59

    move-object v7, v6

    check-cast v7, Ljh/j;

    iget v8, v7, Ljh/j;->e:I

    :cond_59
    :goto_59
    if-eqz v8, :cond_38

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_6d

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6d
    check-cast v8, Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    :cond_73
    invoke-virtual {v4}, Ljava/util/AbstractMap;->size()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_145

    new-instance v9, Lsh/h;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f130331

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x6

    invoke-direct {v9, v5, v3, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v3, 0x7f130332

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    iget v3, v1, Lag/y;->b:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    new-instance v3, Log/h0;

    const/16 v5, 0x9

    invoke-direct {v3, v5, v2, v1}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v26, 0xfffc

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v3

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v3, Log/a0;->c:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d0
    :goto_d0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Log/a0$a;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v10

    iget v7, v7, Log/a0$a;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v10, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    :cond_f1
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v6, 0x0

    :goto_f6
    if-ge v6, v3, :cond_13f

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Log/a0$a;

    iget-object v10, v7, Log/a0$a;->d:Ljava/lang/String;

    iget v11, v7, Log/a0$a;->a:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/ArrayList;

    if-eqz v11, :cond_115

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    goto :goto_116

    :cond_115
    const/4 v11, 0x0

    :goto_116
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lkg/o0;

    const/4 v13, 0x5

    invoke-direct {v12, v2, v1, v7, v13}, Lkg/o0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v26, 0xfffc

    move-object/from16 v25, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_f6

    :cond_13f
    iget-object v1, v0, Lsh/r2;->a:Landroid/app/Activity;

    invoke-virtual {v9, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :cond_145
    invoke-virtual {v2, v1}, Lch/m;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_148
    :goto_148
    return-void
.end method

.method public final d(Ljava/util/List;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object p1, p0, Lsh/r2;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void

    :cond_c
    iget-object v0, p0, Lsh/r2;->j:Ljava/util/List;

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    const/4 v5, 0x0

    const/16 v6, 0x3f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    const/16 v6, 0x3e

    const-string v2, ", "

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lsh/r2;->k:Lag/z;

    iget v0, v0, Lag/z;->a:I

    if-eqz v0, :cond_c6

    if-nez p2, :cond_c6

    invoke-static {p1}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lsh/r2;->b(Ljava/lang/String;)V

    return-void

    :cond_40
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lsh/r2;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    iput-object p1, p0, Lsh/r2;->j:Ljava/util/List;

    iget-object v1, p0, Lsh/r2;->h:Lsh/r2$c;

    iget-object v1, v1, Lsh/r2$c;->w:Lmh/p;

    const/4 v2, 0x0

    if-eqz v1, :cond_5f

    iget-object v3, v1, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v3}, Ljava/util/List;->clear()V

    iget-object v1, v1, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-virtual {v1, v2, v4}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemRangeRemoved(II)V

    :cond_5f
    iget-object v1, p0, Lsh/r2;->h:Lsh/r2$c;

    iget-object v1, v1, Lsh/r2$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_6a

    sget v3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    invoke-virtual {v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    :cond_6a
    new-instance v1, Lag/z;

    const/4 v3, 0x3

    invoke-direct {v1, v3}, Lag/z;-><init>(I)V

    iput-object v1, p0, Lsh/r2;->k:Lag/z;

    iput-boolean v2, p0, Lsh/r2;->l:Z

    invoke-virtual {p0}, Lsh/r2;->e()V

    sget-object v1, Lvh/e1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Lsh/o2;

    invoke-direct {v1, p0, v0, p2, p1}, Lsh/o2;-><init>(Lsh/r2;IZLjava/util/List;)V

    sget p2, Ljg/a;->b:I

    const/4 v0, 0x2

    and-int/2addr p2, v0

    if-ne p2, v0, :cond_8e

    new-instance p2, Llh/r;

    const/16 v2, 0xb

    invoke-direct {p2, v2, p1, v1}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p2}, Lag/g0;->d(Lpc/a;)V

    :cond_8e
    new-instance p2, Lah/z4;

    const/4 v2, 0x7

    invoke-direct {p2, v2, p1, v1}, Lah/z4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p2}, Lag/g0;->d(Lpc/a;)V

    sget p2, Ljg/a;->b:I

    const/16 v2, 0x80

    and-int/2addr p2, v2

    if-ne p2, v2, :cond_c6

    sget-object p2, Lvh/e1;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p2

    new-instance v2, Lrh/q;

    invoke-direct {v2, p2, v0, p1, v1}, Lrh/q;-><init>(IILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    invoke-static {p1}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_c6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v3, :cond_bb

    goto :goto_bc

    :cond_bb
    const/4 v0, 0x0

    :goto_bc
    if-eqz v0, :cond_c6

    new-instance v2, Lvh/a1;

    invoke-direct {v2, p2, p1, v0, v1}, Lvh/a1;-><init>(ILjava/util/List;Ljava/lang/String;Lsh/o2;)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    :cond_c6
    return-void
.end method

.method public final e()V
    .registers 13

    iget-object v0, p0, Lsh/r2;->h:Lsh/r2$c;

    iget-object v1, p0, Lsh/r2;->k:Lag/z;

    sget-object v2, Lkg/g3;->m3:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v2, v4

    const-string v4, "all"

    invoke-virtual {v1, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lag/y;

    const/4 v5, 0x0

    if-eqz v4, :cond_1a

    iget v4, v4, Lag/y;->b:I

    goto :goto_1b

    :cond_1a
    const/4 v4, 0x0

    :goto_1b
    iget-object v6, v0, Lsh/r2$c;->k:Landroid/view/View;

    const/4 v7, 0x4

    if-lez v4, :cond_22

    const/4 v8, 0x0

    goto :goto_23

    :cond_22
    const/4 v8, 0x4

    :goto_23
    invoke-virtual {v6, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v6, v0, Lsh/r2$c;->l:Landroid/widget/TextView;

    const-string v8, "+"

    if-lt v4, v2, :cond_31

    invoke-static {v4, v8}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_35

    :cond_31
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    :goto_35
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-lez v4, :cond_3c

    const/4 v4, 0x1

    goto :goto_3d

    :cond_3c
    const/4 v4, 0x0

    :goto_3d
    const-string v6, "live"

    invoke-virtual {v1, v6}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lag/y;

    if-eqz v6, :cond_4a

    iget v6, v6, Lag/y;->b:I

    goto :goto_4b

    :cond_4a
    const/4 v6, 0x0

    :goto_4b
    iget-object v9, v0, Lsh/r2$c;->m:Landroid/view/View;

    const/16 v10, 0x8

    if-lez v6, :cond_53

    const/4 v11, 0x0

    goto :goto_55

    :cond_53
    const/16 v11, 0x8

    :goto_55
    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v9, v0, Lsh/r2$c;->n:Landroid/widget/TextView;

    if-lt v6, v2, :cond_61

    invoke-static {v6, v8}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_65

    :cond_61
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    :goto_65
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v6, "archive"

    invoke-virtual {v1, v6}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lag/y;

    if-eqz v6, :cond_75

    iget v6, v6, Lag/y;->b:I

    goto :goto_76

    :cond_75
    const/4 v6, 0x0

    :goto_76
    iget-object v9, v0, Lsh/r2$c;->o:Landroid/view/View;

    if-lez v6, :cond_7c

    const/4 v11, 0x0

    goto :goto_7e

    :cond_7c
    const/16 v11, 0x8

    :goto_7e
    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v9, v0, Lsh/r2$c;->p:Landroid/widget/TextView;

    if-lt v6, v2, :cond_8a

    invoke-static {v6, v8}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_8e

    :cond_8a
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    :goto_8e
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v6, "future"

    invoke-virtual {v1, v6}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lag/y;

    if-eqz v6, :cond_9e

    iget v6, v6, Lag/y;->b:I

    goto :goto_9f

    :cond_9e
    const/4 v6, 0x0

    :goto_9f
    iget-object v9, v0, Lsh/r2$c;->q:Landroid/view/View;

    if-lez v6, :cond_a5

    const/4 v11, 0x0

    goto :goto_a7

    :cond_a5
    const/16 v11, 0x8

    :goto_a7
    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v9, v0, Lsh/r2$c;->r:Landroid/widget/TextView;

    if-lt v6, v2, :cond_b3

    invoke-static {v6, v8}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_b7

    :cond_b3
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    :goto_b7
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v6, "vod"

    invoke-virtual {v1, v6}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lag/y;

    if-eqz v6, :cond_c7

    iget v6, v6, Lag/y;->b:I

    goto :goto_c8

    :cond_c7
    const/4 v6, 0x0

    :goto_c8
    iget-object v9, v0, Lsh/r2$c;->s:Landroid/view/View;

    if-lez v6, :cond_ce

    const/4 v11, 0x0

    goto :goto_d0

    :cond_ce
    const/16 v11, 0x8

    :goto_d0
    invoke-virtual {v9, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v9, v0, Lsh/r2$c;->t:Landroid/widget/TextView;

    if-lt v6, v2, :cond_dc

    invoke-static {v6, v8}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_e0

    :cond_dc
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    :goto_e0
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v6, "dirs"

    invoke-virtual {v1, v6}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lag/y;

    if-eqz v1, :cond_f0

    iget v1, v1, Lag/y;->b:I

    goto :goto_f1

    :cond_f0
    const/4 v1, 0x0

    :goto_f1
    iget-object v6, v0, Lsh/r2$c;->u:Landroid/view/View;

    if-lez v1, :cond_f7

    const/4 v9, 0x0

    goto :goto_f9

    :cond_f7
    const/16 v9, 0x8

    :goto_f9
    invoke-virtual {v6, v9}, Landroid/view/View;->setVisibility(I)V

    iget-object v6, v0, Lsh/r2$c;->v:Landroid/widget/TextView;

    if-lt v1, v2, :cond_105

    invoke-static {v1, v8}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_109

    :cond_105
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_109
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lsh/r2$c;->f:Landroid/view/View;

    if-nez v4, :cond_11a

    iget-object v2, v0, Lsh/r2$c;->d:Ljava/lang/String;

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_11a

    const/4 v2, 0x0

    goto :goto_11c

    :cond_11a
    const/16 v2, 0x8

    :goto_11c
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Lsh/r2$c;->g:Landroid/view/View;

    if-eqz v4, :cond_124

    const/4 v10, 0x0

    :cond_124
    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v0, Lsh/r2$c;->c:Landroid/view/View;

    sget-object v1, Lkg/g3;->l3:Lkg/g3;

    invoke-virtual {v1, v3}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_13c

    iget-object v1, p0, Lsh/r2;->m:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13c

    goto :goto_13d

    :cond_13c
    const/4 v5, 0x4

    :goto_13d
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

###### Class sh.r2.a (sh.r2$a)
.class public final Lsh/r2$a;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lsh/r2$b;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lsh/r2;


# direct methods
.method public constructor <init>(Lsh/r2;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lsh/r2$a;->c:Lsh/r2;

    new-instance v0, Loh/r1;

    const/4 v1, 0x3

    invoke-direct {v0, p1, v1}, Loh/r1;-><init>(Ljava/lang/Object;I)V

    const p1, 0x7f0d0070

    invoke-direct {p0, p1, v0}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 14

    check-cast p1, Lsh/r2$b;

    instance-of v0, p2, Lng/e;

    const-string v1, " \u2014 "

    iget-object v2, p0, Lsh/r2$a;->c:Lsh/r2;

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v0, :cond_69

    iget-object v0, p1, Lsh/r2$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lsh/r2$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-object v6, p2

    check-cast v6, Lng/e;

    invoke-virtual {v0, v6}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    iget-object v0, p1, Lsh/r2$b;->c:Landroid/widget/TextView;

    invoke-virtual {v6}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    const-wide/16 v8, 0x0

    const/4 v10, 0x6

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v5

    invoke-virtual {v5}, Lng/h;->r()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lsh/r2$b;->d:Landroid/widget/TextView;

    iget-object v1, v6, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_4f

    iget-object v4, v1, Lng/c;->b:Ljava/lang/String;

    :cond_4f
    const-string v1, "\ud83d\udcfa"

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const-string v4, " \u00bb "

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_129

    :cond_69
    instance-of v0, p2, Lng/h;

    if-eqz v0, :cond_f0

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    move-object v5, p2

    check-cast v5, Lng/h;

    iget-object v6, v5, Lng/h;->a:Ljava/lang/String;

    invoke-static {v0, v6}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v0

    if-eqz v0, :cond_8a

    iget-object v6, p1, Lsh/r2$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p1, Lsh/r2$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v3, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    goto :goto_90

    :cond_8a
    iget-object v3, p1, Lsh/r2$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const/4 v6, 0x4

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_90
    iget-object v3, p1, Lsh/r2$b;->c:Landroid/widget/TextView;

    invoke-virtual {v5}, Lng/h;->r()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lng/h;->u()J

    move-result-wide v7

    invoke-static {v7, v8}, Lvh/j1;->k(J)J

    move-result-wide v7

    sget-object v9, Lvh/j1;->j:Lvh/j1$m;

    invoke-virtual {v9}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/text/SimpleDateFormat;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lng/h;->u()J

    move-result-wide v8

    iget-object v5, v2, Lsh/r2;->a:Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-static {v8, v9, v5}, Lvh/j1;->d(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v5

    const-string v8, ", "

    invoke-static {v6, v1, v7, v8, v5}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p1, Lsh/r2$b;->d:Landroid/widget/TextView;

    if-eqz v0, :cond_d0

    iget-object v3, v0, Lng/e;->f:Lng/c;

    if-eqz v3, :cond_d0

    iget-object v3, v3, Lng/c;->b:Ljava/lang/String;

    goto :goto_d1

    :cond_d0
    move-object v3, v4

    :goto_d1
    if-eqz v0, :cond_d7

    invoke-virtual {v0}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v4

    :cond_d7
    const-string v0, "\u23f2"

    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const-string v4, " \u00bb "

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_129

    :cond_f0
    instance-of v0, p2, Ljh/j;

    if-eqz v0, :cond_129

    iget-object v0, p1, Lsh/r2$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lsh/r2$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-object v1, p2

    check-cast v1, Ljh/j;

    iget-object v3, v1, Ljh/j;->c:Lfg/c;

    iget-object v3, v3, Lfg/c;->p:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->b(Ljava/lang/String;)V

    iget-object v0, p1, Lsh/r2$b;->c:Landroid/widget/TextView;

    iget-object v3, v1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lsh/r2$b;->d:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljh/j;->l()Ljava/util/LinkedList;

    move-result-object v3

    new-instance v7, Log/z;

    const/4 v1, 0x6

    invoke-direct {v7, v1}, Log/z;-><init>(I)V

    const/16 v8, 0x1e

    const-string v4, " \u00bb "

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_129
    :goto_129
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Lsh/p2;

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2, p2}, Lsh/p2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v0, Lsh/q2;

    invoke-direct {v0, v2, p2}, Lsh/q2;-><init>(Lsh/r2;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

###### Class sh.q2 (sh.q2)
.class public final synthetic Lsh/q2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lsh/r2;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lsh/r2;Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q2;->a:Lsh/r2;

    iput-object p2, p0, Lsh/q2;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 3

    iget-object p1, p0, Lsh/q2;->a:Lsh/r2;

    iget-object v0, p0, Lsh/q2;->b:Ljava/lang/Object;

    invoke-static {p1, v0}, Lsh/r2;->a(Lsh/r2;Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

###### Class sh.r2.b (sh.r2$b)
.class public final Lsh/r2$b;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0fe0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lsh/r2$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a0fe2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/r2$b;->c:Landroid/widget/TextView;

    const v0, 0x7f0a0fe1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/r2$b;->d:Landroid/widget/TextView;

    return-void
.end method

###### Class sh.r2.c (sh.r2$c)
.class public final Lsh/r2$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Landroid/view/View;

.field public final c:Landroid/view/View;

.field public d:Ljava/lang/String;

.field public final e:Landroid/widget/TextView;

.field public final f:Landroid/view/View;

.field public final g:Landroid/view/View;

.field public final h:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final i:Landroid/view/View;

.field public final j:Landroid/view/View;

.field public final k:Landroid/view/View;

.field public final l:Landroid/widget/TextView;

.field public final m:Landroid/view/View;

.field public final n:Landroid/widget/TextView;

.field public final o:Landroid/view/View;

.field public final p:Landroid/widget/TextView;

.field public final q:Landroid/view/View;

.field public final r:Landroid/widget/TextView;

.field public final s:Landroid/view/View;

.field public final t:Landroid/widget/TextView;

.field public final u:Landroid/view/View;

.field public final v:Landroid/widget/TextView;

.field public final w:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final x:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>(Lsh/r2;)V
    .registers 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v2, v1, Lsh/r2;->g:Landroid/app/Dialog;

    const v3, 0x7f0a0fe9

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, v0, Lsh/r2$c;->a:Landroid/view/View;

    const v4, 0x7f0a0378

    invoke-virtual {v2, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v0, Lsh/r2$c;->b:Landroid/view/View;

    const v5, 0x7f0a036d

    invoke-virtual {v2, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lsh/r2$c;->c:Landroid/view/View;

    const-string v6, ""

    iput-object v6, v0, Lsh/r2$c;->d:Ljava/lang/String;

    const v6, 0x7f0a07a8

    invoke-virtual {v2, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v0, Lsh/r2$c;->e:Landroid/widget/TextView;

    const v7, 0x7f0a0fe4

    invoke-virtual {v2, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    iput-object v7, v0, Lsh/r2$c;->f:Landroid/view/View;

    const v7, 0x7f0a0fe7

    invoke-virtual {v2, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Landroidx/recyclerview/widget/RecyclerView;

    const v7, 0x7f0a0fe8

    invoke-virtual {v2, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    iput-object v7, v0, Lsh/r2$c;->g:Landroid/view/View;

    const v7, 0x7f0a0ae8

    invoke-virtual {v2, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object v7, v0, Lsh/r2$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const v8, 0x7f0a0a25

    invoke-virtual {v2, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v8

    iput-object v8, v0, Lsh/r2$c;->i:Landroid/view/View;

    const v10, 0x7f0a0362

    invoke-virtual {v2, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v10

    iput-object v10, v0, Lsh/r2$c;->j:Landroid/view/View;

    const v11, 0x7f0a0fd9

    invoke-virtual {v2, v11}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v11

    iput-object v11, v0, Lsh/r2$c;->k:Landroid/view/View;

    const v12, 0x7f0a0ae3

    invoke-virtual {v11, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    iput-object v13, v0, Lsh/r2$c;->l:Landroid/widget/TextView;

    const v13, 0x7f0a0fdd

    invoke-virtual {v2, v13}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v13

    iput-object v13, v0, Lsh/r2$c;->m:Landroid/view/View;

    invoke-virtual {v13, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/TextView;

    iput-object v14, v0, Lsh/r2$c;->n:Landroid/widget/TextView;

    const v14, 0x7f0a0fda

    invoke-virtual {v2, v14}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v14

    iput-object v14, v0, Lsh/r2$c;->o:Landroid/view/View;

    invoke-virtual {v14, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    iput-object v15, v0, Lsh/r2$c;->p:Landroid/widget/TextView;

    const v15, 0x7f0a0fdc

    invoke-virtual {v2, v15}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v15

    iput-object v15, v0, Lsh/r2$c;->q:Landroid/view/View;

    invoke-virtual {v15, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v16

    move-object/from16 v12, v16

    check-cast v12, Landroid/widget/TextView;

    iput-object v12, v0, Lsh/r2$c;->r:Landroid/widget/TextView;

    const v12, 0x7f0a0fde

    invoke-virtual {v2, v12}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v12

    iput-object v12, v0, Lsh/r2$c;->s:Landroid/view/View;

    move-object/from16 v16, v8

    const v8, 0x7f0a0ae3

    invoke-virtual {v12, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    move-object/from16 v8, v17

    check-cast v8, Landroid/widget/TextView;

    iput-object v8, v0, Lsh/r2$c;->t:Landroid/widget/TextView;

    const v8, 0x7f0a0fdb

    invoke-virtual {v2, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v0, Lsh/r2$c;->u:Landroid/view/View;

    const v8, 0x7f0a0ae3

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    iput-object v8, v0, Lsh/r2$c;->v:Landroid/widget/TextView;

    new-instance v8, Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 v17, v11

    const/4 v11, 0x0

    invoke-direct {v8, v11}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v8, v0, Lsh/r2$c;->x:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-boolean v8, v1, Lsh/r2;->b:Z

    move-object/from16 v18, v14

    const/4 v14, 0x1

    if-eqz v8, :cond_f6

    iget-boolean v8, v1, Lsh/r2;->c:Z

    if-eqz v8, :cond_103

    :cond_f6
    sget-object v8, Lkg/g3;->d4:Lkg/g3;

    invoke-virtual {v8, v14}, Lkg/g3;->l(Z)Z

    move-result v8

    if-nez v8, :cond_103

    const/high16 v8, -0x28000000

    invoke-virtual {v3, v8}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_103
    if-eqz v7, :cond_114

    invoke-virtual {v7, v11}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMaxPrevShows(I)V

    invoke-virtual {v7, v11}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMaxNextShows(I)V

    invoke-virtual {v7, v11}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setWithHints(Z)V

    invoke-virtual {v7, v14}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setShowVodPath(Z)V

    invoke-virtual {v7, v11}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    :cond_114
    sget-boolean v7, Lvh/m1;->a:Z

    new-array v7, v14, [Landroid/view/View;

    aput-object v6, v7, v11

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v7, Loh/x1;

    const/4 v8, 0x2

    invoke-direct {v7, v8, v1, v0}, Loh/x1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v6, 0x2

    new-instance v8, Lmh/p;

    move-object v7, v10

    new-instance v10, Lsh/r2$a;

    invoke-direct {v10, v1}, Lsh/r2$a;-><init>(Lsh/r2;)V

    move-object/from16 v19, v12

    new-instance v12, Lsh/t2;

    invoke-direct {v12, v0, v1}, Lsh/t2;-><init>(Lsh/r2$c;Lsh/r2;)V

    move-object/from16 v20, v13

    new-instance v13, Lhh/a0;

    const/4 v6, 0x3

    invoke-direct {v13, v1, v6}, Lhh/a0;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v21, v15

    new-instance v15, Loh/r1;

    const/4 v6, 0x4

    invoke-direct {v15, v6}, Loh/r1;-><init>(I)V

    move-object/from16 v22, v17

    const/16 v17, 0x0

    move-object/from16 v23, v18

    const/16 v18, 0x6e4

    const/16 v24, 0x0

    const/4 v11, 0x0

    const/16 v25, 0x1

    const/4 v14, 0x0

    move-object/from16 v26, v16

    const/16 v16, 0x0

    move-object/from16 v27, v7

    move-object/from16 v31, v19

    move-object/from16 v28, v20

    move-object/from16 v30, v21

    move-object/from16 v29, v23

    move-object/from16 v7, v26

    const/4 v6, 0x2

    move-object/from16 v20, v5

    const/4 v5, 0x0

    invoke-direct/range {v8 .. v18}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v8, v0, Lsh/r2$c;->w:Lmh/p;

    invoke-virtual {v8, v6, v5}, Lmh/p;->j(IZ)V

    invoke-virtual {v7}, Landroid/view/View;->isInTouchMode()Z

    move-result v6

    const/16 v8, 0x8

    if-nez v6, :cond_17d

    invoke-virtual {v7, v8}, Landroid/view/View;->setVisibility(I)V

    const/4 v9, 0x4

    goto :goto_186

    :cond_17d
    new-instance v6, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;

    const/4 v9, 0x4

    invoke-direct {v6, v1, v9}, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v7, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_186
    sget-object v6, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v6

    if-eqz v6, :cond_196

    new-instance v6, Loh/r2;

    invoke-direct {v6, v1, v9}, Loh/r2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_196
    invoke-static {}, Lvh/p;->e()Z

    move-result v3

    const/16 v6, 0x20

    if-nez v3, :cond_1a3

    invoke-virtual {v4, v8}, Landroid/view/View;->setVisibility(I)V

    const/4 v3, 0x1

    goto :goto_1e3

    :cond_1a3
    const/4 v3, 0x1

    new-array v7, v3, [Landroid/view/View;

    aput-object v4, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v7, Lsh/g0;

    invoke-direct {v7, v3, v1, v0}, Lsh/g0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-boolean v4, v1, Lsh/r2;->d:Z

    if-eqz v4, :cond_1e3

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    new-instance v4, Lsh/r2$c$c;

    invoke-direct {v4, v0, v1}, Lsh/r2$c$c;-><init>(Lsh/r2$c;Lsh/r2;)V

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-gtz v11, :cond_1d8

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/Handler;

    invoke-virtual {v7, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1e3

    :cond_1d8
    sget-object v9, Lag/g0;->c:Lcc/n;

    invoke-virtual {v9}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/Handler;

    invoke-virtual {v9, v4, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1e3
    :goto_1e3
    new-array v4, v3, [Landroid/view/View;

    move-object/from16 v7, v27

    aput-object v7, v4, v5

    invoke-static {v4}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v4, Lcom/applovin/impl/ya;

    const/4 v8, 0x5

    invoke-direct {v4, v1, v8}, Lcom/applovin/impl/ya;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v7, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual/range {v22 .. v22}, Landroid/view/View;->isInTouchMode()Z

    move-result v4

    if-eqz v4, :cond_200

    invoke-static {v6}, Lvh/m1;->m(I)I

    move-result v4

    goto :goto_206

    :cond_200
    const/16 v4, 0x38

    invoke-static {v4}, Lvh/m1;->m(I)I

    move-result v4

    :goto_206
    new-array v6, v3, [Landroid/view/View;

    aput-object v22, v6, v5

    invoke-static {v6}, Lvh/m1;->a([Landroid/view/View;)V

    const v6, 0x7f0a0aea

    move-object/from16 v7, v22

    invoke-virtual {v7, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v7}, Landroid/view/View;->isInTouchMode()Z

    move-result v10

    if-eqz v10, :cond_224

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    iput v4, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_224
    const/16 v10, 0x40

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    const v9, 0x7f0a0afe

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    const v12, 0x7f1300b4

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v10, Lcom/applovin/impl/za;

    const/4 v11, 0x3

    invoke-direct {v10, v1, v11}, Lcom/applovin/impl/za;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v7, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array v7, v3, [Landroid/view/View;

    move-object/from16 v10, v28

    aput-object v10, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {v10, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v10}, Landroid/view/View;->isInTouchMode()Z

    move-result v11

    if-eqz v11, :cond_26a

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v4, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_26a
    const/16 v11, 0x7f2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v7, v11}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    invoke-virtual {v10, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v12, "live"

    invoke-virtual {v11, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_286

    goto :goto_291

    :cond_286
    const v12, 0x7f13032f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    :goto_291
    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v7, Lsh/s2;

    invoke-direct {v7, v1, v5}, Lsh/s2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v10, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array v7, v3, [Landroid/view/View;

    move-object/from16 v10, v29

    aput-object v10, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-array v7, v3, [Landroid/view/View;

    aput-object v10, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {v10, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v10}, Landroid/view/View;->isInTouchMode()Z

    move-result v12

    if-eqz v12, :cond_2be

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v4, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_2be
    const/16 v12, 0x2d9

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v7, v12}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    invoke-virtual {v10, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    const-string v12, "archive"

    invoke-virtual {v11, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_2d8

    goto :goto_2e3

    :cond_2d8
    const v12, 0x7f13032a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    :goto_2e3
    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v7, Lcom/google/android/material/datepicker/o;

    invoke-direct {v7, v1, v8}, Lcom/google/android/material/datepicker/o;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v10, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array v7, v3, [Landroid/view/View;

    move-object/from16 v10, v30

    aput-object v10, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-array v7, v3, [Landroid/view/View;

    aput-object v10, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {v10, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v10}, Landroid/view/View;->isInTouchMode()Z

    move-result v12

    if-eqz v12, :cond_310

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v4, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_310
    const/16 v12, 0x68c

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v7, v12}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    invoke-virtual {v10, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    const v12, 0x7f130490

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v7, Lcom/google/android/material/datepicker/p;

    const/4 v12, 0x4

    invoke-direct {v7, v1, v12}, Lcom/google/android/material/datepicker/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v10, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array v7, v3, [Landroid/view/View;

    move-object/from16 v10, v31

    aput-object v10, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-array v7, v3, [Landroid/view/View;

    aput-object v10, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {v10, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v10}, Landroid/view/View;->isInTouchMode()Z

    move-result v12

    if-eqz v12, :cond_358

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v4, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_358
    const/16 v12, 0x22f

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v7, v12}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    invoke-virtual {v10, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    const-string v12, "vod-video"

    invoke-virtual {v11, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_372

    goto :goto_37d

    :cond_372
    const v12, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    :goto_37d
    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v7, Lcom/google/android/material/datepicker/q;

    invoke-direct {v7, v1, v8}, Lcom/google/android/material/datepicker/q;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v10, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array v7, v3, [Landroid/view/View;

    aput-object v2, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-array v7, v3, [Landroid/view/View;

    aput-object v2, v7, v5

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v2}, Landroid/view/View;->isInTouchMode()Z

    move-result v7

    if-eqz v7, :cond_3a8

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    iput v4, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_3a8
    const/16 v4, 0x331

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v4}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const-string v6, "vod"

    invoke-virtual {v11, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_3f2

    const v6, 0x7f130497

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_3f2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_3ea

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v8, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    goto :goto_3ee

    :cond_3ea
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    :goto_3ee
    invoke-static {v7, v8, v6, v3}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    :cond_3f2
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Lcom/applovin/impl/e9;

    const/4 v11, 0x3

    invoke-direct {v4, v1, v11}, Lcom/applovin/impl/e9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array v2, v3, [Landroid/view/View;

    aput-object v20, v2, v5

    invoke-static {v2}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v2, Loh/u1;

    invoke-direct {v2, v3, v1, v0}, Loh/u1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v1, v20

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class sh.r2.c.a (sh.r2$c$a)
.class public final Lsh/r2$c$a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/l<",
        "Ljava/util/List<",
        "+",
        "Ljava/lang/String;",
        ">;",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lsh/r2;

.field public final synthetic b:Lsh/r2$c;


# direct methods
.method public constructor <init>(Lsh/r2$c;Lsh/r2;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lsh/r2$c$a;->a:Lsh/r2;

    iput-object p1, p0, Lsh/r2$c$a;->b:Lsh/r2$c;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Lsh/r2$c$a;->a:Lsh/r2;

    iget-object v1, v0, Lsh/r2;->h:Lsh/r2$c;

    move-object v2, p1

    check-cast v2, Ljava/lang/Iterable;

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, "; "

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lsh/r2$c;->d:Ljava/lang/String;

    iget-object v1, v1, Lsh/r2$c;->e:Landroid/widget/TextView;

    iget-object v2, p0, Lsh/r2$c$a;->b:Lsh/r2$c;

    iget-object v2, v2, Lsh/r2$c;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lsh/r2;->d(Ljava/util/List;Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class sh.r2.c.b (sh.r2$c$b)
.class public final Lsh/r2$c$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/r2$c;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lsh/r2;


# direct methods
.method public constructor <init>(ILsh/r2$c;Ljava/lang/String;Lsh/r2;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lsh/r2$c$b;->a:I

    iput-object p2, p0, Lsh/r2$c$b;->b:Lsh/r2$c;

    iput-object p3, p0, Lsh/r2$c$b;->c:Ljava/lang/String;

    iput-object p4, p0, Lsh/r2$c$b;->d:Lsh/r2;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lsh/r2$c$b;->c:Ljava/lang/String;

    iget-object v1, p0, Lsh/r2$c$b;->b:Lsh/r2$c;

    :try_start_4
    iget v2, p0, Lsh/r2$c$b;->a:I

    iget-object v3, v1, Lsh/r2$c;->x:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-ne v2, v3, :cond_2a

    iput-object v0, v1, Lsh/r2$c;->d:Ljava/lang/String;

    iget-object v1, v1, Lsh/r2$c;->e:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lsh/r2$c$b;->d:Lsh/r2;

    const-string v2, ";"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-static {v0, v2, v3, v4}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lsh/r2;->d(Ljava/util/List;Z)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_27} :catch_28

    return-void

    :catch_28
    move-exception v0

    goto :goto_2b

    :cond_2a
    return-void

    :goto_2b
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.r2.c.RunnableC0346c (sh.r2$c$c)
.class public final Lsh/r2$c$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/r2;

.field public final synthetic b:Lsh/r2$c;


# direct methods
.method public constructor <init>(Lsh/r2$c;Lsh/r2;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lsh/r2$c$c;->a:Lsh/r2;

    iput-object p1, p0, Lsh/r2$c$c;->b:Lsh/r2$c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    :try_start_0
    new-instance v0, Lsh/q4;

    iget-object v1, p0, Lsh/r2$c$c;->a:Lsh/r2;

    iget-object v2, v1, Lsh/r2;->a:Landroid/app/Activity;

    new-instance v3, Lsh/r2$c$a;

    iget-object v4, p0, Lsh/r2$c$c;->b:Lsh/r2$c;

    invoke-direct {v3, v4, v1}, Lsh/r2$c$a;-><init>(Lsh/r2$c;Lsh/r2;)V

    invoke-direct {v0, v2, v3}, Lsh/q4;-><init>(Landroid/app/Activity;Lpc/l;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.t2 (sh.t2)
.class public final synthetic Lsh/t2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Lsh/r2$c;

.field public final synthetic b:Lsh/r2;


# direct methods
.method public synthetic constructor <init>(Lsh/r2$c;Lsh/r2;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/t2;->a:Lsh/r2$c;

    iput-object p2, p0, Lsh/t2;->b:Lsh/r2;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 14

    iget-object p1, p0, Lsh/t2;->a:Lsh/r2$c;

    iget-object p1, p1, Lsh/r2$c;->w:Lmh/p;

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b9

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    iget-object v2, p0, Lsh/t2;->b:Lsh/r2;

    const/4 v3, 0x1

    if-lez v0, :cond_a9

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p3

    rem-int/lit8 p3, p3, 0x3

    if-ne p3, v3, :cond_b9

    sget-object p3, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_34

    if-eqz p1, :cond_b8

    invoke-virtual {p1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_b8

    invoke-static {v2, p1}, Lsh/r2;->a(Lsh/r2;Ljava/lang/Object;)V

    return v3

    :cond_34
    const/16 p3, 0x16

    if-ne p2, p3, :cond_b9

    const/4 p2, 0x0

    if-eqz p1, :cond_40

    invoke-virtual {p1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    goto :goto_41

    :cond_40
    move-object p1, p2

    :goto_41
    instance-of p3, p1, Lng/h;

    if-eqz p3, :cond_53

    move-object p2, p1

    check-cast p2, Lng/h;

    invoke-virtual {p2}, Lng/h;->A()Lfg/c;

    move-result-object p2

    new-instance p3, Lcc/j;

    invoke-direct {p3, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_51
    move-object p2, p3

    goto :goto_96

    :cond_53
    instance-of p3, p1, Lfg/c;

    if-eqz p3, :cond_5d

    new-instance p2, Lcc/j;

    invoke-direct {p2, p1, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_96

    :cond_5d
    instance-of p3, p1, Lng/e;

    if-eqz p3, :cond_87

    sget-object p3, Lah/e2;->a:Lah/e2;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    move-object v5, p1

    check-cast v5, Lng/e;

    const-wide/16 v7, 0x0

    const/4 v9, 0x6

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object p3

    invoke-virtual {p3}, Lng/h;->x()Z

    move-result v0

    if-nez v0, :cond_7a

    goto :goto_7b

    :cond_7a
    move-object p3, p2

    :goto_7b
    if-eqz p3, :cond_81

    invoke-virtual {p3}, Lng/h;->A()Lfg/c;

    move-result-object p2

    :cond_81
    new-instance p3, Lcc/j;

    invoke-direct {p3, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_51

    :cond_87
    instance-of p3, p1, Ljh/j;

    if-eqz p3, :cond_96

    move-object p2, p1

    check-cast p2, Ljh/j;

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    new-instance p3, Lcc/j;

    invoke-direct {p3, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_51

    :cond_96
    :goto_96
    if-eqz p2, :cond_b9

    iget-object p1, p2, Lcc/j;->a:Ljava/lang/Object;

    iget-object p2, p2, Lcc/j;->b:Ljava/lang/Object;

    check-cast p2, Lfg/c;

    new-instance p3, Lsh/n;

    invoke-direct {p3, p1, p2, v1}, Lsh/n;-><init>(Ljava/lang/Object;Lfg/c;Z)V

    iget-object p1, v2, Lsh/r2;->a:Landroid/app/Activity;

    invoke-virtual {p3, p1}, Lsh/n;->m(Landroid/app/Activity;)V

    return v3

    :cond_a9
    const/16 p3, 0x52

    if-ne p2, p3, :cond_b9

    if-eqz p1, :cond_b8

    invoke-virtual {p1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_b8

    invoke-static {v2, p1}, Lsh/r2;->a(Lsh/r2;Ljava/lang/Object;)V

    :cond_b8
    return v3

    :cond_b9
    return v1
.end method

###### Class sh.r2.d (sh.r2$d)
.class public final synthetic Lsh/r2$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "d"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lng/j;->values()[Lng/j;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lng/j;->c:Lcc/n;

    const/4 v1, 0x3

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_d} :catch_d

    :catch_d
    sput-object v0, Lsh/r2$d;->a:[I

    return-void
.end method

###### Class sh.r2.e (sh.r2$e)
.class public final Lsh/r2$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    instance-of v0, p1, Lng/e;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    check-cast p1, Lng/e;

    iget-object p1, p1, Lng/e;->c:Ljava/lang/String;

    goto :goto_23

    :cond_a
    instance-of v0, p1, Lng/h;

    if-eqz v0, :cond_15

    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->r()Ljava/lang/String;

    move-result-object p1

    goto :goto_23

    :cond_15
    instance-of v0, p1, Ljh/j;

    if-eqz v0, :cond_22

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    invoke-virtual {p1}, Lfg/c;->e()Ljava/lang/String;

    move-result-object p1

    goto :goto_23

    :cond_22
    move-object p1, v1

    :goto_23
    instance-of v0, p2, Lng/e;

    if-eqz v0, :cond_2c

    check-cast p2, Lng/e;

    iget-object v1, p2, Lng/e;->c:Ljava/lang/String;

    goto :goto_43

    :cond_2c
    instance-of v0, p2, Lng/h;

    if-eqz v0, :cond_37

    check-cast p2, Lng/h;

    invoke-virtual {p2}, Lng/h;->r()Ljava/lang/String;

    move-result-object v1

    goto :goto_43

    :cond_37
    instance-of v0, p2, Ljh/j;

    if-eqz v0, :cond_43

    check-cast p2, Ljh/j;

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    invoke-virtual {p2}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v1

    :cond_43
    :goto_43
    invoke-static {p1, v1}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class sh.r2.f (sh.r2$f)
.class public final Lsh/r2$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:I

.field public final synthetic c:Lsh/r2;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;ILsh/r2;Ljava/lang/Object;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/r2$f;->a:Ljava/lang/ref/WeakReference;

    iput p2, p0, Lsh/r2$f;->b:I

    iput-object p3, p0, Lsh/r2$f;->c:Lsh/r2;

    iput-object p4, p0, Lsh/r2$f;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lsh/r2$f;->c:Lsh/r2;

    :try_start_2
    iget-object v1, p0, Lsh/r2$f;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_f

    goto :goto_41

    :cond_f
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_41

    :catch_16
    move-exception v0

    goto :goto_42

    :cond_18
    iget v1, p0, Lsh/r2$f;->b:I

    iget-object v2, v0, Lsh/r2;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    if-ne v1, v2, :cond_41

    invoke-virtual {v0}, Lsh/r2;->e()V

    iget-boolean v1, v0, Lsh/r2;->l:Z

    if-nez v1, :cond_41

    iget-object v0, v0, Lsh/r2;->h:Lsh/r2$c;

    iget-object v0, v0, Lsh/r2$c;->w:Lmh/p;

    if-eqz v0, :cond_41

    iget-object v1, p0, Lsh/r2$f;->d:Ljava/lang/Object;

    iget-object v2, v0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, v0, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemInserted(I)V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_41} :catch_16

    :cond_41
    :goto_41
    return-void

    :goto_42
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class vh.a1 (vh.a1)
.class public final synthetic Lvh/a1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lsh/o2;


# direct methods
.method public synthetic constructor <init>(ILjava/util/List;Ljava/lang/String;Lsh/o2;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lvh/a1;->a:I

    iput-object p2, p0, Lvh/a1;->b:Ljava/util/List;

    iput-object p3, p0, Lvh/a1;->c:Ljava/lang/String;

    iput-object p4, p0, Lvh/a1;->d:Lsh/o2;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 14

    sget-object v0, Lkg/g3;->m3:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Log/a0$a;

    iget-object v5, v5, Log/a0$a;->j:Log/m;

    if-eqz v5, :cond_28

    move-object v4, v5

    :cond_28
    invoke-virtual {v4}, Log/m;->k()Lpc/r;

    move-result-object v4

    if-eqz v4, :cond_15

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_32
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x0

    :cond_37
    if-ge v3, v0, :cond_140

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Log/a0$a;

    iget-object v6, v5, Log/a0$a;->j:Log/m;

    if-eqz v6, :cond_46

    goto :goto_47

    :cond_46
    move-object v6, v4

    :goto_47
    invoke-virtual {v6}, Log/m;->k()Lpc/r;

    move-result-object v6

    if-eqz v6, :cond_37

    iget v7, p0, Lvh/a1;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    sget-object v9, Lvh/e1;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v10, p0, Lvh/a1;->b:Ljava/util/List;

    invoke-static {v10}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v6, v8, v9, v10, v11}, Lpc/r;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_37

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6, v1}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v6

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    if-eq v7, v8, :cond_76

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_76
    sget-object v7, Lah/e2;->a:Lah/e2;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->h:Lah/d5;

    iget-object v7, v7, Lah/d5;->b:Ljh/j;

    iget-object v7, v7, Ljh/j;->d:Lag/y;

    invoke-virtual {v7}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_85
    move-object v8, v7

    check-cast v8, Lag/y$a;

    invoke-virtual {v8}, Lag/y$a;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9c

    invoke-virtual {v8}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljh/j;

    iget v9, v9, Ljh/j;->e:I

    iget v10, v5, Log/a0$a;->a:I

    if-ne v9, v10, :cond_85

    goto :goto_9d

    :cond_9c
    move-object v8, v4

    :goto_9d
    check-cast v8, Ljh/j;

    if-nez v8, :cond_a3

    goto/16 :goto_128

    :cond_a3
    iget-object v7, v8, Ljh/j;->d:Lag/y;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_ad

    goto/16 :goto_128

    :cond_ad
    invoke-virtual {v7}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_b1
    move-object v10, v9

    check-cast v10, Lag/y$a;

    invoke-virtual {v10}, Lag/y$a;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c8

    invoke-virtual {v10}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljh/j;

    iget-object v11, v11, Ljh/j;->b:Lng/j;

    sget-object v12, Lng/j;->o:Lng/j;

    if-ne v11, v12, :cond_b1

    goto :goto_c9

    :cond_c8
    move-object v10, v4

    :goto_c9
    check-cast v10, Ljh/j;

    if-eqz v10, :cond_d0

    invoke-virtual {v7, v10}, Lag/y;->remove(Ljava/lang/Object;)Z

    :cond_d0
    new-instance v9, Ljh/j;

    sget-object v10, Lng/j;->o:Lng/j;

    invoke-direct {v9, v8, v10}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    const v10, 0x7f13006d

    invoke-virtual {v8, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ": "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lvh/a1;->c:Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljh/j;->k(Ljava/lang/String;)V

    iget v10, v5, Log/a0$a;->a:I

    iput v10, v9, Ljh/j;->e:I

    iput-object v8, v9, Ljh/j;->m:Ljava/lang/String;

    iget-object v8, v9, Ljh/j;->d:Lag/y;

    move-object v10, v6

    check-cast v10, Ljava/util/Collection;

    invoke-virtual {v8, v10}, Lag/y;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v7, v9}, Lag/y;->add(Ljava/lang/Object;)Z

    move-object v7, v6

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_115
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_128

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljh/j;

    iget v10, v5, Log/a0$a;->a:I

    iput v10, v8, Ljh/j;->e:I

    iput-object v9, v8, Ljh/j;->a:Ljh/j;

    goto :goto_115

    :cond_128
    :goto_128
    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_12e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_37

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljh/j;

    iget-object v7, p0, Lvh/a1;->d:Lsh/o2;

    invoke-virtual {v7, v6}, Lsh/o2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12e

    :cond_140
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
