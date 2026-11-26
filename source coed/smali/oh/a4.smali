###### Class oh.a4 (oh.a4)
.class public final synthetic Loh/a4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(Loh/d4;Ljh/j;Ljava/lang/String;Ljh/j;)V
    .registers 6

    const/4 v0, 0x0

    iput v0, p0, Loh/a4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/a4;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/a4;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/a4;->e:Ljava/io/Serializable;

    iput-object p4, p0, Loh/a4;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lvg/e1;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/ArrayList;)V
    .registers 6

    const/4 v0, 0x1

    iput v0, p0, Loh/a4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/a4;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/a4;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/a4;->d:Ljava/lang/Object;

    iput-object p4, p0, Loh/a4;->e:Ljava/io/Serializable;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Loh/a4;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Loh/a4;->e:Ljava/io/Serializable;

    iget-object v3, p0, Loh/a4;->d:Ljava/lang/Object;

    iget-object v4, p0, Loh/a4;->c:Ljava/lang/Object;

    iget-object v5, p0, Loh/a4;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_170

    check-cast v5, Lvg/e1;

    check-cast v4, Ljava/util/HashMap;

    check-cast v3, Ljava/util/HashMap;

    check-cast v2, Ljava/util/ArrayList;

    check-cast p1, Lvg/e1$a;

    iget-object v0, p1, Lvg/e1$a;->a:Ljava/lang/String;

    iget v6, p1, Lvg/e1$a;->g:I

    mul-int/lit8 v6, v6, 0x18

    iget-object v7, v5, Lvg/e1;->i:Lvg/e1$b;

    iget-boolean v8, v7, Lvg/e1$b;->b:Z

    const/4 v9, 0x1

    if-nez v8, :cond_31

    iget v8, p1, Lvg/e1$a;->f:I

    if-ne v8, v9, :cond_31

    iput-boolean v9, v7, Lvg/e1$b;->b:Z

    iget v8, v7, Lvg/e1$b;->c:I

    if-ge v8, v6, :cond_31

    iput v6, v7, Lvg/e1$b;->c:I

    :cond_31
    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    iget-object v7, v5, Lvg/e1;->i:Lvg/e1$b;

    iget-object v7, v7, Lvg/e1$b;->a:Ljava/lang/Object;

    if-eqz v7, :cond_5c

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_40
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_58

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Lvg/a1$c;

    iget-object v10, v10, Lvg/a1$c;->a:Ljava/lang/String;

    iget-object v11, p1, Lvg/e1$a;->e:Ljava/lang/String;

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_40

    goto :goto_59

    :cond_58
    move-object v8, v1

    :goto_59
    check-cast v8, Lvg/a1$c;

    goto :goto_5d

    :cond_5c
    move-object v8, v1

    :goto_5d
    sget-object v7, Lfh/g$b;->g:Lfh/g$b;

    if-eqz v8, :cond_64

    iget-object v10, v8, Lvg/a1$c;->b:Ljava/lang/String;

    goto :goto_65

    :cond_64
    move-object v10, v1

    :goto_65
    invoke-virtual {v4, v7, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4, v3}, Log/m;->D(Ljava/util/Map;Ljava/util/Map;)Lng/c;

    move-result-object v3

    iget v4, v3, Lng/c;->f:I

    if-gt v9, v4, :cond_76

    const v7, 0x7fffffff

    if-ge v4, v7, :cond_76

    goto :goto_94

    :cond_76
    if-eqz v8, :cond_94

    iget-object v4, v5, Lvg/e1;->i:Lvg/e1$b;

    iget-object v4, v4, Lvg/e1$b;->a:Ljava/lang/Object;

    if-eqz v4, :cond_8a

    invoke-interface {v4, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, -0x1

    if-eq v4, v8, :cond_8a

    goto :goto_8b

    :cond_8a
    move-object v7, v1

    :goto_8b
    if-eqz v7, :cond_94

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v9

    iput v4, v3, Lng/c;->f:I

    :cond_94
    :goto_94
    new-instance v4, Lng/e;

    invoke-direct {v4}, Lng/e;-><init>()V

    iget-object v5, v5, Log/m;->a:Log/a0$a;

    if-eqz v5, :cond_9e

    goto :goto_9f

    :cond_9e
    move-object v5, v1

    :goto_9f
    iget-wide v7, v5, Log/a0$a;->b:J

    const-wide v10, 0x178deca7ee0L

    cmp-long v5, v7, v10

    if-gez v5, :cond_b4

    iget v1, p1, Lvg/e1$a;->b:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1, v0}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b7

    :cond_b4
    invoke-virtual {v4, v1, v0}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_b7
    iget-boolean v1, p1, Lvg/e1$a;->h:Z

    if-eqz v1, :cond_c2

    const-string v1, "a"

    const-string v5, "1"

    invoke-virtual {v4, v1, v5}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c2
    iput-object v0, v4, Lng/e;->c:Ljava/lang/String;

    iput-object v3, v4, Lng/e;->f:Lng/c;

    iget v0, p1, Lvg/e1$a;->b:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lng/e;->g:Ljava/lang/String;

    iget-object v0, p1, Lvg/e1$a;->c:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_f5

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_da

    goto :goto_f5

    :cond_da
    const-string v3, "://"

    invoke-static {v0, v3, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_e3

    goto :goto_f5

    :cond_e3
    const-string v3, "http"

    invoke-static {v0, v3, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_ec

    goto :goto_f5

    :cond_ec
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f3

    goto :goto_f5

    :cond_f3
    iput-object v0, v4, Lng/e;->e:Ljava/lang/String;

    :cond_f5
    :goto_f5
    iget-object v0, p1, Lvg/e1$a;->d:Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lng/e;->h:Ljava/lang/String;

    iget v0, p1, Lvg/e1$a;->f:I

    if-lez v0, :cond_102

    goto :goto_103

    :cond_102
    const/4 v9, 0x0

    :goto_103
    iput-boolean v9, v4, Lng/e;->k:Z

    if-lez v6, :cond_111

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v0

    iput-wide v0, v4, Lng/e;->l:J

    :cond_111
    iget-object v0, p1, Lvg/e1$a;->i:Ljava/lang/String;

    invoke-static {v0}, Lvg/e1;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11e

    const-string v1, "sfl"

    invoke-virtual {v4, v1, v0}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11e
    iget-object p1, p1, Lvg/e1$a;->j:Ljava/lang/String;

    const-string v0, "radio_streams"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12f

    const-string p1, "type"

    const-string v0, "radio"

    invoke-virtual {v4, p1, v0}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12f
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_135
    check-cast v5, Loh/d4;

    check-cast v4, Ljh/j;

    check-cast v2, Ljava/lang/String;

    check-cast v3, Ljh/j;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15c

    sget-boolean p1, Lvh/m1;->a:Z

    invoke-virtual {v5}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130197

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_16c

    :cond_15c
    sget-object v6, Lah/e2;->a:Lah/e2;

    new-instance v0, Loh/w3;

    move-object v1, v4

    move-object v4, v2

    move-object v2, v1

    move-object v1, v5

    move-object v5, v3

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Loh/w3;-><init>(Loh/d4;Ljh/j;Ljava/lang/String;Ljava/lang/String;Ljh/j;)V

    invoke-static {v6, v0}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :goto_16c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_170
    .packed-switch 0x0
        :pswitch_135
    .end packed-switch
.end method

###### Class oh.w3 (oh.w3)
.class public final synthetic Loh/w3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Loh/d4;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljh/j;


# direct methods
.method public synthetic constructor <init>(Loh/d4;Ljh/j;Ljava/lang/String;Ljava/lang/String;Ljh/j;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/w3;->a:Loh/d4;

    iput-object p2, p0, Loh/w3;->b:Ljh/j;

    iput-object p3, p0, Loh/w3;->c:Ljava/lang/String;

    iput-object p4, p0, Loh/w3;->d:Ljava/lang/String;

    iput-object p5, p0, Loh/w3;->e:Ljh/j;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    new-instance v0, Lsh/x;

    iget-object v1, p0, Loh/w3;->a:Loh/d4;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v0, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    iget-object v2, p0, Loh/w3;->b:Ljh/j;

    iget-object v3, v2, Ljh/j;->d:Lag/y;

    invoke-virtual {v3}, Lag/y;->clear()V

    iget-object v3, p0, Loh/w3;->c:Ljava/lang/String;

    iput-object v3, v2, Ljh/j;->m:Ljava/lang/String;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->h:Lah/d5;

    iget-object v5, p0, Loh/w3;->d:Ljava/lang/String;

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v5

    const-string v6, "search"

    invoke-virtual {v5, v6, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v2}, Lah/d5;->n(Ljava/lang/String;Ljh/j;)Ljava/util/List;

    sget-object v3, Lng/j;->o:Lng/j;

    iput-object v3, v2, Ljh/j;->b:Lng/j;

    sget-object v3, Lag/g0;->c:Lcc/n;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v5, Loh/d4$f;

    iget-object v6, p0, Loh/w3;->e:Ljh/j;

    invoke-direct {v5, v0, v1, v2, v6}, Loh/d4$f;-><init>(Lsh/x;Loh/d4;Ljh/j;Ljh/j;)V

    const-wide/16 v0, 0x0

    cmp-long v2, v3, v0

    if-gtz v2, :cond_5f

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6a

    :cond_5f
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_6a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
