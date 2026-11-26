###### Class oh.j (oh.j)
.class public final synthetic Loh/j;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lng/c;Landroid/app/Activity;Ljava/util/List;Lpc/a;Ljava/lang/String;)V
    .registers 7

    const/4 v0, 0x0

    iput v0, p0, Loh/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/j;->d:Ljava/lang/Object;

    iput-object p2, p0, Loh/j;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/j;->e:Ljava/lang/Object;

    iput-object p4, p0, Loh/j;->c:Lpc/a;

    iput-object p5, p0, Loh/j;->f:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    const/4 v0, 0x1

    iput v0, p0, Loh/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/j;->d:Ljava/lang/Object;

    iput-object p2, p0, Loh/j;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/j;->c:Lpc/a;

    iput-object p4, p0, Loh/j;->e:Ljava/lang/Object;

    iput-object p5, p0, Loh/j;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    iget v0, p0, Loh/j;->a:I

    iget-object v1, p0, Loh/j;->f:Ljava/lang/Object;

    iget-object v2, p0, Loh/j;->e:Ljava/lang/Object;

    iget-object v3, p0, Loh/j;->c:Lpc/a;

    iget-object v4, p0, Loh/j;->b:Landroid/app/Activity;

    iget-object v5, p0, Loh/j;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_52

    check-cast v5, Lng/e;

    check-cast v2, Lpc/l;

    check-cast v1, Lpc/l;

    invoke-static {v4, v5, v3, v2, v1}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1b
    check-cast v5, Lng/c;

    check-cast v2, Ljava/util/List;

    check-cast v1, Ljava/lang/String;

    new-instance v0, Lsh/a3;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130136

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x725900000000L

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v7, 0xe

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct {v0, v6, v8, v9, v7}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v6, v5, Lng/c;->b:Ljava/lang/String;

    const/4 v7, 0x2

    invoke-static {v0, v6, v7}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v6, Loh/o;

    invoke-direct {v6, v5, v2, v3, v1}, Loh/o;-><init>(Lng/c;Ljava/util/List;Lpc/a;Ljava/lang/String;)V

    invoke-virtual {v0, v4, v9, v6}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch
.end method

###### Class oh.o (oh.o)
.class public final synthetic Loh/o;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lng/c;

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lng/c;Ljava/util/List;Lpc/a;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/o;->a:Lng/c;

    iput-object p2, p0, Loh/o;->b:Ljava/util/List;

    iput-object p3, p0, Loh/o;->c:Lpc/a;

    iput-object p4, p0, Loh/o;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x725500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_15

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_15
    iget-object v0, p0, Loh/o;->a:Lng/c;

    iget-object v1, v0, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_cc

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v3, 0x5

    invoke-static {v1, v3}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/c;

    invoke-virtual {v4}, Lng/c;->p()Lah/r;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    :cond_4e
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_59
    :goto_59
    if-ge v6, v4, :cond_72

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    move-object v8, v7

    check-cast v8, Lah/r;

    iget-object v8, v8, Lah/r;->g:Ljava/lang/String;

    iget-object v9, v0, Lng/c;->b:Ljava/lang/String;

    invoke-static {v8, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_59

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_59

    :cond_72
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_77
    if-ge v4, v3, :cond_9b

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Lah/r;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v7, 0x725000000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v6, Lah/r;->g:Ljava/lang/String;

    sget-object v6, Lcc/r;->a:Lcc/r;

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->i:Lah/v1;

    invoke-virtual {v6}, Lah/v1;->m()V

    goto :goto_77

    :cond_9b
    iget-object v1, p0, Loh/o;->b:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a3
    :goto_a3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Loh/o;->d:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a3

    iget-object v3, v0, Lng/c;->b:Ljava/lang/String;

    invoke-static {v4, v3, p1, v5}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcg/z;->e(Ljava/lang/Object;)V

    goto :goto_a3

    :cond_c5
    iget-object p1, p0, Loh/o;->c:Lpc/a;

    if-eqz p1, :cond_cc

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_cc
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
