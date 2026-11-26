###### Class dh.i (dh.i)
.class public final synthetic Ldh/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Ldh/i;->a:I

    iput-object p1, p0, Ldh/i;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    iget v0, p0, Ldh/i;->a:I

    const/4 v1, 0x6

    const/4 v2, 0x2

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, -0x1

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    iget-object v10, p0, Ldh/i;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_2a0

    check-cast v10, Lwh/k0;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lwh/k0$c;

    invoke-direct {v2, v10}, Lwh/k0$c;-><init>(Lwh/k0;)V

    cmp-long v3, v0, v5

    if-gtz v3, :cond_32

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3d

    :cond_32
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_40
    check-cast v10, Lwh/e;

    sget-object v0, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {v0, v7}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v0, Lwh/p0$a;->b:Lcg/z;

    invoke-virtual {v0, v7}, Lcg/z;->e(Ljava/lang/Object;)V

    invoke-static {v7}, Lwh/a;->d(Lwh/t0;)V

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lsh/u1;

    invoke-direct {v0, v9}, Lsh/u1;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    invoke-static {}, Lwh/p0;->b()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lwh/e$h;

    invoke-direct {v2, v10}, Lwh/e$h;-><init>(Lwh/e;)V

    cmp-long v3, v0, v5

    if-gtz v3, :cond_7b

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_86

    :cond_7b
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_86
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_89
    move-object v1, v10

    check-cast v1, Lvg/g0;

    const-wide v4, 0x3d4c00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x3d5100000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v0, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v6, 0x3d5e00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x3d6500000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v0, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v0, v2, [Lcc/j;

    aput-object v5, v0, v8

    aput-object v4, v0, v9

    invoke-static {v0}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v2

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v7}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d0
    check-cast v10, Luh/d;

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, v10, Luh/d;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const v1, 0x3f666666    # 0.9f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextScaleX(F)V

    sget-object v1, Lvh/m1;->b:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v1, v10, Luh/d;->l:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v0, v3, v8, v1, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const v1, 0x7f0800bb

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLines(I)V

    invoke-virtual {v0, v9}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v0, v8}, Landroid/view/View;->setFocusable(Z)V

    return-object v0

    :pswitch_11e
    check-cast v10, Lsh/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->g:Lah/q5;

    iget-object v1, v10, Lsh/r;->a:Lng/h;

    invoke-virtual {v0, v1, v8}, Lah/q5;->e(Lng/h;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_12f
    check-cast v10, Lsh/h;

    new-instance v0, Lsh/h$f;

    iget-object v1, v10, Lsh/h;->d:Lsh/h4;

    iget-object v1, v1, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_13a

    move-object v7, v1

    :cond_13a
    invoke-direct {v0, v10, v7}, Lsh/h$f;-><init>(Lsh/h;Lsh/w4;)V

    iput-object v0, v10, Lsh/h;->p:Lsh/h$f;

    invoke-virtual {v10}, Lsh/h;->b()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lsh/h$i;

    invoke-direct {v2, v10}, Lsh/h$i;-><init>(Lsh/h;)V

    cmp-long v3, v0, v5

    if-gtz v3, :cond_163

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_16e

    :cond_163
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_16e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_171
    check-cast v10, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    iget-object v0, v10, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->q:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, v10, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->r:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :pswitch_185
    check-cast v10, Lqh/a;

    new-instance v0, Lsh/a3;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f130024

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x78f300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v3, 0x4

    invoke-direct {v0, v2, v9, v7, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v2, v10, Lqh/a;->a:Landroid/app/Activity;

    new-instance v3, Lah/q1;

    invoke-direct {v3, v10, v1}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lah/r4;

    const/4 v4, 0x5

    invoke-direct {v1, v10, v4}, Lah/r4;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v2, v3, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1b5
    check-cast v10, Loh/k4;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->u4:Lkg/g3;

    const-string v2, "list"

    invoke-static {v0, v1, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v0, v10, Loh/k4;->a:Loh/d4;

    invoke-virtual {v0, v8}, Loh/d4;->X(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1c8
    check-cast v10, Loh/d4;

    iget-object v0, v10, Loh/d4;->l0:Ljh/j;

    if-nez v0, :cond_1cf

    move-object v0, v7

    :cond_1cf
    invoke-static {v10, v0, v7, v1}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1d5
    check-cast v10, Ljh/j;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v10, Ljh/j;->b:Lng/j;

    iget-boolean v1, v1, Lng/j;->a:Z

    if-eqz v1, :cond_1e8

    goto :goto_1f0

    :cond_1e8
    new-instance v1, Lah/j4;

    invoke-direct {v1, v8, v10}, Lah/j4;-><init>(ILjh/j;)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :goto_1f0
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1f3
    check-cast v10, Loh/h3;

    invoke-virtual {v10}, Loh/h3;->r()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1fb
    check-cast v10, Lstudio/scillarium/ottnavigator/i;

    iget-object v0, v10, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v0, :cond_204

    move-object v7, v0

    :cond_204
    iget-object v0, v7, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v0, :cond_213

    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    if-eqz v0, :cond_213

    invoke-virtual {v0}, Lfg/c;->n()Z

    move-result v0

    if-nez v0, :cond_213

    const/4 v8, 0x1

    :cond_213
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_218
    check-cast v10, Lstudio/scillarium/ottnavigator/StudioActivity;

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v10}, Lstudio/scillarium/ottnavigator/StudioActivity;->r()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_222
    check-cast v10, Lhh/g0;

    iget-object v0, v10, Lhh/g0;->d:Lhh/z;

    iget-object v0, v0, Lhh/z;->c:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_232

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_233

    :cond_232
    const/4 v8, 0x1

    :cond_233
    if-nez v8, :cond_238

    const-string v0, "Contact your provider!"

    goto :goto_23a

    :cond_238
    const-string v0, ""

    :goto_23a
    return-object v0

    :pswitch_23b
    check-cast v10, Ldh/j;

    iget-boolean v0, v10, Ldh/j;->a:Z

    if-eqz v0, :cond_25f

    iget-boolean v0, v10, Ldh/j;->b:Z

    if-nez v0, :cond_25f

    iput-boolean v9, v10, Ldh/j;->b:Z

    sget-object v0, Lvf/a;->a:Lag/w;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    sget-object v1, Lvf/a;->a:Lag/w;

    invoke-virtual {v1, v0}, Lag/w;->f(Landroid/content/Context;)V

    sget-boolean v1, Lvf/a;->b:Z

    if-eqz v1, :cond_25f

    new-instance v1, Lvf/b;

    invoke-direct {v1, v0}, Lvf/b;-><init>(Lstudio/scillarium/ottnavigator/b;)V

    sput-object v1, Lvf/a;->c:Lvf/b;

    :cond_25f
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->i()Lag/c;

    move-result-object v0

    invoke-virtual {v0}, Lag/c;->a()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_29d

    instance-of v1, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    if-eqz v1, :cond_29d

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Ldh/j$b;

    invoke-direct {v3, v0}, Ldh/j$b;-><init>(Landroid/app/Activity;)V

    cmp-long v0, v1, v5

    if-gtz v0, :cond_292

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_29d

    :cond_292
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_29d
    :goto_29d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_2a0
    .packed-switch 0x0
        :pswitch_23b
        :pswitch_222
        :pswitch_218
        :pswitch_1fb
        :pswitch_1f3
        :pswitch_1d5
        :pswitch_1c8
        :pswitch_1b5
        :pswitch_185
        :pswitch_171
        :pswitch_12f
        :pswitch_11e
        :pswitch_d0
        :pswitch_89
        :pswitch_40
    .end packed-switch
.end method
