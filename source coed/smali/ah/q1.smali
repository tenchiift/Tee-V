###### Class ah.q1 (ah.q1)
.class public final synthetic Lah/q1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/q1;->a:I

    iput-object p1, p0, Lah/q1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lah/q1;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object v5, p0, Lah/q1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_1c4

    check-cast v5, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    new-instance v0, Lcb/h;

    new-instance v1, Lah/a1;

    const/16 v2, 0x11

    invoke-direct {v1, v5, v2}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v5, v1}, Lcb/h;-><init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;Lah/a1;)V

    return-object v0

    :pswitch_1d
    check-cast v5, Lwh/k0;

    invoke-virtual {v5}, Lwh/k0;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_25
    check-cast v5, Lsh/q4;

    iget-object v0, v5, Lsh/q4;->a:Landroid/app/Activity;

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    return-object v0

    :pswitch_2e
    check-cast v5, Lpc/a;

    if-eqz v5, :cond_35

    invoke-interface {v5}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_35
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_38
    check-cast v5, Lsh/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->g:Lah/q5;

    iget-object v2, v5, Lsh/r;->a:Lng/h;

    invoke-virtual {v2}, Lng/h;->A()Lfg/c;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lah/l5;

    invoke-direct {v3, v2, v1}, Lah/l5;-><init>(Lfg/c;Lah/q5;)V

    invoke-static {v0, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_55
    check-cast v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    iget-object v0, v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v0, :cond_5c

    goto :goto_5d

    :cond_5c
    move-object v4, v0

    :goto_5d
    iget-object v0, v4, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {v0, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_67
    check-cast v5, Lqh/a;

    invoke-virtual {v5, v4}, Lqh/a;->a(Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_6f
    check-cast v5, Loh/k4;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->u4:Lkg/g3;

    const-string v3, "card_s"

    invoke-static {v0, v1, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v0, v5, Loh/k4;->a:Loh/d4;

    invoke-virtual {v0, v2}, Loh/d4;->X(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_82
    check-cast v5, Loh/h3;

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v5, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_8b

    move-object v4, v0

    :cond_8b
    invoke-virtual {v4}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-wide v2, 0x761a00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v1, 0x7f04027c

    invoke-static {v1, v0}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_a3
    check-cast v5, Loh/i2;

    iget-object v0, v5, Loh/i2;->a:Landroid/app/Activity;

    sget-object v2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->g()Z

    move-result v2

    if-nez v2, :cond_b0

    goto :goto_ea

    :cond_b0
    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-wide v6, 0x6b5700000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x6b6400000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_ca

    goto :goto_ea

    :cond_ca
    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13014c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x6b6c00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v1, 0x3e8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_ea
    instance-of v1, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    if-eqz v1, :cond_f1

    move-object v4, v0

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    :cond_f1
    if-eqz v4, :cond_100

    new-instance v0, Lch/m;

    const/4 v1, 0x4

    invoke-direct {v0, v5, v1}, Lch/m;-><init>(Ljava/lang/Object;I)V

    iget-object v1, v4, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->i:Landroid/util/SparseArray;

    const/16 v2, 0x3f6

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_100
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0xfa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Loh/i2$b;

    invoke-direct {v2, v5}, Loh/i2$b;-><init>(Loh/i2;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_123

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_12e

    :cond_123
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_12e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_131
    check-cast v5, Lng/c;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/16 v1, 0x1e

    invoke-static {v0, v5, v2, v1}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_141
    check-cast v5, Lstudio/scillarium/ottnavigator/i;

    new-instance v6, Lsh/r2;

    iget-object v7, v5, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    const/4 v10, 0x0

    const/16 v11, 0x76

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v11}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_152
    check-cast v5, Lah/v1;

    new-instance v0, Lvh/i1;

    invoke-direct {v0}, Lvh/i1;-><init>()V

    iget-object v1, v5, Lah/v1;->c:Lag/z;

    invoke-virtual {v1}, Lag/z;->e()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16a
    :goto_16a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_185

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lag/z$a;

    iget-object v6, v6, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v6, Lah/r;

    invoke-virtual {v6}, Lah/r;->a()Z

    move-result v6

    if-nez v6, :cond_16a

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16a

    :cond_185
    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    const/16 v5, 0x10

    if-ge v1, v5, :cond_193

    const/16 v1, 0x10

    :cond_193
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_19c
    if-ge v2, v1, :cond_1b4

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v2, v2, 0x1

    check-cast v6, Lag/z$a;

    iget-object v7, v6, Lag/z$a;->a:Ljava/lang/Object;

    iget-object v6, v6, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v6, Lah/r;

    invoke-virtual {v6, v0}, Lah/r;->b(Lvh/i1;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_19c

    :cond_1b4
    sget-object v0, Lcg/l;->p:Lcg/l;

    new-instance v1, Lcg/w;

    const/16 v2, 0xb

    invoke-direct {v1, v4, v5, v4, v2}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v0, v1}, Lcg/l;->a(Lcg/w;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_1c4
    .packed-switch 0x0
        :pswitch_152
        :pswitch_141
        :pswitch_131
        :pswitch_a3
        :pswitch_82
        :pswitch_6f
        :pswitch_67
        :pswitch_55
        :pswitch_38
        :pswitch_2e
        :pswitch_25
        :pswitch_1d
    .end packed-switch
.end method
