###### Class sh.o3 (sh.o3)
.class public final synthetic Lsh/o3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Lsh/o3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/o3;->c:Ljava/lang/Object;

    iput-object p2, p0, Lsh/o3;->d:Ljava/lang/Object;

    iput-object p3, p0, Lsh/o3;->b:Ljava/util/ArrayList;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/ArrayList;Ljava/lang/Object;Lsh/p3;)V
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, Lsh/o3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/o3;->b:Ljava/util/ArrayList;

    iput-object p2, p0, Lsh/o3;->c:Ljava/lang/Object;

    iput-object p3, p0, Lsh/o3;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    iget v0, p0, Lsh/o3;->a:I

    iget-object v1, p0, Lsh/o3;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_216

    iget-object v0, p0, Lsh/o3;->c:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/util/JsonReader;

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    move-object v6, p1

    check-cast v6, Ljava/lang/String;

    const-wide v0, 0x49df00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x49e400000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance v2, Loh/h;

    const/4 v7, 0x1

    iget-object v4, p0, Lsh/o3;->b:Ljava/util/ArrayList;

    invoke-direct/range {v2 .. v7}, Loh/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V

    invoke-static {v3, v2}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    goto :goto_3c

    :cond_39
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_3c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_3f
    move-object v0, v1

    check-cast v0, Lsh/p3;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, p0, Lsh/o3;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget-object v3, p0, Lsh/o3;->c:Ljava/lang/Object;

    if-lt p1, v2, :cond_58

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5b

    :cond_58
    invoke-virtual {v1, p1, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_5b
    instance-of p1, v3, Lng/e;

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-eqz p1, :cond_195

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    move-object v5, v3

    check-cast v5, Lng/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v6, 0x0

    :goto_73
    if-ge v2, p1, :cond_202

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    sget-object v8, Lah/r0;->a:Lah/r0$b;

    invoke-static {v7}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v8

    if-nez v8, :cond_87

    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    :cond_87
    const v9, 0x7fffffff

    if-nez v6, :cond_112

    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lng/e;

    invoke-virtual {v11}, Lng/e;->q()Lah/m1;

    move-result-object v11

    iget-object v11, v11, Lah/m1;->h:Ljava/lang/Integer;

    if-eqz v11, :cond_ab

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_ae

    :cond_ab
    const v11, 0x7fffffff

    :cond_ae
    :goto_ae
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_ce

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lng/e;

    invoke-virtual {v12}, Lng/e;->q()Lah/m1;

    move-result-object v12

    iget-object v12, v12, Lah/m1;->h:Ljava/lang/Integer;

    if-eqz v12, :cond_c7

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_ca

    :cond_c7
    const v12, 0x7fffffff

    :goto_ca
    if-le v11, v12, :cond_ae

    move v11, v12

    goto :goto_ae

    :cond_ce
    add-int/lit8 v9, v2, 0x1

    if-eq v11, v9, :cond_103

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_d6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_103

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lng/e;

    invoke-virtual {v10}, Lng/e;->q()Lah/m1;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iput-object v11, v10, Lah/m1;->h:Ljava/lang/Integer;

    sget-object v10, Lcc/r;->a:Lcc/r;

    sget-object v10, Lah/e2;->a:Lah/e2;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lah/e2;->i:Lah/v1;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lag/g0;->c:Lcc/n;

    iget-object v10, v10, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v10}, Lah/v1$a;->a()V

    goto :goto_d6

    :cond_103
    invoke-static {v7, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_18b

    const/4 v6, 0x1

    goto/16 :goto_18b

    :cond_10c
    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-direct {p1}, Ljava/util/NoSuchElementException;-><init>()V

    throw p1

    :cond_112
    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_18f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lng/e;

    invoke-virtual {v10}, Lng/e;->q()Lah/m1;

    move-result-object v10

    iget-object v10, v10, Lah/m1;->h:Ljava/lang/Integer;

    if-eqz v10, :cond_131

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_134

    :cond_131
    const v10, 0x7fffffff

    :cond_134
    :goto_134
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_154

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lng/e;

    invoke-virtual {v11}, Lng/e;->q()Lah/m1;

    move-result-object v11

    iget-object v11, v11, Lah/m1;->h:Ljava/lang/Integer;

    if-eqz v11, :cond_14d

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_150

    :cond_14d
    const v11, 0x7fffffff

    :goto_150
    if-le v10, v11, :cond_134

    move v10, v11

    goto :goto_134

    :cond_154
    add-int/lit8 v7, v2, 0x1

    if-ge v10, v7, :cond_18b

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_15c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_18b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    invoke-virtual {v8}, Lng/e;->q()Lah/m1;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v9, v10, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iput-object v9, v8, Lah/m1;->h:Ljava/lang/Integer;

    sget-object v8, Lcc/r;->a:Lcc/r;

    sget-object v8, Lah/e2;->a:Lah/e2;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lah/e2;->i:Lah/v1;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lag/g0;->c:Lcc/n;

    iget-object v8, v8, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v8}, Lah/v1$a;->a()V

    goto :goto_15c

    :cond_18b
    :goto_18b
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_73

    :cond_18f
    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-direct {p1}, Ljava/util/NoSuchElementException;-><init>()V

    throw p1

    :cond_195
    instance-of p1, v3, Lng/c;

    if-eqz p1, :cond_202

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    move-object v5, v3

    check-cast v5, Lng/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v6, 0x0

    :goto_1ab
    if-ge v2, p1, :cond_202

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/c;

    if-nez v6, :cond_1d8

    invoke-virtual {v7}, Lng/c;->p()Lah/r;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v9, v2, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iput-object v9, v8, Lah/r;->e:Ljava/lang/Integer;

    sget-object v8, Lcc/r;->a:Lcc/r;

    sget-object v8, Lah/e2;->a:Lah/e2;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lah/e2;->i:Lah/v1;

    invoke-virtual {v8}, Lah/v1;->m()V

    invoke-virtual {v7, v5}, Lng/c;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1ff

    const/4 v6, 0x1

    goto :goto_1ff

    :cond_1d8
    invoke-virtual {v7}, Lng/c;->p()Lah/r;

    move-result-object v7

    iget-object v8, v7, Lah/r;->e:Ljava/lang/Integer;

    if-eqz v8, :cond_1ff

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/lit8 v10, v2, 0x1

    if-ge v9, v10, :cond_1ff

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    add-int/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iput-object v8, v7, Lah/r;->e:Ljava/lang/Integer;

    sget-object v7, Lcc/r;->a:Lcc/r;

    sget-object v7, Lah/e2;->a:Lah/e2;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->i:Lah/v1;

    invoke-virtual {v7}, Lah/v1;->m()V

    :cond_1ff
    :goto_1ff
    add-int/lit8 v2, v2, 0x1

    goto :goto_1ab

    :cond_202
    iget-object p1, v0, Lsh/p3;->n:Lcc/j;

    iget-object v1, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Lng/c;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Lng/e;

    const/4 v4, 0x0

    const/16 v5, 0x18

    invoke-static/range {v0 .. v5}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_216
    .packed-switch 0x0
        :pswitch_3f
    .end packed-switch
.end method
