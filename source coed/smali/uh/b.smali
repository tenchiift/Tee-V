###### Class uh.b (uh.b)
.class public Luh/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/widget/TextView;

.field public final d:Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

.field public final e:Landroid/widget/LinearLayout;

.field public f:Lng/e;

.field public g:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "-",
            "Lng/h;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Dialog;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Luh/b;->a:Landroid/view/View;

    const p2, 0x7f0a0470

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object p2, p0, Luh/b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const p2, 0x7f0a0477

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Luh/b;->c:Landroid/widget/TextView;

    const p2, 0x7f0a0ab7

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    iput-object p2, p0, Luh/b;->d:Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    const v0, 0x7f0a046d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Luh/b;->e:Landroid/widget/LinearLayout;

    new-instance p1, Loh/v3;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Loh/v3;-><init>(I)V

    iput-object p1, p0, Luh/b;->g:Lpc/l;

    invoke-static {p2}, Lcom/google/android/gms/common/api/internal/n;->e(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;)V

    return-void
.end method


# virtual methods
.method public final a(Lng/e;Luh/d;)V
    .registers 13

    iput-object p1, p0, Luh/b;->f:Lng/e;

    iget-object v0, p0, Luh/b;->a:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Luh/b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, p2, Luh/d;->d:Lng/c;

    invoke-static {v0, p1}, Lvh/m1;->g(Lng/c;Lng/e;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Luh/b;->c:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Luh/b;->d:Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    iget-object v1, p2, Luh/d;->a:Landroid/app/Activity;

    invoke-static {v0, p1, v1}, Lcom/google/android/gms/common/api/internal/n;->g(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Lng/e;Landroid/app/Activity;)V

    iget-object v0, p1, Lng/e;->a:Ljava/lang/String;

    iget-wide v1, p2, Luh/d;->e:J

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v0, p2, Luh/d;->k:Landroid/util/LruCache;

    invoke-virtual {v0, v7}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    const/4 v1, 0x0

    if-eqz v0, :cond_64

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v2, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    const/16 v4, 0xa

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v4

    add-long/2addr v4, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v2, v8

    cmp-long v6, v4, v2

    if-gez v6, :cond_65

    :cond_64
    move-object v0, v1

    :cond_65
    if-eqz v0, :cond_6f

    iget-object p1, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p2, p1}, Luh/b;->c(Luh/d;Ljava/util/List;)V

    return-void

    :cond_6f
    iget-object v0, p2, Luh/d;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v4, Lah/o4;

    move-object v9, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v4 .. v9}, Lah/o4;-><init>(Lng/e;Luh/d;Ljava/lang/String;ILuh/b;)V

    invoke-static {v0, v4}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public b(Luh/d;Lng/h;)V
    .registers 3

    return-void
.end method

