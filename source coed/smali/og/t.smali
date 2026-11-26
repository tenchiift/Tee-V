###### Class og.t (og.t)
.class public final synthetic Log/t;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Log/t;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Log/t;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v0, :pswitch_data_a0

    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304a8

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f13011c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, " ("

    const-string v2, ")"

    invoke-static {p1, v1, v0, v2}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2a
    check-cast p1, Lng/e;

    invoke-virtual {p1}, Lng/e;->u()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_37
    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_3e
    check-cast p1, Landroid/view/View;

    const-wide v2, 0x826d00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Loh/p1$b;

    invoke-direct {v0, p1}, Loh/p1$b;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_4e
    check-cast p1, Landroid/view/View;

    new-instance v0, Lsh/p3$h;

    invoke-direct {v0, p1}, Lsh/p3$h;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_56
    check-cast p1, Lnh/u;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lfh/g0;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lfh/g0;-><init>(I)V

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v2, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_7c
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x67

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_86
    check-cast p1, Log/a0$a;

    const-wide v2, 0x5ab900000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/x0;

    const-wide v2, 0x527d00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lvg/x0;-><init>(Ljava/lang/String;)V

    return-object p1

    nop

    :pswitch_data_a0
    .packed-switch 0x0
        :pswitch_86
        :pswitch_7c
        :pswitch_56
        :pswitch_4e
        :pswitch_3e
        :pswitch_37
        :pswitch_2a
    .end packed-switch
.end method
