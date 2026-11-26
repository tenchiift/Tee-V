###### Class ah.x2 (ah.x2)
.class public final synthetic Lah/x2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lng/e;Lpc/a;)V
    .registers 5

    const/4 v0, 0x4

    iput v0, p0, Lah/x2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/x2;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/x2;->d:Ljava/lang/Object;

    iput-object p1, p0, Lah/x2;->c:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/app/Activity;Lsh/g4;Ljg/q0;)V
    .registers 5

    const/4 v0, 0x6

    iput v0, p0, Lah/x2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/x2;->c:Ljava/lang/Object;

    iput-object p2, p0, Lah/x2;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/x2;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lah/x2;->a:I

    iput-object p1, p0, Lah/x2;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/x2;->c:Ljava/lang/Object;

    iput-object p3, p0, Lah/x2;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    iget v0, p0, Lah/x2;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v4, p0, Lah/x2;->d:Ljava/lang/Object;

    iget-object v5, p0, Lah/x2;->b:Ljava/lang/Object;

    iget-object v6, p0, Lah/x2;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_17a

    check-cast v6, Landroid/app/Activity;

    check-cast v5, Lsh/g4;

    check-cast v4, Ljg/q0;

    invoke-virtual {v6}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {v6}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-virtual {v5}, Lsh/g4;->h()I

    move-result v1

    goto :goto_29

    :cond_25
    invoke-virtual {v5}, Lsh/g4;->h()I

    move-result v1

    :goto_29
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lsh/c;

    invoke-direct {v3, v5, v0, v6, v4}, Lsh/c;-><init>(Lsh/g4;Landroid/view/View;Landroid/app/Activity;Ljg/q0;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-gtz v0, :cond_4f

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5a

    :cond_4f
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_5a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_5d
    check-cast v5, Lng/e;

    check-cast v6, Lng/a;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v5}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Lah/m1;->b()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2, v4}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lah/m1;->e(Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    sget-object v0, Lah/e2;->e:Lah/i0;

    invoke-static {v0}, Lah/i0;->q(Lah/i0;)V

    invoke-virtual {v6}, Lng/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_9e
    check-cast v5, Lng/e;

    check-cast v4, Lpc/a;

    check-cast v6, Landroid/app/Activity;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    invoke-static {v0, v2, v5, v1, v1}, Lah/i0;->w(Lah/i0;Lng/c;Lng/e;ZI)V

    if-eqz v4, :cond_b3

    invoke-interface {v4}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_b3
    new-instance v1, Loh/n1;

    iget-object v3, v5, Lng/e;->f:Lng/c;

    move-object v2, v6

    const/4 v6, 0x0

    const/16 v7, 0x30

    move-object v9, v5

    move-object v5, v4

    move-object v4, v9

    invoke-direct/range {v1 .. v7}, Loh/n1;-><init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_c4
    check-cast v5, Lmg/h;

    check-cast v6, Ljava/lang/String;

    check-cast v4, Lsh/x;

    iget-boolean v0, v5, Lmg/h;->b:Z

    if-eqz v0, :cond_113

    new-instance v0, Lch/o;

    invoke-direct {v0}, Lch/o;-><init>()V

    new-instance v0, Lkg/j1;

    invoke-direct {v0, v5, v6, v4, v1}, Lkg/j1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-wide v4, 0x832600000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x832b00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x832e00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0x833a00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v6}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    new-instance v5, Lzf/a;

    invoke-direct {v5, v2, v4, v1, v3}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance v1, Lch/d;

    invoke-direct {v1, v0, v3}, Lch/d;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lch/h;

    invoke-direct {v2, v0, v3}, Lch/h;-><init>(Ljava/lang/Object;I)V

    invoke-static {v5, v1, v2}, Lch/o;->a(Lzf/a;Lpc/p;Lpc/l;)V

    goto :goto_124

    :cond_113
    iget-boolean v0, v5, Lmg/h;->c:Z

    if-eqz v0, :cond_11e

    const/16 v0, 0x3e

    invoke-static {v6, v2, v2, v0}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_11f

    :cond_11e
    move-object v0, v2

    :goto_11f
    iget-object v1, v5, Lmg/h;->a:Landroid/app/Activity;

    invoke-virtual {v5, v1, v2, v0, v4}, Lmg/h;->c(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lsh/x;)V

    :goto_124
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_127
    check-cast v5, Ljava/util/Map$Entry;

    check-cast v6, Llh/v;

    check-cast v4, Lsh/x0;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->U1:Lkg/g3;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    invoke-virtual {v6}, Llh/v;->f()V

    invoke-virtual {v6, v4}, Llh/v;->e(Lsh/x0;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_141
    check-cast v5, Landroid/util/JsonReader;

    check-cast v6, Ljava/lang/String;

    check-cast v4, Ljh/a0;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v5, v6, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_158
    check-cast v5, Ldg/a;

    check-cast v6, Landroid/app/Activity;

    check-cast v4, Lpc/a;

    iget-object v0, v5, Ldg/a;->e:Ljava/lang/String;

    if-eqz v0, :cond_172

    new-instance v0, Lsh/e0;

    iget-object v1, v5, Ldg/a;->b:Ljava/lang/String;

    new-instance v2, Lah/s2;

    invoke-direct {v2, v5, v6, v4, v3}, Lah/s2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-direct {v0, v1, v2}, Lsh/e0;-><init>(Ljava/lang/String;Lpc/l;)V

    invoke-virtual {v0, v6}, Lsh/e0;->m(Landroid/app/Activity;)V

    goto :goto_177

    :cond_172
    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v6, v5, v4}, Lah/b3;->f(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    :goto_177
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_17a
    .packed-switch 0x0
        :pswitch_158
        :pswitch_141
        :pswitch_127
        :pswitch_c4
        :pswitch_9e
        :pswitch_5d
    .end packed-switch
.end method
