###### Class ah.w0 (ah.w0)
.class public final synthetic Lah/w0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lah/w0;->a:I

    iput-object p2, p0, Lah/w0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/w0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lah/w0;->a:I

    packed-switch v0, :pswitch_data_c0

    iget-object v0, p0, Lah/w0;->b:Ljava/lang/Object;

    check-cast v0, Lvh/r0;

    iget-object v1, p0, Lah/w0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v0, Lvh/r0;->b:Log/a0$a;

    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    invoke-virtual {v0, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-wide v3, 0xa4800000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2b

    invoke-virtual {v0, v1, v3}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_37

    :cond_2b
    const-wide v6, 0xa4a00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_37
    invoke-static {v3}, Lvh/r0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3d
    iget-object v0, p0, Lah/w0;->b:Ljava/lang/Object;

    check-cast v0, Lnh/u;

    iget-object v1, p0, Lah/w0;->c:Ljava/lang/Object;

    check-cast v1, Lcc/j;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/v;

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Lng/e;

    invoke-virtual {v0, v1}, Llh/v;->g(Lng/e;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_59
    iget-object v0, p0, Lah/w0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lah/w0;->c:Ljava/lang/Object;

    check-cast v1, Lpc/a;

    const/16 v2, 0xc

    invoke-static {v2, v0, v1}, Lsh/f2;->b(ILandroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_69
    iget-object v0, p0, Lah/w0;->b:Ljava/lang/Object;

    check-cast v0, Lnh/u;

    iget-object v1, p0, Lah/w0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    iput-object v1, v0, Lnh/u;->p:Ljava/lang/Integer;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_76
    iget-object v0, p0, Lah/w0;->b:Ljava/lang/Object;

    check-cast v0, Loh/i2;

    iget-object v1, p0, Lah/w0;->c:Ljava/lang/Object;

    check-cast v1, Lsh/x;

    invoke-static {v0, v1}, Loh/i2;->a(Loh/i2;Lsh/x;)Lcc/r;

    move-result-object v0

    return-object v0

    :pswitch_83
    iget-object v0, p0, Lah/w0;->b:Ljava/lang/Object;

    check-cast v0, Loh/b0;

    iget-object v1, p0, Lah/w0;->c:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v0, v1}, Loh/b0;->q(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_91
    iget-object v0, p0, Lah/w0;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    iget-object v1, p0, Lah/w0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v2, "pm"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "hwi"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/16 v3, 0x72

    const/4 v4, 0x0

    invoke-static {v0, v4, v2, v1, v3}, Lag/p;->c(Landroid/app/Activity;Ljava/lang/String;ZZI)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_b2
    iget-object v0, p0, Lah/w0;->b:Ljava/lang/Object;

    check-cast v0, Lah/d1$a;

    iget-object v1, p0, Lah/w0;->c:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    invoke-interface {v0, v1}, Lah/d1$a;->n(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_c0
    .packed-switch 0x0
        :pswitch_b2
        :pswitch_91
        :pswitch_83
        :pswitch_76
        :pswitch_69
        :pswitch_59
        :pswitch_3d
    .end packed-switch
.end method
