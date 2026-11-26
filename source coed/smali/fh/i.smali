###### Class fh.i (fh.i)
.class public final Lfh/i;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/app/Activity;Lng/e;Ljava/util/List;)Lng/e;
    .registers 11

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_9a

    :cond_c
    invoke-static {p1}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v1

    if-nez v1, :cond_14

    goto/16 :goto_9a

    :cond_14
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    check-cast p2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_24
    :goto_24
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    invoke-static {v4}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v4

    if-eqz v4, :cond_24

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_24

    :cond_3a
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_40
    if-ge v5, p2, :cond_7a

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Log/m;

    iget-object v7, v6, Log/m;->a:Log/a0$a;

    if-eqz v7, :cond_4f

    goto :goto_50

    :cond_4f
    move-object v7, v0

    :goto_50
    iget v7, v7, Log/a0$a;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v6, v6, Log/m;->a:Log/a0$a;

    if-eqz v6, :cond_5b

    goto :goto_5c

    :cond_5b
    move-object v6, v0

    :goto_5c
    iget v6, v6, Log/a0$a;->a:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_6f

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_70

    :cond_6f
    const/4 v6, 0x0

    :goto_70
    add-int/lit8 v6, v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_40

    :cond_7a
    iget-object p2, v1, Log/m;->a:Log/a0$a;

    if-eqz p2, :cond_7f

    goto :goto_80

    :cond_7f
    move-object p2, v0

    :goto_80
    iget p2, p2, Log/a0$a;->a:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-eqz p2, :cond_93

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_94

    :cond_93
    const/4 p2, 0x0

    :goto_94
    invoke-virtual {v1}, Log/m;->w()I

    move-result v1

    if-le v1, p2, :cond_9b

    :goto_9a
    return-object p1

    :cond_9b
    sget-object v3, Lah/r0;->a:Lah/r0$b;

    invoke-static {p1}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_e6

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_dc

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lng/e;

    invoke-static {v5}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v5

    if-nez v5, :cond_bb

    goto :goto_dd

    :cond_bb
    invoke-virtual {v5}, Log/m;->w()I

    move-result v6

    iget-object v5, v5, Log/m;->a:Log/a0$a;

    if-eqz v5, :cond_c4

    goto :goto_c5

    :cond_c4
    move-object v5, v0

    :goto_c5
    iget v5, v5, Log/a0$a;->a:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_d8

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_d9

    :cond_d8
    const/4 v5, 0x0

    :goto_d9
    if-le v6, v5, :cond_a7

    goto :goto_dd

    :cond_dc
    move-object v3, v0

    :goto_dd
    check-cast v3, Lng/e;

    if-eqz v3, :cond_e6

    const/4 p0, 0x6

    invoke-static {p0, v3}, Lah/r0;->e(ILng/e;)V

    return-object v3

    :cond_e6
    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v2, 0x7f130444

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ["

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-object v0
.end method
