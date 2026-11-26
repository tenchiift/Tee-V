###### Class hh.j (hh.j)
.class public final synthetic Lhh/j;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lag/a0;Ljava/lang/String;Lpc/a;Lpc/p;)V
    .registers 7

    const/4 v0, 0x1

    iput v0, p0, Lhh/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/j;->c:Ljava/lang/Object;

    iput-object p2, p0, Lhh/j;->d:Ljava/lang/Object;

    iput-object p3, p0, Lhh/j;->b:Ljava/lang/Object;

    iput-object p4, p0, Lhh/j;->e:Ljava/lang/Object;

    iput-object p5, p0, Lhh/j;->f:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 7

    iput p6, p0, Lhh/j;->a:I

    iput-object p1, p0, Lhh/j;->c:Ljava/lang/Object;

    iput-object p2, p0, Lhh/j;->b:Ljava/lang/Object;

    iput-object p3, p0, Lhh/j;->d:Ljava/lang/Object;

    iput-object p4, p0, Lhh/j;->e:Ljava/lang/Object;

    iput-object p5, p0, Lhh/j;->f:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lhh/j;->a:I

    iget-object v1, p0, Lhh/j;->f:Ljava/lang/Object;

    iget-object v2, p0, Lhh/j;->e:Ljava/lang/Object;

    iget-object v3, p0, Lhh/j;->d:Ljava/lang/Object;

    iget-object v4, p0, Lhh/j;->b:Ljava/lang/Object;

    iget-object v5, p0, Lhh/j;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_c0

    check-cast v5, Lng/e;

    check-cast v4, Landroid/app/Activity;

    check-cast v3, Lpc/a;

    check-cast v2, Lpc/l;

    check-cast v1, Lpc/l;

    invoke-static {v4, v5, v3, v2, v1}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1f
    check-cast v5, Landroid/app/Activity;

    check-cast v3, Lag/a0;

    check-cast v4, Ljava/lang/String;

    check-cast v2, Lpc/a;

    check-cast v1, Lpc/p;

    invoke-static {v5, v3, v4, v2, v1}, Lhh/f0;->a(Landroid/app/Activity;Lag/a0;Ljava/lang/String;Lpc/a;Lpc/p;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2f
    check-cast v5, Lhh/o;

    check-cast v4, Ljava/lang/String;

    check-cast v3, Lhh/m;

    check-cast v2, Lhh/o$a;

    iget-object v0, v2, Lhh/o$a;->a:Ljava/util/List;

    check-cast v1, Lhh/z;

    iget-object v2, v5, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "loading from provider api, "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u2026"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v2, v1, Lhh/z;->c:Ljava/util/List;

    const/4 v4, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_73

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-le v7, v4, :cond_62

    goto :goto_73

    :cond_62
    sget-object v7, Log/a0;->a:Log/a0;

    invoke-static {v2}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2, v4}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v2

    goto :goto_74

    :cond_73
    :goto_73
    move-object v2, v6

    :goto_74
    if-nez v2, :cond_77

    goto :goto_bc

    :cond_77
    iget-object v7, v2, Log/a0$a;->j:Log/m;

    if-eqz v7, :cond_7c

    goto :goto_7d

    :cond_7c
    move-object v7, v6

    :goto_7d
    invoke-virtual {v7}, Log/m;->x()I

    move-result v7

    if-eq v7, v4, :cond_a6

    sget-object v8, Lkg/g3;->N0:Lkg/g3;

    invoke-virtual {v8, v4}, Lkg/g3;->l(Z)Z

    move-result v4

    if-nez v4, :cond_8c

    goto :goto_a6

    :cond_8c
    sget-object v4, Lah/e2;->a:Lah/e2;

    check-cast v0, Ljava/lang/Iterable;

    const/4 v6, 0x5

    invoke-static {v0, v6}, Ldc/s;->T(Ljava/lang/Iterable;I)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v6, Ldc/r;

    invoke-direct {v6, v0}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v0, Lhh/l;

    invoke-direct {v0, v3, v2, v1, v5}, Lhh/l;-><init>(Lhh/m;Log/a0$a;Lhh/z;Lhh/o;)V

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6, v0, v7}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    goto :goto_bc

    :cond_a6
    :goto_a6
    iget-boolean v3, v2, Log/a0$a;->k:Z

    if-nez v3, :cond_ab

    goto :goto_bc

    :cond_ab
    iget-object v2, v2, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_b0

    move-object v6, v2

    :cond_b0
    check-cast v0, Ljava/util/Collection;

    new-instance v2, Lhh/n;

    invoke-direct {v2, v5, v1}, Lhh/n;-><init>(Lhh/o;Lhh/z;)V

    check-cast v0, Ljava/util/List;

    invoke-virtual {v6, v0, v5, v2}, Log/m;->H(Ljava/util/List;Lhh/o;Lhh/n;)V

    :goto_bc
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_c0
    .packed-switch 0x0
        :pswitch_2f
        :pswitch_1f
    .end packed-switch
.end method

###### Class hh.l (hh.l)
.class public final synthetic Lhh/l;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Log/a0$a;

.field public final synthetic b:Lhh/z;

.field public final synthetic c:Lhh/o;


# direct methods
.method public synthetic constructor <init>(Lhh/m;Log/a0$a;Lhh/z;Lhh/o;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lhh/l;->a:Log/a0$a;

    iput-object p3, p0, Lhh/l;->b:Lhh/z;

    iput-object p4, p0, Lhh/l;->c:Lhh/o;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Lhh/l;->a:Log/a0$a;

    iget-boolean v1, v0, Log/a0$a;->k:Z

    if-nez v1, :cond_9

    goto :goto_1f

    :cond_9
    iget-object v0, v0, Log/a0$a;->j:Log/m;

    if-eqz v0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    check-cast p1, Ljava/util/Collection;

    new-instance v1, Lhh/n;

    iget-object v2, p0, Lhh/l;->c:Lhh/o;

    iget-object v3, p0, Lhh/l;->b:Lhh/z;

    invoke-direct {v1, v2, v3}, Lhh/n;-><init>(Lhh/o;Lhh/z;)V

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1, v2, v1}, Log/m;->H(Ljava/util/List;Lhh/o;Lhh/n;)V

    :goto_1f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
