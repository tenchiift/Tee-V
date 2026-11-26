###### Class ah.u (ah.u)
.class public final Lah/u;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/lang/String; = "auto"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Lng/e;Ljava/util/LinkedHashMap;Ljava/util/ArrayList;)Lvh/y$a;
    .registers 13

    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->l:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lvh/y$a;

    iget-object v3, v3, Lvh/y$a;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object v4

    iget-object v4, v4, Lah/m1;->l:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    goto :goto_30

    :cond_2f
    move-object v2, v1

    :goto_30
    check-cast v2, Lvh/y$a;

    if-eqz v2, :cond_35

    return-object v2

    :cond_35
    iget-object v0, p0, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3e

    goto :goto_46

    :cond_3e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_46
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvh/y$a;

    if-eqz v0, :cond_4f

    return-object v0

    :cond_4f
    iget-object v0, p0, Lng/e;->d:Ljava/lang/String;

    if-eqz v0, :cond_63

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5a

    goto :goto_64

    :cond_5a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_64

    :cond_63
    move-object v0, v1

    :goto_64
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvh/y$a;

    if-eqz v0, :cond_6d

    return-object v0

    :cond_6d
    iget-object v0, p0, Lng/e;->h:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvh/y$a;

    if-eqz v0, :cond_78

    return-object v0

    :cond_78
    iget-object v0, p0, Lng/e;->c:Ljava/lang/String;

    iget-object p0, p0, Lng/e;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_83

    goto :goto_8b

    :cond_83
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_8b
    if-eqz p0, :cond_9d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_94

    goto :goto_9e

    :cond_94
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_9e

    :cond_9d
    move-object p0, v1

    :goto_9e
    filled-new-array {v0, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_ac
    if-ge v3, v0, :cond_111

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/String;

    const/16 v5, 0x9

    new-array v5, v5, [C

    fill-array-data v5, :array_112

    const/4 v6, 0x6

    invoke-static {v4, v5, v6}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_cd
    :goto_cd
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_cd

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_cd

    :cond_e3
    const/4 v4, 0x1

    invoke-static {v5, p1, v4}, Lah/u;->b(Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Z)Lvh/y$a;

    move-result-object v4

    if-eqz v4, :cond_eb

    return-object v4

    :cond_eb
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :cond_f5
    :goto_f5
    if-ge v7, v6, :cond_10a

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    invoke-virtual {p2, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_f5

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f5

    :cond_10a
    invoke-static {v4, p1, v2}, Lah/u;->b(Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Z)Lvh/y$a;

    move-result-object v4

    if-eqz v4, :cond_ac

    return-object v4

    :cond_111
    return-object v1

    :array_112
    .array-data 2
        0x20s
        0x2bs
        0x2fs
        0x5fs
        0x2ds
        0x3as
        0x40s
        0x26s
        0x5cs
    .end array-data
.end method

.method public static b(Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Z)Lvh/y$a;
    .registers 11

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_93

    :cond_8
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_c
    if-lez v0, :cond_93

    invoke-static {p0, v0}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, " "

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvh/y$a;

    if-eqz v3, :cond_29

    return-object v3

    :cond_29
    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvh/y$a;

    if-eqz v3, :cond_3d

    return-object v3

    :cond_3d
    if-eqz p2, :cond_8f

    sget-object v3, Lgh/l;->j:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvh/y$a;

    if-eqz v5, :cond_6f

    return-object v5

    :cond_6f
    invoke-static {v4}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvh/y$a;

    if-eqz v4, :cond_4b

    return-object v4

    :cond_8f
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_c

    :cond_93
    :goto_93
    const/4 p0, 0x0

    return-object p0
.end method

.method public static c(ILng/e;)Lah/u$a;
    .registers 15

    and-int/lit8 v0, p0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    const/4 v3, 0x4

    and-int/2addr p0, v3

    if-eqz p0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    const/4 p0, 0x0

    :try_start_10
    sget-boolean v4, Ljg/d;->a:Z

    const/4 v5, 0x6

    if-eqz v4, :cond_2b

    new-instance v0, Lah/u$a;

    sget-object v1, Llh/b0;->a:Luc/f;

    iget p1, p1, Lng/e;->o:I

    sget-object v1, Llh/b0;->a:Luc/f;

    iget v1, v1, Luc/d;->b:I

    rem-int/2addr p1, v1

    invoke-static {p1}, Llh/b0;->c(I)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, p1, p0, v5}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object v0

    :catch_28
    move-exception p1

    goto/16 :goto_157

    :cond_2b
    sget-object v4, Lah/u;->a:Ljava/lang/String;

    const-string v6, "no"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x7

    if-eqz v4, :cond_3c

    new-instance p1, Lah/u$a;

    invoke-direct {p1, p0, p0, v6}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_3c
    const-string v4, "if"

    invoke-virtual {p1, v4}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v7, p1, Lng/e;->e:Ljava/lang/String;

    const-string v8, "ie"

    invoke-virtual {p1, v8}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v7, :cond_5a

    const-string v9, "://"

    invoke-static {v7, v9, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-nez v9, :cond_55

    goto :goto_5a

    :cond_55
    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    goto :goto_5b

    :cond_5a
    :goto_5a
    move-object v7, p0

    :goto_5b
    if-eqz v8, :cond_62

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    goto :goto_63

    :cond_62
    move-object v8, p0

    :goto_63
    if-nez v4, :cond_68

    move-object v4, p0

    move-object v9, v4

    goto :goto_84

    :cond_68
    const-string v9, "content://"

    invoke-static {v4, v9, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_76

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    move-object v9, p0

    goto :goto_84

    :cond_76
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_82

    goto :goto_83

    :cond_82
    move-object v9, p0

    :goto_83
    move-object v4, p0

    :goto_84
    if-eqz v0, :cond_93

    new-instance p1, Lah/u$a;

    if-nez v7, :cond_8f

    if-nez v4, :cond_8e

    move-object v7, v8

    goto :goto_8f

    :cond_8e
    move-object v7, v4

    :cond_8f
    :goto_8f
    invoke-direct {p1, v7, v9, v3}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_93
    sget-object v0, Lah/u;->a:Ljava/lang/String;

    const/4 v10, 0x5

    if-eqz v0, :cond_e7

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v11

    const v12, 0x1891c

    if-eq v11, v12, :cond_d6

    const v12, 0x2ff57c

    if-eq v11, v12, :cond_bd

    const v12, 0x34a369

    if-eq v11, v12, :cond_ac

    goto :goto_e7

    :cond_ac
    const-string v11, "prov"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b5

    goto :goto_e7

    :cond_b5
    if-eqz v7, :cond_e7

    new-instance p1, Lah/u$a;

    invoke-direct {p1, v7, p0, v5}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_bd
    const-string v11, "file"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c6

    goto :goto_e7

    :cond_c6
    if-eqz v9, :cond_ce

    new-instance p1, Lah/u$a;

    invoke-direct {p1, p0, v9, v10}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_ce
    if-eqz v4, :cond_e7

    new-instance p1, Lah/u$a;

    invoke-direct {p1, v4, p0, v5}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_d6
    const-string v11, "epg"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_df

    goto :goto_e7

    :cond_df
    if-eqz v8, :cond_e7

    new-instance p1, Lah/u$a;

    invoke-direct {p1, v8, p0, v5}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_e7
    :goto_e7
    if-eqz v9, :cond_ef

    new-instance p1, Lah/u$a;

    invoke-direct {p1, p0, v9, v10}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_ef
    if-eqz v4, :cond_f7

    new-instance p1, Lah/u$a;

    invoke-direct {p1, v4, p0, v5}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_f7
    if-eqz v7, :cond_ff

    new-instance p1, Lah/u$a;

    invoke-direct {p1, v7, p0, v5}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_ff
    if-eqz v8, :cond_107

    new-instance p1, Lah/u$a;

    invoke-direct {p1, v8, p0, v5}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1

    :cond_107
    if-eqz v1, :cond_151

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {p1}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_151

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11a
    :goto_11a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_131

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lng/e;

    invoke-static {v5, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11a

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11a

    :cond_131
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_135
    if-ge v2, p1, :cond_14d

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    check-cast v0, Lng/e;

    const/4 v4, 0x2

    invoke-static {v4, v0}, Lah/u;->c(ILng/e;)Lah/u$a;

    move-result-object v0

    iget-object v4, v0, Lah/u$a;->a:Landroid/net/Uri;

    if-nez v4, :cond_14e

    iget-object v4, v0, Lah/u$a;->b:Ljava/io/File;

    if-nez v4, :cond_14e

    goto :goto_135

    :cond_14d
    move-object v0, p0

    :cond_14e
    if-eqz v0, :cond_151

    return-object v0

    :cond_151
    new-instance p1, Lah/u$a;

    invoke-direct {p1, p0, p0, v6}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V
    :try_end_156
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_156} :catch_28

    return-object p1

    :goto_157
    invoke-static {p1, p0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    new-instance p1, Lah/u$a;

    invoke-direct {p1, p0, p0, v3}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-object p1
.end method

###### Class ah.u.a (ah.u$a)
.class public final Lah/u$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/net/Uri;

.field public final b:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-direct {p0, v0, v0, v1}, Lah/u$a;-><init>(Landroid/net/Uri;Ljava/io/File;I)V

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Ljava/io/File;I)V
    .registers 6

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    move-object p2, v1

    :cond_b
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/u$a;->a:Landroid/net/Uri;

    iput-object p2, p0, Lah/u$a;->b:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final hashCode()I
    .registers 4

    const/4 v0, 0x0

    iget-object v1, p0, Lah/u$a;->a:Landroid/net/Uri;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/net/Uri;->hashCode()I

    move-result v1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lah/u$a;->b:Ljava/io/File;

    if-eqz v2, :cond_15

    invoke-virtual {v2}, Ljava/io/File;->hashCode()I

    move-result v0

    :cond_15
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    return v1
.end method