.method public final c(Luh/d;Ljava/util/List;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Luh/d;",
            "Ljava/util/List<",
            "+",
            "Lng/h;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Luh/d;->h:La7/b;

    iget-object v3, v1, Luh/d;->j:Lcc/n;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v0, Luh/b;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    const/4 v8, 0x0

    :goto_17
    const-string v9, "epg_gap_item"

    const-string v10, "epg_item"

    if-ge v8, v7, :cond_40

    invoke-virtual {v6, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    instance-of v12, v11, Landroid/widget/TextView;

    if-eqz v12, :cond_26

    move-object v9, v10

    :cond_26
    iget-object v10, v2, La7/b;->a:Ljava/lang/Object;

    check-cast v10, Ljava/util/HashMap;

    invoke-virtual {v10, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_38

    new-instance v12, Ljava/util/LinkedList;

    invoke-direct {v12}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v10, v9, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_38
    check-cast v12, Ljava/util/LinkedList;

    invoke-virtual {v12, v11}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_17

    :cond_40
    invoke-virtual {v6}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-wide v7, v1, Luh/d;->e:J

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_49
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_10d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lng/h;

    invoke-virtual {v12}, Lng/h;->u()J

    move-result-wide v13

    sub-long/2addr v13, v7

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v7

    div-long/2addr v13, v7

    long-to-int v7, v13

    if-lt v7, v4, :cond_9d

    iget-object v8, v2, La7/b;->a:Ljava/lang/Object;

    check-cast v8, Ljava/util/HashMap;

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/LinkedList;

    if-eqz v8, :cond_7c

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_75

    goto :goto_7c

    :cond_75
    invoke-virtual {v8}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    goto :goto_89

    :cond_7c
    :goto_7c
    new-instance v8, Landroid/view/View;

    iget-object v13, v1, Luh/d;->a:Landroid/app/Activity;

    invoke-direct {v8, v13}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v13, 0x7f0800bb

    invoke-virtual {v8, v13}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_89
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    mul-int v14, v14, v7

    invoke-direct {v13, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9d
    new-instance v7, Ldh/i;

    const/16 v8, 0xc

    invoke-direct {v7, v1, v8}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    iget-object v8, v2, La7/b;->a:Ljava/lang/Object;

    check-cast v8, Ljava/util/HashMap;

    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/LinkedList;

    if-eqz v8, :cond_be

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_b7

    goto :goto_be

    :cond_b7
    invoke-virtual {v8}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    goto :goto_c4

    :cond_be
    :goto_be
    invoke-virtual {v7}, Ldh/i;->invoke()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    :goto_c4
    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v12}, Lng/h;->v()J

    move-result-wide v13

    move-object v15, v5

    iget-wide v4, v1, Luh/d;->e:J

    move-object/from16 v16, v9

    invoke-virtual {v12}, Lng/h;->u()J

    move-result-wide v8

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sub-long/2addr v13, v4

    invoke-static {v15}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v4

    div-long/2addr v13, v4

    long-to-int v4, v13

    invoke-virtual {v12}, Lng/h;->r()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Lsh/h0;

    const/4 v8, 0x2

    invoke-direct {v5, v8, v0, v12}, Lsh/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v7, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    mul-int v8, v8, v4

    const/4 v4, -0x2

    invoke-direct {v5, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v12}, Lng/h;->v()J

    move-result-wide v7

    move-object v5, v15

    move-object/from16 v9, v16

    const/4 v4, 0x1

    goto/16 :goto_49

    :cond_10d
    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_115
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_13d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lng/h;

    invoke-virtual {v5}, Lng/h;->u()J

    move-result-wide v6

    invoke-virtual {v5}, Lng/h;->v()J

    move-result-wide v8

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    cmp-long v5, v6, v10

    if-gtz v5, :cond_115

    cmp-long v5, v10, v8

    if-gtz v5, :cond_115

    goto :goto_13e

    :cond_13d
    move-object v3, v4

    :goto_13e
    check-cast v3, Lng/h;

    if-eqz v3, :cond_161

    invoke-virtual {v3}, Lng/h;->u()J

    move-result-wide v5

    iget-wide v7, v1, Luh/d;->e:J

    const/16 v2, 0x1e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v9

    add-long/2addr v9, v7

    cmp-long v2, v5, v9

    if-gtz v2, :cond_161

    invoke-virtual {v3}, Lng/h;->v()J

    move-result-wide v5

    iget-wide v7, v1, Luh/d;->e:J

    cmp-long v2, v5, v7

    if-gez v2, :cond_162

    :cond_161
    move-object v3, v4

    :cond_162
    if-nez v3, :cond_180

    invoke-static/range {p2 .. p2}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/h;

    if-eqz v2, :cond_181

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v5

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v7

    iget-wide v9, v1, Luh/d;->e:J

    cmp-long v3, v5, v9

    if-gtz v3, :cond_181

    cmp-long v3, v9, v7

    if-gtz v3, :cond_181

    move-object v4, v2

    goto :goto_181

    :cond_180
    move-object v4, v3

    :cond_181
    :goto_181
    invoke-virtual {v0, v1, v4}, Luh/b;->b(Luh/d;Lng/h;)V

    return-void
.end method
