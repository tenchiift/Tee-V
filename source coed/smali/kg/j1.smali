###### Class kg.j1 (kg.j1)
.class public final synthetic Lkg/j1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lkg/j1;->a:I

    iput-object p1, p0, Lkg/j1;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/j1;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/j1;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Lkg/j1;->a:I

    iget-object v1, p0, Lkg/j1;->d:Ljava/lang/Object;

    iget-object v2, p0, Lkg/j1;->c:Ljava/lang/Object;

    iget-object v3, p0, Lkg/j1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_f6

    check-cast v3, Landroid/app/Activity;

    check-cast v2, Lng/e;

    check-cast v1, Lng/a;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1d

    invoke-static {v3, v2, v1}, Lph/a;->a(Landroid/app/Activity;Lng/e;Lng/a;)V

    goto :goto_55

    :cond_1d
    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Lah/m1;->b()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-static {v3, p1}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Lah/m1;->e(Ljava/util/List;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object p1, p1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p1}, Lah/v1$a;->a()V

    sget-object p1, Lah/e2;->e:Lah/i0;

    invoke-static {p1}, Lah/i0;->q(Lah/i0;)V

    invoke-virtual {v1}, Lng/a;->invoke()Ljava/lang/Object;

    :goto_55
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_58
    check-cast v3, Lmg/h;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lsh/x;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v3, Lmg/h;->a:Landroid/app/Activity;

    invoke-virtual {v3, v0, v2, p1, v1}, Lmg/h;->c(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lsh/x;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_68
    check-cast v3, Lkg/k;

    check-cast v2, Lkg/c3;

    move-object v4, v1

    check-cast v4, Ljava/util/ArrayList;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_ef

    iget-object v0, v2, Lkg/c3;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_80

    goto :goto_81

    :cond_80
    const/4 p1, 0x0

    :goto_81
    if-eqz p1, :cond_ef

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    iget-object v1, v2, Lkg/c3;->a:Ljava/lang/String;

    iget-object v0, v0, Lah/d5;->b:Ljh/j;

    iget-object v0, v0, Ljh/j;->d:Lag/y;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_99
    :goto_99
    move-object v6, v0

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b1

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljh/j;

    iget v7, v7, Ljh/j;->e:I

    if-nez v7, :cond_99

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_99

    :cond_b1
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :cond_b7
    :goto_b7
    if-ge v7, v0, :cond_d7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Ljh/j;

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v9, v1, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-eqz v9, :cond_b7

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v9, v1, p1, v6}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljh/j;->k(Ljava/lang/String;)V

    goto :goto_b7

    :cond_d7
    iput-object p1, v2, Lkg/c3;->a:Ljava/lang/String;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v0, Lkg/g3;->o4:Lkg/g3;

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const-string v5, ";"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    :cond_ef
    invoke-static {v3}, Lkg/n1;->a(Lkg/k;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_f6
    .packed-switch 0x0
        :pswitch_68
        :pswitch_58
    .end packed-switch
.end method
