###### Class mg.u (mg.u)
.class public final synthetic Lmg/u;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lmg/u;->a:I

    iput-object p1, p0, Lmg/u;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lmg/u;->a:I

    iget-object v1, p0, Lmg/u;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_138

    check-cast v1, Lpc/a;

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    const-wide v2, 0x72ee00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x72f600000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_25
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_56

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v2, v0, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    goto :goto_25

    :cond_40
    iput-object v3, v0, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    goto :goto_25

    :cond_56
    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_99

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lng/e;

    invoke-virtual {p2}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v2, v0, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_77

    goto :goto_5c

    :cond_77
    const-string v2, "p_k"

    invoke-virtual {p2, v2}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_82

    iput-object v3, v0, Lah/m1;->j:Ljava/lang/Boolean;

    goto :goto_85

    :cond_82
    const/4 p2, 0x0

    iput-object p2, v0, Lah/m1;->j:Ljava/lang/Boolean;

    :goto_85
    sget-object p2, Lcc/r;->a:Lcc/r;

    sget-object p2, Lah/e2;->a:Lah/e2;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p2, Lah/e2;->i:Lah/v1;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object p2, p2, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p2}, Lah/v1$a;->a()V

    goto :goto_5c

    :cond_99
    if-eqz v1, :cond_9e

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_9e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_a1
    check-cast v1, Lmg/t$d$a;

    check-cast p1, Lag/n;

    check-cast p2, Lcc/j;

    iget-object v0, p2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object p2, p2, Lcc/j;->b:Ljava/lang/Object;

    check-cast p2, Ljh/j;

    iget-object v1, v1, Lmg/t$d$a;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Lag/n;->a(Ljava/util/List;)V

    iget-object v0, p2, Ljh/j;->b:Lng/j;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Lag/n;->c(B)V

    iget v0, p2, Ljh/j;->e:I

    invoke-virtual {p1, v0}, Lag/n;->d(I)V

    iget v0, p2, Ljh/j;->f:I

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Lag/n;->c(B)V

    iget-object v0, p2, Ljh/j;->g:Ljava/lang/Integer;

    if-eqz v0, :cond_d2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_d3

    :cond_d2
    const/4 v0, 0x0

    :goto_d3
    invoke-virtual {p1, v0}, Lag/n;->d(I)V

    iget-wide v2, p2, Ljh/j;->h:J

    const-wide v4, 0x7fffffffffffffffL

    const/4 v0, -0x1

    cmp-long v6, v2, v4

    if-nez v6, :cond_e4

    const/4 v3, -0x1

    goto :goto_e8

    :cond_e4
    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int v3, v2

    :goto_e8
    invoke-virtual {p1, v3}, Lag/n;->d(I)V

    iget-object v2, p2, Ljh/j;->i:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v2, p2, Ljh/j;->j:Ljava/lang/String;

    invoke-virtual {p1, v2}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v2, p2, Ljh/j;->k:Ljava/lang/Integer;

    if-eqz v2, :cond_fd

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_fd
    invoke-virtual {p1, v0}, Lag/n;->d(I)V

    iget-object v0, p2, Ljh/j;->m:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v0, p2, Ljh/j;->p:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Lag/n;->b(Ljava/util/Map;)V

    iget-object v0, p2, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p1, Lag/n;->a:Loe/i;

    if-eqz v0, :cond_119

    const/16 v0, -0x3d

    goto :goto_11b

    :cond_119
    const/16 v0, -0x3e

    :goto_11b
    invoke-virtual {v2, v0}, Loe/i;->v(B)V

    iget v0, p2, Ljh/j;->q:I

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Lag/n;->c(B)V

    iget v0, p2, Ljh/j;->r:I

    invoke-virtual {p1, v0}, Lag/n;->d(I)V

    iget-object v0, p2, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lag/n;->e(Ljava/lang/String;)V

    iget-object p1, p1, Lag/n;->b:Loe/i;

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    invoke-static {p1, p2, v1}, Lfg/d;->b(Loe/i;Lfg/c;Ljava/lang/StringBuilder;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_138
    .packed-switch 0x0
        :pswitch_a1
    .end packed-switch
.end method
