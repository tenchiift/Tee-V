###### Class oh.y3 (oh.y3)
.class public final synthetic Loh/y3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Loh/y3;->a:I

    iput-object p1, p0, Loh/y3;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 13

    iget p1, p0, Loh/y3;->a:I

    const/4 v0, 0x0

    iget-object v1, p0, Loh/y3;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_e2

    check-cast v1, Luh/g;

    invoke-virtual {v1}, Luh/g;->b()V

    return-void

    :pswitch_e
    check-cast v1, Lsh/i4;

    invoke-virtual {v1}, Lsh/d;->d()V

    return-void

    :pswitch_14
    check-cast v1, Lsh/a;

    iget-object p1, v1, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_1b

    move-object v0, p1

    :cond_1b
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, v1, Lsh/a;->h:Lpc/a;

    if-eqz p1, :cond_25

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_25
    return-void

    :pswitch_26
    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    iget-object p1, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez p1, :cond_2e

    move-object v2, v0

    goto :goto_2f

    :cond_2e
    move-object v2, p1

    :goto_2f
    iget-boolean v2, v2, Lnh/u;->r:Z

    if-eqz v2, :cond_4b

    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez p1, :cond_3a

    move-object p1, v0

    :cond_3a
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13046e

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_59

    :cond_4b
    sget-object v2, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    if-nez p1, :cond_50

    move-object p1, v0

    :cond_50
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v1, :cond_55

    goto :goto_56

    :cond_55
    move-object v0, v1

    :goto_56
    invoke-static {p1, v0}, Lvh/h0;->m(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    :goto_59
    return-void

    :pswitch_5a
    check-cast v1, Loh/d4;

    new-instance p1, Lch/f;

    const/16 v2, 0x9

    invoke-direct {p1, v1, v2}, Lch/f;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lcc/n;

    invoke-direct {v2, p1}, Lcc/n;-><init>(Lpc/a;)V

    sget-object p1, Lkg/g3;->w4:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {p1, v3}, Lkg/g3;->l(Z)Z

    move-result p1

    if-nez p1, :cond_80

    new-instance v3, Lsh/r2;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const/4 v7, 0x0

    const/16 v8, 0x7e

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    goto :goto_e0

    :cond_80
    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v3, 0x5

    if-ge p1, v3, :cond_9c

    new-instance v4, Lsh/r2;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    const/4 v8, 0x0

    const/16 v9, 0x7e

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    goto :goto_e0

    :cond_9c
    new-instance p1, Lsh/v;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iget-object v4, v1, Loh/d4;->l0:Ljh/j;

    if-nez v4, :cond_a9

    move-object v4, v0

    :cond_a9
    invoke-virtual {v4}, Ljh/j;->l()Ljava/util/LinkedList;

    move-result-object v5

    new-instance v9, Loh/v3;

    const/4 v4, 0x0

    invoke-direct {v9, v4}, Loh/v3;-><init>(I)V

    const/16 v10, 0x1e

    const-string v6, "/"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Loh/d4;->l0:Ljh/j;

    if-nez v5, :cond_c2

    goto :goto_c3

    :cond_c2
    move-object v0, v5

    :goto_c3
    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    const-string v5, "/"

    invoke-static {v4, v5, v0}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lch/g;

    invoke-direct {v4, v1, v3}, Lch/g;-><init>(Ljava/lang/Object;I)V

    const/16 v3, 0xc

    invoke-direct {p1, v2, v0, v4, v3}, Lsh/v;-><init>(Ljava/util/List;Ljava/lang/String;Lpc/l;I)V

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1, v0}, Lsh/v;->b(Landroidx/fragment/app/FragmentActivity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_e0
    return-void

    nop

    :pswitch_data_e2
    .packed-switch 0x0
        :pswitch_5a
        :pswitch_26
        :pswitch_14
        :pswitch_e
    .end packed-switch
.end method
