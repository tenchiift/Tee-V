###### Class jh.d (jh.d)
.class public final Ljh/d;
.super Ljh/a;


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljh/a;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Ljh/d;->a:I

    const-string v0, "UPnP"

    iput-object v0, p0, Ljh/d;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljh/d;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final c()I
    .registers 2

    iget v0, p0, Ljh/d;->a:I

    return v0
.end method

.method public final d(Lah/d5$a;)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lah/d5$a;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    sget-object p1, Lkg/g3;->u1:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    if-nez p1, :cond_f

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1

    :cond_f
    new-instance p1, Ljh/d$a;

    invoke-direct {p1}, Ljh/d$a;-><init>()V

    :try_start_14
    invoke-virtual {p1}, Ljh/d$a;->d()Ljava/util/ArrayList;

    move-result-object p1
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_18} :catch_19

    return-object p1

    :catch_19
    move-exception p1

    instance-of v0, p1, Ljava/io/IOException;

    if-nez v0, :cond_48

    instance-of v0, p1, Ljava/lang/IllegalArgumentException;

    if-eqz v0, :cond_23

    goto :goto_48

    :cond_23
    instance-of v0, p1, Ljava/lang/IllegalStateException;

    if-eqz v0, :cond_45

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_41

    const-string v1, "no valid network interface"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "IPv6"

    invoke-static {v0, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_41

    :cond_3e
    sget-object p1, Lag/g0;->c:Lcc/n;

    goto :goto_48

    :cond_41
    invoke-static {p1}, Log/b0;->b(Ljava/lang/Exception;)V

    goto :goto_48

    :cond_45
    invoke-static {p1}, Log/b0;->b(Ljava/lang/Exception;)V

    :cond_48
    :goto_48
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    return-object p1
.end method

###### Class jh.d.a (jh.d$a)
.class public final Ljh/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lkd/f;",
            "Lkd/a;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 19

    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Ljh/d$a;->a:Ljava/util/HashMap;

    const-string v16, "web_dl"

    const-string v17, "webrip"

    const-string v2, "xvid"

    const-string v3, "bdrip"

    const-string v4, "bdrip_avc"

    const-string v5, "dlrip"

    const-string v6, "avc"

    const-string v7, "x264"

    const-string v8, "ac3"

    const-string v9, "h264"

    const-string v10, "hdrip"

    const-string v11, "hdtvrip"

    const-string v12, "webdlrip"

    const-string v13, "web_dlrip"

    const-string v14, "web_dlrip_avc"

    const-string v15, "webdl"

    filled-new-array/range {v2 .. v17}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldc/g0;->n([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, v0, Ljh/d$a;->b:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a(Lld/v;)V
    .registers 7

    monitor-enter p0

    :try_start_1
    const-string v0, "Browse"

    iget-object v1, p1, Lld/v;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_a
    if-ge v3, v2, :cond_1b

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lkd/p;

    invoke-interface {v4, v0}, Lkd/p;->a(Ljava/lang/String;)Lkd/a;

    move-result-object v4

    if-eqz v4, :cond_a

    goto :goto_1c

    :cond_1b
    const/4 v4, 0x0

    :goto_1c
    if-eqz v4, :cond_26

    iget-object v0, p0, Ljh/d$a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_24

    goto :goto_26

    :catchall_24
    move-exception p1

    goto :goto_28

    :cond_26
    :goto_26
    monitor-exit p0

    return-void

    :goto_28
    :try_start_28
    monitor-exit p0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_24

    throw p1
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c(Ljava/lang/String;Lkd/a;I)Ljava/util/ArrayList;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkd/a;",
            "I)",
            "Ljava/util/ArrayList<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move/from16 v2, p3

    const-string v3, "0"

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/16 v5, 0xa

    if-lt v2, v5, :cond_13

    goto/16 :goto_470

    :cond_13
    const/4 v5, 0x0

    :try_start_14
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    const-string v7, "ObjectID"

    move-object/from16 v8, p1

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "BrowseFlag"

    const-string v8, "BrowseDirectChildren"

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "Filter"

    const-string v8, "*"

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "StartingIndex"

    invoke-virtual {v6, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "RequestedCount"

    invoke-virtual {v6, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "SortCriteria"

    const-string v7, ""

    invoke-virtual {v6, v3, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0, v6}, Lkd/a$a;->a(Lkd/a;Ljava/util/HashMap;)Ljava/util/Map;

    move-result-object v3

    sget-object v6, Lvh/h1;->a:Lvh/h1;

    new-instance v7, Ljava/io/StringReader;

    const-string v8, "Result"

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_57

    goto/16 :goto_470

    :cond_57
    invoke-direct {v7, v3}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v7}, Lvh/h1;->c(Ljava/io/StringReader;)Lkh/b;

    move-result-object v3
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_61} :catch_45c
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_61} :catch_45a
    .catchall {:try_start_14 .. :try_end_61} :catchall_458

    :try_start_61
    invoke-virtual {v3}, Lkh/b;->getEventType()I

    move-result v6

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_6a} :catch_b3
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_6a} :catch_af
    .catchall {:try_start_61 .. :try_end_6a} :catchall_ab

    move-object v8, v5

    move-object v9, v8

    :goto_6c
    const/4 v10, 0x1

    if-eq v6, v10, :cond_454

    const-string v11, "item"

    const-string v12, "container"

    const/4 v13, 0x2

    if-eq v6, v13, :cond_11b

    const/4 v13, 0x3

    if-eq v6, v13, :cond_7b

    goto/16 :goto_44e

    :cond_7b
    :try_start_7b
    invoke-virtual {v3}, Lkh/b;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_86

    goto :goto_8e

    :cond_86
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    :goto_8e
    invoke-static {v6, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_107

    if-eqz v8, :cond_44e

    invoke-virtual {v7}, Ljava/util/AbstractMap;->size()I

    move-result v6

    if-ne v6, v10, :cond_b7

    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6}, Ldc/s;->a0(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v8, Ljh/j;->j:Ljava/lang/String;

    goto :goto_d0

    :catchall_ab
    move-exception v0

    move-object v5, v3

    goto/16 :goto_467

    :catch_af
    move-exception v0

    move-object v5, v3

    goto/16 :goto_45e

    :catch_b3
    nop

    move-object v5, v3

    goto/16 :goto_46d

    :cond_b7
    invoke-virtual {v7}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c0

    iput-object v9, v8, Ljh/j;->j:Ljava/lang/String;

    goto :goto_d0

    :cond_c0
    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6}, Ldc/s;->a0(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v8, Ljh/j;->j:Ljava/lang/String;

    :goto_d0
    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    iget-object v6, v6, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v6}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_f5

    invoke-virtual {v8}, Ljh/j;->g()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_f5

    invoke-static {v6}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_e9

    goto :goto_f5

    :cond_e9
    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v10

    const/16 v11, 0x2f

    invoke-static {v6, v11}, Lxc/n;->f0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v10, Lfg/c;->a:Ljava/lang/String;

    :cond_f5
    :goto_f5
    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    iget-object v6, v6, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v6}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_104

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_104
    :goto_104
    move-object v8, v5

    goto/16 :goto_44e

    :cond_107
    invoke-static {v6, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_44e

    if-eqz v8, :cond_44e

    iget-object v6, v8, Ljh/j;->d:Lag/y;

    invoke-virtual {v6}, Lag/y;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_44e

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_104

    :cond_11b
    invoke-virtual {v3}, Lkh/b;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_126

    goto :goto_12e

    :cond_126
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    :goto_12e
    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    move-result v14
    :try_end_132
    .catch Ljava/io/IOException; {:try_start_7b .. :try_end_132} :catch_b3
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_132} :catch_af
    .catchall {:try_start_7b .. :try_end_132} :catchall_ab

    const-string v15, "id"

    const/4 v10, 0x0

    sparse-switch v14, :sswitch_data_472

    goto/16 :goto_44e

    :sswitch_13a
    :try_start_13a
    const-string v6, "creator"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_144

    goto/16 :goto_44e

    :cond_144
    if-eqz v8, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v10

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v11

    invoke-virtual {v11}, Lfg/c;->j()Ljava/util/List;

    move-result-object v11

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v11}, Lfg/c;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    invoke-virtual {v6, v10}, Lfg/c;->q(Ljava/util/List;)V

    goto/16 :goto_44e

    :sswitch_166
    const-string v6, "title"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_170

    goto/16 :goto_44e

    :cond_170
    if-eqz v8, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v6, Lfg/c;->a:Ljava/lang/String;

    iget-object v6, v1, Ljh/d$a;->b:Ljava/util/Set;

    invoke-virtual {v8, v6}, Ljh/j;->i(Ljava/util/Set;)V

    goto/16 :goto_44e

    :sswitch_183
    const-string v6, "genre"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_18d

    goto/16 :goto_44e

    :cond_18d
    if-eqz v8, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v10

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v11

    invoke-virtual {v11}, Lfg/c;->g()Ljava/util/List;

    move-result-object v11

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v11}, Lfg/c;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    iput-object v10, v6, Lfg/c;->c:Ljava/util/List;

    goto/16 :goto_44e

    :sswitch_1ae
    const-string v6, "class"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1b8

    goto/16 :goto_44e

    :cond_1b8
    if-eqz v8, :cond_44e

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v6

    const-string v10, "object.item.videoItem"

    invoke-static {v6, v10}, Lxc/l;->x(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1e3

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v10

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v11

    invoke-virtual {v11}, Lfg/c;->g()Ljava/util/List;

    move-result-object v11

    const-string v12, "video"

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v11}, Lfg/c;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    iput-object v10, v6, Lfg/c;->c:Ljava/util/List;

    goto/16 :goto_44e

    :cond_1e3
    const-string v10, "object.item.audioItem"

    invoke-static {v6, v10}, Lxc/l;->x(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_208

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v10

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v11

    invoke-virtual {v11}, Lfg/c;->g()Ljava/util/List;

    move-result-object v11

    const-string v12, "audio"

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v11}, Lfg/c;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    iput-object v10, v6, Lfg/c;->c:Ljava/util/List;

    goto/16 :goto_44e

    :cond_208
    const-string v10, "object.container"

    invoke-static {v6, v10}, Lxc/l;->x(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v10

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v11

    invoke-virtual {v11}, Lfg/c;->g()Ljava/util/List;

    move-result-object v11

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v11}, Lfg/c;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    iput-object v10, v6, Lfg/c;->c:Ljava/util/List;

    goto/16 :goto_44e

    :sswitch_22b
    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_233

    goto/16 :goto_44e

    :cond_233
    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v8, Ljh/j;

    sget-object v9, Lng/j;->g:Lng/j;

    invoke-direct {v8, v5, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v3, v5, v15}, Lkh/b;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_246

    :goto_243
    move-object v9, v5

    goto/16 :goto_6c

    :cond_246
    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    iput-object v9, v6, Lfg/c;->a:Ljava/lang/String;

    :cond_24c
    move-object v9, v5

    goto/16 :goto_44e

    :sswitch_24f
    const-string v6, "icon"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_259

    goto/16 :goto_44e

    :cond_259
    if-eqz v8, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    iget-object v6, v6, Lfg/c;->p:Ljava/lang/String;

    if-nez v6, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v6, Lfg/c;->p:Ljava/lang/String;

    goto/16 :goto_44e

    :sswitch_26f
    const-string v6, "date"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_279

    goto/16 :goto_44e

    :cond_279
    if-eqz v8, :cond_44e

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v6

    const/16 v11, 0x2d

    invoke-static {v6, v11}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v12

    if-eqz v12, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v12

    const/4 v13, 0x1

    new-array v13, v13, [C

    aput-char v11, v13, v10

    const/4 v11, 0x6

    invoke-static {v6, v13, v11}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v10, v6}, Lag/h0;->B(ILjava/lang/String;)I

    move-result v6

    const/16 v11, 0x79e

    if-gt v11, v6, :cond_2a8

    const/16 v11, 0x803

    if-ge v6, v11, :cond_2a8

    move v10, v6

    :cond_2a8
    invoke-virtual {v12, v10}, Lfg/c;->t(I)V

    goto/16 :goto_44e

    :sswitch_2ad
    const-string v6, "res"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2b7

    goto/16 :goto_44e

    :cond_2b7
    if-eqz v8, :cond_44e

    const-string v6, "duration"

    invoke-virtual {v3, v5, v6}, Lkh/b;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2d8

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_2d8

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v11

    if-eqz v11, :cond_2d8

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v11

    invoke-static {v6}, Lvh/j1;->j(Ljava/lang/String;)J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Lfg/c;->s(J)V

    :cond_2d8
    const-string v11, "resolution"

    invoke-virtual {v3, v5, v11}, Lkh/b;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_32e

    const/16 v12, 0x78

    invoke-static {v11, v12}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v13

    const/4 v14, 0x1

    if-ne v13, v14, :cond_32e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v13

    if-eqz v13, :cond_32e

    new-array v13, v14, [C

    aput-char v12, v13, v10

    const/4 v12, 0x6

    invoke-static {v11, v13, v12}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v10, v12}, Lag/h0;->B(ILjava/lang/String;)I

    move-result v10

    if-lez v10, :cond_32e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v10

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v13

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v14

    invoke-virtual {v14}, Lfg/c;->g()Ljava/util/List;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "p"

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v14}, Lfg/c;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    iput-object v12, v10, Lfg/c;->c:Ljava/util/List;

    :cond_32e
    const-string v10, "bitrate"

    invoke-virtual {v3, v5, v10}, Lkh/b;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "protocolInfo"

    invoke-virtual {v3, v5, v12}, Lkh/b;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_344

    if-nez v9, :cond_44e

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v9

    goto/16 :goto_44e

    :cond_344
    const-string v13, ":video/"

    invoke-static {v12, v13}, Lxc/n;->A(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_376

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "res: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", btr: "

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ", dur: "

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v6, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_44e

    :cond_376
    const-string v6, ":image/"

    invoke-static {v12, v6}, Lxc/n;->A(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    iget-object v6, v6, Lfg/c;->p:Ljava/lang/String;

    if-nez v6, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v6, Lfg/c;->p:Ljava/lang/String;

    goto/16 :goto_44e

    :sswitch_392
    const-string v6, "albumarturi"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_39c

    goto/16 :goto_44e

    :cond_39c
    if-eqz v8, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v6, Lfg/c;->p:Ljava/lang/String;

    goto/16 :goto_44e

    :sswitch_3aa
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3b2

    goto/16 :goto_44e

    :cond_3b2
    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v8, Ljh/j;

    sget-object v9, Lng/j;->f:Lng/j;

    invoke-direct {v8, v5, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v9, v8, Ljh/j;->d:Lag/y;

    invoke-virtual {v3, v5, v15}, Lkh/b;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_3c6

    goto/16 :goto_243

    :cond_3c6
    invoke-virtual {v8, v10}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 v16, 0x1

    add-int/lit8 v6, v2, 0x1

    invoke-virtual {v1, v10, v0, v6}, Ljh/d$a;->c(Ljava/lang/String;Lkd/a;I)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v9, v6}, Lag/y;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v9}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3d8
    move-object v9, v6

    check-cast v9, Lag/y$a;

    invoke-virtual {v9}, Lag/y$a;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_24c

    invoke-virtual {v9}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljh/j;

    invoke-virtual {v9, v8}, Ljh/j;->j(Ljh/j;)V

    goto :goto_3d8

    :sswitch_3eb
    const-string v6, "artist"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3f4

    goto :goto_44e

    :cond_3f4
    if-eqz v8, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v10

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v11

    invoke-virtual {v11}, Lfg/c;->f()Ljava/util/List;

    move-result-object v11

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v11}, Lfg/c;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    invoke-virtual {v6, v10}, Lfg/c;->o(Ljava/util/List;)V

    goto :goto_44e

    :sswitch_415
    const-string v6, "description"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_41e

    goto :goto_44e

    :cond_41e
    if-eqz v8, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Lfg/c;->p(Ljava/lang/String;)V

    goto :goto_44e

    :sswitch_42c
    const-string v6, "episodeNumber"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_435

    goto :goto_44e

    :cond_435
    if-eqz v8, :cond_44e

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v6

    invoke-virtual {v3}, Lkh/b;->nextText()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8}, Ljh/j;->e()Lfg/c;

    move-result-object v11

    invoke-virtual {v11}, Lfg/c;->k()I

    move-result v11

    invoke-static {v11, v10}, Lag/h0;->B(ILjava/lang/String;)I

    move-result v10

    invoke-virtual {v6, v10}, Lfg/c;->r(I)V

    :cond_44e
    :goto_44e
    invoke-virtual {v3}, Lkh/b;->next()I

    move-result v6
    :try_end_452
    .catch Ljava/io/IOException; {:try_start_13a .. :try_end_452} :catch_b3
    .catch Ljava/lang/Exception; {:try_start_13a .. :try_end_452} :catch_af
    .catchall {:try_start_13a .. :try_end_452} :catchall_ab

    goto/16 :goto_6c

    :cond_454
    invoke-virtual {v3}, Lkh/b;->close()V

    return-object v4

    :catchall_458
    move-exception v0

    goto :goto_467

    :catch_45a
    move-exception v0

    goto :goto_45e

    :catch_45c
    nop

    goto :goto_46d

    :goto_45e
    :try_start_45e
    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V
    :try_end_461
    .catchall {:try_start_45e .. :try_end_461} :catchall_458

    if-eqz v5, :cond_470

    :goto_463
    invoke-virtual {v5}, Lkh/b;->close()V

    goto :goto_470

    :goto_467
    if-eqz v5, :cond_46c

    invoke-virtual {v5}, Lkh/b;->close()V

    :cond_46c
    throw v0

    :goto_46d
    if-eqz v5, :cond_470

    goto :goto_463

    :cond_470
    :goto_470
    return-object v4

    nop

    :sswitch_data_472
    .sparse-switch
        -0x719622dc -> :sswitch_42c
        -0x66ca7c04 -> :sswitch_415
        -0x53fd20b9 -> :sswitch_3eb
        -0x187eb37f -> :sswitch_3aa
        -0x183644a8 -> :sswitch_392
        0x1b8a0 -> :sswitch_2ad
        0x2eefae -> :sswitch_26f
        0x313c79 -> :sswitch_24f
        0x317b13 -> :sswitch_22b
        0x5a5a978 -> :sswitch_1ae
        0x5db0983 -> :sswitch_183
        0x6942258 -> :sswitch_166
        0x3d4e802c -> :sswitch_13a
    .end sparse-switch
