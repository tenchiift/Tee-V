###### Class ah.j4 (ah.j4)
.class public final synthetic Lah/j4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljh/j;


# direct methods
.method public synthetic constructor <init>(ILjh/j;)V
    .registers 3

    iput p1, p0, Lah/j4;->a:I

    iput-object p2, p0, Lah/j4;->b:Ljh/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lah/j4;->a:I

    packed-switch v0, :pswitch_data_a4

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    iget-object v1, p0, Lah/j4;->b:Ljh/j;

    invoke-virtual {v0, v1}, Lah/d5;->G(Ljh/j;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_14
    iget-object v0, p0, Lah/j4;->b:Ljh/j;

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljh/j;->l()Ljava/util/LinkedList;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljh/j;

    iget-object v5, v4, Ljh/j;->b:Lng/j;

    sget-object v6, Lah/d5$b;->a:[I

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aget v5, v6, v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_55

    iget-object v5, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v5}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v5

    iget-object v4, v4, Ljh/j;->m:Ljava/lang/String;

    const-string v6, "\ud83d\uddc0"

    invoke-static {v5, v6, v4}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_5b

    :cond_55
    iget-object v4, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v4}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v4

    :goto_5b
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_5f
    iget-object v2, v0, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->p:Ljava/lang/String;

    iget v0, v0, Ljh/j;->e:I

    new-instance v4, Ljh/d0$a;

    invoke-direct {v4, v0, v1, v3, v2}, Ljh/d0$a;-><init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    invoke-static {}, Ljh/d0;->a()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_75

    goto :goto_9b

    :cond_75
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_7a
    if-ge v2, v1, :cond_9b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljh/d0$a;

    iget-object v5, v3, Ljh/d0$a;->a:Ljava/lang/String;

    iget-object v6, v4, Ljh/d0$a;->a:Ljava/lang/String;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7a

    iget-object v3, v3, Ljh/d0$a;->b:Ljava/lang/Object;

    iget-object v5, v4, Ljh/d0$a;->b:Ljava/lang/Object;

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7a

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_a3

    :cond_9b
    :goto_9b
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Ljh/d0;->b(Ljava/util/ArrayList;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_a3
    return-object v0

    :pswitch_data_a4
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
