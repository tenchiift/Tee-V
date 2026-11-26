###### Class og.w (og.w)
.class public final synthetic Log/w;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Log/w;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Log/w;->a:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_7e

    check-cast p1, Ljava/lang/String;

    sget-object v0, Lvh/b0;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :pswitch_1b
    check-cast p1, Lnh/u;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lfh/t;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lfh/t;-><init>(I)V

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v2, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_41
    check-cast p1, Lnh/u;

    new-instance p1, Lcc/o;

    const/16 v0, 0x18e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p1, v0, v1, v1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :pswitch_4f
    check-cast p1, Lnh/u;

    new-instance p1, Lcc/o;

    const/16 v0, 0xef

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p1, v0, v1, v1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :pswitch_5d
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1301eb

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_6d
    check-cast p1, Landroid/view/View;

    new-instance v0, Loh/d4$c;

    invoke-direct {v0, p1}, Loh/d4$c;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_75
    check-cast p1, Log/a0$a;

    new-instance p1, Lvg/g1;

    invoke-direct {p1, v1}, Lvg/g1;-><init>(Ljava/lang/Object;)V

    return-object p1

    nop

    :pswitch_data_7e
    .packed-switch 0x0
        :pswitch_75
        :pswitch_6d
        :pswitch_5d
        :pswitch_4f
        :pswitch_41
        :pswitch_1b
    .end packed-switch
.end method
