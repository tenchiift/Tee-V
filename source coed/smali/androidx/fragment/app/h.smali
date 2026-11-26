###### Class androidx.fragment.app.h (androidx.fragment.app.h)
.class public abstract Landroidx/fragment/app/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/view/ViewGroup;

.field public final b:Ljava/util/ArrayList;

.field public final c:Ljava/util/ArrayList;

.field public d:Z

.field public e:Z


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/fragment/app/h$c;)V
    .registers 5

    iget-boolean v0, p1, Landroidx/fragment/app/h$c;->i:Z

    if-eqz v0, :cond_14

    iget-object v0, p1, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    iget-object v1, p1, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->M()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/h$c$b;->a(Landroid/view/ViewGroup;Landroid/view/View;)V

    const/4 v0, 0x0

    iput-boolean v0, p1, Landroidx/fragment/app/h$c;->i:Z

    :cond_14
    return-void
.end method

.method public abstract b(Ljava/util/ArrayList;Z)V
.end method

.method public final c(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/fragment/app/h$c;",
            ">;)V"
        }
    .end annotation

    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/h$c;

    iget-object v2, v2, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    invoke-static {v2, v1}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_c

    :cond_1e
    invoke-static {v1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_2c
    if-ge v3, v1, :cond_3c

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/h$a;

    iget-object v5, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v4, v5}, Landroidx/fragment/app/h$a;->b(Landroid/view/ViewGroup;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2c

    :cond_3c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_41
    if-ge v1, v0, :cond_4f

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/h$c;

    invoke-virtual {p0, v3}, Landroidx/fragment/app/h;->a(Landroidx/fragment/app/h$c;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    :cond_4f
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    :goto_59
    if-ge v2, v0, :cond_6f

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/h$c;

    iget-object v3, v1, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6c

    invoke-virtual {v1}, Landroidx/fragment/app/h$c;->b()V

    :cond_6c
    add-int/lit8 v2, v2, 0x1

    goto :goto_59

    :cond_6f
    return-void
.end method

.method public final d(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;Landroidx/fragment/app/f;)V
    .registers 7

    iget-object v0, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    iget-object v1, p3, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    invoke-virtual {p0, v1}, Landroidx/fragment/app/h;->f(Landroidx/fragment/app/c;)Landroidx/fragment/app/h$c;

    move-result-object v1

    if-nez v1, :cond_19

    iget-object v1, p3, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-boolean v2, v1, Landroidx/fragment/app/c;->m:Z

    if-eqz v2, :cond_18

    invoke-virtual {p0, v1}, Landroidx/fragment/app/h;->g(Landroidx/fragment/app/c;)Landroidx/fragment/app/h$c;

    move-result-object v1

    goto :goto_19

    :catchall_16
    move-exception p1

    goto :goto_44

    :cond_18
    const/4 v1, 0x0

    :cond_19
    :goto_19
    if-eqz v1, :cond_20

    invoke-virtual {v1, p1, p2}, Landroidx/fragment/app/h$c;->d(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;)V
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_16

    monitor-exit v0

    return-void

    :cond_20
    :try_start_20
    new-instance v1, Landroidx/fragment/app/h$b;

    invoke-direct {v1, p1, p2, p3}, Landroidx/fragment/app/h$b;-><init>(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;Landroidx/fragment/app/f;)V

    iget-object p1, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p1, Landroidx/appcompat/app/l;

    const/4 p2, 0x5

    invoke-direct {p1, p2, p0, v1}, Landroidx/appcompat/app/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, v1, Landroidx/fragment/app/h$c;->d:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p1, Lcom/applovin/impl/ka;

    const/4 p2, 0x6

    invoke-direct {p1, p2, p0, v1}, Lcom/applovin/impl/ka;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, v1, Landroidx/fragment/app/h$c;->d:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_42
    .catchall {:try_start_20 .. :try_end_42} :catchall_16

    monitor-exit v0

    return-void

    :goto_44
    monitor-exit v0

    throw p1
.end method

.method public final e()V
    .registers 15

    iget-boolean v0, p0, Landroidx/fragment/app/h;->e:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_14

    invoke-virtual {p0}, Landroidx/fragment/app/h;->h()V

    iput-boolean v1, p0, Landroidx/fragment/app/h;->d:Z

    return-void

    :cond_14
    iget-object v0, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_17
    iget-object v2, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_73

    iget-object v2, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v2, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_30
    :goto_30
    if-ge v1, v2, :cond_1a0

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v1, v1, 0x1

    check-cast v5, Landroidx/fragment/app/h$c;

    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v6

    if-eqz v6, :cond_5f

    const-string v6, "FragmentManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SpecialEffectsController: Cancelling operation "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " with no incoming pendingOperations"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5f

    :catchall_5c
    move-exception v1

    goto/16 :goto_1a4

    :cond_5f
    :goto_5f
    iget-object v6, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    iget-boolean v7, v5, Landroidx/fragment/app/h$c;->e:Z

    if-eqz v7, :cond_66

    goto :goto_69

    :cond_66
    invoke-virtual {v5, v6}, Landroidx/fragment/app/h$c;->a(Landroid/view/ViewGroup;)V

    :goto_69
    iget-boolean v6, v5, Landroidx/fragment/app/h$c;->f:Z

    if-nez v6, :cond_30

    iget-object v6, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_30

    :cond_73
    iget-object v2, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v2, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v5, 0x0

    :cond_84
    :goto_84
    const/4 v6, 0x1

    if-ge v5, v2, :cond_c7

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    check-cast v7, Landroidx/fragment/app/h$c;

    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v8

    if-eqz v8, :cond_ab

    const-string v8, "FragmentManager"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "SpecialEffectsController: Cancelling operation "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_ab
    iget-object v8, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    iget-object v9, v7, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-boolean v9, v9, Landroidx/fragment/app/c;->m:Z

    iget-boolean v10, v7, Landroidx/fragment/app/h$c;->e:Z

    if-eqz v10, :cond_b6

    goto :goto_bd

    :cond_b6
    if-eqz v9, :cond_ba

    iput-boolean v6, v7, Landroidx/fragment/app/h$c;->g:Z

    :cond_ba
    invoke-virtual {v7, v8}, Landroidx/fragment/app/h$c;->a(Landroid/view/ViewGroup;)V

    :goto_bd
    iget-boolean v6, v7, Landroidx/fragment/app/h$c;->f:Z

    if-nez v6, :cond_84

    iget-object v6, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_84

    :cond_c7
    invoke-virtual {p0}, Landroidx/fragment/app/h;->j()V

    iget-object v2, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2
    :try_end_d5
    .catchall {:try_start_17 .. :try_end_d5} :catchall_5c

    if-eqz v2, :cond_d9

    monitor-exit v0

    return-void

    :cond_d9
    :try_start_d9
    iget-object v2, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v2

    if-eqz v2, :cond_f0

    const-string v2, "FragmentManager"

    const-string v5, "SpecialEffectsController: Executing pending operations"

    invoke-static {v2, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f0
    iget-boolean v2, p0, Landroidx/fragment/app/h;->d:Z

    invoke-virtual {p0, v4, v2}, Landroidx/fragment/app/h;->b(Ljava/util/ArrayList;Z)V

    new-instance v2, Lkotlin/jvm/internal/w;

    invoke-direct {v2}, Lkotlin/jvm/internal/w;-><init>()V

    iput-boolean v6, v2, Lkotlin/jvm/internal/w;->a:Z

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x1

    const/4 v8, 0x0

    :cond_102
    :goto_102
    if-ge v8, v5, :cond_148

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Landroidx/fragment/app/h$c;

    iget-object v10, v9, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_13d

    iget-object v10, v9, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    if-eqz v10, :cond_11a

    const/4 v11, 0x1

    goto :goto_11b

    :cond_11a
    const/4 v11, 0x0

    :goto_11b
    if-eqz v11, :cond_124

    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_124

    goto :goto_13b

    :cond_124
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v12, 0x0

    :cond_129
    if-ge v12, v11, :cond_13b

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Landroidx/fragment/app/h$a;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v13, v13, Landroidx/fragment/app/b$c;

    if-nez v13, :cond_129

    goto :goto_13d

    :cond_13b
    :goto_13b
    const/4 v10, 0x1

    goto :goto_13e

    :cond_13d
    :goto_13d
    const/4 v10, 0x0

    :goto_13e
    iput-boolean v10, v2, Lkotlin/jvm/internal/w;->a:Z

    iget-object v9, v9, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-boolean v9, v9, Landroidx/fragment/app/c;->m:Z

    if-nez v9, :cond_102

    const/4 v7, 0x0

    goto :goto_102

    :cond_148
    iget-boolean v5, v2, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v5, :cond_16d

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_156
    if-ge v9, v8, :cond_166

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Landroidx/fragment/app/h$c;

    iget-object v10, v10, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    invoke-static {v10, v5}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_156

    :cond_166
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_16d

    goto :goto_16e

    :cond_16d
    const/4 v6, 0x0

    :goto_16e
    iput-boolean v6, v2, Lkotlin/jvm/internal/w;->a:Z

    if-nez v7, :cond_179

    invoke-virtual {p0, v4}, Landroidx/fragment/app/h;->i(Ljava/util/List;)V

    invoke-virtual {p0, v4}, Landroidx/fragment/app/h;->c(Ljava/util/List;)V

    goto :goto_191

    :cond_179
    if-eqz v6, :cond_191

    invoke-virtual {p0, v4}, Landroidx/fragment/app/h;->i(Ljava/util/List;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v5, 0x0

    :goto_183
    if-ge v5, v2, :cond_191

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/fragment/app/h$c;

    invoke-virtual {p0, v6}, Landroidx/fragment/app/h;->a(Landroidx/fragment/app/h$c;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_183

    :cond_191
    :goto_191
    iput-boolean v1, p0, Landroidx/fragment/app/h;->d:Z

    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_1a0

    const-string v1, "FragmentManager"

    const-string v2, "SpecialEffectsController: Finished executing pending operations"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a0
    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_1a2
    .catchall {:try_start_d9 .. :try_end_1a2} :catchall_5c

    monitor-exit v0

    return-void

    :goto_1a4
    monitor-exit v0

    throw v1
.end method

.method public final f(Landroidx/fragment/app/c;)Landroidx/fragment/app/h$c;
    .registers 8

    iget-object v0, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_7
    if-ge v2, v1, :cond_1f

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    move-object v4, v3

    check-cast v4, Landroidx/fragment/app/h$c;

    iget-object v5, v4, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    invoke-static {v5, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    iget-boolean v4, v4, Landroidx/fragment/app/h$c;->e:Z

    if-nez v4, :cond_7

    goto :goto_20

    :cond_1f
    const/4 v3, 0x0

    :goto_20
    check-cast v3, Landroidx/fragment/app/h$c;

    return-object v3
.end method

.method public final g(Landroidx/fragment/app/c;)Landroidx/fragment/app/h$c;
    .registers 8

    iget-object v0, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_7
    if-ge v2, v1, :cond_1f

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    move-object v4, v3

    check-cast v4, Landroidx/fragment/app/h$c;

    iget-object v5, v4, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    invoke-static {v5, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    iget-boolean v4, v4, Landroidx/fragment/app/h$c;->e:Z

    if-nez v4, :cond_7

    goto :goto_20

    :cond_1f
    const/4 v3, 0x0

    :goto_20
    check-cast v3, Landroidx/fragment/app/h$c;

    return-object v3
.end method

.method public final h()V
    .registers 13

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v1, "FragmentManager"

    const-string v2, "SpecialEffectsController: Forcing all operations to complete"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    iget-object v1, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    iget-object v2, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_17
    invoke-virtual {p0}, Landroidx/fragment/app/h;->j()V

    iget-object v3, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {p0, v3}, Landroidx/fragment/app/h;->i(Ljava/util/List;)V

    iget-object v3, p0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2c
    if-ge v6, v3, :cond_80

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Landroidx/fragment/app/h$c;

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v8

    if-eqz v8, :cond_7a

    if-eqz v1, :cond_44

    const-string v8, ""

    goto :goto_5c

    :catchall_41
    move-exception v0

    goto/16 :goto_e0

    :cond_44
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Container "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " is not attached to window. "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_5c
    const-string v9, "FragmentManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "SpecialEffectsController: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "Cancelling running operation "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7a
    iget-object v8, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v7, v8}, Landroidx/fragment/app/h$c;->a(Landroid/view/ViewGroup;)V

    goto :goto_2c

    :cond_80
    iget-object v3, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_8b
    if-ge v5, v3, :cond_dc

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Landroidx/fragment/app/h$c;

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v7

    if-eqz v7, :cond_d6

    if-eqz v1, :cond_a0

    const-string v7, ""

    goto :goto_b8

    :cond_a0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Container "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " is not attached to window. "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_b8
    const-string v8, "FragmentManager"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "SpecialEffectsController: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "Cancelling pending operation "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d6
    iget-object v7, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v6, v7}, Landroidx/fragment/app/h$c;->a(Landroid/view/ViewGroup;)V

    goto :goto_8b

    :cond_dc
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_de
    .catchall {:try_start_17 .. :try_end_de} :catchall_41

    monitor-exit v2

    return-void

    :goto_e0
    monitor-exit v2

    throw v0
.end method

.method public final i(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/fragment/app/h$c;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_14

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/h$c;

    invoke-virtual {v3}, Landroidx/fragment/app/h$c;->e()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_14
    check-cast p1, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/h$c;

    iget-object v2, v2, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    invoke-static {v2, v0}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_1f

    :cond_31
    invoke-static {v0}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    invoke-static {p1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    :goto_3d
    if-ge v1, v0, :cond_54

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/h$a;

    iget-boolean v3, v2, Landroidx/fragment/app/h$a;->a:Z

    if-nez v3, :cond_4e

    iget-object v3, p0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v2, v3}, Landroidx/fragment/app/h$a;->d(Landroid/view/ViewGroup;)V

    :cond_4e
    const/4 v3, 0x1

    iput-boolean v3, v2, Landroidx/fragment/app/h$a;->a:Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :cond_54
    return-void
.end method

.method public final j()V
    .registers 7

    iget-object v0, p0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_7
    :goto_7
    if-ge v2, v1, :cond_44

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroidx/fragment/app/h$c;

    iget-object v4, v3, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    sget-object v5, Landroidx/fragment/app/h$c$a;->b:Landroidx/fragment/app/h$c$a;

    if-ne v4, v5, :cond_7

    iget-object v4, v3, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    invoke-virtual {v4}, Landroidx/fragment/app/c;->M()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_3c

    const/4 v5, 0x4

    if-eq v4, v5, :cond_39

    const/16 v5, 0x8

    if-ne v4, v5, :cond_2d

    sget-object v4, Landroidx/fragment/app/h$c$b;->c:Landroidx/fragment/app/h$c$b;

    goto :goto_3e

    :cond_2d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unknown visibility "

    invoke-static {v4, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_39
    sget-object v4, Landroidx/fragment/app/h$c$b;->d:Landroidx/fragment/app/h$c$b;

    goto :goto_3e

    :cond_3c
    sget-object v4, Landroidx/fragment/app/h$c$b;->b:Landroidx/fragment/app/h$c$b;

    :goto_3e
    sget-object v5, Landroidx/fragment/app/h$c$a;->a:Landroidx/fragment/app/h$c$a;

    invoke-virtual {v3, v4, v5}, Landroidx/fragment/app/h$c;->d(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;)V

    goto :goto_7

    :cond_44
    return-void
.end method

###### Class androidx.fragment.app.h.a (androidx.fragment.app.h$a)
.class public Landroidx/fragment/app/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/ViewGroup;)V
    .registers 2

    return-void
.end method

.method public b(Landroid/view/ViewGroup;)V
    .registers 2

    return-void
.end method

.method public c(Le/b;)V
    .registers 2

    return-void
.end method

.method public d(Landroid/view/ViewGroup;)V
    .registers 2

    return-void
.end method

###### Class androidx.fragment.app.h.b (androidx.fragment.app.h$b)
.class public final Landroidx/fragment/app/h$b;
.super Landroidx/fragment/app/h$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final l:Landroidx/fragment/app/f;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;Landroidx/fragment/app/f;)V
    .registers 5

    iget-object v0, p3, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    invoke-direct {p0, p1, p2, v0}, Landroidx/fragment/app/h$c;-><init>(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;Landroidx/fragment/app/c;)V

    iput-object p3, p0, Landroidx/fragment/app/h$b;->l:Landroidx/fragment/app/f;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    invoke-super {p0}, Landroidx/fragment/app/h$c;->b()V

    iget-object v0, p0, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/fragment/app/c;->m:Z

    iget-object v0, p0, Landroidx/fragment/app/h$b;->l:Landroidx/fragment/app/f;

    invoke-virtual {v0}, Landroidx/fragment/app/f;->k()V

    return-void
.end method

.method public final e()V
    .registers 8

    iget-boolean v0, p0, Landroidx/fragment/app/h$c;->h:Z

    if-eqz v0, :cond_6

    goto/16 :goto_ab

    :cond_6
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/h$c;->h:Z

    iget-object v0, p0, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    sget-object v1, Landroidx/fragment/app/h$c$a;->b:Landroidx/fragment/app/h$c$a;

    const-string v2, " for Fragment "

    const-string v3, "FragmentManager"

    const/4 v4, 0x2

    iget-object v5, p0, Landroidx/fragment/app/h$b;->l:Landroidx/fragment/app/f;

    if-ne v0, v1, :cond_75

    iget-object v0, v5, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-object v1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_43

    invoke-virtual {v0}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object v6

    iput-object v1, v6, Landroidx/fragment/app/c$d;->k:Landroid/view/View;

    invoke-static {v4}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v4

    if-eqz v4, :cond_43

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "requestFocus: Saved focused view "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_43
    iget-object v1, p0, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->M()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_56

    invoke-virtual {v5}, Landroidx/fragment/app/f;->b()V

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_56
    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v2

    cmpg-float v2, v2, v3

    if-nez v2, :cond_68

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_68

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_68
    iget-object v0, v0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v0, :cond_6f

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_71

    :cond_6f
    iget v0, v0, Landroidx/fragment/app/c$d;->j:F

    :goto_71
    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    return-void

    :cond_75
    sget-object v1, Landroidx/fragment/app/h$c$a;->c:Landroidx/fragment/app/h$c$a;

    if-ne v0, v1, :cond_ab

    iget-object v0, v5, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->M()Landroid/view/View;

    move-result-object v1

    invoke-static {v4}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v4

    if-eqz v4, :cond_a8

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Clearing focus "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " on view "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a8
    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    :cond_ab
    :goto_ab
    return-void
.end method

###### Class androidx.fragment.app.h.c (androidx.fragment.app.h$c)
.class public Landroidx/fragment/app/h$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/fragment/app/h$c$a;,
        Landroidx/fragment/app/h$c$b;
    }
.end annotation


# instance fields
.field public a:Landroidx/fragment/app/h$c$b;

.field public b:Landroidx/fragment/app/h$c$a;

.field public final c:Landroidx/fragment/app/c;

.field public final d:Ljava/util/ArrayList;

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Z

.field public final j:Ljava/util/ArrayList;

.field public final k:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;Landroidx/fragment/app/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    iput-object p2, p0, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    iput-object p3, p0, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/h$c;->d:Ljava/util/ArrayList;

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/h$c;->i:Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/h$c;->j:Ljava/util/ArrayList;

    iput-object p1, p0, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/ViewGroup;)V
    .registers 6

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/h$c;->h:Z

    iget-boolean v0, p0, Landroidx/fragment/app/h$c;->e:Z

    if-eqz v0, :cond_8

    goto :goto_39

    :cond_8
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/h$c;->e:Z

    iget-object v1, p0, Landroidx/fragment/app/h$c;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {p0}, Landroidx/fragment/app/h$c;->b()V

    return-void

    :cond_17
    iget-object v1, p0, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/h$a;

    iget-boolean v3, v2, Landroidx/fragment/app/h$a;->b:Z

    if-nez v3, :cond_36

    invoke-virtual {v2, p1}, Landroidx/fragment/app/h$a;->a(Landroid/view/ViewGroup;)V

    :cond_36
    iput-boolean v0, v2, Landroidx/fragment/app/h$a;->b:Z

    goto :goto_23

    :cond_39
    :goto_39
    return-void
.end method

.method public b()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/h$c;->h:Z

    iget-boolean v1, p0, Landroidx/fragment/app/h$c;->f:Z

    if-eqz v1, :cond_8

    goto :goto_3e

    :cond_8
    const/4 v1, 0x2

    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_27

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SpecialEffectsController: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " has called complete."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FragmentManager"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/fragment/app/h$c;->f:Z

    iget-object v1, p0, Landroidx/fragment/app/h$c;->d:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_30
    if-ge v0, v2, :cond_3e

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    check-cast v3, Ljava/lang/Runnable;

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    goto :goto_30

    :cond_3e
    :goto_3e
    return-void
.end method

.method public final c(Landroidx/fragment/app/h$a;)V
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/h$c;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_11

    invoke-virtual {p0}, Landroidx/fragment/app/h$c;->b()V

    :cond_11
    return-void
.end method

.method public final d(Landroidx/fragment/app/h$c$b;Landroidx/fragment/app/h$c$a;)V
    .registers 9

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    const-string v0, " mFinalState = "

    iget-object v1, p0, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    const-string v2, "SpecialEffectsController: For fragment "

    const-string v3, "FragmentManager"

    sget-object v4, Landroidx/fragment/app/h$c$b;->a:Landroidx/fragment/app/h$c$b;

    const/4 v5, 0x2

    if-eqz p2, :cond_80

    const/4 p1, 0x1

    if-eq p2, p1, :cond_4d

    if-eq p2, v5, :cond_18

    goto/16 :goto_b0

    :cond_18
    invoke-static {v5}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p2

    if-eqz p2, :cond_44

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " -> REMOVED. mLifecycleImpact  = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " to REMOVING."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_44
    iput-object v4, p0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    sget-object p2, Landroidx/fragment/app/h$c$a;->c:Landroidx/fragment/app/h$c$a;

    iput-object p2, p0, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    iput-boolean p1, p0, Landroidx/fragment/app/h$c;->i:Z

    return-void

    :cond_4d
    iget-object p2, p0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    if-ne p2, v4, :cond_b0

    invoke-static {v5}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p2

    if-eqz p2, :cond_75

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " mFinalState = REMOVED -> VISIBLE. mLifecycleImpact = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " to ADDING."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_75
    sget-object p2, Landroidx/fragment/app/h$c$b;->b:Landroidx/fragment/app/h$c$b;

    iput-object p2, p0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    sget-object p2, Landroidx/fragment/app/h$c$a;->b:Landroidx/fragment/app/h$c$a;

    iput-object p2, p0, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    iput-boolean p1, p0, Landroidx/fragment/app/h$c;->i:Z

    return-void

    :cond_80
    iget-object p2, p0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    if-eq p2, v4, :cond_b0

    invoke-static {v5}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p2

    if-eqz p2, :cond_ae

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v0, 0x2e

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_ae
    iput-object p1, p0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    :cond_b0
    :goto_b0
    return-void
.end method

.method public e()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/h$c;->h:Z

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Operation {"

    const-string v2, "} {finalState = "

    invoke-static {v1, v0, v2}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " lifecycleImpact = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/fragment/app/h$c;->b:Landroidx/fragment/app/h$c$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " fragment = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class androidx.fragment.app.h.c.a (androidx.fragment.app.h$c$a)
.class public final enum Landroidx/fragment/app/h$c$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroidx/fragment/app/h$c$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Landroidx/fragment/app/h$c$a;

.field public static final enum b:Landroidx/fragment/app/h$c$a;

.field public static final enum c:Landroidx/fragment/app/h$c$a;

.field public static final synthetic d:[Landroidx/fragment/app/h$c$a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Landroidx/fragment/app/h$c$a;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroidx/fragment/app/h$c$a;->a:Landroidx/fragment/app/h$c$a;

    new-instance v1, Landroidx/fragment/app/h$c$a;

    const-string v3, "ADDING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Landroidx/fragment/app/h$c$a;->b:Landroidx/fragment/app/h$c$a;

    new-instance v3, Landroidx/fragment/app/h$c$a;

    const-string v5, "REMOVING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Landroidx/fragment/app/h$c$a;->c:Landroidx/fragment/app/h$c$a;

    const/4 v5, 0x3

    new-array v5, v5, [Landroidx/fragment/app/h$c$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Landroidx/fragment/app/h$c$a;->d:[Landroidx/fragment/app/h$c$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/fragment/app/h$c$a;
    .registers 2

    const-class v0, Landroidx/fragment/app/h$c$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroidx/fragment/app/h$c$a;

    return-object p0
.end method

.method public static values()[Landroidx/fragment/app/h$c$a;
    .registers 1

    sget-object v0, Landroidx/fragment/app/h$c$a;->d:[Landroidx/fragment/app/h$c$a;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/fragment/app/h$c$a;

    return-object v0
.end method

###### Class androidx.fragment.app.h.c.b (androidx.fragment.app.h$c$b)
.class public final enum Landroidx/fragment/app/h$c$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroidx/fragment/app/h$c$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Landroidx/fragment/app/h$c$b;

.field public static final enum b:Landroidx/fragment/app/h$c$b;

.field public static final enum c:Landroidx/fragment/app/h$c$b;

.field public static final enum d:Landroidx/fragment/app/h$c$b;

.field public static final synthetic e:[Landroidx/fragment/app/h$c$b;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Landroidx/fragment/app/h$c$b;

    const-string v1, "REMOVED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroidx/fragment/app/h$c$b;->a:Landroidx/fragment/app/h$c$b;

    new-instance v1, Landroidx/fragment/app/h$c$b;

    const-string v3, "VISIBLE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Landroidx/fragment/app/h$c$b;->b:Landroidx/fragment/app/h$c$b;

    new-instance v3, Landroidx/fragment/app/h$c$b;

    const-string v5, "GONE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Landroidx/fragment/app/h$c$b;->c:Landroidx/fragment/app/h$c$b;

    new-instance v5, Landroidx/fragment/app/h$c$b;

    const-string v7, "INVISIBLE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Landroidx/fragment/app/h$c$b;->d:Landroidx/fragment/app/h$c$b;

    const/4 v7, 0x4

    new-array v7, v7, [Landroidx/fragment/app/h$c$b;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Landroidx/fragment/app/h$c$b;->e:[Landroidx/fragment/app/h$c$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/fragment/app/h$c$b;
    .registers 2

    const-class v0, Landroidx/fragment/app/h$c$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroidx/fragment/app/h$c$b;

    return-object p0
.end method

.method public static values()[Landroidx/fragment/app/h$c$b;
    .registers 1

    sget-object v0, Landroidx/fragment/app/h$c$b;->e:[Landroidx/fragment/app/h$c$b;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/fragment/app/h$c$b;

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/view/ViewGroup;Landroid/view/View;)V
    .registers 9

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const-string v2, "FragmentManager"

    const/4 v3, 0x2

    if-eqz v0, :cond_a3

    const/4 v4, 0x1

    const-string v5, "SpecialEffectsController: Setting view "

    if-eq v0, v4, :cond_55

    if-eq v0, v3, :cond_35

    const/4 p1, 0x3

    if-eq v0, p1, :cond_16

    goto/16 :goto_d2

    :cond_16
    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_30

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " to INVISIBLE"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_30
    const/4 p1, 0x4

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_35
    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_4f

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " to GONE"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4f
    const/16 p1, 0x8

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_55
    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_6f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " to VISIBLE"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6f
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v4, v0, Landroid/view/ViewGroup;

    if-eqz v4, :cond_7a

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    :cond_7a
    if-nez v1, :cond_9e

    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_9b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SpecialEffectsController: Adding view "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to Container "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9b
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_9e
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_a3
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_ae

    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    :cond_ae
    if-eqz v1, :cond_d2

    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_cf

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "SpecialEffectsController: Removing view "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " from container "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_cf
    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_d2
    :goto_d2
    return-void
.end method

###### Class androidx.fragment.app.h.d (androidx.fragment.app.h$d)
.class public final synthetic Landroidx/fragment/app/h$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "d"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Landroidx/fragment/app/h$c$a;->values()[Landroidx/fragment/app/h$c$a;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_9
    aput v1, v0, v2
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_b} :catch_b

    :catch_b
    sput-object v0, Landroidx/fragment/app/h$d;->a:[I

    return-void
.end method
