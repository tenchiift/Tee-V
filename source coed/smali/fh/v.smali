###### Class fh.v (fh.v)
.class public final synthetic Lfh/v;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/v;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Lfh/v;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_ca

    check-cast p1, Lnh/u;

    check-cast p2, Lsh/q1;

    invoke-virtual {p2}, Lsh/q1;->y()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_11
    check-cast p1, Lag/a0;

    check-cast p2, Lag/a0;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v3, p1, Lag/a0;->a:J

    const/16 p1, 0x16d

    invoke-static {p1, v3, v4}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long p1, v3, v5

    if-gez p1, :cond_2b

    goto :goto_42

    :cond_2b
    if-eqz p2, :cond_41

    iget-wide p1, p2, Lag/a0;->a:J

    const/16 v0, 0xb6

    invoke-static {v0, p1, p2}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    cmp-long v0, p1, v3

    if-gez v0, :cond_41

    goto :goto_42

    :cond_41
    const/4 v1, 0x0

    :goto_42
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_47
    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v3, 0x672d00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x673100000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v3, 0x7

    invoke-static {p2, v2, v2, v3}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    const-wide v2, 0x673300000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-wide v2, 0x673800000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lsh/g4;

    new-instance v5, Lcom/unity3d/services/core/configuration/a;

    invoke-direct {v5, p1, v1}, Lcom/unity3d/services/core/configuration/a;-><init>(Ljava/lang/Object;I)V

    new-instance v6, Llh/n;

    invoke-direct {v6, p1}, Llh/n;-><init>(Landroid/app/Activity;)V

    const/16 v7, 0x66

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v7}, Lsh/g4;-><init>(Lng/c;Lng/e;Lpc/p;Lpc/q;I)V

    invoke-virtual {v2, p1}, Lsh/g4;->m(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_8f
    check-cast p1, Landroid/content/Context;

    check-cast p2, Lpc/a;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lig/h;

    invoke-direct {v0, p1}, Lig/h;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lig/h;->a()Z

    move-result p1

    if-eqz p1, :cond_ac

    invoke-static {}, Lhg/b;->c()Z

    move-result p1

    if-eqz p1, :cond_ac

    invoke-interface {p2}, Lpc/a;->invoke()Ljava/lang/Object;

    goto :goto_b4

    :cond_ac
    new-instance p1, Lig/a;

    invoke-direct {p1, v2, v0, p2}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1}, Lag/g0;->d(Lpc/a;)V

    :goto_b4
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_b7
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    iget-object p1, p1, Lfh/i0$b;->a:Log/a0$a;

    iget-object p1, p1, Log/a0$a;->g:Ljava/lang/String;

    return-object p1

    :pswitch_c0
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    iget-object p1, p1, Lfh/i0$b;->a:Log/a0$a;

    iget-object p1, p1, Log/a0$a;->h:Ljava/lang/String;

    return-object p1

    nop

    :pswitch_data_ca
    .packed-switch 0x0
        :pswitch_c0
        :pswitch_b7
        :pswitch_8f
        :pswitch_47
        :pswitch_11
    .end packed-switch
.end method

###### Class lh.n (lh.n)
.class public final synthetic Llh/n;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/n;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    move-object v3, p1

    check-cast v3, Lng/h;

    move-object v2, p2

    check-cast v2, Lng/e;

    check-cast p3, Lng/c;

    const-wide p1, 0x671c00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0x672100000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0x672400000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p3, :cond_29

    iget-object p1, p3, Lng/c;->c:Ljava/lang/String;

    goto :goto_31

    :cond_29
    iget-object p1, v2, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_30

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_31

    :cond_30
    const/4 p1, 0x0

    :goto_31
    iget-object p2, v2, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, p1, p2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x3e0

    iget-object v0, p0, Llh/n;->a:Landroid/app/Activity;

    const/4 v1, 0x1

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
