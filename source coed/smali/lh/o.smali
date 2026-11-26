###### Class lh.o (lh.o)
.class public final synthetic Llh/o;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Llh/o;->a:I

    iput-object p1, p0, Llh/o;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Llh/o;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v2, p0, Llh/o;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_d8

    check-cast v2, Landroid/app/Activity;

    check-cast p1, Lng/e;

    check-cast p2, Lng/h;

    invoke-static {v2, p1, p2}, Lvh/h0;->h(Landroid/app/Activity;Lng/e;Lng/h;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_15
    check-cast v2, Lpc/a;

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    const-wide v3, 0x731d00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x732500000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_31
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x731300000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v3, v0, Lah/m1;->g:Ljava/lang/Boolean;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    goto :goto_31

    :cond_64
    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lng/e;

    invoke-virtual {p2}, Lng/e;->q()Lah/m1;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x731800000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p2, Lah/m1;->g:Ljava/lang/Boolean;

    sget-object p2, Lcc/r;->a:Lcc/r;

    sget-object p2, Lah/e2;->a:Lah/e2;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p2, Lah/e2;->i:Lah/v1;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object p2, p2, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p2}, Lah/v1$a;->a()V

    goto :goto_6a

    :cond_9c
    if-eqz v2, :cond_a1

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_a1
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_a4
    check-cast v2, Lcg/z;

    move-object v3, p1

    check-cast v3, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide p1, 0x681900000000L

    invoke-static {p1, p2, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0x681d00000000L

    invoke-static {p1, p2, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lah/d5;->o(Ljava/lang/String;)Ljh/j;

    move-result-object v4

    if-eqz v4, :cond_d4

    const/4 v7, 0x0

    const/16 v8, 0x1c

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    :cond_d4
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_d8
    .packed-switch 0x0
        :pswitch_a4
        :pswitch_15
    .end packed-switch
.end method