.end method

.method public final d()Ljava/util/ArrayList;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lcd/q0;->b()Lld/m;

    move-result-object v1

    invoke-virtual {v1}, Lld/m;->b()V

    iget-object v2, v1, Lld/m;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Lld/m;->g()V

    iget-object v3, v1, Lld/m;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_147

    iget-object v3, v1, Lld/m;->d:Lo7/u;

    iget-object v3, v3, Lo7/u;->a:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_28
    if-ge v6, v4, :cond_4c

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lpd/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v8, Lpd/l;

    invoke-direct {v8, v7}, Lpd/l;-><init>(Lpd/j;)V

    iget-object v7, v7, Lpd/j;->c:Lpd/q;

    iget-object v9, v7, Lpd/q;->e:Lqd/d;

    iget-object v9, v9, Lqd/d;->b:Ljava/lang/Object;

    check-cast v9, Lag/l;

    new-instance v10, Lld/t;

    const/4 v11, 0x1

    invoke-direct {v10, v11, v8, v7}, Lld/t;-><init>(ILjava/io/Serializable;Ljava/lang/Object;)V

    invoke-virtual {v9, v10}, Lag/l;->b(Lpc/a;)Z

    goto :goto_28

    :cond_4c
    const-wide/16 v3, 0x7d0

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    invoke-virtual {v2, p0}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object v2, p0, Ljh/d$a;->a:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_140

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkd/f;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkd/a;

    new-instance v6, Ljh/j;

    sget-object v7, Lng/j;->f:Lng/j;

    const/4 v8, 0x0

    invoke-direct {v6, v8, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-interface {v4}, Lkd/f;->j()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljh/j;->k(Ljava/lang/String;)V

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-interface {v4}, Lkd/f;->g()Ljava/util/List;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_ff

    move-object v9, v7

    check-cast v9, Ljava/lang/Iterable;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_a2

    goto :goto_d5

    :cond_a2
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_ad

    goto :goto_d5

    :cond_ad
    move-object v10, v8

    check-cast v10, Lkd/m;

    invoke-interface {v10}, Lkd/m;->getWidth()I

    move-result v11

    invoke-interface {v10}, Lkd/m;->getHeight()I

    move-result v10

    mul-int v10, v10, v11

    :cond_ba
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lkd/m;

    invoke-interface {v12}, Lkd/m;->getWidth()I

    move-result v13

    invoke-interface {v12}, Lkd/m;->getHeight()I

    move-result v12

    mul-int v12, v12, v13

    if-ge v10, v12, :cond_cf

    move-object v8, v11

    move v10, v12

    :cond_cf
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_ba

    :goto_d5
    check-cast v8, Lkd/m;

    if-eqz v8, :cond_df

    invoke-interface {v8}, Lkd/m;->getUrl()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_e9

    :cond_df
    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lkd/m;

    invoke-interface {v7}, Lkd/m;->getUrl()Ljava/lang/String;

    move-result-object v8

    :cond_e9
    iget-object v7, v6, Ljh/j;->c:Lfg/c;

    sget v9, Lkd/g;->a:I

    invoke-interface {v4}, Lkd/f;->e()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v4}, Lkd/f;->c()I

    move-result v4

    invoke-static {v4, v9, v8}, Lkd/g;->a(ILjava/lang/String;Ljava/lang/String;)Ljava/net/URL;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v7, Lfg/c;->p:Ljava/lang/String;

    :cond_ff
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v4, "0"

    invoke-virtual {p0, v4, v3, v5}, Ljh/d$a;->c(Ljava/lang/String;Lkd/a;I)Ljava/util/ArrayList;

    move-result-object v3

    iget-object v4, v6, Ljh/j;->d:Lag/y;

    invoke-virtual {v4, v3}, Lag/y;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v4}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_111
    move-object v7, v3

    check-cast v7, Lag/y$a;

    invoke-virtual {v7}, Lag/y$a;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_123

    invoke-virtual {v7}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljh/j;

    iput-object v6, v7, Ljh/j;->a:Ljh/j;

    goto :goto_111

    :cond_123
    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3, v4}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    const/4 v4, 0x0

    :goto_129
    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5e

    invoke-virtual {v3}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljh/j;

    add-int/lit8 v7, v4, 0x1

    iput v4, v6, Ljh/j;->r:I

    iget-object v4, v6, Ljh/j;->d:Lag/y;

    invoke-virtual {v3, v4}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    move v4, v7

    goto :goto_129

    :cond_140
    invoke-virtual {v1}, Lld/m;->h()V

    invoke-virtual {v1}, Lld/m;->i()V

    return-object v0

    :cond_147
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "ControlPoint is not started."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
