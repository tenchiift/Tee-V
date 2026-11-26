###### Class ah.r4 (ah.r4)
.class public final synthetic Lah/r4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/r4;->a:I

    iput-object p1, p0, Lah/r4;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lah/r4;->a:I

    const/4 v1, 0x0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object v5, p0, Lah/r4;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_158

    check-cast v5, Lkotlin/jvm/internal/y;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x3da200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v0, v5, Lkotlin/jvm/internal/y;->a:I

    if-lez v0, :cond_32

    const-wide v0, 0x3da400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_32

    iget p1, v5, Lkotlin/jvm/internal/y;->a:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v5, Lkotlin/jvm/internal/y;->a:I

    goto :goto_33

    :cond_32
    const/4 v3, 0x0

    :goto_33
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_38
    check-cast v5, Lsh/b0;

    check-cast p1, Lkg/k;

    sget-object p1, Lkg/f3;->i0:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->d()I

    move-result p1

    iput p1, v5, Lsh/b0;->d:I

    invoke-virtual {v5}, Lsh/b0;->a()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_4a
    check-cast v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v0, :cond_53

    move-object v0, v1

    :cond_53
    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v2, Lrh/k;->a:I

    invoke-static {p1}, Lrh/k;->e(Ljava/lang/String;)Lkg/e3;

    move-result-object v2

    if-nez v2, :cond_5f

    const/4 v3, 0x0

    goto :goto_75

    :cond_5f
    iget-object v4, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    if-eqz v4, :cond_64

    move-object v1, v4

    :cond_64
    invoke-static {p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->t(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    move-result p1

    if-nez p1, :cond_75

    invoke-virtual {v0, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    :cond_75
    :goto_75
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_7a
    check-cast v5, Lqh/a;

    check-cast p1, Ljava/lang/String;

    const-wide v3, 0x78ed00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lxc/k;->o(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_98

    new-instance v0, Lah/z0;

    const/4 v1, 0x7

    invoke-direct {v0, v1, p1, v5}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_9d

    :cond_98
    invoke-virtual {v5, v1}, Lqh/a;->a(Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_9d
    return-object p1

    :pswitch_9e
    check-cast v5, Ljh/j;

    check-cast p1, Ljh/e0;

    iget-object v0, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Lfg/c;->a:Ljava/lang/String;

    iget-object v2, p1, Ljh/e0;->c:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b2

    goto :goto_d3

    :cond_b2
    iget v1, v0, Lfg/c;->j:I

    iget v2, p1, Ljh/e0;->d:I

    if-eq v1, v2, :cond_b9

    goto :goto_d3

    :cond_b9
    iget v1, v0, Lfg/c;->k:I

    iget v2, p1, Ljh/e0;->e:I

    if-eq v1, v2, :cond_c0

    goto :goto_d3

    :cond_c0
    iget v1, v0, Lfg/c;->m:I

    iget v2, p1, Ljh/e0;->f:I

    if-eq v1, v2, :cond_c7

    goto :goto_d3

    :cond_c7
    iget-object v0, v0, Lfg/c;->l:Ljava/lang/String;

    iget-object p1, p1, Ljh/e0;->g:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d2

    goto :goto_d3

    :cond_d2
    const/4 v4, 0x1

    :goto_d3
    xor-int/lit8 p1, v4, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_da
    check-cast v5, Lch/j;

    check-cast p1, Ljava/io/Reader;

    invoke-virtual {v5, p1}, Lch/j;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_e4
    check-cast v5, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/app/Activity;

    const/4 p1, 0x2

    invoke-static {v5, p1}, Lstudio/scillarium/ottnavigator/c;->b0(Lstudio/scillarium/ottnavigator/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_ef
    check-cast v5, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    sget v0, Lstudio/scillarium/ottnavigator/AppStd;->j:I

    const-wide v0, 0x6304fe96409a10bcL    # 9.904047410774306E168

    sget-object v2, Lxa/a;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x6304fe92409a10bcL    # 9.90401861772602E168

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x6304fe8e409a10bcL    # 9.903989824677736E168

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_120

    goto :goto_140

    :cond_120
    const-wide v0, 0x6304fe8c409a10bcL    # 9.903975428153593E168

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lxc/n;->g0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x6304fe8a409a10bcL    # 9.90396103162945E168

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_141

    :goto_140
    const/4 v3, 0x0

    :cond_141
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_146
    check-cast v5, Log/a0$a;

    check-cast p1, Ljh/j;

    iget p1, p1, Ljh/j;->e:I

    iget v0, v5, Log/a0$a;->a:I

    if-ne p1, v0, :cond_151

    goto :goto_152

    :cond_151
    const/4 v3, 0x0

    :goto_152
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_158
    .packed-switch 0x0
        :pswitch_146
        :pswitch_ef
        :pswitch_e4
        :pswitch_da
        :pswitch_9e
        :pswitch_7a
        :pswitch_4a
        :pswitch_38
    .end packed-switch
.end method
