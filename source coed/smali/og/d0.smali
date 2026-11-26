###### Class og.d0 (og.d0)
.class public final Log/d0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lgh/j;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lgh/j;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Log/d0;->a:Lcc/n;

    return-void
.end method

.method public static a(Lfg/c;Log/d0$a;)Z
    .registers 13

    iget-object v0, p1, Log/d0$a;->h:Ljava/util/List;

    iget-object v1, p1, Log/d0$a;->g:Ljava/util/List;

    iget-object v2, p1, Log/d0$a;->f:Ljava/util/List;

    iget-object v3, p1, Log/d0$a;->b:Ljava/lang/String;

    iget-object v4, p1, Log/d0$a;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    if-eqz v5, :cond_17

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_24

    :cond_17
    if-eqz v4, :cond_24

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_20

    goto :goto_24

    :cond_20
    iput-object v4, p0, Lfg/c;->b:Ljava/lang/String;

    const/4 v4, 0x1

    goto :goto_25

    :cond_24
    :goto_24
    const/4 v4, 0x0

    :goto_25
    iget-object v5, p0, Lfg/c;->p:Ljava/lang/String;

    if-eqz v5, :cond_2f

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_41

    :cond_2f
    if-eqz v3, :cond_41

    invoke-static {v3}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_38

    goto :goto_41

    :cond_38
    const-string v4, "https://image.tmdb.org/t/p/w500"

    invoke-static {v4, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lfg/c;->p:Ljava/lang/String;

    const/4 v4, 0x1

    :cond_41
    :goto_41
    iget-wide v7, p0, Lfg/c;->q:D

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpg-double v3, v7, v9

    if-gez v3, :cond_54

    iget-wide v7, p1, Log/d0$a;->d:D

    const-wide/16 v9, 0x0

    cmpl-double v3, v7, v9

    if-lez v3, :cond_54

    iput-wide v7, p0, Lfg/c;->q:D

    const/4 v4, 0x1

    :cond_54
    iget v3, p0, Lfg/c;->f:I

    const/16 v5, 0x76c

    if-ge v3, v5, :cond_61

    iget p1, p1, Log/d0$a;->e:I

    if-le p1, v5, :cond_61

    iput p1, p0, Lfg/c;->f:I

    const/4 v4, 0x1

    :cond_61
    invoke-virtual {p0}, Lfg/c;->f()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    if-eqz p1, :cond_6f

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7e

    :cond_6f
    move-object p1, v2

    check-cast p1, Ljava/util/Collection;

    if-eqz p1, :cond_7e

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7b

    goto :goto_7e

    :cond_7b
    iput-object v2, p0, Lfg/c;->d:Ljava/util/List;

    const/4 v4, 0x1

    :cond_7e
    :goto_7e
    invoke-virtual {p0}, Lfg/c;->j()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    if-eqz p1, :cond_8c

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_9b

    :cond_8c
    move-object p1, v1

    check-cast p1, Ljava/util/Collection;

    if-eqz p1, :cond_9b

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_98

    goto :goto_9b

    :cond_98
    iput-object v1, p0, Lfg/c;->e:Ljava/util/List;

    const/4 v4, 0x1

    :cond_9b
    :goto_9b
    invoke-virtual {p0}, Lfg/c;->g()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    if-eqz p1, :cond_a9

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_b8

    :cond_a9
    move-object p1, v0

    check-cast p1, Ljava/util/Collection;

    if-eqz p1, :cond_b8

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_b5

    goto :goto_b8

    :cond_b5
    iput-object v0, p0, Lfg/c;->c:Ljava/util/List;

    goto :goto_b9

    :cond_b8
    :goto_b8
    move v6, v4

    :goto_b9
    if-eqz v6, :cond_bd

    sget-object p0, Lag/g0;->c:Lcc/n;

    :cond_bd
    return v6
.end method

.method public static b(Ljava/lang/String;Log/d0$a;)V
    .registers 7

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "overview"

    iget-object v2, p1, Log/d0$a;->a:Ljava/lang/String;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_c0

    const-string v3, ""

    if-nez v2, :cond_e

    move-object v2, v3

    :cond_e
    :try_start_e
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "posterPath"

    iget-object v2, p1, Log/d0$a;->b:Ljava/lang/String;

    if-nez v2, :cond_18

    move-object v2, v3

    :cond_18
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "backdropPath"

    iget-object v2, p1, Log/d0$a;->c:Ljava/lang/String;

    if-nez v2, :cond_22

    goto :goto_23

    :cond_22
    move-object v3, v2

    :goto_23
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "rating"

    iget-wide v2, p1, Log/d0$a;->d:D

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "year"

    iget v2, p1, Log/d0$a;->e:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v1, p1, Log/d0$a;->f:Ljava/util/List;

    if-eqz v1, :cond_44

    const-string v2, "actors"

    new-instance v3, Lorg/json/JSONArray;

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v3, v1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_44
    iget-object v1, p1, Log/d0$a;->g:Ljava/util/List;

    if-eqz v1, :cond_54

    const-string v2, "directors"

    new-instance v3, Lorg/json/JSONArray;

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v3, v1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_54
    iget-object p1, p1, Log/d0$a;->h:Ljava/util/List;

    if-eqz p1, :cond_64

    const-string v1, "genres"

    new-instance v2, Lorg/json/JSONArray;

    check-cast p1, Ljava/util/Collection;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_64
    new-instance p1, Ljava/io/File;

    sget-object v1, Log/d0;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".zst"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".zst.tmp"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_a3} :catch_c0

    :try_start_a3
    sget-object v1, Lag/v;->a:Lag/v;

    new-instance v3, Lch/g;

    const/4 v4, 0x3

    invoke-direct {v3, v0, v4}, Lch/g;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, p0, v3}, Lag/w;->l(Lk7/c;Ljava/io/FileOutputStream;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_b0
    .catchall {:try_start_a3 .. :try_end_b0} :catchall_b9

    :try_start_b0
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    sget-object p0, Lag/g0;->c:Lcc/n;
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_b0 .. :try_end_b8} :catch_c0

    return-void

    :catchall_b9
    move-exception p1

    :try_start_ba
    throw p1
    :try_end_bb
    .catchall {:try_start_ba .. :try_end_bb} :catchall_bb

    :catchall_bb
    move-exception v0

    :try_start_bc
    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_bc .. :try_end_c0} :catch_c0

    :catch_c0
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public static c(Lfg/c;Lpc/a;)V
    .registers 14

    iget-object v0, p0, Lfg/c;->s:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_c

    :cond_b
    move-object v3, v1

    :goto_c
    iget-object v0, p0, Lfg/c;->t:Ljava/lang/String;

    if-eqz v0, :cond_16

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    goto :goto_17

    :cond_16
    move-object v7, v1

    :goto_17
    iget v5, p0, Lfg/c;->j:I

    iget v6, p0, Lfg/c;->k:I

    if-eqz v3, :cond_23

    invoke-static {v3}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2d

    :cond_23
    if-eqz v7, :cond_f0

    invoke-static {v7}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2d

    goto/16 :goto_f0

    :cond_2d
    invoke-virtual {p0}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v8, 0x0

    if-eqz v0, :cond_50

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3c

    goto :goto_50

    :cond_3c
    iget-object v0, p0, Lfg/c;->p:Ljava/lang/String;

    if-eqz v0, :cond_50

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_47

    goto :goto_50

    :cond_47
    iget-wide v10, p0, Lfg/c;->q:D

    cmpl-double v0, v10, v8

    if-lez v0, :cond_50

    sget-object p0, Lag/g0;->c:Lcc/n;

    return-void

    :cond_50
    :goto_50
    iget-object v0, p0, Lfg/c;->s:Ljava/lang/String;

    if-eqz v0, :cond_59

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5a

    :cond_59
    move-object v0, v1

    :goto_5a
    iget-object v2, p0, Lfg/c;->t:Ljava/lang/String;

    if-eqz v2, :cond_62

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_62
    const/4 v2, 0x0

    if-eqz v0, :cond_6b

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_74

    :cond_6b
    if-eqz v1, :cond_92

    invoke-static {v1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_74

    goto :goto_92

    :cond_74
    invoke-virtual {p0}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_94

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_81

    goto :goto_94

    :cond_81
    iget-object v4, p0, Lfg/c;->p:Ljava/lang/String;

    if-eqz v4, :cond_94

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8c

    goto :goto_94

    :cond_8c
    iget-wide v10, p0, Lfg/c;->q:D

    cmpl-double v4, v10, v8

    if-lez v4, :cond_94

    :cond_92
    :goto_92
    const/4 v0, 0x0

    goto :goto_c7

    :cond_94
    :goto_94
    iget v4, p0, Lfg/c;->j:I

    iget v8, p0, Lfg/c;->k:I

    invoke-static {v4, v8}, Log/d0;->d(II)Ljava/lang/String;

    move-result-object v4

    if-eqz v0, :cond_ac

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_a5

    goto :goto_ac

    :cond_a5
    const-string v1, "tmdb_"

    :goto_a7
    invoke-static {v1, v0, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_bc

    :cond_ac
    :goto_ac
    if-eqz v1, :cond_92

    invoke-static {v1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b5

    goto :goto_92

    :cond_b5
    invoke-static {v1}, Log/d0;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "imdb_"

    goto :goto_a7

    :goto_bc
    invoke-static {v0}, Log/d0;->j(Ljava/lang/String;)Log/d0$a;

    move-result-object v0

    if-nez v0, :cond_c3

    goto :goto_92

    :cond_c3
    invoke-static {p0, v0}, Log/d0;->a(Lfg/c;Log/d0$a;)Z

    move-result v0

    :goto_c7
    if-eqz v0, :cond_cf

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void

    :cond_cf
    sget-object v0, Lkg/g3;->B4:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_e2

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e3

    :cond_e2
    const/4 v2, 0x1

    :cond_e3
    if-eqz v2, :cond_e6

    goto :goto_f0

    :cond_e6
    new-instance v2, Log/c0;

    move-object v8, p0

    move-object v9, p1

    invoke-direct/range {v2 .. v9}, Log/c0;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Lfg/c;Lpc/a;)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    :cond_f0
    :goto_f0
    return-void
.end method

.method public static d(II)Ljava/lang/String;
    .registers 4

    if-lez p0, :cond_d

    if-lez p1, :cond_d

    const-string v0, "_s"

    const-string v1, "e"

    invoke-static {p0, v0, p1, v1}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    const-string p0, ""

    return-object p0
.end method

.method public static e(ILjava/lang/String;ILjava/lang/String;)Log/d0$a;
    .registers 11

    invoke-static {p3}, Log/d0;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-lt v0, v1, :cond_d9

    const/4 v0, 0x2

    invoke-virtual {p3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_13
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_28

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_25

    goto/16 :goto_d9

    :cond_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_28
    invoke-static {p0, p2}, Log/d0;->d(II)Ljava/lang/String;

    move-result-object v0

    const-string v3, "imdb_"

    invoke-static {v3, p3, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Log/d0;->j(Ljava/lang/String;)Log/d0$a;

    move-result-object v3

    if-eqz v3, :cond_39

    return-object v3

    :cond_39
    sget-object v3, Lvh/z;->b:Ljava/lang/String;

    if-eqz v3, :cond_3e

    goto :goto_6d

    :cond_3e
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-static {v3}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    sget-object v4, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-string v5, "ui-lang"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_5c

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v4

    :cond_5c
    sget-object v5, Lkg/g3;->m1:Lkg/g3;

    iget-object v5, v5, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_6b

    move-object v3, v4

    :cond_6b
    sput-object v3, Lvh/z;->b:Ljava/lang/String;

    :goto_6d
    const-string v4, "?api_key="

    const-string v5, "&language="

    const-string v6, "https://api.themoviedb.org/3/find/"

    invoke-static {v6, p3, v4, p1, v5}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v4, "&external_source=imdb_id"

    invoke-static {p3, v3, v4}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/16 v3, 0x3e

    :try_start_7f
    invoke-static {p3, v2, v2, v3}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_86

    goto :goto_d5

    :cond_86
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p3, "movie_results"

    invoke-virtual {v3, p3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_91} :catch_d6

    const-string v4, "id"

    if-eqz p3, :cond_b1

    :try_start_95
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_b1

    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {p3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Log/d0;->f(ILjava/lang/String;ILjava/lang/String;)Log/d0$a;

    move-result-object p0

    if-eqz p0, :cond_d5

    invoke-static {v0, p0}, Log/d0;->b(Ljava/lang/String;Log/d0$a;)V

    return-object p0

    :cond_b1
    const-string p3, "tv_results"

    invoke-virtual {v3, p3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3

    if-eqz p3, :cond_d5

    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_d5

    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {p3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Log/d0;->f(ILjava/lang/String;ILjava/lang/String;)Log/d0$a;

    move-result-object p0

    if-eqz p0, :cond_d5

    invoke-static {v0, p0}, Log/d0;->b(Ljava/lang/String;Log/d0$a;)V
    :try_end_d4
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_d4} :catch_d6

    return-object p0

    :cond_d5
    :goto_d5
    return-object v2

    :catch_d6
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-object v2

    :cond_d9
    :goto_d9
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-object v2
.end method

.method public static f(ILjava/lang/String;ILjava/lang/String;)Log/d0$a;
    .registers 8

    invoke-static {p3}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_cd

    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1c

    invoke-virtual {p3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-nez v1, :cond_19

    goto/16 :goto_cd

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_1c
    invoke-static {p0, p2}, Log/d0;->d(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "tmdb_"

    invoke-static {v1, p3, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Log/d0;->j(Ljava/lang/String;)Log/d0$a;

    move-result-object v1

    if-eqz v1, :cond_2d

    return-object v1

    :cond_2d
    sget-object v1, Lvh/z;->b:Ljava/lang/String;

    if-eqz v1, :cond_32

    goto :goto_61

    :cond_32
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-static {v1}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    sget-object v2, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-string v3, "ui-lang"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_50

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    :cond_50
    sget-object v3, Lkg/g3;->m1:Lkg/g3;

    iget-object v3, v3, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5f

    move-object v1, v2

    :cond_5f
    sput-object v1, Lvh/z;->b:Ljava/lang/String;

    :goto_61
    const-string v2, "/tv/"

    if-lez p0, :cond_b3

    if-lez p2, :cond_b3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/season/"

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "/episode/"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v1}, Log/d0;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Log/d0$a;

    move-result-object p2

    if-eqz p2, :cond_c7

    iget-object p3, p2, Log/d0$a;->a:Ljava/lang/String;

    if-eqz p3, :cond_93

    invoke-static {p3}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_c7

    :cond_93
    const-string p3, "en"

    invoke-static {v1, p3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c7

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {p1, p0, p3}, Log/d0;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Log/d0$a;

    move-result-object p0

    if-eqz p0, :cond_c7

    iget-object p0, p0, Log/d0$a;->a:Ljava/lang/String;

    if-eqz p0, :cond_c7

    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_ae

    goto :goto_c7

    :cond_ae
    invoke-static {p0, p2}, Log/d0$a;->a(Ljava/lang/String;Log/d0$a;)Log/d0$a;

    move-result-object p2

    goto :goto_c7

    :cond_b3
    const-string p0, "/movie/"

    invoke-virtual {p0, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v1}, Log/d0;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Log/d0$a;

    move-result-object p2

    if-nez p2, :cond_c7

    invoke-virtual {v2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v1}, Log/d0;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Log/d0$a;

    move-result-object p2

    :cond_c7
    :goto_c7
    if-eqz p2, :cond_cc

    invoke-static {v0, p2}, Log/d0;->b(Ljava/lang/String;Log/d0$a;)V

    :cond_cc
    return-object p2

    :cond_cd
    :goto_cd
    sget-object p0, Lag/g0;->c:Lcc/n;

    const/4 p0, 0x0

    return-object p0
.end method

.method public static g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Log/d0$a;
    .registers 6

    const-string v0, "?api_key="

    const-string v1, "&language="

    const-string v2, "https://api.themoviedb.org/3"

    invoke-static {v2, p1, v0, p0, v1}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x3e

    const/4 p2, 0x0

    :try_start_14
    invoke-static {p0, p2, p2, p1}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1b

    return-object p2

    :cond_1b
    invoke-static {p0}, Log/d0;->l(Ljava/lang/String;)Log/d0$a;

    move-result-object p0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_1f} :catch_20

    return-object p0

    :catch_20
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-object p2
.end method

.method public static h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Log/d0$a;
    .registers 5

    invoke-static {p0, p1, p2}, Log/d0;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Log/d0$a;

    move-result-object v0

    if-eqz v0, :cond_30

    iget-object v1, v0, Log/d0$a;->a:Ljava/lang/String;

    if-eqz v1, :cond_10

    invoke-static {v1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_30

    :cond_10
    const-string v1, "en"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_30

    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-static {p0, p1, v1}, Log/d0;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Log/d0$a;

    move-result-object p0

    if-eqz p0, :cond_30

    iget-object p0, p0, Log/d0$a;->a:Ljava/lang/String;

    if-eqz p0, :cond_30

    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2b

    goto :goto_30

    :cond_2b
    invoke-static {p0, v0}, Log/d0$a;->a(Ljava/lang/String;Log/d0$a;)Log/d0$a;

    move-result-object p0

    return-object p0

    :cond_30
    :goto_30
    return-object v0
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Log/d0$a;
    .registers 6

    const-string v0, "?api_key="

    const-string v1, "&language="

    const-string v2, "https://api.themoviedb.org/3"

    invoke-static {v2, p1, v0, p0, v1}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&append_to_response=credits"

    invoke-static {p0, p2, p1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x3e

    const/4 p2, 0x0

    :try_start_13
    invoke-static {p0, p2, p2, p1}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1a

    return-object p2

    :cond_1a
    invoke-static {p0}, Log/d0;->m(Ljava/lang/String;)Log/d0$a;

    move-result-object p0
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1e} :catch_1f

    return-object p0

    :catch_1f
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-object p2
.end method

.method public static j(Ljava/lang/String;)Log/d0$a;
    .registers 15

    new-instance v0, Ljava/io/File;

    sget-object v1, Log/d0;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    const-string v2, ".zst"

    invoke-static {p0, v2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_1b

    goto :goto_62

    :cond_1b
    :try_start_1b
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_20} :catch_158

    :try_start_20
    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_25
    .catchall {:try_start_20 .. :try_end_25} :catchall_149

    :try_start_25
    invoke-static {v2}, Lag/w;->w(Ljava/io/BufferedInputStream;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_29
    .catchall {:try_start_25 .. :try_end_29} :catchall_44

    if-eqz v3, :cond_59

    :try_start_2b
    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    new-instance v4, Ljava/io/BufferedReader;

    const/16 v6, 0x2000

    invoke-direct {v4, v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_39
    .catchall {:try_start_2b .. :try_end_39} :catchall_48

    :try_start_39
    invoke-static {v4}, Lnc/f;->c(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v5
    :try_end_3d
    .catchall {:try_start_39 .. :try_end_3d} :catchall_4b

    :try_start_3d
    invoke-interface {v4}, Ljava/io/Closeable;->close()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_48

    :try_start_40
    invoke-interface {v3}, Ljava/io/Closeable;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_5a

    :catchall_44
    move-exception v0

    move-object v3, v0

    goto/16 :goto_14c

    :catchall_48
    move-exception v0

    move-object v4, v0

    goto :goto_53

    :catchall_4b
    move-exception v0

    move-object v5, v0

    :try_start_4d
    throw v5
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4e

    :catchall_4e
    move-exception v0

    :try_start_4f
    invoke-static {v4, v5}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_53
    .catchall {:try_start_4f .. :try_end_53} :catchall_48

    :goto_53
    :try_start_53
    throw v4
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_54

    :catchall_54
    move-exception v0

    :try_start_55
    invoke-static {v3, v4}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_59
    .catchall {:try_start_55 .. :try_end_59} :catchall_44

    :cond_59
    move-object v5, v1

    :goto_5a
    :try_start_5a
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_149

    :try_start_5d
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    if-nez v5, :cond_63

    :goto_62
    return-object v1

    :cond_63
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "overview"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v2, "posterPath"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v2, "backdropPath"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v2, "rating"

    const-wide/16 v7, 0x0

    invoke-virtual {p0, v2, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    const-string v2, "year"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    const-string v2, "actors"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_ca

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v10

    invoke-static {v3, v10}, Luc/j;->w(II)Luc/f;

    move-result-object v10

    new-instance v11, Ljava/util/ArrayList;

    invoke-static {v10}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_b2
    move-object v12, v10

    check-cast v12, Luc/e;

    iget-boolean v12, v12, Luc/e;->c:Z

    if-eqz v12, :cond_c8

    move-object v12, v10

    check-cast v12, Luc/e;

    invoke-virtual {v12}, Luc/e;->nextInt()I

    move-result v12

    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b2

    :cond_c8
    move-object v10, v11

    goto :goto_cb

    :cond_ca
    move-object v10, v1

    :goto_cb
    const-string v2, "directors"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_100

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v11

    invoke-static {v3, v11}, Luc/j;->w(II)Luc/f;

    move-result-object v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-static {v11}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v11}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_e8
    move-object v13, v11

    check-cast v13, Luc/e;

    iget-boolean v13, v13, Luc/e;->c:Z

    if-eqz v13, :cond_fe

    move-object v13, v11

    check-cast v13, Luc/e;

    invoke-virtual {v13}, Luc/e;->nextInt()I

    move-result v13

    invoke-virtual {v2, v13}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e8

    :cond_fe
    move-object v11, v12

    goto :goto_101

    :cond_100
    move-object v11, v1

    :goto_101
    const-string v2, "genres"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_136

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-static {v3, v2}, Luc/j;->w(II)Luc/f;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v12

    invoke-direct {v3, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11e
    move-object v12, v2

    check-cast v12, Luc/e;

    iget-boolean v12, v12, Luc/e;->c:Z

    if-eqz v12, :cond_134

    move-object v12, v2

    check-cast v12, Luc/e;

    invoke-virtual {v12}, Luc/e;->nextInt()I

    move-result v12

    invoke-virtual {p0, v12}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11e

    :cond_134
    move-object v12, v3

    goto :goto_137

    :cond_136
    move-object v12, v1

    :goto_137
    new-instance v3, Log/d0$a;

    invoke-direct/range {v3 .. v12}, Log/d0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DILjava/util/List;Ljava/util/List;Ljava/util/List;)V

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    invoke-virtual {v0, v4, v5}, Ljava/io/File;->setLastModified(J)Z
    :try_end_148
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_148} :catch_158

    return-object v3

    :catchall_149
    move-exception v0

    move-object v2, v0

    goto :goto_152

    :goto_14c
    :try_start_14c
    throw v3
    :try_end_14d
    .catchall {:try_start_14c .. :try_end_14d} :catchall_14d

    :catchall_14d
    move-exception v0

    :try_start_14e
    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_152
    .catchall {:try_start_14e .. :try_end_152} :catchall_149

    :goto_152
    :try_start_152
    throw v2
    :try_end_153
    .catchall {:try_start_152 .. :try_end_153} :catchall_153

    :catchall_153
    move-exception v0

    :try_start_154
    invoke-static {p0, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_158
    .catch Ljava/lang/Exception; {:try_start_154 .. :try_end_158} :catch_158

    :catch_158
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-object v1
.end method

.method public static k(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "/"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-static {p0, v0}, Lxc/n;->g0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_d
    const-string v0, "tt"

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_16

    return-object p0

    :cond_16
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static l(Ljava/lang/String;)Log/d0$a;
    .registers 14

    const-string v0, "status_code"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_1b

    sget-object p0, Lag/g0;->c:Lcc/n;

    return-object v1

    :catch_17
    move-exception v0

    move-object p0, v0

    goto/16 :goto_161

    :cond_1b
    const-string p0, "still_path"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string p0, "guest_stars"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_2b} :catch_17

    const-string v0, "name"

    const/16 v3, 0xa

    const/4 v4, 0x0

    if-eqz p0, :cond_8c

    :try_start_32
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_8c

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v4, v6}, Luc/j;->w(II)Luc/f;

    move-result-object v6

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v6}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_51
    move-object v8, v6

    check-cast v8, Luc/e;

    iget-boolean v8, v8, Luc/e;->c:Z

    if-eqz v8, :cond_6b

    move-object v8, v6

    check-cast v8, Luc/e;

    invoke-virtual {v8}, Luc/e;->nextInt()I

    move-result v8

    invoke-virtual {p0, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_51

    :cond_6b
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    :cond_75
    :goto_75
    if-ge v8, v6, :cond_8a

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    move-object v10, v9

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_75

    invoke-virtual {p0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_75

    :cond_8a
    move-object v10, p0

    goto :goto_8d

    :cond_8c
    move-object v10, v1

    :goto_8d
    const-string p0, "crew"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_128

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v4, v6}, Luc/j;->w(II)Luc/f;

    move-result-object v6

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v6}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_aa
    move-object v8, v6

    check-cast v8, Luc/e;

    iget-boolean v8, v8, Luc/e;->c:Z

    if-eqz v8, :cond_c0

    move-object v8, v6

    check-cast v8, Luc/e;

    invoke-virtual {v8}, Luc/e;->nextInt()I

    move-result v8

    invoke-virtual {p0, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_aa

    :cond_c0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    :cond_ca
    :goto_ca
    if-ge v8, v6, :cond_e7

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    move-object v11, v9

    check-cast v11, Lorg/json/JSONObject;

    const-string v12, "job"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "Director"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_ca

    invoke-virtual {p0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ca

    :cond_e7
    new-instance v6, Ljava/util/ArrayList;

    invoke-static {p0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_f5
    if-ge v8, v7, :cond_107

    invoke-virtual {p0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Lorg/json/JSONObject;

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f5

    :cond_107
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v7, 0x0

    :cond_111
    :goto_111
    if-ge v7, v0, :cond_126

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_111

    invoke-virtual {p0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_111

    :cond_126
    move-object v11, p0

    goto :goto_129

    :cond_128
    move-object v11, v1

    :goto_129
    const-string p0, "air_date"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_146

    const/4 v0, 0x4

    invoke-static {v0, p0}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_146

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v9, v4

    goto :goto_147

    :cond_146
    const/4 v9, 0x0

    :goto_147
    new-instance v3, Log/d0$a;

    const-string p0, "overview"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string p0, "vote_average"

    const-wide/16 v6, 0x0

    invoke-virtual {v2, p0, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    const/4 v12, 0x0

    move-object v6, v5

    invoke-direct/range {v3 .. v12}, Log/d0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DILjava/util/List;Ljava/util/List;Ljava/util/List;)V
    :try_end_160
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_160} :catch_17

    return-object v3

    :goto_161
    invoke-static {p0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v1
.end method

.method public static m(Ljava/lang/String;)Log/d0$a;
    .registers 15

    const-string v0, "status_code"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_1b

    sget-object p0, Lag/g0;->c:Lcc/n;

    return-object v1

    :catch_17
    move-exception v0

    move-object p0, v0

    goto/16 :goto_1e3

    :cond_1b
    const-string p0, "poster_path"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string p0, "backdrop_path"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string p0, "credits"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_35} :catch_17

    const-string v0, "name"

    const/16 v3, 0xa

    const/4 v4, 0x0

    if-eqz p0, :cond_13b

    :try_start_3c
    const-string v7, "cast"

    invoke-virtual {p0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-eqz v7, :cond_9c

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_9c

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v4, v8}, Luc/j;->w(II)Luc/f;

    move-result-object v8

    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v8}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_63
    move-object v10, v8

    check-cast v10, Luc/e;

    iget-boolean v10, v10, Luc/e;->c:Z

    if-eqz v10, :cond_7d

    move-object v10, v8

    check-cast v10, Luc/e;

    invoke-virtual {v10}, Luc/e;->nextInt()I

    move-result v10

    invoke-virtual {v7, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_63

    :cond_7d
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    :cond_87
    :goto_87
    if-ge v10, v8, :cond_9d

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_87

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_87

    :cond_9c
    move-object v7, v1

    :cond_9d
    const-string v8, "crew"

    invoke-virtual {p0, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_139

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-static {v4, v8}, Luc/j;->w(II)Luc/f;

    move-result-object v8

    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v8}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_ba
    move-object v10, v8

    check-cast v10, Luc/e;

    iget-boolean v10, v10, Luc/e;->c:Z

    if-eqz v10, :cond_d0

    move-object v10, v8

    check-cast v10, Luc/e;

    invoke-virtual {v10}, Luc/e;->nextInt()I

    move-result v10

    invoke-virtual {p0, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ba

    :cond_d0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    :cond_da
    :goto_da
    if-ge v10, v8, :cond_f7

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    move-object v12, v11

    check-cast v12, Lorg/json/JSONObject;

    const-string v13, "job"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "Director"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_da

    invoke-virtual {p0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_da

    :cond_f7
    new-instance v8, Ljava/util/ArrayList;

    invoke-static {p0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_105
    if-ge v10, v9, :cond_117

    invoke-virtual {p0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lorg/json/JSONObject;

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_105

    :cond_117
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :cond_121
    :goto_121
    if-ge v10, v9, :cond_136

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_121

    invoke-virtual {p0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_121

    :cond_136
    move-object v11, p0

    :goto_137
    move-object v10, v7

    goto :goto_13d

    :cond_139
    move-object v11, v1

    goto :goto_137

    :cond_13b
    move-object v10, v1

    move-object v11, v10

    :goto_13d
    const-string p0, "genres"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_19d

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lez v7, :cond_19d

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v7

    invoke-static {v4, v7}, Luc/j;->w(II)Luc/f;

    move-result-object v7

    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v7}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v7}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_160
    move-object v9, v7

    check-cast v9, Luc/e;

    iget-boolean v9, v9, Luc/e;->c:Z

    if-eqz v9, :cond_17a

    move-object v9, v7

    check-cast v9, Luc/e;

    invoke-virtual {v9}, Luc/e;->nextInt()I

    move-result v9

    invoke-virtual {p0, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_160

    :cond_17a
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v7, 0x0

    :cond_184
    :goto_184
    if-ge v7, v0, :cond_199

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v7, v7, 0x1

    move-object v12, v9

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_184

    invoke-virtual {p0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_184

    :cond_199
    move-object v12, p0

    :goto_19a
    const/16 p0, 0xa

    goto :goto_19f

    :cond_19d
    move-object v12, v1

    goto :goto_19a

    :goto_19f
    new-instance v3, Log/d0$a;

    const-string v0, "overview"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v7, "vote_average"

    const-wide/16 v8, 0x0

    invoke-virtual {v2, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    const-string v9, "release_date"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_1c9

    const-string v9, "first_air_date"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_1c9
    if-eqz v9, :cond_1dd

    const/4 v2, 0x4

    invoke-static {v2, v9}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_1dd

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move v9, v4

    :goto_1db
    move-object v4, v0

    goto :goto_1df

    :cond_1dd
    const/4 v9, 0x0

    goto :goto_1db

    :goto_1df
    invoke-direct/range {v3 .. v12}, Log/d0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DILjava/util/List;Ljava/util/List;Ljava/util/List;)V
    :try_end_1e2
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_1e2} :catch_17

    return-object v3

    :goto_1e3
    invoke-static {p0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v1
.end method

###### Class og.d0.a (og.d0$a)
.class public final Log/d0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:D

.field public final e:I

.field public final f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DILjava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "DI",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/d0$a;->a:Ljava/lang/String;

    iput-object p2, p0, Log/d0$a;->b:Ljava/lang/String;

    iput-object p3, p0, Log/d0$a;->c:Ljava/lang/String;

    iput-wide p4, p0, Log/d0$a;->d:D

    iput p6, p0, Log/d0$a;->e:I

    iput-object p7, p0, Log/d0$a;->f:Ljava/util/List;

    iput-object p8, p0, Log/d0$a;->g:Ljava/util/List;

    iput-object p9, p0, Log/d0$a;->h:Ljava/util/List;

    return-void
.end method

.method public static a(Ljava/lang/String;Log/d0$a;)Log/d0$a;
    .registers 12

    iget-object v2, p1, Log/d0$a;->b:Ljava/lang/String;

    iget-object v3, p1, Log/d0$a;->c:Ljava/lang/String;

    iget-wide v4, p1, Log/d0$a;->d:D

    iget v6, p1, Log/d0$a;->e:I

    iget-object v7, p1, Log/d0$a;->f:Ljava/util/List;

    iget-object v8, p1, Log/d0$a;->g:Ljava/util/List;

    iget-object v9, p1, Log/d0$a;->h:Ljava/util/List;

    new-instance v0, Log/d0$a;

    move-object v1, p0

    invoke-direct/range {v0 .. v9}, Log/d0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DILjava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Log/d0$a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Log/d0$a;

    iget-object v1, p0, Log/d0$a;->a:Ljava/lang/String;

    iget-object v3, p1, Log/d0$a;->a:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Log/d0$a;->b:Ljava/lang/String;

    iget-object v3, p1, Log/d0$a;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Log/d0$a;->c:Ljava/lang/String;

    iget-object v3, p1, Log/d0$a;->c:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-wide v3, p0, Log/d0$a;->d:D

    iget-wide v5, p1, Log/d0$a;->d:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_38

    return v2

    :cond_38
    iget v1, p0, Log/d0$a;->e:I

    iget v3, p1, Log/d0$a;->e:I

    if-eq v1, v3, :cond_3f

    return v2

    :cond_3f
    iget-object v1, p0, Log/d0$a;->f:Ljava/util/List;

    iget-object v3, p1, Log/d0$a;->f:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    return v2

    :cond_4a
    iget-object v1, p0, Log/d0$a;->g:Ljava/util/List;

    iget-object v3, p1, Log/d0$a;->g:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_55

    return v2

    :cond_55
    iget-object v1, p0, Log/d0$a;->h:Ljava/util/List;

    iget-object p1, p1, Log/d0$a;->h:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_60

    return v2

    :cond_60
    return v0
.end method

.method public final hashCode()I
    .registers 7

    const/4 v0, 0x0

    iget-object v1, p0, Log/d0$a;->a:Ljava/lang/String;

    if-nez v1, :cond_7

    const/4 v1, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_b
    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Log/d0$a;->b:Ljava/lang/String;

    if-nez v2, :cond_13

    const/4 v2, 0x0

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Log/d0$a;->c:Ljava/lang/String;

    if-nez v2, :cond_20

    const/4 v2, 0x0

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Log/d0$a;->d:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const/16 v4, 0x20

    ushr-long v4, v2, v4

    xor-long/2addr v2, v4

    long-to-int v3, v2

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Log/d0$a;->e:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Log/d0$a;->f:Ljava/util/List;

    if-nez v2, :cond_41

    const/4 v2, 0x0

    goto :goto_45

    :cond_41
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_45
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Log/d0$a;->g:Ljava/util/List;

    if-nez v2, :cond_4e

    const/4 v2, 0x0

    goto :goto_52

    :cond_4e
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_52
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Log/d0$a;->h:Ljava/util/List;

    if-nez v2, :cond_5a

    goto :goto_5e

    :cond_5a
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_5e
    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    const-string v0, ", posterPath="

    const-string v1, ", backdropPath="

    const-string v2, "TmdbData(overview="

    iget-object v3, p0, Log/d0$a;->a:Ljava/lang/String;

    iget-object v4, p0, Log/d0$a;->b:Ljava/lang/String;

    invoke-static {v2, v3, v0, v4, v1}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Log/d0$a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", rating="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Log/d0$a;->d:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", year="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Log/d0$a;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", actors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Log/d0$a;->f:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", directors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Log/d0$a;->g:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", genres="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Log/d0$a;->h:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class og.c0 (og.c0)
.class public final synthetic Log/c0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I

.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Lfg/c;

.field public final synthetic g:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Lfg/c;Lpc/a;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/c0;->a:Ljava/lang/String;

    iput-object p2, p0, Log/c0;->b:Ljava/lang/String;

    iput p3, p0, Log/c0;->c:I

    iput p4, p0, Log/c0;->d:I

    iput-object p5, p0, Log/c0;->e:Ljava/lang/String;

    iput-object p6, p0, Log/c0;->f:Lfg/c;

    iput-object p7, p0, Log/c0;->g:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget-object v0, p0, Log/c0;->f:Lfg/c;

    iget-object v1, p0, Log/c0;->g:Lpc/a;

    sget-object v2, Log/d0;->a:Lcc/n;

    iget-object v2, p0, Log/c0;->a:Ljava/lang/String;

    iget-object v3, p0, Log/c0;->b:Ljava/lang/String;

    iget v4, p0, Log/c0;->c:I

    iget v5, p0, Log/c0;->d:I

    const/4 v6, 0x0

    if-eqz v2, :cond_1f

    :try_start_11
    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_18

    goto :goto_1f

    :cond_18
    invoke-static {v4, v3, v5, v2}, Log/d0;->f(ILjava/lang/String;ILjava/lang/String;)Log/d0$a;

    move-result-object v2
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_1c} :catch_1d

    goto :goto_30

    :catch_1d
    move-exception v0

    goto :goto_3c

    :cond_1f
    :goto_1f
    iget-object v2, p0, Log/c0;->e:Ljava/lang/String;

    if-eqz v2, :cond_2f

    :try_start_23
    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2a

    goto :goto_2f

    :cond_2a
    invoke-static {v4, v3, v5, v2}, Log/d0;->e(ILjava/lang/String;ILjava/lang/String;)Log/d0$a;

    move-result-object v2

    goto :goto_30

    :cond_2f
    :goto_2f
    move-object v2, v6

    :goto_30
    if-eqz v2, :cond_3f

    invoke-static {v0, v2}, Log/d0;->a(Lfg/c;Log/d0$a;)Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_3b} :catch_1d

    goto :goto_3f

    :goto_3c
    invoke-static {v0, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_3f
    :goto_3f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
