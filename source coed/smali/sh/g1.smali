###### Class sh.g1 (sh.g1)
.class public final synthetic Lsh/g1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lsh/g1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lsh/g1;->a:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_88

    check-cast p1, Lng/h;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_b
    check-cast p1, Lnh/u;

    new-instance v0, Lcc/o;

    const/16 v2, 0x40d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v3, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object v3, v1

    :goto_1d
    invoke-virtual {v3}, Log/i0;->q()Z

    move-result v3

    if-nez v3, :cond_27

    const v3, 0x7f130417

    goto :goto_2a

    :cond_27
    const v3, 0x7f130415

    :goto_2a
    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_3b

    move-object v1, p1

    :cond_3b
    invoke-virtual {v1}, Log/i0;->q()Z

    move-result p1

    if-nez p1, :cond_45

    const p1, 0x7f130416

    goto :goto_48

    :cond_45
    const p1, 0x7f130414

    :goto_48
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, v3, p1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :pswitch_54
    check-cast p1, Lnh/u;

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object p1, p1, Lnh/u;->b:Lng/e;

    invoke-static {p1}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_62

    const/4 p1, 0x1

    goto :goto_63

    :cond_62
    const/4 p1, 0x0

    :goto_63
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_68
    check-cast p1, Lnh/u;

    new-instance v0, Lcc/o;

    const/16 v2, 0x837

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object p1, p1, Lnh/u;->b:Lng/e;

    iget-object p1, p1, Lng/e;->c:Ljava/lang/String;

    invoke-direct {v0, v2, v1, p1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :pswitch_7a
    check-cast p1, Lqg/d;

    iget-object p1, p1, Lqg/d;->b:Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_85

    goto :goto_87

    :cond_85
    const-string p1, "unknown"

    :goto_87
    return-object p1

    :pswitch_data_88
    .packed-switch 0x0
        :pswitch_7a
        :pswitch_68
        :pswitch_54
        :pswitch_b
    .end packed-switch
.end method
