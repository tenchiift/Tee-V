###### Class oh.p2 (oh.p2)
.class public final synthetic Loh/p2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Loh/p2;->a:I

    iput-object p2, p0, Loh/p2;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/p2;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 14

    iget p1, p0, Loh/p2;->a:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    iget-object v4, p0, Loh/p2;->c:Ljava/lang/Object;

    iget-object v5, p0, Loh/p2;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_270

    const-string p1, "https://youtube.com/watch?v="

    check-cast v5, Ljava/lang/String;

    check-cast v4, Landroidx/fragment/app/FragmentActivity;

    :try_start_14
    new-instance v6, Landroid/content/Intent;

    const-wide v7, 0x813800000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x815300000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-ne v2, v1, :cond_2f

    goto :goto_33

    :cond_2f
    invoke-virtual {p1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_33
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v6, v7, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v4, v6}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_3d} :catch_3e

    goto :goto_58

    :catch_3e
    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v1, 0x7f1303a7

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x815800000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v4, p1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_58
    return-void

    :pswitch_59
    check-cast v5, Loh/h3;

    check-cast v4, Landroid/app/Activity;

    invoke-static {v5, v4}, Loh/h3;->o(Loh/h3;Landroid/app/Activity;)V

    return-void

    :pswitch_61
    check-cast v5, Loh/s2$a;

    check-cast v4, Loh/s2;

    iget-object p1, v5, Loh/s2$a;->p:Landroid/view/View;

    iget-object v6, v5, Loh/s2$a;->b:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    sget-object p1, Log/a0;->a:Log/a0;

    iget-object p1, v4, Loh/s2;->X:Ljava/lang/String;

    invoke-static {v2, p1}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p1

    invoke-static {p1, v2}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object p1

    if-nez p1, :cond_ac

    new-instance p1, Log/a0$a;

    iget-object v7, v4, Loh/s2;->W:Log/v;

    if-nez v7, :cond_89

    const-wide v7, 0x7bd200000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v0

    :cond_89
    iget-object v7, v7, Log/v;->a:Ljava/lang/String;

    iget-object v8, v4, Loh/s2;->W:Log/v;

    if-nez v8, :cond_98

    const-wide v8, 0x7bd600000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v8, v0

    :cond_98
    invoke-virtual {v8}, Log/v;->b()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v4, Loh/s2;->W:Log/v;

    if-nez v9, :cond_a9

    const-wide v9, 0x7bda00000000L    # 6.7279998548345E-310

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v9, v0

    :cond_a9
    invoke-direct {p1, v7, v8, v9}, Log/a0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Log/v;)V

    :cond_ac
    iget v7, p1, Log/a0$a;->a:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v4, Loh/s2;->X:Ljava/lang/String;

    invoke-static {v2, v7}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v7

    invoke-static {v7, v2}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v7

    if-eqz v7, :cond_bf

    goto :goto_d3

    :cond_bf
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xc

    invoke-static {p1, v7, v0, v8}, Lvh/y0;->d(Log/a0$a;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p1, Log/a0$a;->d:Ljava/lang/String;

    :goto_d3
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p1, Log/a0$a;->e:Ljava/lang/String;

    iget-object v6, v5, Loh/s2$a;->d:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p1, Log/a0$a;->f:Ljava/lang/String;

    iget-object v6, v5, Loh/s2$a;->f:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p1, Log/a0$a;->g:Ljava/lang/String;

    iget-object v6, v5, Loh/s2$a;->h:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p1, Log/a0$a;->h:Ljava/lang/String;

    iget-object v6, v5, Loh/s2$a;->j:Landroid/widget/Spinner;

    invoke-virtual {v6}, Landroid/widget/AdapterView;->getSelectedItem()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_11e

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_11f

    :cond_11e
    move-object v6, v0

    :goto_11f
    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_218

    iget-object v7, v4, Loh/s2;->W:Log/v;

    if-nez v7, :cond_132

    const-wide v7, 0x7bde00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v0

    :cond_132
    iget-object v7, v7, Log/v;->g:[Ljava/lang/String;

    array-length v7, v7

    move-object v9, v0

    const/4 v8, 0x0

    :goto_137
    if-ge v8, v7, :cond_164

    iget-object v10, v4, Loh/s2;->W:Log/v;

    if-nez v10, :cond_146

    const-wide v10, 0x7be200000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v10, v0

    :cond_146
    iget-object v10, v10, Log/v;->g:[Ljava/lang/String;

    aget-object v10, v10, v8

    invoke-static {v10, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_161

    iget-object v9, v4, Loh/s2;->W:Log/v;

    if-nez v9, :cond_15d

    const-wide v9, 0x7be600000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v9, v0

    :cond_15d
    iget-object v9, v9, Log/v;->h:[Ljava/lang/String;

    aget-object v9, v9, v8

    :cond_161
    add-int/lit8 v8, v8, 0x1

    goto :goto_137

    :cond_164
    iget-object v6, v4, Loh/s2;->W:Log/v;

    if-nez v6, :cond_171

    const-wide v6, 0x7bea00000000L    # 6.73139504810004E-310

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v6, v0

    :cond_171
    iget-object v6, v6, Log/v;->a:Ljava/lang/String;

    const-wide v7, 0x7bee00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1a4

    iget-object v6, v4, Loh/s2;->W:Log/v;

    if-nez v6, :cond_18f

    const-wide v6, 0x7bf200000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v6, v0

    :cond_18f
    iget-object v6, v6, Log/v;->a:Ljava/lang/String;

    const-wide v7, 0x7bf600000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a1

    goto :goto_1a4

    :cond_1a1
    iput-object v9, p1, Log/a0$a;->i:Ljava/lang/String;

    goto :goto_218

    :cond_1a4
    :goto_1a4
    const-wide v6, 0x7bfb00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v9, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1d0

    sget-object v6, Log/a0;->a:Log/a0;

    const-wide v6, 0x7bfd00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v6

    iput-object v6, v4, Loh/s2;->W:Log/v;

    const-wide v6, 0x7c0200000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p1, Log/a0$a;->c:Ljava/lang/String;

    goto :goto_218

    :cond_1d0
    const-wide v6, 0x7c0700000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v9, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1fc

    sget-object v6, Log/a0;->a:Log/a0;

    const-wide v6, 0x7c0900000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v6

    iput-object v6, v4, Loh/s2;->W:Log/v;

    const-wide v6, 0x7c0d00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p1, Log/a0$a;->c:Ljava/lang/String;

    goto :goto_218

    :cond_1fc
    sget-object v6, Log/a0;->a:Log/a0;

    const-wide v6, 0x7c1100000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v6

    iput-object v6, v4, Loh/s2;->W:Log/v;

    const-wide v6, 0x7c1500000000L    # 6.7405196300012E-310

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p1, Log/a0$a;->c:Ljava/lang/String;

    :cond_218
    :goto_218
    iget-object v5, v5, Loh/s2$a;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_222
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_246

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Log/o;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iget-object v8, p1, Log/a0$a;->m:Lag/z;

    iget-object v7, v7, Log/o;->a:Ljava/lang/String;

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v7, v6}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_222

    :cond_246
    iput-boolean v1, p1, Log/a0$a;->k:Z

    invoke-virtual {v4, v2}, Loh/s2;->Y(Z)V

    new-instance v1, Lsh/a;

    iget-object v2, v4, Loh/s2;->W:Log/v;

    if-nez v2, :cond_25a

    const-wide v5, 0x7c1900000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v0

    :cond_25a
    const/16 v5, 0xa

    invoke-direct {v1, p1, v2, v0, v5}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    invoke-virtual {v4}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-wide v4, 0x7c1d00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1, p1}, Lsh/a;->m(Landroid/app/Activity;)V

    return-void

    nop

    :pswitch_data_270
    .packed-switch 0x0
        :pswitch_61
        :pswitch_59
    .end packed-switch
.end method
