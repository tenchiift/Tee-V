###### Class h.b (h.b)
.class public final Lh/b;
.super Lh/a;


# virtual methods
.method public final a(Ljava/lang/Object;)Landroid/content/Intent;
    .registers 4

    check-cast p1, [Ljava/lang/String;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "androidx.activity.result.contract.action.REQUEST_PERMISSIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "androidx.activity.result.contract.extra.PERMISSIONS"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    return-object p1
.end method

.method public final b(Landroid/content/Context;Ljava/lang/Object;)Lh/a$a;
    .registers 7

    check-cast p2, [Ljava/lang/String;

    array-length v0, p2

    if-nez v0, :cond_d

    new-instance p1, Lh/a$a;

    sget-object p2, Ldc/v;->a:Ldc/v;

    invoke-direct {p1, p2}, Lh/a$a;-><init>(Ljava/lang/Object;)V

    return-object p1

    :cond_d
    array-length v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v0, :cond_1f

    aget-object v3, p2, v2

    invoke-static {p1, v3}, Lj0/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_1d

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_1d
    const/4 p1, 0x0

    return-object p1

    :cond_1f
    array-length p1, p2

    invoke-static {p1}, Ldc/a0;->c(I)I

    move-result p1

    const/16 v0, 0x10

    if-ge p1, v0, :cond_2a

    const/16 p1, 0x10

    :cond_2a
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, p1}, Ljava/util/LinkedHashMap;-><init>(I)V

    array-length p1, p2

    :goto_30
    if-ge v1, p1, :cond_3c

    aget-object v2, p2, v1

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    :cond_3c
    new-instance p1, Lh/a$a;

    invoke-direct {p1, v0}, Lh/a$a;-><init>(Ljava/lang/Object;)V

    return-object p1
.end method

.method public final c(ILandroid/content/Intent;)Ljava/lang/Object;
    .registers 8

    const/4 v0, -0x1

    if-eq p1, v0, :cond_5

    goto/16 :goto_74

    :cond_5
    if-nez p2, :cond_8

    goto :goto_74

    :cond_8
    const-string p1, "androidx.activity.result.contract.extra.PERMISSIONS"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const-string v0, "androidx.activity.result.contract.extra.PERMISSION_GRANT_RESULTS"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object p2

    if-eqz p2, :cond_74

    if-nez p1, :cond_19

    goto :goto_74

    :cond_19
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    array-length v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_22
    if-ge v3, v1, :cond_35

    aget v4, p2, v3

    if-nez v4, :cond_2a

    const/4 v4, 0x1

    goto :goto_2b

    :cond_2a
    const/4 v4, 0x0

    :goto_2b
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    :cond_35
    invoke-static {p1}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p1

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_52
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6f

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    new-instance v3, Lcc/j;

    invoke-direct {v3, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_52

    :cond_6f
    invoke-static {v2}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :cond_74
    :goto_74
    sget-object p1, Ldc/v;->a:Ldc/v;

    return-object p1
.end method
