###### Class kg.t0 (kg.t0)
.class public final synthetic Lkg/t0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lkg/t0;->a:I

    iput-object p1, p0, Lkg/t0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/t0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/t0;->d:Ljava/lang/Object;

    iput-object p4, p0, Lkg/t0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lkg/t0;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lkg/t0;->e:Ljava/lang/Object;

    iget-object v4, p0, Lkg/t0;->d:Ljava/lang/Object;

    iget-object v5, p0, Lkg/t0;->c:Ljava/lang/Object;

    iget-object v6, p0, Lkg/t0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_16c

    check-cast v6, Ljava/util/ArrayList;

    check-cast v5, Lth/m;

    iget-object v0, v5, Lth/m;->d:Lth/m$a;

    check-cast v4, Ljava/util/Map;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ne v7, v1, :cond_39

    iget-object v1, v0, Lth/m$a;->h:Lmh/p;

    if-eqz v1, :cond_24

    goto :goto_25

    :cond_24
    move-object v1, v2

    :goto_25
    invoke-static {v6}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object v0, v0, Lth/m$a;->h:Lmh/p;

    if-eqz v0, :cond_35

    move-object v2, v0

    :cond_35
    invoke-virtual {v2}, Lmh/p;->e()V

    goto :goto_3c

    :cond_39
    invoke-virtual {v5, v4, v3, v6}, Lth/m;->b(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V

    :goto_3c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3f
    check-cast v6, Ljava/util/List;

    check-cast v5, Ljh/j;

    check-cast v4, Lsh/x;

    check-cast v3, Loh/d4;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    iget-object v0, v0, Lah/d5;->b:Ljh/j;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v1

    invoke-static {v7, v6}, Ldc/s;->t0(ILjava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_fd

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v8, "\ud83d\uddc0"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x6

    const/4 v10, 0x0

    invoke-static {v7, v8, v10, v9}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v7

    iget-object v8, v0, Ljh/j;->d:Lag/y;

    invoke-virtual {v8}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7b
    move-object v9, v8

    check-cast v9, Lag/y$a;

    invoke-virtual {v9}, Lag/y$a;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9c

    invoke-virtual {v9}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Ljh/j;

    iget-object v11, v11, Ljh/j;->c:Lfg/c;

    invoke-virtual {v11}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7b

    goto :goto_9d

    :cond_9c
    move-object v9, v2

    :goto_9d
    move-object v8, v9

    check-cast v8, Ljh/j;

    if-nez v8, :cond_a3

    goto :goto_fd

    :cond_a3
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    const/4 v9, 0x2

    if-ne v0, v9, :cond_e7

    iget-object v0, v8, Ljh/j;->d:Lag/y;

    invoke-virtual {v0}, Lag/y;->clear()V

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v8, Ljh/j;->m:Ljava/lang/String;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    iget-object v9, v8, Ljh/j;->l:Ljava/lang/String;

    if-nez v9, :cond_c4

    const-string v9, ""

    :cond_c4
    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v9}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v9

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v10, "search"

    invoke-virtual {v9, v10, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v7, v8}, Lah/d5;->n(Ljava/lang/String;Ljh/j;)Ljava/util/List;

    sget-object v0, Lng/j;->o:Lng/j;

    iput-object v0, v8, Ljh/j;->b:Lng/j;

    goto :goto_fa

    :cond_e7
    iget-object v0, v8, Ljh/j;->b:Lng/j;

    sget-object v7, Lng/j;->d:Lng/j;

    if-ne v0, v7, :cond_fa

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v8}, Lah/d5;->n(Ljava/lang/String;Ljh/j;)Ljava/util/List;

    :cond_fa
    :goto_fa
    move-object v0, v8

    goto/16 :goto_5d

    :cond_fd
    :goto_fd
    iget-object v0, v0, Ljh/j;->d:Lag/y;

    invoke-virtual {v0}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_103
    move-object v1, v0

    check-cast v1, Lag/y$a;

    invoke-virtual {v1}, Lag/y$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_126

    invoke-virtual {v1}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Ljh/j;

    iget-object v6, v6, Ljh/j;->c:Lfg/c;

    invoke-virtual {v6}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {v7}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_103

    move-object v2, v1

    :cond_126
    check-cast v2, Ljh/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v5, Loh/d4$g;

    invoke-direct {v5, v4, v2, v3}, Loh/d4$g;-><init>(Lsh/x;Ljh/j;Loh/d4;)V

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_14a

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_155

    :cond_14a
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v5, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_155
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_158
    check-cast v6, Lkg/k;

    check-cast v5, Lkg/z0;

    check-cast v4, Lkg/z0;

    check-cast v3, Lsh/h;

    iget-object v0, v6, Lkg/k;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x4

    invoke-static {v6, v4, v2, v3, v0}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_16c
    .packed-switch 0x0
        :pswitch_158
        :pswitch_3f
    .end packed-switch
.end method
