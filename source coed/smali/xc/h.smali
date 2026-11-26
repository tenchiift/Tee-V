###### Class xc.h (xc.h)
.class public Lxc/h;
.super Lh3/k;


# direct methods
.method public static i(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    invoke-static {p0}, Lxc/n;->M(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_10
    :goto_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_10

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_27
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_36
    if-ge v6, v4, :cond_65

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x0

    :goto_45
    const/4 v10, -0x1

    if-ge v9, v8, :cond_56

    invoke-virtual {v7, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, La4/c;->l(C)Z

    move-result v11

    if-nez v11, :cond_53

    goto :goto_57

    :cond_53
    add-int/lit8 v9, v9, 0x1

    goto :goto_45

    :cond_56
    const/4 v9, -0x1

    :goto_57
    if-ne v9, v10, :cond_5d

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    :cond_5d
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_36

    :cond_65
    invoke-static {v3}, Ldc/s;->k0(Ljava/util/ArrayList;)Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_72

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_73

    :cond_72
    const/4 v2, 0x0

    :goto_73
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-interface {v0}, Ljava/util/List;->size()I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_89
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v5, 0x1

    const/4 v7, 0x0

    if-ltz v5, :cond_b0

    check-cast v3, Ljava/lang/String;

    if-eqz v5, :cond_9e

    if-ne v5, v0, :cond_a5

    :cond_9e
    invoke-static {v3}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a5

    goto :goto_a9

    :cond_a5
    invoke-static {v2, v3}, Lxc/o;->n0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_a9
    if-eqz v7, :cond_ae

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_ae
    move v5, v4

    goto :goto_89

    :cond_b0
    invoke-static {}, Ldc/l;->N()V

    throw v7

    :cond_b4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v11, 0x0

    const-string v9, ""

    const-string v8, "\n"

    move-object v10, v9

    invoke-static/range {v6 .. v11}, Ldc/s;->g0(Ljava/lang/Iterable;Ljava/lang/Appendable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;)V

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static j(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    const-string v0, "|"

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8d

    invoke-static {p0}, Lxc/n;->M(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-interface {v1}, Ljava/util/List;->size()I

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v5, 0x1

    const/4 v8, 0x0

    if-ltz v5, :cond_76

    check-cast v6, Ljava/lang/String;

    if-eqz v5, :cond_3b

    if-ne v5, v2, :cond_42

    :cond_3b
    invoke-static {v6}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_42

    goto :goto_6f

    :cond_42
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v9, 0x0

    :goto_47
    const/4 v10, -0x1

    if-ge v9, v5, :cond_58

    invoke-virtual {v6, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, La4/c;->l(C)Z

    move-result v11

    if-nez v11, :cond_55

    goto :goto_59

    :cond_55
    add-int/lit8 v9, v9, 0x1

    goto :goto_47

    :cond_58
    const/4 v9, -0x1

    :goto_59
    if-ne v9, v10, :cond_5c

    goto :goto_6b

    :cond_5c
    invoke-static {v6, v9, v0, v4}, Lxc/l;->v(Ljava/lang/String;ILjava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_6b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v5, v9

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    :cond_6b
    :goto_6b
    if-eqz v8, :cond_6e

    goto :goto_6f

    :cond_6e
    move-object v8, v6

    :goto_6f
    if-eqz v8, :cond_74

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_74
    move v5, v7

    goto :goto_26

    :cond_76
    invoke-static {}, Ldc/l;->N()V

    throw v8

    :cond_7a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v8, 0x0

    const-string v6, ""

    const-string v5, "\n"

    move-object v7, v6

    invoke-static/range {v3 .. v8}, Ldc/s;->g0(Ljava/lang/Iterable;Ljava/lang/Appendable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;)V

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "marginPrefix must be non-blank string."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
