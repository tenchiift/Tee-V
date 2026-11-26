###### Class oh.q (oh.q)
.class public final synthetic Loh/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpc/a;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lpc/a;Ljava/lang/Object;I)V
    .registers 4

    iput p3, p0, Loh/q;->a:I

    iput-object p1, p0, Loh/q;->b:Lpc/a;

    iput-object p2, p0, Loh/q;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Loh/q;->a:I

    iget-object v1, p0, Loh/q;->c:Ljava/lang/Object;

    iget-object v2, p0, Loh/q;->b:Lpc/a;

    packed-switch v0, :pswitch_data_be

    check-cast v2, Lah/p1;

    check-cast v1, Lsh/g4;

    check-cast p1, Lng/e;

    check-cast p2, Lng/c;

    invoke-virtual {v2}, Lah/p1;->invoke()Ljava/lang/Object;

    iget-boolean v0, v1, Lsh/g4;->e:Z

    if-eqz v0, :cond_21

    iget-object v0, v1, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_1d

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    :goto_1e
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_21
    iget-object v0, v1, Lsh/g4;->h:Lpc/p;

    invoke-interface {v0, p1, p2}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_29
    check-cast v1, Ljava/lang/String;

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    const-wide v3, 0x73b300000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x73bb00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_47
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v4, 0x73af00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-virtual {v3}, Lah/m1;->b()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-static {v5, v1}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v4}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Lah/m1;->e(Ljava/util/List;)V

    sget-object v3, Lcc/r;->a:Lcc/r;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->i:Lah/v1;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lag/g0;->c:Lcc/n;

    iget-object v3, v3, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v3}, Lah/v1$a;->a()V

    goto :goto_47

    :cond_8c
    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_92
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_ac

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lng/e;

    invoke-virtual {p2}, Lng/e;->q()Lah/m1;

    move-result-object p2

    new-instance v0, Ljg/b;

    const/4 v3, 0x2

    invoke-direct {v0, v1, v3}, Ljg/b;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p2, v0}, Lah/m1;->a(Lpc/l;)V

    goto :goto_92

    :cond_ac
    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->e:Lah/i0;

    invoke-static {p1}, Lah/i0;->q(Lah/i0;)V

    if-eqz v2, :cond_bb

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_bb
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_29
    .end packed-switch
.end method
