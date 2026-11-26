###### Class ah.d5 (ah.d5)
.class public final Lah/d5;
.super Lah/p;


# instance fields
.field public final b:Ljh/j;

.field public c:Ljava/lang/Object;

.field public d:J

.field public final e:Ljava/util/concurrent/ConcurrentSkipListSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public f:Z

.field public volatile g:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public h:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Lah/p;-><init>()V

    new-instance v0, Ljh/j;

    const/4 v1, 0x0

    sget-object v2, Lng/j;->f:Lng/j;

    invoke-direct {v0, v1, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iput-object v0, p0, Lah/d5;->b:Ljh/j;

    sget-object v0, Ldc/u;->a:Ldc/u;

    iput-object v0, p0, Lah/d5;->c:Ljava/lang/Object;

    new-instance v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>()V

    iput-object v0, p0, Lah/d5;->e:Ljava/util/concurrent/ConcurrentSkipListSet;

    sget-object v0, Ldc/w;->a:Ldc/w;

    iput-object v0, p0, Lah/d5;->g:Ljava/util/Set;

    return-void
.end method

.method public static A(Lah/d5;Landroid/app/Activity;Ljh/j;I)V
    .registers 13

    and-int/lit8 v0, p3, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v6, 0x0

    goto :goto_9

    :cond_8
    const/4 v6, 0x1

    :goto_9
    and-int/lit8 p3, p3, 0x8

    if-eqz p3, :cond_f

    const/4 v8, 0x0

    goto :goto_10

    :cond_f
    const/4 v8, 0x1

    :goto_10
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lah/x4;

    move-object v4, p0

    move-object v7, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v8}, Lah/x4;-><init>(Lah/d5;Ljh/j;ZLandroid/app/Activity;Z)V

    iget-object p0, v5, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_31

    sget-object p0, Lah/x3;->a:Lcc/n;

    invoke-static {v1}, Lah/x3;->c(I)Z

    move-result p0

    if-eqz p0, :cond_31

    invoke-static {v1, v7, v3}, Lah/x3;->e(ILandroid/app/Activity;Lpc/a;)V

    return-void

    :cond_31
    invoke-virtual {v3}, Lah/x4;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static D(Lah/d5;Ljh/j;ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Integer;I)Ljava/util/List;
    .registers 11

    and-int/lit8 v0, p5, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p3, v1

    :cond_6
    and-int/lit8 v0, p5, 0x8

    if-eqz v0, :cond_b

    move-object p4, v1

    :cond_b
    and-int/lit8 p5, p5, 0x10

    const/4 v0, 0x0

    const/4 v2, 0x1

    if-eqz p5, :cond_13

    const/4 p5, 0x1

    goto :goto_14

    :cond_13
    const/4 p5, 0x0

    :goto_14
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lah/b4;

    invoke-direct {v3, p2, p0, p3, p4}, Lah/b4;-><init>(ZLah/d5;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Integer;)V

    new-instance p3, Lcc/n;

    invoke-direct {p3, v3}, Lcc/n;-><init>(Lpc/a;)V

    iget-object p4, p1, Ljh/j;->b:Lng/j;

    iget-object v3, p1, Ljh/j;->d:Lag/y;

    invoke-virtual {p4}, Ljava/lang/Enum;->ordinal()I

    move-result p4

    const/16 v4, 0x1f4

    packed-switch p4, :pswitch_data_1e8

    iget-object p0, p1, Ljh/j;->b:Lng/j;

    sget-object p2, Lng/j;->d:Lng/j;

    if-ne p0, p2, :cond_41

    sget-object p0, Lah/e2;->a:Lah/e2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lah/e2;->h:Lah/d5;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, p1}, Lah/d5;->n(Ljava/lang/String;Ljh/j;)Ljava/util/List;

    :cond_41
    if-eqz p5, :cond_4d

    new-instance p0, Ljh/c0;

    invoke-direct {p0}, Ljh/c0;-><init>()V

    invoke-virtual {p0, p1, v3}, Ljh/c0;->a(Ljh/j;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_4d
    return-object v3

    :pswitch_4e
    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    invoke-static {p0}, Ldc/s;->y0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    invoke-static {p0, v4}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p0

    return-object p0

    :pswitch_62
    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    new-instance p1, Lah/i5;

    invoke-direct {p1, v0}, Lah/i5;-><init>(I)V

    invoke-static {p0, p1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-static {p0, v4}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p0

    return-object p0

    :pswitch_7a
    iget-boolean p1, p0, Lah/d5;->f:Z

    if-eqz p1, :cond_83

    invoke-static {}, Lah/d5;->l()Ljh/j;

    move-result-object p1

    goto :goto_84

    :cond_83
    move-object p1, v1

    :goto_84
    iget-object p0, p0, Lah/d5;->c:Ljava/lang/Object;

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_92

    invoke-static {}, Lah/d5;->m()Ljh/j;

    move-result-object v1

    :cond_92
    invoke-static {}, Lah/d5;->g()Ljh/j;

    move-result-object p0

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const p3, 0x7f1300b4

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljh/j;->k(Ljava/lang/String;)V

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-static {}, Lah/d5;->j()Ljh/j;

    move-result-object p2

    invoke-static {}, Lah/d5;->i()Ljh/j;

    move-result-object p3

    const/4 p4, 0x5

    new-array p4, p4, [Ljh/j;

    aput-object p1, p4, v0

    aput-object v1, p4, v2

    const/4 p1, 0x2

    aput-object p0, p4, p1

    const/4 p0, 0x3

    aput-object p2, p4, p0

    const/4 p0, 0x4

    aput-object p3, p4, p0

    invoke-static {p4}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :pswitch_c5
    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    new-instance p1, Ldc/r;

    invoke-direct {p1, p0}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance p0, Lah/c4;

    invoke-direct {p0, v0}, Lah/c4;-><init>(I)V

    invoke-static {p1, p0}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object p0

    new-instance p1, Lah/d4;

    invoke-direct {p1, v0}, Lah/d4;-><init>(I)V

    invoke-static {p0, p1}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object p0

    new-instance p1, Lah/h5;

    invoke-direct {p1, v0}, Lah/h5;-><init>(I)V

    invoke-static {p0}, Lwc/q;->G(Lwc/h;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-static {p0, p1}, Ldc/p;->S(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_fd

    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0

    :cond_fd
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_10c

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_10c
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_114
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_122

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_114

    :cond_122
    return-object p2

    :pswitch_123
    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    new-instance p2, Ldc/r;

    invoke-direct {p2, p1}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance p1, Lah/e4;

    invoke-direct {p1, p0, v0}, Lah/e4;-><init>(Ljava/lang/Object;I)V

    invoke-static {p2, p1}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object p0

    invoke-static {p0}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :pswitch_13e
    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    new-instance p1, Lah/g5;

    invoke-direct {p1, v0}, Lah/g5;-><init>(I)V

    invoke-static {p0, p1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :pswitch_150
    sget-object p0, Lah/e2;->a:Lah/e2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lah/e2;->h:Lah/d5;

    invoke-virtual {p0}, Lah/d5;->t()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_166
    :goto_166
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljh/j;

    if-eqz p2, :cond_181

    iget-object v3, v3, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Lfg/c;->n()Z

    move-result v3

    if-nez v3, :cond_17f

    const/4 v3, 0x1

    goto :goto_187

    :cond_17f
    const/4 v3, 0x0

    goto :goto_187

    :cond_181
    iget-object v3, v3, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Lfg/c;->n()Z

    move-result v3

    :goto_187
    if-eqz v3, :cond_166

    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_166

    :cond_18d
    if-eqz p2, :cond_1da

    new-instance p0, Ljava/util/HashSet;

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-direct {p0, p2}, Ljava/util/HashSet;-><init>(I)V

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_19c
    if-ge v0, p2, :cond_1ae

    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Ljh/j;

    iget-object v1, v1, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_19c

    :cond_1ae
    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    check-cast p2, Ljava/lang/Iterable;

    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1bf
    :goto_1bf
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1da

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    check-cast v0, Ljh/j;

    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1bf

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1bf

    :cond_1da
    if-eqz p5, :cond_1e6

    new-instance p0, Ljh/c0;

    invoke-direct {p0}, Ljh/c0;-><init>()V

    invoke-virtual {p0, p1, p4}, Ljh/c0;->a(Ljh/j;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1e6
    return-object p4

    nop

    :pswitch_data_1e8
    .packed-switch 0x4
        :pswitch_150
        :pswitch_13e
        :pswitch_123
        :pswitch_c5
        :pswitch_7a
        :pswitch_62
        :pswitch_4e
    .end packed-switch
.end method

.method public static g()Ljh/j;
    .registers 4

    new-instance v0, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    iget-object v1, v1, Lah/d5;->b:Ljh/j;

    sget-object v2, Lng/j;->i:Lng/j;

    invoke-direct {v0, v1, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1300bd

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static h()Ljh/j;
    .registers 4

    new-instance v0, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    iget-object v1, v1, Lah/d5;->b:Ljh/j;

    sget-object v2, Lng/j;->l:Lng/j;

    invoke-direct {v0, v1, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13017c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static i()Ljh/j;
    .registers 3

    new-instance v0, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    iget-object v1, v1, Lah/d5;->b:Ljh/j;

    sget-object v2, Lng/j;->n:Lng/j;

    invoke-direct {v0, v1, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130455

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljh/j;->k(Ljava/lang/String;)V

    return-object v0
.end method

.method public static j()Ljh/j;
    .registers 3

    new-instance v0, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    iget-object v1, v1, Lah/d5;->b:Ljh/j;

    sget-object v2, Lng/j;->m:Lng/j;

    invoke-direct {v0, v1, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1302c4

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljh/j;->k(Ljava/lang/String;)V

    return-object v0
.end method

.method public static k()Ljh/j;
    .registers 4

    new-instance v0, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    iget-object v1, v1, Lah/d5;->b:Ljh/j;

    sget-object v2, Lng/j;->j:Lng/j;

    invoke-direct {v0, v1, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1300b3

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static l()Ljh/j;
    .registers 4

    new-instance v0, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    iget-object v1, v1, Lah/d5;->b:Ljh/j;

    sget-object v2, Lng/j;->k:Lng/j;

    invoke-direct {v0, v1, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1300bf

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static m()Ljh/j;
    .registers 4

    new-instance v0, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    iget-object v1, v1, Lah/d5;->b:Ljh/j;

    sget-object v2, Lng/j;->h:Lng/j;

    invoke-direct {v0, v1, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1300ad

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static n(Ljava/lang/String;Ljh/j;)Ljava/util/List;
    .registers 6

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget v0, p1, Ljh/j;->e:I

    const/4 v1, 0x7

    const/4 v2, 0x0

    if-nez v0, :cond_14

    sget-object v0, Ljh/b;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lah/d5$a;

    invoke-direct {v0, p0, v1}, Lah/d5$a;-><init>(Ljava/lang/String;I)V

    invoke-static {p1, v0, v2}, Ljh/b$a;->b(Ljh/j;Lah/d5$a;Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    goto :goto_2c

    :cond_14
    const/4 v3, 0x1

    invoke-static {v0, v3}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v0

    if-nez v0, :cond_1e

    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0

    :cond_1e
    iget-object v0, v0, Log/a0$a;->j:Log/m;

    if-eqz v0, :cond_23

    move-object v2, v0

    :cond_23
    new-instance v0, Lah/d5$a;

    invoke-direct {v0, p0, v1}, Lah/d5$a;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v2, p1, v0}, Log/m;->G(Ljh/j;Lah/d5$a;)Ljava/util/List;

    move-result-object p0

    :goto_2c
    invoke-static {p0}, Ljh/b0;->e(Ljava/util/List;)V

    invoke-static {p0}, Ljh/b0;->b(Ljava/util/List;)V

    iget-object v0, p1, Ljh/j;->d:Lag/y;

    move-object v1, p0

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Lag/y;->addAll(Ljava/util/Collection;)Z

    sget-object v0, Lng/j;->f:Lng/j;

    iput-object v0, p1, Ljh/j;->b:Lng/j;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_42
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljh/j;

    iput-object p1, v2, Ljh/j;->a:Ljh/j;

    goto :goto_42

    :cond_51
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0, v1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    :goto_56
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_72

    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljh/j;

    iget v2, p1, Ljh/j;->f:I

    iput v2, v1, Ljh/j;->f:I

    iget v2, p1, Ljh/j;->e:I

    iput v2, v1, Ljh/j;->e:I

    sget-object v2, Lcc/r;->a:Lcc/r;

    iget-object v1, v1, Ljh/j;->d:Lag/y;

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    goto :goto_56

    :cond_72
    return-object p0
.end method

.method public static p(Ljava/util/List;ZLpc/l;)V
    .registers 6

    new-instance v0, Ljava/util/LinkedList;

    check-cast p0, Ljava/util/Collection;

    invoke-direct {v0, p0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    :goto_7
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_24

    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljh/j;

    if-eqz p1, :cond_1b

    iget-object v1, p0, Ljh/j;->b:Lng/j;

    sget-object v2, Lng/j;->g:Lng/j;

    if-ne v1, v2, :cond_1e

    :cond_1b
    invoke-interface {p2, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1e
    iget-object p0, p0, Ljh/j;->d:Lag/y;

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    goto :goto_7

    :cond_24
    return-void
.end method

.method public static q(Lah/d5;ZLpc/l;)V
    .registers 4

    iget-object v0, p0, Lah/d5;->b:Ljh/j;

    iget-object v0, v0, Ljh/j;->d:Lag/y;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, p1, p2}, Lah/d5;->p(Ljava/util/List;ZLpc/l;)V

    return-void
.end method

.method public static r(Lah/d5;Lpc/l;I)Ljava/util/HashSet;
    .registers 10

    new-instance v2, Lah/s1;

    const/4 v0, 0x1

    invoke-direct {v2, v0}, Lah/s1;-><init>(I)V

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_10

    new-instance p1, Lah/s1;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lah/s1;-><init>(I)V

    :cond_10
    move-object v5, p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result p1

    const/4 p2, 0x0

    const/4 v6, 0x1

    if-eqz p1, :cond_3a

    sget-object p1, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_36

    :cond_2a
    sget-object p1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {p1, v6}, Lkg/g3;->l(Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_36
    if-nez p1, :cond_3a

    const/4 v1, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v1, 0x0

    :goto_3b
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Lah/t4;

    invoke-direct/range {v0 .. v5}, Lah/t4;-><init>(ZLah/s1;Ljava/util/HashMap;Ljava/util/HashMap;Lpc/l;)V

    invoke-static {p0, p2, v0}, Lah/d5;->q(Lah/d5;ZLpc/l;)V

    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v4}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_61
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljh/j;

    iget-object v1, v0, Ljh/j;->d:Lag/y;

    iget v2, v1, Lag/y;->b:I

    if-ne v2, v6, :cond_7b

    invoke-virtual {v1, p2}, Lag/y;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_61

    :cond_7b
    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_61

    :cond_7f
    return-object p0
.end method

.method public static w(Ljh/j;)Ljava/lang/String;
    .registers 3

    iget v0, p0, Ljh/j;->e:I

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    invoke-static {p0}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0, p0}, Log/m;->q(Ljh/j;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_10
    return-object v1

    :cond_11
    const/4 v0, 0x3

    invoke-static {v1, v1, p0, v0}, Lug/b;->a(Lng/e;Ljava/lang/Integer;Ljh/j;I)V

    iget-object p0, p0, Ljh/j;->j:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public final B(Ljava/lang/Boolean;)Ljava/util/ArrayList;
    .registers 18

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lah/e2;->h:Lah/d5;

    iget-object v2, v2, Lah/d5;->b:Ljh/j;

    iget-object v2, v2, Ljh/j;->d:Lag/y;

    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1d
    :goto_1d
    move-object v3, v2

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v4, :cond_f3

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget v4, v3, Ljh/j;->e:I

    if-eqz v4, :cond_3d

    array-length v8, v0

    if-nez v8, :cond_37

    goto :goto_3d

    :cond_37
    invoke-static {v4, v0}, Ldc/k;->s(I[I)Z

    move-result v4

    if-eqz v4, :cond_1d

    :cond_3d
    :goto_3d
    new-instance v4, Lkotlin/jvm/internal/a0;

    invoke-direct {v4}, Lkotlin/jvm/internal/a0;-><init>()V

    iget-object v8, v3, Ljh/j;->d:Lag/y;

    invoke-virtual {v8}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_48
    move-object v9, v8

    check-cast v9, Lag/y$a;

    invoke-virtual {v9}, Lag/y$a;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_ae

    invoke-virtual {v9}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Ljh/j;

    iget-object v11, v10, Ljh/j;->c:Lfg/c;

    iget-object v11, v11, Lfg/c;->a:Ljava/lang/String;

    sget-object v12, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v13, "vod-video"

    invoke-virtual {v12, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_99

    const v12, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_99

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/String;->charAt(I)C

    move-result v14

    invoke-static {v14}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v15

    if-eqz v15, :cond_91

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v15

    invoke-static {v14, v15}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    goto :goto_95

    :cond_91
    invoke-static {v14}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v14

    :goto_95
    invoke-static {v13, v14, v12, v5}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    :cond_99
    invoke-static {v11, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_ad

    const-string v11, "_bt"

    invoke-virtual {v10, v11}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "root_vod"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_48

    :cond_ad
    move-object v6, v9

    :cond_ae
    iput-object v6, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-static {v3}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v3

    if-eqz v3, :cond_c0

    iget-object v5, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v5, Ljh/j;

    invoke-virtual {v3, v5}, Log/m;->u(Ljh/j;)Ljh/j;

    move-result-object v3

    iput-object v3, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_c0
    iget-object v3, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v3, Ljh/j;

    if-eqz v3, :cond_ec

    iget-object v3, v3, Ljh/j;->d:Lag/y;

    if-eqz v3, :cond_ec

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d3
    move-object v5, v3

    check-cast v5, Lag/y$a;

    invoke-virtual {v5}, Lag/y$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ee

    invoke-virtual {v5}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljh/j;

    iget v6, v6, Ljh/j;->q:I

    if-eqz v6, :cond_e8

    goto :goto_d3

    :cond_e8
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d3

    :cond_ec
    sget-object v4, Ldc/u;->a:Ldc/u;

    :cond_ee
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_1d

    :cond_f3
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->j()Z

    move-result v0

    if-eqz v0, :cond_116

    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v0, :cond_107

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_113

    :cond_107
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v0, v5}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_113
    if-nez v0, :cond_116

    goto :goto_13e

    :cond_116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_120
    :goto_120
    if-ge v3, v2, :cond_139

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    move-object v8, v4

    check-cast v8, Ljh/j;

    iget-object v8, v8, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v8, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_120

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_120

    :cond_139
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_13e
    if-eqz p1, :cond_145

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_174

    :cond_145
    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_157

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_157

    goto :goto_173

    :cond_157
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_173

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    iget-object v2, v2, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_16c

    goto :goto_16d

    :cond_16c
    move-object v2, v6

    :goto_16d
    instance-of v2, v2, Lvg/m0;

    if-eqz v2, :cond_15b

    const/4 v0, 0x1

    goto :goto_174

    :cond_173
    :goto_173
    const/4 v0, 0x0

    :goto_174
    move-object/from16 v2, p0

    if-nez v0, :cond_185

    iget-object v3, v2, Lah/d5;->g:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_185

    invoke-static {}, Lah/d5;->k()Ljh/j;

    move-result-object v3

    goto :goto_186

    :cond_185
    move-object v3, v6

    :goto_186
    if-nez v0, :cond_18c

    invoke-static {}, Lah/d5;->h()Ljh/j;

    move-result-object v6

    :cond_18c
    const/4 v0, 0x2

    new-array v0, v0, [Ljh/j;

    aput-object v3, v0, v7

    aput-object v6, v0, v5

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v3, Lah/l0;

    invoke-direct {v3, v5}, Lah/l0;-><init>(I)V

    invoke-static {v1, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1, v0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public final C(Ljava/lang/Boolean;)Ljava/util/ArrayList;
    .registers 18

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lah/e2;->h:Lah/d5;

    iget-object v2, v2, Lah/d5;->b:Ljh/j;

    iget-object v2, v2, Ljh/j;->d:Lag/y;

    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1d
    :goto_1d
    move-object v3, v2

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v4, :cond_f3

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget v4, v3, Ljh/j;->e:I

    if-eqz v4, :cond_3d

    array-length v8, v0

    if-nez v8, :cond_37

    goto :goto_3d

    :cond_37
    invoke-static {v4, v0}, Ldc/k;->s(I[I)Z

    move-result v4

    if-eqz v4, :cond_1d

    :cond_3d
    :goto_3d
    new-instance v4, Lkotlin/jvm/internal/a0;

    invoke-direct {v4}, Lkotlin/jvm/internal/a0;-><init>()V

    iget-object v8, v3, Ljh/j;->d:Lag/y;

    invoke-virtual {v8}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_48
    move-object v9, v8

    check-cast v9, Lag/y$a;

    invoke-virtual {v9}, Lag/y$a;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_ae

    invoke-virtual {v9}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Ljh/j;

    iget-object v11, v10, Ljh/j;->c:Lfg/c;

    iget-object v11, v11, Lfg/c;->a:Ljava/lang/String;

    sget-object v12, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v13, "vod-series"

    invoke-virtual {v12, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_99

    const v12, 0x7f130528

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_99

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/String;->charAt(I)C

    move-result v14

    invoke-static {v14}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v15

    if-eqz v15, :cond_91

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v15

    invoke-static {v14, v15}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    goto :goto_95

    :cond_91
    invoke-static {v14}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v14

    :goto_95
    invoke-static {v13, v14, v12, v5}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    :cond_99
    invoke-static {v11, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_ad

    const-string v11, "_bt"

    invoke-virtual {v10, v11}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "root_series"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_48

    :cond_ad
    move-object v6, v9

    :cond_ae
    iput-object v6, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-static {v3}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v3

    if-eqz v3, :cond_c0

    iget-object v5, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v5, Ljh/j;

    invoke-virtual {v3, v5}, Log/m;->v(Ljh/j;)Ljh/j;

    move-result-object v3

    iput-object v3, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_c0
    iget-object v3, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v3, Ljh/j;

    if-eqz v3, :cond_ec

    iget-object v3, v3, Ljh/j;->d:Lag/y;

    if-eqz v3, :cond_ec

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d3
    move-object v5, v3

    check-cast v5, Lag/y$a;

    invoke-virtual {v5}, Lag/y$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ee

    invoke-virtual {v5}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljh/j;

    iget v6, v6, Ljh/j;->q:I

    if-eqz v6, :cond_e8

    goto :goto_d3

    :cond_e8
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d3

    :cond_ec
    sget-object v4, Ldc/u;->a:Ldc/u;

    :cond_ee
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_1d

    :cond_f3
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->j()Z

    move-result v0

    if-eqz v0, :cond_116

    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v0, :cond_107

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_113

    :cond_107
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v0, v5}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_113
    if-nez v0, :cond_116

    goto :goto_13e

    :cond_116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_120
    :goto_120
    if-ge v3, v2, :cond_139

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    move-object v8, v4

    check-cast v8, Ljh/j;

    iget-object v8, v8, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v8, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_120

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_120

    :cond_139
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_13e
    if-eqz p1, :cond_145

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_174

    :cond_145
    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_157

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_157

    goto :goto_173

    :cond_157
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_173

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    iget-object v2, v2, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_16c

    goto :goto_16d

    :cond_16c
    move-object v2, v6

    :goto_16d
    instance-of v2, v2, Lvg/m0;

    if-eqz v2, :cond_15b

    const/4 v0, 0x1

    goto :goto_174

    :cond_173
    :goto_173
    const/4 v0, 0x0

    :goto_174
    move-object/from16 v2, p0

    if-nez v0, :cond_185

    iget-object v3, v2, Lah/d5;->g:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_185

    invoke-static {}, Lah/d5;->k()Ljh/j;

    move-result-object v3

    goto :goto_186

    :cond_185
    move-object v3, v6

    :goto_186
    if-nez v0, :cond_18c

    invoke-static {}, Lah/d5;->h()Ljh/j;

    move-result-object v6

    :cond_18c
    const/4 v0, 0x2

    new-array v0, v0, [Ljh/j;

    aput-object v3, v0, v7

    aput-object v6, v0, v5

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v3, Lah/f5;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static {v1, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1, v0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public final E(Lah/d5$a;Log/a0$a;Z)V
    .registers 7

    sget-object v0, Log/a0;->c:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_15

    :cond_9
    iget-object v0, p2, Log/a0$a;->j:Log/m;

    if-eqz v0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    invoke-virtual {v0}, Log/m;->M()Z

    move-result v0

    if-eqz v0, :cond_16

    :goto_15
    return-void

    :cond_16
    sget v0, Ljg/a;->b:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_28

    if-nez p3, :cond_28

    sget-object v0, Lkg/g3;->V2:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_39

    :cond_28
    sget v0, Ljg/a;->b:I

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_33

    sget v0, Ljg/a;->b:I

    const/4 v1, 0x4

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_39

    :cond_33
    invoke-virtual {p2}, Log/a0$a;->c()Z

    move-result v0

    if-eqz v0, :cond_44

    :cond_39
    :goto_39
    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/p4;

    invoke-direct {v1, p1, p0, p2, p3}, Lah/p4;-><init>(Lah/d5$a;Lah/d5;Log/a0$a;Z)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void

    :cond_44
    sget-object v0, Lah/e2;->a:Lah/e2;

    const/16 v1, 0x9c4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lah/q4;

    invoke-direct {v2, p1, p0, p2, p3}, Lah/q4;-><init>(Lah/d5$a;Lah/d5;Log/a0$a;Z)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    return-void
.end method

.method public final F()V
    .registers 10

    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    iget v2, v2, Log/a0$a;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_27
    sget-object v0, Lcg/l;->v:Lcg/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v0

    if-nez v0, :cond_39

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_a9

    :cond_39
    iget-object v0, v0, Lcg/w;->d:Lcg/r;

    check-cast v0, Lcg/s;

    if-eqz v0, :cond_a4

    iget-object v0, v0, Lcg/s;->b:[B

    if-nez v0, :cond_44

    goto :goto_a4

    :cond_44
    :try_start_44
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_4e} :catch_8b

    :try_start_4e
    invoke-static {v4}, Loe/g;->b(Ljava/io/InputStream;)Loe/m;

    move-result-object v0
    :try_end_52
    .catchall {:try_start_4e .. :try_end_52} :catchall_94

    :try_start_52
    new-instance v5, Lag/m;

    invoke-direct {v5, v0}, Lag/m;-><init>(Loe/m;)V

    new-instance v6, Lkotlin/jvm/internal/y;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    const/4 v7, -0x1

    iput v7, v6, Lkotlin/jvm/internal/y;->a:I

    invoke-virtual {v0}, Loe/m;->d()Loe/b;

    move-result-object v7

    sget-object v8, Loe/b;->h:Loe/b;

    if-ne v7, v8, :cond_70

    invoke-virtual {v0}, Loe/m;->u()Z

    invoke-virtual {v0}, Loe/m;->v()B

    move-result v7

    iput v7, v6, Lkotlin/jvm/internal/y;->a:I

    :cond_70
    new-instance v7, Lah/z4;

    const/4 v8, 0x1

    invoke-direct {v7, v8, v5, v6}, Lah/z4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v7}, Lag/m;->a(Lpc/a;)Ljava/util/ArrayList;

    move-result-object v5

    if-eqz v5, :cond_7f

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_7f
    .catchall {:try_start_52 .. :try_end_7f} :catchall_8d

    :cond_7f
    :try_start_7f
    invoke-virtual {v0}, Loe/m;->close()V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_94

    :try_start_82
    invoke-virtual {v4}, Ljava/io/ByteArrayInputStream;->close()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_8a} :catch_8b

    goto :goto_a9

    :catch_8b
    move-exception v0

    goto :goto_9b

    :catchall_8d
    move-exception v3

    :try_start_8e
    throw v3
    :try_end_8f
    .catchall {:try_start_8e .. :try_end_8f} :catchall_8f

    :catchall_8f
    move-exception v5

    :try_start_90
    invoke-static {v0, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_94

    :catchall_94
    move-exception v0

    :try_start_95
    throw v0
    :try_end_96
    .catchall {:try_start_95 .. :try_end_96} :catchall_96

    :catchall_96
    move-exception v3

    :try_start_97
    invoke-static {v4, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_9b} :catch_8b

    :goto_9b
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_a9

    :cond_a4
    :goto_a4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_a9
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_b3
    :goto_b3
    if-ge v4, v3, :cond_d0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    move-object v6, v5

    check-cast v6, Ljh/e0;

    iget v6, v6, Ljh/e0;->b:I

    if-eqz v6, :cond_cc

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b3

    :cond_cc
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b3

    :cond_d0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lah/d5;->c:Ljava/lang/Object;

    return-void
.end method

.method public final G(Ljh/j;)V
    .registers 5

    iget-object v0, p0, Lah/d5;->g:Ljava/util/Set;

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lah/d5;->g:Ljava/util/Set;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v0, p1}, Ldc/g0;->l(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object p1

    iput-object p1, p0, Lah/d5;->g:Ljava/util/Set;

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/i4;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_23
    return-void
.end method

.method public final H(Lpc/l;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Ljh/j;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedList;

    iget-object v1, p0, Lah/d5;->b:Ljh/j;

    iget-object v1, v1, Ljh/j;->d:Lag/y;

    invoke-direct {v0, v1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    :goto_9
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_36

    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljh/j;

    invoke-interface {p1, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_30

    iget-object v2, v1, Ljh/j;->a:Ljh/j;

    if-eqz v2, :cond_2c

    iget-object v2, v2, Ljh/j;->d:Lag/y;

    if-eqz v2, :cond_2c

    invoke-virtual {v2, v1}, Lag/y;->remove(Ljava/lang/Object;)Z

    :cond_2c
    const/4 v2, 0x0

    iput-object v2, v1, Ljh/j;->a:Ljh/j;

    goto :goto_9

    :cond_30
    iget-object v1, v1, Ljh/j;->d:Lag/y;

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    goto :goto_9

    :cond_36
    iget-object p1, p0, Lah/d5;->b:Ljh/j;

    iget-object p1, p1, Ljh/j;->d:Lag/y;

    invoke-virtual {p1}, Lag/y;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_55

    sget p1, Ljg/a;->b:I

    and-int/lit16 p1, p1, -0x81

    sget v0, Ljg/a;->b:I

    if-eq p1, v0, :cond_55

    sput p1, Ljg/a;->b:I

    sget-object p1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Lbg/d;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Lbg/d;-><init>(I)V

    invoke-static {p1}, Lah/d1;->b(Lpc/l;)V

    :cond_55
    return-void
.end method

.method public final I(Lpc/l;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Ljh/e0;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lah/d5;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljh/e0;

    invoke-interface {p1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_d

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_29
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_30

    return-void

    :cond_30
    iget-object p1, p0, Lah/d5;->c:Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne p1, v1, :cond_42

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_4f

    :cond_42
    iget-object p1, p0, Lah/d5;->c:Ljava/lang/Object;

    check-cast p1, Ljava/util/Collection;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    move-object p1, v1

    :goto_4f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lah/d5;->c:Ljava/lang/Object;

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/c1;

    const/4 v2, 0x6

    invoke-direct {v1, p1, v2}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public final J(Ljh/j;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v1, Ljh/j;->e:I

    if-nez v2, :cond_a

    goto/16 :goto_1b2

    :cond_a
    const/16 v2, 0xe

    const/4 v3, 0x0

    invoke-static {v1, v3, v3, v3, v2}, Lah/k5;->d(Ljh/j;Lfg/c;Lng/h;Ljava/lang/Integer;I)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v0, Lah/d5;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Iterable;

    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_27

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_27

    goto :goto_64

    :cond_27
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2b
    :goto_2b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_64

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljh/e0;

    iget-object v5, v4, Ljh/e0;->c:Ljava/lang/String;

    iget-object v6, v1, Ljh/j;->c:Lfg/c;

    iget-object v6, v6, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v5, v6}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2b

    iget v5, v4, Ljh/e0;->d:I

    iget-object v6, v1, Ljh/j;->c:Lfg/c;

    iget v7, v6, Lfg/c;->j:I

    if-ne v5, v7, :cond_2b

    iget v5, v4, Ljh/e0;->e:I

    iget v7, v6, Lfg/c;->k:I

    if-ne v5, v7, :cond_2b

    iget v5, v4, Ljh/e0;->f:I

    iget v7, v6, Lfg/c;->m:I

    if-ne v5, v7, :cond_2b

    iget-object v4, v4, Ljh/e0;->g:Ljava/lang/String;

    if-eqz v4, :cond_82

    iget-object v5, v6, Lfg/c;->l:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_82

    goto :goto_2b

    :cond_64
    :goto_64
    new-instance v5, Ljh/e0;

    iget v8, v1, Ljh/j;->f:I

    iget v9, v1, Ljh/j;->e:I

    iget-object v3, v1, Ljh/j;->c:Lfg/c;

    iget-object v6, v3, Lfg/c;->a:Ljava/lang/String;

    iget v10, v3, Lfg/c;->j:I

    iget v11, v3, Lfg/c;->k:I

    iget v12, v3, Lfg/c;->m:I

    iget-object v7, v3, Lfg/c;->l:Ljava/lang/String;

    iget-object v13, v1, Ljh/j;->j:Ljava/lang/String;

    iget-object v14, v1, Ljh/j;->m:Ljava/lang/String;

    iget-object v15, v3, Lfg/c;->p:Ljava/lang/String;

    invoke-direct/range {v5 .. v15}, Ljh/e0;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_82
    iget-object v3, v1, Ljh/j;->a:Ljh/j;

    const/4 v4, 0x0

    if-eqz v3, :cond_189

    iget-object v3, v3, Ljh/j;->d:Lag/y;

    if-eqz v3, :cond_189

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_94
    :goto_94
    move-object v6, v3

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e2

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljh/j;

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iget-object v8, v8, Lfg/c;->a:Ljava/lang/String;

    iget-object v9, v1, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v8, v9}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_b3

    goto :goto_94

    :cond_b3
    iget-object v7, v7, Ljh/j;->c:Lfg/c;

    iget v8, v7, Lfg/c;->j:I

    iget-object v9, v1, Ljh/j;->c:Lfg/c;

    iget v10, v9, Lfg/c;->j:I

    if-eq v8, v10, :cond_be

    goto :goto_94

    :cond_be
    iget v8, v7, Lfg/c;->k:I

    iget v10, v9, Lfg/c;->k:I

    if-ne v8, v10, :cond_cd

    iget v11, v7, Lfg/c;->m:I

    iget v12, v9, Lfg/c;->m:I

    add-int/lit8 v12, v12, 0x1

    if-ne v11, v12, :cond_cd

    goto :goto_de

    :cond_cd
    add-int/lit8 v10, v10, 0x1

    if-ne v8, v10, :cond_d2

    goto :goto_de

    :cond_d2
    iget-object v7, v7, Lfg/c;->l:Ljava/lang/String;

    if-eqz v7, :cond_94

    iget-object v8, v9, Lfg/c;->l:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_94

    :goto_de
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_94

    :cond_e2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :cond_ec
    :goto_ec
    if-ge v7, v6, :cond_14a

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    move-object v9, v8

    check-cast v9, Ljh/j;

    iget-object v10, v0, Lah/d5;->c:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Iterable;

    instance-of v11, v10, Ljava/util/Collection;

    if-eqz v11, :cond_109

    move-object v11, v10

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_109

    goto :goto_146

    :cond_109
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_10d
    :goto_10d
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_146

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljh/e0;

    iget-object v12, v11, Ljh/e0;->c:Ljava/lang/String;

    iget-object v13, v9, Ljh/j;->c:Lfg/c;

    iget-object v13, v13, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v12, v13}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_10d

    iget v12, v11, Ljh/e0;->d:I

    iget-object v13, v9, Ljh/j;->c:Lfg/c;

    iget v14, v13, Lfg/c;->j:I

    if-ne v12, v14, :cond_10d

    iget v12, v11, Ljh/e0;->e:I

    iget v14, v13, Lfg/c;->k:I

    if-ne v12, v14, :cond_10d

    iget v12, v11, Ljh/e0;->f:I

    iget v14, v13, Lfg/c;->m:I

    if-ne v12, v14, :cond_10d

    iget-object v11, v11, Ljh/e0;->g:Ljava/lang/String;

    if-eqz v11, :cond_ec

    iget-object v12, v13, Lfg/c;->l:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_ec

    goto :goto_10d

    :cond_146
    :goto_146
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ec

    :cond_14a
    const/4 v5, 0x3

    invoke-static {v3, v5}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_155
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_189

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljh/j;

    new-instance v6, Ljh/e0;

    iget v9, v5, Ljh/j;->f:I

    iget v10, v5, Ljh/j;->e:I

    iget-object v7, v5, Ljh/j;->c:Lfg/c;

    iget-object v8, v7, Lfg/c;->a:Ljava/lang/String;

    iget v11, v7, Lfg/c;->j:I

    iget v12, v7, Lfg/c;->k:I

    iget v13, v7, Lfg/c;->m:I

    iget-object v7, v7, Lfg/c;->l:Ljava/lang/String;

    iget-object v14, v5, Ljh/j;->j:Ljava/lang/String;

    iget-object v15, v5, Ljh/j;->m:Ljava/lang/String;

    iget-object v5, v1, Ljh/j;->c:Lfg/c;

    iget-object v5, v5, Lfg/c;->p:Ljava/lang/String;

    move-object/from16 v16, v8

    move-object v8, v7

    move-object/from16 v7, v16

    move-object/from16 v16, v5

    invoke-direct/range {v6 .. v16}, Ljh/e0;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_155

    :cond_189
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1b2

    iget-object v1, v0, Lah/d5;->c:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    rsub-int/lit8 v3, v3, 0x32

    invoke-static {v3, v1}, Ldc/s;->t0(ILjava/util/List;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v2, v4, v1}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lah/d5;->c:Ljava/lang/Object;

    sget-object v1, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/c1;

    const/4 v4, 0x6

    invoke-direct {v3, v2, v4}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_1b2
    :goto_1b2
    return-void
.end method

.method public final a()V
    .registers 9

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v6, v3

    mul-double v1, v1, v6

    double-to-long v2, v1

    new-instance v1, Lah/o;

    const/4 v4, 0x1

    invoke-direct {v1, p0, v4}, Lah/o;-><init>(Ljava/lang/Object;I)V

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lah/p;->b(Ljava/lang/Runnable;JJ)V

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    mul-double v3, v3, v6

    double-to-long v3, v3

    invoke-static {v2}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    new-instance v2, Lah/a5;

    const/4 v7, 0x0

    invoke-direct {v2, p0, v7}, Lah/a5;-><init>(Ljava/lang/Object;I)V

    new-instance v7, Lah/n;

    invoke-direct {v7, v1, v2, p0}, Lah/n;-><init>(ZLjava/lang/Runnable;Lah/p;)V

    move-wide v2, v3

    move-wide v4, v5

    move-object v1, v7

    invoke-virtual/range {v0 .. v5}, Lah/p;->b(Ljava/lang/Runnable;JJ)V

    return-void
.end method

.method public final c()V
    .registers 11

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v2, v2, v4

    double-to-long v6, v2

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v8

    new-instance v1, Lah/a5;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lah/a5;-><init>(Ljava/lang/Object;I)V

    new-instance v5, Lah/n;

    invoke-direct {v5, v0, v1, p0}, Lah/n;-><init>(ZLjava/lang/Runnable;Lah/p;)V

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lah/p;->b(Ljava/lang/Runnable;JJ)V

    return-void
.end method

.method public final e(Ljh/j;)V
    .registers 5

    iget-object v0, p0, Lah/d5;->g:Ljava/util/Set;

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lah/d5;->g:Ljava/util/Set;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v0, p1}, Ldc/g0;->m(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object p1

    iput-object p1, p0, Lah/d5;->g:Ljava/util/Set;

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/c1;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_23
    return-void
.end method

.method public final f(Z)Lah/d5$a;
    .registers 16

    new-instance v5, Lah/d5$a;

    const/16 v0, 0xf

    const/4 v6, 0x0

    invoke-direct {v5, v6, v0}, Lah/d5$a;-><init>(Ljava/lang/String;I)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    new-instance v2, Lah/v2;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1, v2}, Lag/g0;->c(JLpc/a;)V

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    const/4 v1, 0x0

    iget-object v7, v5, Lah/d5$a;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    if-nez v0, :cond_3f

    sget-object v0, Lkg/g3;->u1:Lkg/g3;

    invoke-virtual {v0, v3}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v2, Lah/m4;

    invoke-direct {v2, v1, p0, v5}, Lah/m4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_3f
    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4c
    :goto_4c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "1"

    const-string v8, "womvd"

    if-eqz v3, :cond_6d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Log/a0$a;

    iget-object v9, v9, Log/a0$a;->m:Lag/z;

    invoke-virtual {v9, v8}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4c

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4c

    :cond_6d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v9, 0x0

    :cond_77
    :goto_77
    const/high16 v10, 0x10000

    if-ge v9, v3, :cond_9a

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v9, v9, 0x1

    move-object v12, v11

    check-cast v12, Log/a0$a;

    iget-object v13, v12, Log/a0$a;->l:Log/v;

    if-eqz v13, :cond_89

    goto :goto_8a

    :cond_89
    move-object v13, v6

    :goto_8a
    iget v13, v13, Log/v;->d:I

    and-int/2addr v13, v10

    if-ne v13, v10, :cond_90

    goto :goto_96

    :cond_90
    invoke-virtual {v12}, Log/a0$a;->c()Z

    move-result v10

    if-eqz v10, :cond_77

    :goto_96
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_77

    :cond_9a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_9f
    if-ge v3, v2, :cond_b7

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v3, v3, 0x1

    check-cast v9, Log/a0$a;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    sget-object v11, Lah/e2;->a:Lah/e2;

    new-instance v12, Lah/n4;

    invoke-direct {v12, v5, p0, v9, p1}, Lah/n4;-><init>(Lah/d5$a;Lah/d5;Log/a0$a;Z)V

    invoke-static {v11, v12}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    goto :goto_9f

    :cond_b7
    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c4
    :goto_c4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Log/a0$a;

    iget-object v9, v9, Log/a0$a;->m:Lag/z;

    invoke-virtual {v9, v8}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_c4

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c4

    :cond_e1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_eb
    :goto_eb
    if-ge v4, v3, :cond_10c

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v4, v4, 0x1

    move-object v9, v8

    check-cast v9, Log/a0$a;

    iget-object v11, v9, Log/a0$a;->l:Log/v;

    if-eqz v11, :cond_fb

    goto :goto_fc

    :cond_fb
    move-object v11, v6

    :goto_fc
    iget v11, v11, Log/v;->d:I

    and-int/2addr v11, v10

    if-ne v11, v10, :cond_102

    goto :goto_eb

    :cond_102
    invoke-virtual {v9}, Log/a0$a;->c()Z

    move-result v9

    if-nez v9, :cond_eb

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_eb

    :cond_10c
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_111
    if-ge v3, v2, :cond_122

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Log/a0$a;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    invoke-virtual {p0, v5, v4, p1}, Lah/d5;->E(Lah/d5$a;Log/a0$a;Z)V

    goto :goto_111

    :cond_122
    sget-object p1, Lkg/g3;->o4:Lkg/g3;

    const/16 v0, 0x3b

    invoke-static {p1, v0}, Lkg/g3;->s(Lkg/g3;C)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v8, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_139
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    sget-object v9, Lvh/y0;->a:Lvh/y0;

    if-eqz v0, :cond_16d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/16 v2, 0x2c

    invoke-static {v2, v0, v0}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-static {v2, v0, v4}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_160

    invoke-virtual {v9, v3}, Lvh/y0;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_160

    move-object v0, v3

    :cond_160
    new-instance v2, Lkg/c3;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v0, v2, Lkg/c3;->a:Ljava/lang/String;

    iput-object v3, v2, Lkg/c3;->b:Ljava/lang/String;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_139

    :cond_16d
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v2, 0x0

    :goto_172
    if-ge v1, p1, :cond_1c8

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v10, v1, 0x1

    add-int/lit8 v11, v2, 0x1

    if-ltz v2, :cond_1c4

    check-cast v0, Lkg/c3;

    iget-object v1, v0, Lkg/c3;->b:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_189

    goto :goto_1c1

    :cond_189
    invoke-static {v9, v1}, Lvh/y0;->c(Lvh/y0;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-nez v1, :cond_19b

    if-gtz v2, :cond_1c1

    :cond_19b
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v0, v0, Lkg/c3;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "\u2116 "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v12, Lah/e2;->a:Lah/e2;

    new-instance v0, Lah/o4;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lah/o4;-><init>(Lah/d5;ILjava/lang/String;Ljava/lang/String;Lah/d5$a;)V

    invoke-static {v12, v0}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_1c1
    :goto_1c1
    move v1, v10

    move v2, v11

    goto :goto_172

    :cond_1c4
    invoke-static {}, Ldc/l;->N()V

    throw v6

    :cond_1c8
    return-object v5
.end method

.method public final o(Ljava/lang/String;)Ljh/j;
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    goto :goto_6c

    :cond_4
    const/4 v1, 0x1

    new-array v1, v1, [C

    const/16 v2, 0x2f

    const/4 v3, 0x0

    aput-char v2, v1, v3

    const/4 v2, 0x6

    invoke-static {p1, v1, v2}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1c
    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1c

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_32
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget-object v2, p0, Lah/d5;->b:Ljh/j;

    :cond_38
    if-ge v3, p1, :cond_6d

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/String;

    if-nez v2, :cond_45

    goto :goto_6c

    :cond_45
    iget-object v2, v2, Ljh/j;->d:Lag/y;

    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4b
    move-object v5, v2

    check-cast v5, Lag/y$a;

    invoke-virtual {v5}, Lag/y$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_66

    invoke-virtual {v5}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljh/j;

    iget-object v6, v6, Ljh/j;->c:Lfg/c;

    iget-object v6, v6, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v6, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    goto :goto_67

    :cond_66
    move-object v5, v0

    :goto_67
    move-object v2, v5

    check-cast v2, Ljh/j;

    if-nez v2, :cond_38

    :goto_6c
    return-object v0

    :cond_6d
    return-object v2
.end method

.method public final s()Ljava/util/ArrayList;
    .registers 14

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lah/k4;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0, v1, v2}, Lah/d5;->r(Lah/d5;Lpc/l;I)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v1, Log/a0;->c:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Log/a0$a;

    iget v3, v3, Log/a0$a;->a:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_39
    invoke-static {v2}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    invoke-static {}, Ljh/d0;->a()Ljava/util/ArrayList;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_4c
    :goto_4c
    if-ge v6, v4, :cond_69

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    move-object v8, v7

    check-cast v8, Ljh/d0$a;

    iget v8, v8, Ljh/d0$a;->d:I

    if-eqz v8, :cond_65

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4c

    :cond_65
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4c

    :cond_69
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_76
    if-ge v5, v2, :cond_a9

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    check-cast v4, Ljh/d0$a;

    new-instance v6, Ljh/j;

    sget-object v7, Lng/j;->e:Lng/j;

    const/4 v8, 0x0

    invoke-direct {v6, v8, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v7, v4, Ljh/d0$a;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v7, v6, Ljh/j;->c:Lfg/c;

    iget-object v8, v4, Ljh/d0$a;->c:Ljava/lang/String;

    iput-object v8, v7, Lfg/c;->p:Ljava/lang/String;

    iget-object v4, v4, Ljh/d0$a;->b:Ljava/lang/Object;

    move-object v7, v4

    check-cast v7, Ljava/lang/Iterable;

    const/4 v11, 0x0

    const/16 v12, 0x3e

    const-string v8, "/"

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v6, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_76

    :cond_a9
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public final t()Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lah/d5;->c:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    sget-object v1, Ldc/u;->a:Ldc/u;

    return-object v1

    :cond_d
    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_32

    sget-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_2e

    :cond_22
    sget-object v1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    sput-object v4, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_2e
    if-nez v1, :cond_32

    const/4 v1, 0x1

    goto :goto_33

    :cond_32
    const/4 v1, 0x0

    :goto_33
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, v0, Lah/d5;->c:Ljava/lang/Object;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    sget-object v5, Log/a0;->c:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v5}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_65

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Log/a0$a;

    iget v7, v7, Log/a0$a;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4f

    :cond_65
    iget-object v5, v0, Lah/d5;->c:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v5}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_76
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_88

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljh/e0;

    iget-object v8, v8, Ljh/e0;->c:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_76

    :cond_88
    invoke-static {v7}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v5

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Lah/f4;

    invoke-direct {v8, v1, v5, v7}, Lah/f4;-><init>(ZLjava/util/Set;Ljava/util/HashMap;)V

    invoke-static {v0, v2, v8}, Lah/d5;->q(Lah/d5;ZLpc/l;)V

    iget-object v1, v0, Lah/d5;->c:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9f
    :goto_9f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_144

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljh/e0;

    iget v5, v2, Ljh/e0;->b:I

    iget-object v8, v2, Ljh/e0;->g:Ljava/lang/String;

    iget v9, v2, Ljh/e0;->f:I

    iget v10, v2, Ljh/e0;->e:I

    iget v11, v2, Ljh/e0;->d:I

    iget-object v12, v2, Ljh/e0;->c:Ljava/lang/String;

    if-eqz v5, :cond_c3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9f

    :cond_c3
    invoke-virtual {v7, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/ArrayList;

    if-eqz v13, :cond_107

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v15

    const/4 v3, 0x0

    :goto_d0
    if-ge v3, v15, :cond_fe

    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v14, v16

    check-cast v14, Ljh/j;

    iget-object v0, v14, Ljh/j;->c:Lfg/c;

    move-object/from16 v17, v1

    iget v1, v0, Lfg/c;->j:I

    if-ne v1, v11, :cond_f9

    iget v1, v0, Lfg/c;->k:I

    if-ne v1, v10, :cond_f9

    iget v1, v0, Lfg/c;->m:I

    if-ne v1, v9, :cond_f9

    iget-object v0, v0, Lfg/c;->l:Ljava/lang/String;

    invoke-static {v0, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f9

    iget v0, v14, Ljh/j;->e:I

    if-ne v0, v5, :cond_f9

    goto :goto_102

    :cond_f9
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    goto :goto_d0

    :cond_fe
    move-object/from16 v17, v1

    const/16 v16, 0x0

    :goto_102
    check-cast v16, Ljh/j;

    move-object/from16 v0, v16

    goto :goto_10a

    :cond_107
    move-object/from16 v17, v1

    const/4 v0, 0x0

    :goto_10a
    if-eqz v0, :cond_115

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljh/j;->c(Ljh/j;)Ljh/j;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13e

    :cond_115
    const/4 v1, 0x0

    new-instance v0, Ljh/j;

    sget-object v3, Lng/j;->g:Lng/j;

    invoke-direct {v0, v1, v3}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget v1, v2, Ljh/e0;->a:I

    iput v1, v0, Ljh/j;->f:I

    iput v5, v0, Ljh/j;->e:I

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    iput-object v12, v1, Lfg/c;->a:Ljava/lang/String;

    iput v11, v1, Lfg/c;->j:I

    iput v10, v1, Lfg/c;->k:I

    iput v9, v1, Lfg/c;->m:I

    iput-object v8, v1, Lfg/c;->l:Ljava/lang/String;

    iget-object v3, v2, Ljh/e0;->h:Ljava/lang/String;

    iput-object v3, v0, Ljh/j;->j:Ljava/lang/String;

    iget-object v3, v2, Ljh/e0;->i:Ljava/lang/String;

    iput-object v3, v0, Ljh/j;->m:Ljava/lang/String;

    iget-object v2, v2, Ljh/e0;->j:Ljava/lang/String;

    iput-object v2, v1, Lfg/c;->p:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_13e
    move-object/from16 v0, p0

    move-object/from16 v1, v17

    goto/16 :goto_9f

    :cond_144
    return-object v4
.end method

.method public final u()Z
    .registers 11

    iget-object v0, p0, Lah/d5;->b:Ljh/j;

    iget-object v0, v0, Ljh/j;->d:Lag/y;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lag/y;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    goto/16 :goto_a9

    :cond_f
    invoke-virtual {v0}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_13
    move-object v2, v0

    check-cast v2, Lag/y$a;

    invoke-virtual {v2}, Lag/y$a;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a9

    invoke-virtual {v2}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljh/j;

    iget v3, v2, Ljh/j;->e:I

    const/4 v4, 0x1

    if-eqz v3, :cond_35

    invoke-static {v2}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Log/m;->n()Z

    move-result v2

    if-ne v2, v4, :cond_13

    goto/16 :goto_a8

    :cond_35
    iget-object v2, v2, Ljh/j;->d:Lag/y;

    if-eqz v2, :cond_40

    invoke-virtual {v2}, Lag/y;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_40

    goto :goto_13

    :cond_40
    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_44
    move-object v3, v2

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget-object v5, v3, Ljh/j;->c:Lfg/c;

    iget-object v5, v5, Lfg/c;->a:Ljava/lang/String;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v7, "vod-video"

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_94

    const v6, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_94

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_8c

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v8, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    goto :goto_90

    :cond_8c
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    :goto_90
    invoke-static {v7, v8, v6, v4}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    :cond_94
    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a8

    const-string v5, "_bt"

    invoke-virtual {v3, v5}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "root_vod"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_44

    :cond_a8
    :goto_a8
    return v4

    :cond_a9
    :goto_a9
    return v1
.end method

.method public final v()Z
    .registers 11

    iget-object v0, p0, Lah/d5;->b:Ljh/j;

    iget-object v0, v0, Ljh/j;->d:Lag/y;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lag/y;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    goto/16 :goto_a9

    :cond_f
    invoke-virtual {v0}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_13
    move-object v2, v0

    check-cast v2, Lag/y$a;

    invoke-virtual {v2}, Lag/y$a;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a9

    invoke-virtual {v2}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljh/j;

    iget v3, v2, Ljh/j;->e:I

    const/4 v4, 0x1

    if-eqz v3, :cond_35

    invoke-static {v2}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Log/m;->o()Z

    move-result v2

    if-ne v2, v4, :cond_13

    goto/16 :goto_a8

    :cond_35
    iget-object v2, v2, Ljh/j;->d:Lag/y;

    if-eqz v2, :cond_40

    invoke-virtual {v2}, Lag/y;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_40

    goto :goto_13

    :cond_40
    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_44
    move-object v3, v2

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget-object v5, v3, Ljh/j;->c:Lfg/c;

    iget-object v5, v5, Lfg/c;->a:Ljava/lang/String;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v7, "vod-series"

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_94

    const v6, 0x7f130528

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_94

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_8c

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v8, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    goto :goto_90

    :cond_8c
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    :goto_90
    invoke-static {v7, v8, v6, v4}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    :cond_94
    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a8

    const-string v5, "_bt"

    invoke-virtual {v3, v5}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "root_series"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_44

    :cond_a8
    :goto_a8
    return v4

    :cond_a9
    :goto_a9
    return v1
.end method

.method public final x(Ljh/j;Z)V
    .registers 9

    iget-object v0, p1, Ljh/j;->a:Ljh/j;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    goto :goto_b

    :cond_a
    move-object v0, v1

    :goto_b
    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    const-string v2, "/{"

    invoke-static {v0, v2, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lah/d5;->e:Ljava/util/concurrent/ConcurrentSkipListSet;

    if-eqz p2, :cond_1d

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_1d
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->remove(Ljava/lang/Object;)Z

    :goto_20
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :try_start_25
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v0, Loe/g;->b:Loe/g$b;

    new-instance v2, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;

    iget v3, v0, Loe/g$b;->c:I

    invoke-direct {v2, p2, v3}, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;-><init>(Ljava/io/OutputStream;I)V

    new-instance v3, Loe/i;

    invoke-direct {v3, v2, v0}, Loe/i;-><init>(Lorg/msgpack/core/buffer/MessageBufferOutput;Loe/g$b;)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_38} :catch_8d

    :try_start_38
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-virtual {v3}, Loe/i;->q()V

    goto :goto_73

    :cond_42
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Loe/i;->h(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_4e
    if-ge v2, v0, :cond_73

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_6f

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_61

    goto :goto_6f

    :cond_61
    sget-object v5, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    array-length v5, v4

    invoke-virtual {v3, v5}, Loe/i;->i(I)V

    invoke-virtual {v3, v4}, Loe/i;->a([B)V

    goto :goto_4e

    :cond_6f
    :goto_6f
    invoke-virtual {v3}, Loe/i;->q()V

    goto :goto_4e

    :cond_73
    :goto_73
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_75
    .catchall {:try_start_38 .. :try_end_75} :catchall_8f

    :try_start_75
    invoke-virtual {v3}, Loe/i;->close()V

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_7c} :catch_8d

    sget-object p2, Lcg/l;->u:Lcg/l;

    new-instance v0, Lcg/w;

    new-instance v2, Lcg/s;

    invoke-direct {v2, p1}, Lcg/s;-><init>([B)V

    const/4 p1, 0x7

    invoke-direct {v0, v1, v1, v2, p1}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {p2, v0}, Lcg/l;->a(Lcg/w;)V

    return-void

    :catch_8d
    move-exception p1

    goto :goto_96

    :catchall_8f
    move-exception p1

    :try_start_90
    throw p1
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_91

    :catchall_91
    move-exception p2

    :try_start_92
    invoke-static {v3, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_96
    .catch Ljava/lang/Exception; {:try_start_92 .. :try_end_96} :catch_8d

    :goto_96
    invoke-static {p1, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public final y(Ljh/a;Lah/d5$a;)V
    .registers 13

    sget-object v0, Lkg/g3;->H1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_12a

    :cond_b
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iget-object v0, p2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljh/a;->b()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": loading"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :try_start_2e
    invoke-virtual {p1, p2}, Ljh/a;->d(Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_32} :catch_33

    goto :goto_60

    :catch_33
    move-exception v0

    sget-object v4, Lag/g0;->c:Lcc/n;

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    iget-object v4, p2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljh/a;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": ERR "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_60
    new-instance v4, Lah/s4;

    const/4 v5, 0x0

    invoke-direct {v4, p1, v5}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0, v4}, Lah/d5;->H(Lpc/l;)V

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_e7

    new-instance v4, Lkotlin/jvm/internal/y;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    new-instance v6, Lah/u4;

    invoke-direct {v6, p1, v4, p0, v5}, Lah/u4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0, v5, v6}, Lah/d5;->p(Ljava/util/List;ZLpc/l;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_81
    if-ge v7, v6, :cond_97

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Ljh/j;

    iget-object v9, p0, Lah/d5;->b:Ljh/j;

    iget-object v9, v9, Ljh/j;->d:Lag/y;

    invoke-virtual {v9, v8}, Lag/y;->add(Ljava/lang/Object;)Z

    iget-object v9, p0, Lah/d5;->b:Ljh/j;

    iput-object v9, v8, Ljh/j;->a:Ljh/j;

    goto :goto_81

    :cond_97
    iget-object v0, p2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljh/a;->b()Ljava/lang/String;

    move-result-object p1

    iget v4, v4, Lkotlin/jvm/internal/y;->a:I

    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    sub-long/2addr v6, v2

    const/16 v2, 0x3e8

    int-to-long v2, v2

    div-long/2addr v6, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": got "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " in "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "s"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    sget p1, Ljg/a;->b:I

    or-int/lit16 p1, p1, 0x80

    sget v0, Ljg/a;->b:I

    if-eq p1, v0, :cond_101

    sput p1, Ljg/a;->b:I

    sget-object p1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Lbg/d;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Lbg/d;-><init>(I)V

    invoke-static {p1}, Lah/d1;->b(Lpc/l;)V

    goto :goto_101

    :cond_e7
    iget-object v0, p2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljh/a;->b()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": empty"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :cond_101
    :goto_101
    iget-object p1, p2, Lah/d5$a;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p2, Lah/d5$a;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lt p1, v0, :cond_12a

    new-instance p1, Lah/y0;

    invoke-direct {p1, p0, v1}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1}, Lag/g0;->d(Lpc/a;)V

    sget-object p1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Lah/v4;

    invoke-direct {p1, v5}, Lah/v4;-><init>(I)V

    invoke-static {p1}, Lah/d1;->b(Lpc/l;)V

    iget-object p1, p2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const-string p2, "OK"

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :cond_12a
    :goto_12a
    return-void
.end method

.method public final z(Ljh/j;)Z
    .registers 4

    iget-object v0, p1, Ljh/j;->a:Ljh/j;

    if-eqz v0, :cond_9

    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    const-string v1, "/{"

    invoke-static {v0, v1, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lah/d5;->e:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class ah.d5.a (ah.d5$a)
.class public final Lah/d5$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field public final b:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final c:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 7

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    and-int/lit8 p2, p2, 0x8

    if-eqz p2, :cond_15

    const/4 p1, 0x0

    :cond_15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    iput-object v1, p0, Lah/d5$a;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object v3, p0, Lah/d5$a;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p1, p0, Lah/d5$a;->d:Ljava/lang/String;

    return-void
.end method

###### Class ah.d5.b (ah.d5$b)
.class public final synthetic Lah/d5$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "b"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    invoke-static {}, Lng/j;->values()[Lng/j;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lng/j;->c:Lcc/n;

    const/16 v1, 0xa

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_e} :catch_e

    :catch_e
    :try_start_e
    sget-object v1, Lng/j;->c:Lcc/n;

    const/16 v1, 0x9

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lng/j;->c:Lcc/n;

    const/16 v1, 0xb

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1c} :catch_1c

    :catch_1c
    const/4 v1, 0x4

    const/4 v2, 0x5

    :try_start_1e
    sget-object v3, Lng/j;->c:Lcc/n;

    aput v1, v0, v2
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_22} :catch_22

    :catch_22
    const/4 v3, 0x7

    :try_start_23
    sget-object v4, Lng/j;->c:Lcc/n;

    aput v2, v0, v3
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v2, Lng/j;->c:Lcc/n;

    const/4 v2, 0x6

    aput v2, v0, v2
    :try_end_2c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_2c} :catch_2c

    :catch_2c
    const/16 v2, 0x8

    :try_start_2e
    sget-object v4, Lng/j;->c:Lcc/n;

    aput v3, v0, v2
    :try_end_32
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2e .. :try_end_32} :catch_32

    :catch_32
    :try_start_32
    sget-object v3, Lng/j;->c:Lcc/n;

    aput v2, v0, v1
    :try_end_36
    .catch Ljava/lang/NoSuchFieldError; {:try_start_32 .. :try_end_36} :catch_36

    :catch_36
    sput-object v0, Lah/d5$b;->a:[I

    return-void
.end method

###### Class ah.b4 (ah.b4)
.class public final synthetic Lah/b4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lah/d5;

.field public final synthetic c:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic d:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(ZLah/d5;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Integer;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lah/b4;->a:Z

    iput-object p2, p0, Lah/b4;->b:Lah/d5;

    iput-object p3, p0, Lah/b4;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p4, p0, Lah/b4;->d:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x3e8

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-boolean v4, p0, Lah/b4;->a:Z

    iget-object v2, p0, Lah/b4;->b:Lah/d5;

    if-eqz v4, :cond_14

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Lah/d5;->C(Ljava/lang/Boolean;)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_1a

    :cond_14
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Lah/d5;->B(Ljava/lang/Boolean;)Ljava/util/ArrayList;

    move-result-object v1

    :goto_1a
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v3, 0x0

    :goto_1f
    if-ge v3, v8, :cond_6c

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v9, v3, 0x1

    move-object v3, v5

    check-cast v3, Ljh/j;

    iget-object v5, p0, Lah/b4;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    if-eqz v5, :cond_3f

    iget-object v6, p0, Lah/b4;->d:Ljava/lang/Integer;

    if-eqz v6, :cond_3f

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eq v6, v5, :cond_3f

    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0

    :cond_3f
    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lah/d5;->D(Lah/d5;Ljh/j;ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Integer;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_52
    :goto_52
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_67

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljh/j;

    iget-boolean v7, v7, Ljh/j;->n:Z

    if-nez v7, :cond_52

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_52

    :cond_67
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move v3, v9

    goto :goto_1f

    :cond_6c
    return-object v0
.end method

###### Class ah.f4 (ah.f4)
.class public final synthetic Lah/f4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Ljava/util/Set;

.field public final synthetic c:Ljava/util/HashMap;


# direct methods
.method public synthetic constructor <init>(ZLjava/util/Set;Ljava/util/HashMap;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lah/f4;->a:Z

    iput-object p2, p0, Lah/f4;->b:Ljava/util/Set;

    iput-object p3, p0, Lah/f4;->c:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Ljh/j;

    iget-boolean v0, p1, Ljh/j;->n:Z

    if-eqz v0, :cond_9

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_9
    iget-boolean v0, p0, Lah/f4;->a:Z

    if-nez v0, :cond_1a

    iget-object v0, p1, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_1a
    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    iget-object v1, p0, Lah/f4;->b:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    iget-object v1, p0, Lah/f4;->c:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_3a

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3a
    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class ah.n4 (ah.n4)
.class public final synthetic Lah/n4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lah/d5;

.field public final synthetic b:Log/a0$a;

.field public final synthetic c:Z

.field public final synthetic d:Lah/d5$a;


# direct methods
.method public synthetic constructor <init>(Lah/d5$a;Lah/d5;Log/a0$a;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/n4;->a:Lah/d5;

    iput-object p3, p0, Lah/n4;->b:Log/a0$a;

    iput-boolean p4, p0, Lah/n4;->c:Z

    iput-object p1, p0, Lah/n4;->d:Lah/d5$a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    new-instance v0, Ljh/c;

    iget-object v1, p0, Lah/n4;->b:Log/a0$a;

    iget-boolean v2, p0, Lah/n4;->c:Z

    invoke-direct {v0, v1, v2}, Ljh/c;-><init>(Log/a0$a;Z)V

    iget-object v1, p0, Lah/n4;->a:Lah/d5;

    iget-object v2, p0, Lah/n4;->d:Lah/d5$a;

    invoke-virtual {v1, v0, v2}, Lah/d5;->y(Ljh/a;Lah/d5$a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.p4 (ah.p4)
.class public final synthetic Lah/p4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lah/d5;

.field public final synthetic b:Log/a0$a;

.field public final synthetic c:Z

.field public final synthetic d:Lah/d5$a;


# direct methods
.method public synthetic constructor <init>(Lah/d5$a;Lah/d5;Log/a0$a;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/p4;->a:Lah/d5;

    iput-object p3, p0, Lah/p4;->b:Log/a0$a;

    iput-boolean p4, p0, Lah/p4;->c:Z

    iput-object p1, p0, Lah/p4;->d:Lah/d5$a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    new-instance v0, Ljh/c;

    iget-object v1, p0, Lah/p4;->b:Log/a0$a;

    iget-boolean v2, p0, Lah/p4;->c:Z

    invoke-direct {v0, v1, v2}, Ljh/c;-><init>(Log/a0$a;Z)V

    iget-object v1, p0, Lah/p4;->a:Lah/d5;

    iget-object v2, p0, Lah/p4;->d:Lah/d5$a;

    invoke-virtual {v1, v0, v2}, Lah/d5;->y(Ljh/a;Lah/d5$a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.q4 (ah.q4)
.class public final synthetic Lah/q4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lah/d5;

.field public final synthetic b:Lah/d5$a;

.field public final synthetic c:Log/a0$a;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(Lah/d5$a;Lah/d5;Log/a0$a;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/q4;->a:Lah/d5;

    iput-object p1, p0, Lah/q4;->b:Lah/d5$a;

    iput-object p3, p0, Lah/q4;->c:Log/a0$a;

    iput-boolean p4, p0, Lah/q4;->d:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lah/q4;->c:Log/a0$a;

    iget-boolean v1, p0, Lah/q4;->d:Z

    iget-object v2, p0, Lah/q4;->a:Lah/d5;

    iget-object v3, p0, Lah/q4;->b:Lah/d5$a;

    invoke-virtual {v2, v3, v0, v1}, Lah/d5;->E(Lah/d5$a;Log/a0$a;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.t4 (ah.t4)
.class public final synthetic Lah/t4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Ljava/util/HashMap;

.field public final synthetic c:Ljava/util/HashMap;

.field public final synthetic d:Lpc/l;


# direct methods
.method public synthetic constructor <init>(ZLah/s1;Ljava/util/HashMap;Ljava/util/HashMap;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lah/t4;->a:Z

    iput-object p3, p0, Lah/t4;->b:Ljava/util/HashMap;

    iput-object p4, p0, Lah/t4;->c:Ljava/util/HashMap;

    iput-object p5, p0, Lah/t4;->d:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Ljh/j;

    iget-boolean v0, p1, Ljh/j;->n:Z

    if-eqz v0, :cond_9

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_9
    iget-boolean v0, p0, Lah/t4;->a:Z

    if-nez v0, :cond_1a

    iget-object v0, p1, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_1a
    new-instance v0, Lah/z4;

    const/4 v1, 0x0

    iget-object v2, p0, Lah/t4;->d:Lpc/l;

    invoke-direct {v0, v1, v2, p1}, Lah/z4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_bd

    iget-object v0, p1, Ljh/j;->b:Lng/j;

    sget-object v2, Lng/j;->d:Lng/j;

    iget-object v3, p0, Lah/t4;->b:Ljava/util/HashMap;

    const/4 v4, 0x0

    if-ne v0, v2, :cond_58

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_bd

    invoke-static {p1}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v0

    instance-of v0, v0, Lvg/e1;

    if-eqz v0, :cond_bd

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljh/j;->c(Ljh/j;)Ljh/j;

    move-result-object p1

    invoke-virtual {v3, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_bd

    :cond_58
    sget-object v2, Lng/j;->g:Lng/j;

    if-ne v0, v2, :cond_bd

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v2, v0, Lfg/c;->k:I

    if-nez v2, :cond_84

    iget v2, v0, Lfg/c;->m:I

    if-nez v2, :cond_84

    iget-object v0, v0, Lfg/c;->l:Ljava/lang/String;

    if-nez v0, :cond_84

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_bd

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljh/j;->c(Ljh/j;)Ljh/j;

    move-result-object p1

    iget-object v1, p0, Lah/t4;->c:Ljava/util/HashMap;

    invoke-virtual {v1, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_bd

    :cond_84
    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_bd

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljh/j;

    if-nez v0, :cond_b4

    new-instance v0, Ljh/j;

    sget-object v1, Lng/j;->f:Lng/j;

    invoke-direct {v0, v4, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iget-object v4, v2, Lfg/c;->a:Ljava/lang/String;

    iput-object v4, v1, Lfg/c;->a:Ljava/lang/String;

    iget-object v4, v2, Lfg/c;->p:Ljava/lang/String;

    iput-object v4, v1, Lfg/c;->p:Ljava/lang/String;

    iget-object v1, v2, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v3, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b4
    iget-object v1, v0, Ljh/j;->d:Lag/y;

    invoke-virtual {p1, v0}, Ljh/j;->c(Ljh/j;)Ljh/j;

    move-result-object p1

    invoke-virtual {v1, p1}, Lag/y;->add(Ljava/lang/Object;)Z

    :cond_bd
    :goto_bd
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class ah.x4 (ah.x4)
.class public final synthetic Lah/x4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lah/d5;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Z

.field public final synthetic d:Landroid/app/Activity;

.field public final synthetic e:Z


# direct methods
.method public synthetic constructor <init>(Lah/d5;Ljh/j;ZLandroid/app/Activity;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/x4;->a:Lah/d5;

    iput-object p2, p0, Lah/x4;->b:Ljh/j;

    iput-boolean p3, p0, Lah/x4;->c:Z

    iput-object p4, p0, Lah/x4;->d:Landroid/app/Activity;

    iput-boolean p5, p0, Lah/x4;->e:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    new-instance v0, Lah/y4;

    iget-object v1, p0, Lah/x4;->a:Lah/d5;

    iget-object v2, p0, Lah/x4;->b:Ljh/j;

    iget-boolean v3, p0, Lah/x4;->c:Z

    iget-object v4, p0, Lah/x4;->d:Landroid/app/Activity;

    iget-boolean v5, p0, Lah/x4;->e:Z

    invoke-direct/range {v0 .. v5}, Lah/y4;-><init>(Lah/d5;Ljh/j;ZLandroid/app/Activity;Z)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.y4 (ah.y4)
.class public final synthetic Lah/y4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lah/d5;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Z

.field public final synthetic d:Landroid/app/Activity;

.field public final synthetic e:Z


# direct methods
.method public synthetic constructor <init>(Lah/d5;Ljh/j;ZLandroid/app/Activity;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/y4;->a:Lah/d5;

    iput-object p2, p0, Lah/y4;->b:Ljh/j;

    iput-boolean p3, p0, Lah/y4;->c:Z

    iput-object p4, p0, Lah/y4;->d:Landroid/app/Activity;

    iput-boolean p5, p0, Lah/y4;->e:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget-object v3, p0, Lah/y4;->a:Lah/d5;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, p0, Lah/y4;->b:Ljh/j;

    invoke-static {v4}, Lah/d5;->w(Ljh/j;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_10

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_10
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    new-instance v0, Lah/e5;

    iget-boolean v2, p0, Lah/y4;->c:Z

    iget-object v5, p0, Lah/y4;->d:Landroid/app/Activity;

    iget-boolean v6, p0, Lah/y4;->e:Z

    invoke-direct/range {v0 .. v6}, Lah/e5;-><init>(Ljava/lang/String;ZLah/d5;Ljh/j;Landroid/app/Activity;Z)V

    const-wide/16 v1, 0x0

    cmp-long v3, v7, v1

    if-gtz v3, :cond_38

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_43

    :cond_38
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_43
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
