###### Class m7.b (m7.b)
.class public final Lm7/b;
.super Ljava/lang/Object;

# interfaces
.implements Lk7/d$b;
.implements Lj7/h;


# static fields
.field public static final h:Lo7/b;


# instance fields
.field public final a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

.field public final b:Lj7/g;

.field public final c:Ljava/util/HashMap;

.field public final d:Ljava/util/HashSet;

.field public final e:Lbg/g;

.field public f:Lk7/d$b;

.field public g:Lk7/d;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "UIMediaController"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lm7/b;->h:Lo7/b;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V
    .registers 3
    .param p1    # Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lm7/b;->c:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lm7/b;->d:Ljava/util/HashSet;

    new-instance v0, Lbg/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lm7/b;->e:Lbg/g;

    iput-object p1, p0, Lm7/b;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-static {p1}, Lj7/b;->d(Landroid/content/Context;)Lj7/b;

    move-result-object p1

    sget-object v0, Lcom/google/android/gms/internal/cast/c2;->q:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Lj7/b;->b()Lj7/g;

    move-result-object p1

    goto :goto_2b

    :cond_2a
    const/4 p1, 0x0

    :goto_2b
    iput-object p1, p0, Lm7/b;->b:Lj7/g;

    if-eqz p1, :cond_39

    invoke-virtual {p1, p0}, Lj7/g;->a(Lj7/h;)V

    invoke-virtual {p1}, Lj7/g;->c()Lj7/c;

    move-result-object p1

    invoke-virtual {p0, p1}, Lm7/b;->r(Lj7/f;)V

    :cond_39
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    invoke-virtual {p0}, Lm7/b;->t()V

    iget-object v0, p0, Lm7/b;->f:Lk7/d$b;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lk7/d$b;->a()V

    :cond_a
    return-void
.end method

.method public final b()V
    .registers 2

    invoke-virtual {p0}, Lm7/b;->t()V

    iget-object v0, p0, Lm7/b;->f:Lk7/d$b;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lk7/d$b;->b()V

    :cond_a
    return-void
.end method

.method public final bridge synthetic c(Lj7/f;)V
    .registers 2
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    check-cast p1, Lj7/c;

    return-void
.end method

.method public final d()V
    .registers 2

    invoke-virtual {p0}, Lm7/b;->t()V

    iget-object v0, p0, Lm7/b;->f:Lk7/d$b;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lk7/d$b;->d()V

    :cond_a
    return-void
.end method

.method public final e()V
    .registers 4

    iget-object v0, p0, Lm7/b;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm7/a;

    invoke-virtual {v2}, Lm7/a;->c()V

    goto :goto_1a

    :cond_2a
    iget-object v0, p0, Lm7/b;->f:Lk7/d$b;

    if-eqz v0, :cond_31

    invoke-interface {v0}, Lk7/d$b;->e()V

    :cond_31
    return-void
.end method

.method public final bridge synthetic f(Lj7/f;I)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    check-cast p1, Lj7/c;

    return-void
.end method

.method public final g(Lj7/f;I)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    check-cast p1, Lj7/c;

    invoke-virtual {p0}, Lm7/b;->q()V

    return-void
.end method

.method public final h(Lj7/f;Ljava/lang/String;)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    check-cast p1, Lj7/c;

    invoke-virtual {p0, p1}, Lm7/b;->r(Lj7/f;)V

    return-void
.end method

.method public final i(Lj7/f;I)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    check-cast p1, Lj7/c;

    invoke-virtual {p0}, Lm7/b;->q()V

    return-void
.end method

.method public final j(Lj7/f;Z)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    check-cast p1, Lj7/c;

    invoke-virtual {p0, p1}, Lm7/b;->r(Lj7/f;)V

    return-void
.end method

.method public final bridge synthetic k(Lj7/f;)V
    .registers 2
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    check-cast p1, Lj7/c;

    return-void
.end method

.method public final l()V
    .registers 2

    invoke-virtual {p0}, Lm7/b;->t()V

    iget-object v0, p0, Lm7/b;->f:Lk7/d$b;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lk7/d$b;->l()V

    :cond_a
    return-void
.end method

.method public final m(Lj7/f;I)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    check-cast p1, Lj7/c;

    invoke-virtual {p0}, Lm7/b;->q()V

    return-void
.end method

.method public final n()V
    .registers 2

    invoke-virtual {p0}, Lm7/b;->t()V

    iget-object v0, p0, Lm7/b;->f:Lk7/d$b;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lk7/d$b;->n()V

    :cond_a
    return-void
.end method

.method public final bridge synthetic o(Lj7/f;Ljava/lang/String;)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    check-cast p1, Lj7/c;

    return-void
.end method

.method public final p()Lk7/d;
    .registers 2
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lm7/b;->g:Lk7/d;

    return-object v0
.end method

.method public final q()V
    .registers 6

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lm7/b;->g:Lk7/d;

    if-eqz v1, :cond_4c

    iget-object v1, p0, Lm7/b;->e:Lbg/g;

    const/4 v2, 0x0

    iput-object v2, v1, Lbg/g;->a:Ljava/lang/Object;

    iget-object v1, p0, Lm7/b;->c:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_28
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm7/a;

    invoke-virtual {v4}, Lm7/a;->e()V

    goto :goto_28

    :cond_38
    iget-object v1, p0, Lm7/b;->g:Lk7/d;

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v1, p0, Lm7/b;->g:Lk7/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, v1, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iput-object v2, p0, Lm7/b;->g:Lk7/d;

    :cond_4c
    return-void
.end method

.method public final r(Lj7/f;)V
    .registers 5

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lm7/b;->g:Lk7/d;

    if-eqz v1, :cond_a

    return-void

    :cond_a
    if-eqz p1, :cond_5d

    invoke-virtual {p1}, Lj7/f;->c()Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_5d

    :cond_13
    check-cast p1, Lj7/c;

    invoke-virtual {p1}, Lj7/c;->i()Lk7/d;

    move-result-object v1

    iput-object v1, p0, Lm7/b;->g:Lk7/d;

    if-eqz v1, :cond_5d

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, v1, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lm7/b;->e:Lbg/g;

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lj7/c;->i()Lk7/d;

    move-result-object v1

    iput-object v1, v0, Lbg/g;->a:Ljava/lang/Object;

    iget-object v0, p0, Lm7/b;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm7/a;

    invoke-virtual {v2, p1}, Lm7/a;->d(Lj7/c;)V

    goto :goto_4a

    :cond_5a
    invoke-virtual {p0}, Lm7/b;->t()V

    :cond_5d
    :goto_5d
    return-void
.end method

.method public final s(Landroid/view/View;Lm7/a;)V
    .registers 6

    iget-object v0, p0, Lm7/b;->b:Lj7/g;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v1, p0, Lm7/b;->c:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_17

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_17
    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p1, "Must be called from the main thread."

    invoke-static {p1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object p1, p0, Lm7/b;->g:Lk7/d;

    if-eqz p1, :cond_30

    invoke-virtual {v0}, Lj7/g;->c()Lj7/c;

    move-result-object p1

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {p2, p1}, Lm7/a;->d(Lj7/c;)V

    invoke-virtual {p0}, Lm7/b;->t()V

    :cond_30
    return-void
.end method

.method public final t()V
    .registers 4

    iget-object v0, p0, Lm7/b;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm7/a;

    invoke-virtual {v2}, Lm7/a;->b()V

    goto :goto_1a

    :cond_2a
    return-void
.end method
