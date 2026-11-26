###### Class lh.m (lh.m)
.class public final synthetic Llh/m;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Llh/m;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Log/a0$a;)V
    .registers 2

    const/4 p1, 0x5

    iput p1, p0, Llh/m;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Llh/m;->a:I

    const/16 v1, 0xf

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_e2

    check-cast p1, Lxg/c$a;

    iget-object p1, p1, Lxg/c$a;->d:Ljava/lang/Integer;

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_14
    neg-int p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1a
    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_21
    check-cast p1, Log/a0$a;

    iget-object p1, p1, Log/a0$a;->d:Ljava/lang/String;

    return-object p1

    :pswitch_26
    check-cast p1, Lnh/u;

    const/4 v0, 0x6

    invoke-static {p1, v4, v0}, Lvh/h0;->j(Lnh/u;Lng/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2f
    check-cast p1, Lah/d1$a;

    const-wide v0, 0x76ad00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {p1}, Lah/d1$a;->o()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_41
    check-cast p1, Landroid/view/View;

    new-instance v0, Loh/p1$b;

    invoke-direct {v0, p1}, Loh/p1$b;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_49
    check-cast p1, Log/a0$a;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0x5ab300000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lvg/i;

    const-wide v3, 0x471600000000L

    invoke-static {v3, v4, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, v2}, Lvg/i;-><init>(Ljava/lang/String;Z)V

    return-object v0

    :pswitch_64
    check-cast p1, Log/a0$a;

    const-wide v2, 0x5a8700000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/a0;

    invoke-direct {p1, v4, v4, v4, v1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    const-wide v0, 0x50b000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lvg/a0;->u:Ljava/lang/String;

    return-object p1

    :pswitch_83
    check-cast p1, Log/a0$a;

    const-wide v2, 0x5b3000000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/x;

    new-instance v0, Lah/q0;

    invoke-direct {v0, v1}, Lah/q0;-><init>(I)V

    const/4 v1, 0x7

    invoke-direct {p1, v4, v4, v0, v1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object p1

    :pswitch_9b
    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget-object p1, Lstudio/scillarium/ottnavigator/c$b;->g:Lstudio/scillarium/ottnavigator/c$b;

    iget-boolean p1, p1, Lstudio/scillarium/ottnavigator/c$b;->c:Z

    if-nez p1, :cond_a4

    goto :goto_dc

    :cond_a4
    sget p1, Ljg/a;->b:I

    const/4 v0, 0x2

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_dc

    sget-object p1, Lkg/g3;->B1:Lkg/g3;

    invoke-virtual {p1, v2}, Lkg/g3;->l(Z)Z

    move-result p1

    if-nez p1, :cond_b3

    goto :goto_dc

    :cond_b3
    sget-object p1, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz p1, :cond_bc

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_c8

    :cond_bc
    sget-object p1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {p1, v2}, Lkg/g3;->l(Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_c8
    if-eqz p1, :cond_cb

    goto :goto_dc

    :cond_cb
    sget-object p1, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->a()Z

    move-result p1

    if-nez p1, :cond_d4

    goto :goto_dc

    :cond_d4
    sget-object p1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result p1

    if-nez p1, :cond_dd

    :cond_dc
    :goto_dc
    const/4 v2, 0x0

    :cond_dd
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_e2
    .packed-switch 0x0
        :pswitch_9b
        :pswitch_83
        :pswitch_64
        :pswitch_49
        :pswitch_41
        :pswitch_2f
        :pswitch_26
        :pswitch_21
        :pswitch_1a
    .end packed-switch
.end method
