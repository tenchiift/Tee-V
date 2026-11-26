###### Class kg.r (kg.r)
.class public final synthetic Lkg/r;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Lkg/k;I)V
    .registers 3

    iput p2, p0, Lkg/r;->a:I

    iput-object p1, p0, Lkg/r;->b:Lkg/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lkg/r;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lkg/r;->b:Lkg/k;

    packed-switch v0, :pswitch_data_112

    iget-object v0, v2, Lkg/k;->a:Landroid/app/Activity;

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lkg/n;

    invoke-direct {v3, v0, v1}, Lkg/n;-><init>(Landroid/app/Activity;I)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_17
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lkg/g3;->j:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lkg/g3;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    array-length v4, v0

    const/4 v5, 0x0

    :goto_2b
    if-ge v5, v4, :cond_40

    aget-object v6, v0, v5

    sget-object v7, Lkg/g3;->k1:Lkg/g3;

    if-ne v6, v7, :cond_34

    goto :goto_3d

    :cond_34
    invoke-virtual {v6}, Lkg/g3;->x()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_3d

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3d
    :goto_3d
    add-int/lit8 v5, v5, 0x1

    goto :goto_2b

    :cond_40
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v4, 0x0

    if-nez v0, :cond_71

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-static {v5}, Ldc/a0;->c(I)I

    move-result v5

    const/16 v6, 0x10

    if-ge v5, v6, :cond_57

    const/16 v5, 0x10

    :cond_57
    invoke-direct {v0, v5}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_5f
    if-ge v6, v5, :cond_6e

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    move-object v8, v7

    check-cast v8, Lkg/g3;

    invoke-interface {v0, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5f

    :cond_6e
    invoke-static {v0, v1}, Lkg/g3$a;->a(Ljava/util/Map;Z)V

    :cond_71
    sget-object v0, Lcg/z;->m:Lag/z;

    invoke-static {v4}, Lcg/z$a;->a(Lpc/l;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_82
    :goto_82
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcg/z;

    iget-boolean v8, v7, Lcg/z;->d:Z

    if-nez v8, :cond_82

    invoke-virtual {v7}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Lcg/z;->b()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_82

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_82

    :cond_a5
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_be

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v6, 0x0

    :goto_b0
    if-ge v6, v0, :cond_be

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lcg/z;

    invoke-virtual {v7, v4}, Lcg/z;->e(Ljava/lang/Object;)V

    goto :goto_b0

    :cond_be
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    sget-object v0, Lcg/l;->z:Ljc/a;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_da

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcg/l;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v4}, Lcg/k;->h(Lcg/l;Ljava/lang/String;)V

    goto :goto_c7

    :cond_da
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_f5

    array-length v3, v0

    :goto_eb
    if-ge v1, v3, :cond_f5

    aget-object v4, v0, v1

    invoke-static {v4}, Lnc/d;->w(Ljava/io/File;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_eb

    :cond_f5
    iget-object v0, v2, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finishAndRemoveTask()V

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lstudio/scillarium/ottnavigator/b;->c(Landroid/content/Context;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_107
    iget-object v0, v2, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_10e

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_10e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_112
    .packed-switch 0x0
        :pswitch_107
        :pswitch_17
    .end packed-switch
.end method
