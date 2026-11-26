###### Class mh.i (mh.i)
.class public final synthetic Lmh/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILmh/p;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lmh/i;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lmh/i;->c:Ljava/lang/Object;

    iput p1, p0, Lmh/i;->b:I

    return-void
.end method

.method public synthetic constructor <init>(ILvh/r0;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lmh/i;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lmh/i;->b:I

    iput-object p2, p0, Lmh/i;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lmh/i;->a:I

    packed-switch v0, :pswitch_data_8e

    iget-object v0, p0, Lmh/i;->c:Ljava/lang/Object;

    check-cast v0, Lvh/r0;

    iget-object v1, v0, Lvh/r0;->b:Log/a0$a;

    iget v2, p0, Lmh/i;->b:I

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x0

    if-gez v2, :cond_21

    iget-object v5, v1, Log/a0$a;->m:Lag/z;

    const-wide v6, 0x9a800000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3, v4}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_33

    :cond_21
    iget-object v5, v1, Log/a0$a;->m:Lag/z;

    const-wide v6, 0x9ac00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_33
    invoke-static {v4}, Lvh/r0;->d(Lpc/a;)V

    invoke-virtual {v0}, Lvh/r0;->e()V

    if-lez v2, :cond_7d

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/16 v2, 0x33

    const/4 v3, 0x0

    invoke-static {v0, v4, v3, v2}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_54
    :goto_54
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lng/e;

    iget v5, v5, Lng/e;->m:I

    iget v6, v1, Log/a0$a;->a:I

    if-ne v5, v6, :cond_54

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_54

    :cond_6b
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_6f
    if-ge v3, v0, :cond_7d

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, v3, 0x1

    check-cast v1, Lng/e;

    const/4 v4, 0x1

    iput-boolean v4, v1, Lng/e;->k:Z

    goto :goto_6f

    :cond_7d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_80
    iget-object v0, p0, Lmh/i;->c:Ljava/lang/Object;

    check-cast v0, Lmh/p;

    iget v1, p0, Lmh/i;->b:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lmh/p;->g(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_80
    .end packed-switch
.end method
