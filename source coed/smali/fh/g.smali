###### Class fh.g (fh.g)
.class public final Lfh/g;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;

.field public static final b:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/r1;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lah/r1;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lfh/g;->a:Lcc/n;

    new-instance v0, Lfh/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lfh/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lfh/g;->b:Lcc/n;

    return-void
.end method

.method public constructor <init>(Ljava/io/BufferedReader;Lgh/f;)V
    .registers 21

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v2, Lgh/f;->c:Lpc/p;

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    new-instance v4, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    invoke-virtual {v4, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :goto_11
    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/io/BufferedReader;

    if-nez v5, :cond_1b

    return-void

    :cond_1b
    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    new-instance v7, Ljava/util/EnumMap;

    const-class v0, Lfh/g$b;

    invoke-direct {v7, v0}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    :goto_26
    invoke-static {v5}, Lfh/g$a;->c(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_307

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_38

    goto/16 :goto_307

    :cond_38
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_3f

    goto :goto_26

    :cond_3f
    const/4 v8, 0x0

    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x23

    const-string v11, "#EXTM3U"

    if-ne v9, v10, :cond_1c5

    invoke-static {v0, v11, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_155

    if-eqz v6, :cond_151

    new-instance v9, Ljava/util/EnumMap;

    const-class v10, Lfh/g$c;

    invoke-direct {v9, v10}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_61

    move-object v10, v0

    goto :goto_69

    :cond_61
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    :goto_69
    const/4 v11, 0x2

    new-array v12, v11, [C

    fill-array-data v12, :array_30c

    invoke-static {v10, v12}, Lxc/n;->Y(Ljava/lang/String;[C)Lwc/t;

    move-result-object v10

    iget-object v12, v10, Lwc/t;->a:Lwc/h;

    invoke-interface {v12}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_79
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_df

    iget-object v13, v10, Lwc/t;->b:Lpc/l;

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    invoke-interface {v13, v14}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    sget-object v14, Lfh/g;->b:Lcc/n;

    invoke-virtual {v14}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map;

    invoke-interface {v14, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/ArrayList;

    if-nez v13, :cond_9c

    goto :goto_79

    :cond_9c
    invoke-static {v13}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lfh/g$c;

    iget-object v14, v14, Lfh/g$c;->c:Lcc/n;

    invoke-virtual {v14}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Iterable;

    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_ae
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_dc

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-static {v15, v0}, Lfh/g;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_d7

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v11, 0x0

    :goto_c5
    if-ge v11, v8, :cond_d7

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, v17

    check-cast v1, Lfh/g$c;

    invoke-virtual {v9, v1, v15}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p1

    goto :goto_c5

    :cond_d7
    move-object/from16 v1, p1

    const/4 v8, 0x0

    const/4 v11, 0x2

    goto :goto_ae

    :cond_dc
    move-object/from16 v1, p1

    goto :goto_79

    :cond_df
    iget-object v1, v2, Lgh/f;->a:Lpc/l;

    if-eqz v1, :cond_e6

    invoke-interface {v1, v9}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e6
    iget-object v1, v2, Lgh/f;->d:Lc4/a0;

    if-eqz v1, :cond_151

    iget-object v8, v1, Lc4/a0;->b:Ljava/lang/Object;

    check-cast v8, Lah/k1;

    iget-object v1, v1, Lc4/a0;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    move-object v9, v1

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_151

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_104

    move-object v9, v0

    :goto_102
    const/4 v10, 0x2

    goto :goto_10d

    :cond_104
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    goto :goto_102

    :goto_10d
    new-array v10, v10, [C

    fill-array-data v10, :array_312

    invoke-static {v9, v10}, Lxc/n;->Y(Ljava/lang/String;[C)Lwc/t;

    move-result-object v9

    iget-object v10, v9, Lwc/t;->a:Lwc/h;

    invoke-interface {v10}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_11c
    :goto_11c
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_151

    iget-object v11, v9, Lwc/t;->b:Lpc/l;

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    invoke-interface {v11, v12}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-interface {v1, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_11c

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, " "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v0}, Lfh/g;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_11c

    invoke-virtual {v8, v11, v12}, Lah/k1;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11c

    :cond_151
    :goto_151
    move-object/from16 v1, p1

    goto/16 :goto_26

    :cond_155
    const-string v1, "#EXTINF"

    const/4 v8, 0x0

    invoke-static {v0, v1, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_162

    invoke-static {v0, v7}, Lfh/g;->b(Ljava/lang/String;Ljava/util/EnumMap;)V

    goto :goto_151

    :cond_162
    const-string v1, "#EXTGRP"

    invoke-static {v0, v1, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    const/16 v9, 0x3a

    if-eqz v1, :cond_17c

    invoke-static {v9, v0, v0}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_151

    sget-object v1, Lfh/g$b;->g:Lfh/g$b;

    invoke-virtual {v7, v1, v0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_151

    :cond_17c
    const-string v1, "#EXTVLCOPT:"

    invoke-static {v0, v1, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_188

    invoke-static {v0, v7}, Lfh/g;->c(Ljava/lang/String;Ljava/util/EnumMap;)V

    goto :goto_151

    :cond_188
    const-string v1, "#KODIPROP:"

    invoke-static {v0, v1, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_194

    invoke-static {v0, v7}, Lfh/g;->d(Ljava/lang/String;Ljava/util/EnumMap;)V

    goto :goto_151

    :cond_194
    const-string v1, "#EXTHTTP:"

    invoke-static {v0, v1, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_1ad

    invoke-static {v0, v1}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1a7

    goto :goto_151

    :cond_1a7
    sget-object v1, Lfh/g$b;->K:Lfh/g$b;

    invoke-virtual {v7, v1, v0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_151

    :cond_1ad
    const-string v1, "#EXTATTRFROMURL"

    invoke-static {v0, v1, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_151

    invoke-static {v9, v0, v0}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_151

    sget-object v1, Lfh/g$b;->L:Lfh/g$b;

    invoke-virtual {v7, v1, v0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_151

    :cond_1c5
    sget-object v1, Lvg/z;->b:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    instance-of v8, v1, Ljava/util/Collection;

    const/4 v9, 0x1

    if-eqz v8, :cond_1d9

    move-object v8, v1

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1d9

    goto/16 :goto_283

    :cond_1d9
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1dd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_283

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const/4 v10, 0x0

    invoke-static {v0, v8, v10}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_1dd

    sget-object v1, Lfh/g$b;->u:Lfh/g$b;

    invoke-virtual {v7, v1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    const-string v10, "playlist"

    invoke-static {v8, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1ff

    goto :goto_21d

    :cond_1ff
    sget-object v8, Lfh/g$b;->w:Lfh/g$b;

    invoke-virtual {v7, v8}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_20c

    goto :goto_21d

    :cond_20c
    sget-object v8, Lfh/g$b;->m:Lfh/g$b;

    invoke-virtual {v7, v8}, Ljava/util/EnumMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_215

    goto :goto_283

    :cond_215
    sget-object v8, Lfh/g$b;->e:Lfh/g$b;

    invoke-virtual {v7, v8}, Ljava/util/EnumMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_283

    :goto_21d
    invoke-virtual {v7, v1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_228

    goto :goto_234

    :cond_228
    sget-object v1, Lfh/g$b;->w:Lfh/g$b;

    invoke-virtual {v7, v1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27e

    :goto_234
    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, 0x0

    :try_start_237
    sget-object v8, Lbg/f;->a:Lbg/f;

    new-instance v10, Lbg/f$b;

    const/16 v12, 0xb

    invoke-direct {v10, v9, v12}, Lbg/f$b;-><init>(II)V

    invoke-virtual {v8, v0, v10}, Lbg/f;->n(Ljava/lang/String;Lbg/f$b;)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    invoke-static {v0, v11, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_25b

    new-instance v8, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/StringReader;

    invoke-direct {v9, v0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v8, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v4, v8}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    goto :goto_279

    :catch_259
    move-exception v0

    goto :goto_276

    :cond_25b
    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {v7}, Ljava/util/EnumMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Incorrect include "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V
    :try_end_275
    .catch Ljava/io/IOException; {:try_start_237 .. :try_end_275} :catch_279
    .catch Ljava/lang/Exception; {:try_start_237 .. :try_end_275} :catch_259

    goto :goto_279

    :goto_276
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_279
    :goto_279
    invoke-virtual {v7}, Ljava/util/EnumMap;->clear()V

    goto/16 :goto_151

    :cond_27e
    invoke-virtual {v7}, Ljava/util/EnumMap;->clear()V

    goto/16 :goto_151

    :cond_283
    :goto_283
    sget-object v1, Lvg/z;->a:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    instance-of v8, v1, Ljava/util/Collection;

    if-eqz v8, :cond_296

    move-object v8, v1

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_296

    goto/16 :goto_151

    :cond_296
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_29a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_151

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const/4 v10, 0x0

    invoke-static {v0, v8, v10}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_304

    sget-object v1, Lfh/g$b;->e:Lfh/g$b;

    invoke-virtual {v7, v1}, Ljava/util/EnumMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_151

    invoke-virtual {v7}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2ff

    sget-object v1, Lfh/g$b;->g:Lfh/g$b;

    invoke-virtual {v7, v1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2fa

    const/16 v8, 0x3b

    invoke-static {v1, v8}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v10

    if-eqz v10, :cond_2fa

    new-array v9, v9, [C

    const/16 v16, 0x0

    aput-char v8, v9, v16

    invoke-static {v1, v9}, Lxc/n;->Y(Ljava/lang/String;[C)Lwc/t;

    move-result-object v1

    iget-object v8, v1, Lwc/t;->a:Lwc/h;

    invoke-interface {v8}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_2dd
    :goto_2dd
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2ff

    iget-object v9, v1, Lwc/t;->b:Lpc/l;

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v9, v10}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    sget-object v10, Lfh/g$b;->g:Lfh/g$b;

    invoke-virtual {v7, v10, v9}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v3, :cond_2dd

    invoke-interface {v3, v7, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2dd

    :cond_2fa
    if-eqz v3, :cond_2ff

    invoke-interface {v3, v7, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2ff
    invoke-virtual {v7}, Ljava/util/EnumMap;->clear()V

    goto/16 :goto_151

    :cond_304
    const/16 v16, 0x0

    goto :goto_29a

    :cond_307
    :goto_307
    move-object/from16 v1, p1

    goto/16 :goto_11

    nop

    :array_30c
    .array-data 2
        0x20s
        0x3ds
    .end array-data

    :array_312
    .array-data 2
        0x20s
        0x3ds
    .end array-data
.end method

.method public static a(Ljava/lang/String;Ljava/util/EnumMap;)V
    .registers 6

    const-string v0, "#EXTINF"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p0, p1}, Lfh/g;->b(Ljava/lang/String;Ljava/util/EnumMap;)V

    return-void

    :cond_d
    const-string v0, "#EXTGRP"

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/16 v2, 0x3a

    if-eqz v0, :cond_31

    sget-object v0, Lfh/g$b;->g:Lfh/g$b;

    const/4 v1, 0x0

    invoke-static {p0, v2, v1}, Landroidx/lifecycle/s;->p(Ljava/lang/String;CLjava/util/ArrayList;)Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_31
    const-string v0, "#EXTVLCOPT:"

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-static {p0, p1}, Lfh/g;->c(Ljava/lang/String;Ljava/util/EnumMap;)V

    return-void

    :cond_3d
    const-string v0, "#KODIPROP:"

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-static {p0, p1}, Lfh/g;->d(Ljava/lang/String;Ljava/util/EnumMap;)V

    return-void

    :cond_49
    const-string v0, "#EXTHTTP:"

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_62

    invoke-static {p0, v0}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_5c

    goto :goto_79

    :cond_5c
    sget-object v0, Lfh/g$b;->K:Lfh/g$b;

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_62
    const-string v0, "#EXTATTRFROMURL"

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_79

    invoke-static {v2, p0, p0}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_79

    sget-object v0, Lfh/g$b;->L:Lfh/g$b;

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_79
    :goto_79
    return-void
.end method

.method public static b(Ljava/lang/String;Ljava/util/EnumMap;)V
    .registers 11

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    const/16 v4, 0x2c

    const/4 v5, 0x1

    const/4 v6, -0x1

    if-ge v3, v1, :cond_50

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x22

    if-eq v7, v8, :cond_2b

    const/16 v8, 0x27

    if-eq v7, v8, :cond_2b

    const/16 v8, 0x60

    if-ne v7, v8, :cond_22

    goto :goto_2b

    :cond_22
    if-ne v7, v4, :cond_4d

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_4d

    goto :goto_51

    :cond_2b
    :goto_2b
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_46

    invoke-static {v0}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Character;

    invoke-virtual {v4}, Ljava/lang/Character;->charValue()C

    move-result v4

    if-ne v4, v7, :cond_46

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_4d

    :cond_46
    invoke-static {v7}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4d
    :goto_4d
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_50
    const/4 v3, -0x1

    :goto_51
    if-eq v3, v6, :cond_59

    add-int/2addr v3, v5

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_5f

    :cond_59
    const-string v0, ""

    invoke-static {v4, p0, v0}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_5f
    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_d3

    const/16 v1, 0x5b

    const/4 v3, 0x6

    invoke-static {v0, v1, v2, v3}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v1

    if-eq v1, v6, :cond_d3

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "[color"

    invoke-static {v4, v7, v2, v2, v3}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v4

    if-eq v4, v6, :cond_d3

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "[/color]"

    invoke-static {v1, v6, v2, v2, v3}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v1

    if-le v1, v4, :cond_d3

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v1, v1, 0x8

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v5

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a5
    if-gt v3, v1, :cond_ca

    if-nez v4, :cond_ab

    move v6, v3

    goto :goto_ac

    :cond_ab
    move v6, v1

    :goto_ac
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v6

    if-gtz v6, :cond_ba

    const/4 v6, 0x1

    goto :goto_bb

    :cond_ba
    const/4 v6, 0x0

    :goto_bb
    if-nez v4, :cond_c4

    if-nez v6, :cond_c1

    const/4 v4, 0x1

    goto :goto_a5

    :cond_c1
    add-int/lit8 v3, v3, 0x1

    goto :goto_a5

    :cond_c4
    if-nez v6, :cond_c7

    goto :goto_ca

    :cond_c7
    add-int/lit8 v1, v1, -0x1

    goto :goto_a5

    :cond_ca
    :goto_ca
    add-int/2addr v1, v5

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_d3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_de

    sget-object v1, Lfh/g$b;->e:Lfh/g$b;

    invoke-virtual {p1, v1, v0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_de
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e6

    move-object v0, p0

    goto :goto_ee

    :cond_e6
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_ee
    const/4 v1, 0x2

    new-array v1, v1, [C

    fill-array-data v1, :array_15a

    invoke-static {v0, v1}, Lxc/n;->Y(Ljava/lang/String;[C)Lwc/t;

    move-result-object v0

    iget-object v1, v0, Lwc/t;->a:Lwc/h;

    invoke-interface {v1}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_fe
    :goto_fe
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_158

    iget-object v3, v0, Lwc/t;->b:Lpc/l;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v4, Lfh/g;->a:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    if-nez v3, :cond_121

    goto :goto_fe

    :cond_121
    invoke-static {v3}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfh/g$b;

    iget-object v4, v4, Lfh/g$b;->d:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_133
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_fe

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, p0}, Lfh/g;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_133

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_14a
    if-ge v7, v6, :cond_133

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lfh/g$b;

    invoke-virtual {p1, v8, v5}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14a

    :cond_158
    return-void

    nop

    :array_15a
    .array-data 2
        0x20s
        0x3ds
    .end array-data
.end method

.method public static c(Ljava/lang/String;Ljava/util/EnumMap;)V
    .registers 6

    const/16 v0, 0x3d

    invoke-static {p0, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_2c

    :cond_9
    const-string v1, "#EXTVLCOPT:"

    invoke-static {p0, v1}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    new-array v2, v1, [C

    const/4 v3, 0x0

    aput-char v0, v2, v3

    const/4 v0, 0x2

    invoke-static {p0, v2, v0}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-lt v2, v0, :cond_29

    goto :goto_2a

    :cond_29
    const/4 p0, 0x0

    :goto_2a
    if-nez p0, :cond_2d

    :goto_2c
    return-void

    :cond_2d
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http-user-agent"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    sget-object v0, Lfh/g$b;->z:Lfh/g$b;

    invoke-static {p0}, Landroidx/lifecycle/s;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_53
    const-string v1, "http-referrer"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    sget-object v0, Lfh/g$b;->A:Lfh/g$b;

    invoke-static {p0}, Landroidx/lifecycle/s;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_65
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/util/EnumMap;)V
    .registers 6

    const/16 v0, 0x3d

    invoke-static {p0, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-nez v1, :cond_a

    goto/16 :goto_a5

    :cond_a
    const/16 v1, 0x3a

    invoke-static {v1, p0, p0}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    new-array v2, v1, [C

    const/4 v3, 0x0

    aput-char v0, v2, v3

    const/4 v0, 0x2

    invoke-static {p0, v2, v0}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_ce

    goto/16 :goto_c1

    :sswitch_40
    const-string v1, "inputstream.adaptive.stream_headers"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a

    goto/16 :goto_c1

    :cond_4a
    sget-object v0, Lfh/g$b;->J:Lfh/g$b;

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :sswitch_54
    const-string v1, "inputstream.adaptive.manifest_type"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto :goto_c1

    :cond_5d
    sget-object v0, Lfh/g$b;->N:Lfh/g$b;

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lqg/c$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_6a

    const/4 p0, 0x0

    :cond_6a
    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :sswitch_6e
    const-string v1, "inputstream.adaptive.license_key"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_77

    goto :goto_c1

    :cond_77
    const-string v0, "http://"

    invoke-static {p0, v0, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_92

    const-string v0, "https://"

    invoke-static {p0, v0, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_88

    goto :goto_92

    :cond_88
    sget-object v0, Lfh/g$b;->G:Lfh/g$b;

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_92
    :goto_92
    sget-object v0, Lfh/g$b;->H:Lfh/g$b;

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :sswitch_9c
    const-string p0, "inputstreamaddon"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a5

    goto :goto_c1

    :cond_a5
    :goto_a5
    return-void

    :sswitch_a6
    const-string v1, "inputstream.adaptive.license_type"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_af

    goto :goto_c1

    :cond_af
    sget-object v0, Lfh/g$b;->F:Lfh/g$b;

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :sswitch_b9
    const-string v1, "inputstream.adaptive.license_data"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c4

    :goto_c1
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-void

    :cond_c4
    sget-object v0, Lfh/g$b;->I:Lfh/g$b;

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :sswitch_data_ce
    .sparse-switch
        -0x4cfdf9c4 -> :sswitch_b9
        -0x4cf65a34 -> :sswitch_a6
        -0x2e64f74a -> :sswitch_9c
        0xe086d8d -> :sswitch_6e
        0x4ce96876 -> :sswitch_54
        0x67dd421b -> :sswitch_40
    .end sparse-switch
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-static {p1, p0, v0, v2, v1}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v0

    const/4 v1, 0x0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_d

    goto/16 :goto_77

    :cond_d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr p0, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v4, p0, 0x2

    if-le v0, v4, :cond_33

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x22

    if-ne v0, v4, :cond_33

    add-int/2addr p0, v2

    const/4 v0, 0x4

    invoke-static {p1, v4, p0, v0}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v0

    if-eq v0, v3, :cond_77

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_33
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v3, p0, 0x1

    if-le v0, v3, :cond_77

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x2b

    const/16 v4, 0x2d

    const/16 v5, 0x39

    const/16 v6, 0x30

    if-lt v0, v6, :cond_4b

    if-le v0, v5, :cond_51

    :cond_4b
    if-eq v0, v4, :cond_51

    if-ne v0, v3, :cond_50

    goto :goto_51

    :cond_50
    return-object v1

    :cond_51
    :goto_51
    move v0, p0

    :goto_52
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_69

    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_63

    if-le v7, v5, :cond_67

    :cond_63
    if-eq v7, v4, :cond_67

    if-ne v7, v3, :cond_69

    :cond_67
    move v0, v1

    goto :goto_52

    :cond_69
    new-instance v1, Luc/f;

    invoke-direct {v1, p0, v0, v2}, Luc/d;-><init>(III)V

    invoke-static {p1, v1}, Lxc/n;->b0(Ljava/lang/String;Luc/f;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_77
    :goto_77
    return-object v1
.end method

###### Class fh.g.a (fh.g$a)
.class public final Lfh/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfh/g$a$a;
    }
.end annotation


# direct methods
.method public static a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .registers 13

    if-eqz p0, :cond_127

    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_127

    :cond_a
    const/16 v0, 0x7c

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-static {p0, v0, v1, v2}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    if-ltz v0, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v3, v4

    :goto_1b
    if-eqz v3, :cond_22

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_35

    :cond_22
    const/16 v0, 0x23

    invoke-static {p0, v0, v1, v2}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-ltz v0, :cond_2f

    move-object v4, v2

    :cond_2f
    if-eqz v4, :cond_127

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_35
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    add-int/2addr v0, v3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_54
    if-ge v7, v6, :cond_83

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x22

    if-ne v9, v10, :cond_64

    xor-int/lit8 v8, v8, 0x1

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_80

    :cond_64
    const/16 v10, 0x26

    if-ne v9, v10, :cond_7d

    if-nez v8, :cond_7d

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_7a

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_7a
    sget-object v9, Lcc/r;->a:Lcc/r;

    goto :goto_80

    :cond_7d
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_80
    add-int/lit8 v7, v7, 0x1

    goto :goto_54

    :cond_83
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_90

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_90
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v5, 0x0

    :cond_95
    :goto_95
    if-ge v5, p0, :cond_110

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/String;

    const/16 v7, 0x3d

    invoke-static {v6, v7}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v8

    if-eqz v8, :cond_95

    new-array v8, v3, [C

    aput-char v7, v8, v1

    const/4 v7, 0x2

    invoke-static {v6, v8, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Landroidx/lifecycle/s;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_c3

    goto :goto_95

    :cond_c3
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_cb

    move-object v8, v7

    goto :goto_d3

    :cond_cb
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_d3
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v9

    const v10, -0x2b1183e1

    if-eq v9, v10, :cond_fe

    const v10, 0x1cfcfe83

    if-eq v9, v10, :cond_f0

    const v10, 0x40acd92d

    if-eq v9, v10, :cond_e7

    goto :goto_106

    :cond_e7
    const-string v9, "referer"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_10a

    goto :goto_106

    :cond_f0
    const-string v9, "user-agent"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_106

    sget-object v7, Lfh/g$b;->z:Lfh/g$b;

    invoke-interface {p1, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_95

    :cond_fe
    const-string v9, "referrer"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_10a

    :cond_106
    :goto_106
    invoke-interface {v0, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_95

    :cond_10a
    sget-object v7, Lfh/g$b;->A:Lfh/g$b;

    invoke-interface {p1, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_95

    :cond_110
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_126

    sget-object p0, Lfh/g$b;->K:Lfh/g$b;

    sget-object v1, Lag/k;->a:Lcc/n;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_126
    return-object v2

    :cond_127
    :goto_127
    return-object p0
.end method

.method public static b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/util/HashMap;
    .registers 9

    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, -0x1

    goto :goto_10

    :cond_8
    sget-object v1, Lfh/g$a$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    :goto_10
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_32

    const/4 p1, 0x2

    if-eq v0, p1, :cond_1c

    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    return-object v1

    :cond_1c
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lfh/f;

    invoke-direct {v0, p0, p2, p1, v2}, Lfh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p0, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {p1}, Ljava/util/HashMap;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8f

    return-object p1

    :cond_32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v4, Lag/k;->a:Lcc/n;

    invoke-static {p0, p1, p2}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "&"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x6

    invoke-static {p0, p1, v2, p2}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4e
    :goto_4e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_88

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/16 v4, 0x3d

    invoke-static {p1, v4}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v5

    if-eqz v5, :cond_4e

    new-array v5, v3, [C

    aput-char v4, v5, v2

    invoke-static {p1, v5, p2}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_7d

    goto :goto_4e

    :cond_7d
    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_84

    goto :goto_4e

    :cond_84
    invoke-virtual {v0, v4, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4e

    :cond_88
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8f

    return-object v0

    :cond_8f
    return-object v1
.end method

.method public static c(Ljava/io/BufferedReader;)Ljava/lang/String;
    .registers 9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0}, Ljava/io/BufferedReader;->read()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-ne v2, v4, :cond_1a

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_15

    return-object v3

    :cond_15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1a
    const/16 v5, 0xa

    if-ne v2, v5, :cond_23

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_23
    const/16 v6, 0xd

    const/4 v7, 0x1

    if-ne v2, v6, :cond_3b

    invoke-virtual {p0, v7}, Ljava/io/BufferedReader;->mark(I)V

    invoke-virtual {p0}, Ljava/io/BufferedReader;->read()I

    move-result v1

    if-eq v1, v5, :cond_36

    if-eq v1, v4, :cond_36

    invoke-virtual {p0}, Ljava/io/BufferedReader;->reset()V

    :cond_36
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3b
    add-int/2addr v1, v7

    const v4, 0x186a0

    if-le v1, v4, :cond_44

    sget-object p0, Lag/g0;->c:Lcc/n;

    return-object v3

    :cond_44
    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_6
.end method

###### Class fh.g.a.C0229a (fh.g$a$a)
.class public final synthetic Lfh/g$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "a"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Landroid/util/JsonToken;->values()[Landroid/util/JsonToken;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Landroid/util/JsonToken;->STRING:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    :try_start_10
    sget-object v1, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_19} :catch_19

    :catch_19
    sput-object v0, Lfh/g$a$a;->a:[I

    return-void
.end method

###### Class fh.g.b (fh.g$b)
.class public final enum Lfh/g$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lfh/g$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum A:Lfh/g$b;

.field public static final enum B:Lfh/g$b;

.field public static final enum C:Lfh/g$b;

.field public static final enum D:Lfh/g$b;

.field public static final enum E:Lfh/g$b;

.field public static final enum F:Lfh/g$b;

.field public static final enum G:Lfh/g$b;

.field public static final enum H:Lfh/g$b;

.field public static final enum I:Lfh/g$b;

.field public static final enum J:Lfh/g$b;

.field public static final enum K:Lfh/g$b;

.field public static final enum L:Lfh/g$b;

.field public static final enum M:Lfh/g$b;

.field public static final enum N:Lfh/g$b;

.field public static final enum O:Lfh/g$b;

.field public static final enum P:Lfh/g$b;

.field public static final enum Q:Lfh/g$b;

.field public static final enum R:Lfh/g$b;

.field public static final enum S:Lfh/g$b;

.field public static final enum T:Lfh/g$b;

.field public static final enum U:Lfh/g$b;

.field public static final synthetic V:[Lfh/g$b;

.field public static final synthetic W:Ljc/a;

.field public static final enum e:Lfh/g$b;

.field public static final enum f:Lfh/g$b;

.field public static final enum g:Lfh/g$b;

.field public static final enum h:Lfh/g$b;

.field public static final enum i:Lfh/g$b;

.field public static final enum j:Lfh/g$b;

.field public static final enum k:Lfh/g$b;

.field public static final enum l:Lfh/g$b;

.field public static final enum m:Lfh/g$b;

.field public static final enum n:Lfh/g$b;

.field public static final enum o:Lfh/g$b;

.field public static final enum p:Lfh/g$b;

.field public static final enum q:Lfh/g$b;

.field public static final enum r:Lfh/g$b;

.field public static final enum s:Lfh/g$b;

.field public static final enum t:Lfh/g$b;

.field public static final enum u:Lfh/g$b;

.field public static final enum v:Lfh/g$b;

.field public static final enum w:Lfh/g$b;

.field public static final enum x:Lfh/g$b;

.field public static final enum y:Lfh/g$b;

.field public static final enum z:Lfh/g$b;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 49

    new-instance v0, Lfh/g$b;

    const/4 v6, 0x0

    const/4 v2, 0x6

    const/4 v1, 0x0

    const-string v3, "NAME"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v6}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lfh/g$b;->e:Lfh/g$b;

    new-instance v1, Lfh/g$b;

    const/4 v7, 0x0

    const/4 v3, 0x6

    const/4 v2, 0x1

    const-string v4, "CH_NUMBER"

    const-string v5, "ch-number"

    invoke-direct/range {v1 .. v7}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lfh/g$b;->f:Lfh/g$b;

    new-instance v2, Lfh/g$b;

    const/4 v8, 0x0

    const/4 v4, 0x6

    const/4 v3, 0x2

    const-string v5, "GROUP_TITLE"

    const-string v6, "group-title"

    invoke-direct/range {v2 .. v8}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lfh/g$b;->g:Lfh/g$b;

    new-instance v3, Lfh/g$b;

    const/4 v9, 0x0

    const/4 v5, 0x6

    const/4 v4, 0x3

    const-string v6, "GROUP_LOGO"

    const-string v7, "group-logo"

    invoke-direct/range {v3 .. v9}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lfh/g$b;->h:Lfh/g$b;

    new-instance v4, Lfh/g$b;

    const/4 v10, 0x0

    const/4 v6, 0x6

    const/4 v5, 0x4

    const-string v7, "PARENT_CODE"

    const-string v8, "parent-code"

    invoke-direct/range {v4 .. v10}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v4, Lfh/g$b;->i:Lfh/g$b;

    new-instance v5, Lfh/g$b;

    const/4 v11, 0x0

    const/4 v7, 0x6

    const/4 v6, 0x5

    const-string v8, "CH_ID"

    const-string v9, "ch-id"

    invoke-direct/range {v5 .. v11}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lfh/g$b;->j:Lfh/g$b;

    new-instance v6, Lfh/g$b;

    const/4 v12, 0x0

    const/4 v8, 0x6

    const-string v9, "TVG_ID"

    const-string v10, "tvg-id"

    invoke-direct/range {v6 .. v12}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lfh/g$b;->k:Lfh/g$b;

    new-instance v7, Lfh/g$b;

    const/4 v13, 0x0

    const/4 v9, 0x6

    const/4 v8, 0x7

    const-string v10, "TVG_NAME"

    const-string v11, "tvg-name"

    invoke-direct/range {v7 .. v13}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lfh/g$b;->l:Lfh/g$b;

    new-instance v8, Lfh/g$b;

    const/4 v14, 0x0

    const/4 v10, 0x4

    const/16 v9, 0x8

    const-string v11, "TVG_LOGO"

    const-string v12, "tvg-logo"

    const-string v13, "logo"

    invoke-direct/range {v8 .. v14}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v8, Lfh/g$b;->m:Lfh/g$b;

    new-instance v9, Lfh/g$b;

    const/4 v15, 0x0

    const/4 v11, 0x6

    const/16 v10, 0x9

    const-string v12, "TVG_REC"

    const-string v13, "tvg-rec"

    invoke-direct/range {v9 .. v15}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v9, Lfh/g$b;->n:Lfh/g$b;

    new-instance v10, Lfh/g$b;

    const/16 v16, 0x0

    const/4 v12, 0x6

    const/16 v11, 0xa

    const-string v13, "CATCHUP"

    const-string v14, "catchup"

    invoke-direct/range {v10 .. v16}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v10, Lfh/g$b;->o:Lfh/g$b;

    new-instance v11, Lfh/g$b;

    const/16 v17, 0x0

    const/4 v13, 0x6

    const/16 v12, 0xb

    const-string v14, "CATCHUP_ENABLE"

    const-string v15, "catchup-enable"

    invoke-direct/range {v11 .. v17}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v11, Lfh/g$b;->p:Lfh/g$b;

    new-instance v12, Lfh/g$b;

    const/16 v18, 0x0

    const/4 v14, 0x6

    const/16 v13, 0xc

    const-string v15, "CATCHUP_TYPE"

    const-string v16, "catchup-type"

    invoke-direct/range {v12 .. v18}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v12, Lfh/g$b;->q:Lfh/g$b;

    new-instance v13, Lfh/g$b;

    const-string v19, "c-s"

    const/4 v15, 0x2

    const/16 v14, 0xd

    const-string v16, "CATCHUP_SOURCE"

    const-string v17, "catchup-source"

    invoke-direct/range {v13 .. v19}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v13, Lfh/g$b;->r:Lfh/g$b;

    new-instance v14, Lfh/g$b;

    const/16 v20, 0x0

    const/16 v16, 0x6

    const/16 v15, 0xe

    const-string v17, "CATCHUP_TIME"

    const-string v18, "catchup-time"

    const/16 v19, 0x0

    invoke-direct/range {v14 .. v20}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v14, Lfh/g$b;->s:Lfh/g$b;

    new-instance v15, Lfh/g$b;

    const/16 v21, 0x0

    const/16 v17, 0x6

    const/16 v16, 0xf

    const-string v18, "CATCHUP_DAYS"

    const-string v19, "catchup-days"

    invoke-direct/range {v15 .. v21}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v15, Lfh/g$b;->t:Lfh/g$b;

    new-instance v16, Lfh/g$b;

    const/16 v22, 0x0

    const/16 v18, 0x6

    const/16 v17, 0x10

    const-string v19, "CONTENT_TYPE"

    const-string v20, "content-type"

    invoke-direct/range {v16 .. v22}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v16, Lfh/g$b;->u:Lfh/g$b;

    new-instance v17, Lfh/g$b;

    const/16 v23, 0x0

    const/16 v19, 0x6

    const/16 v18, 0x11

    const-string v20, "TIMESHIFT"

    const-string v21, "timeshift"

    invoke-direct/range {v17 .. v23}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v17, Lfh/g$b;->v:Lfh/g$b;

    new-instance v18, Lfh/g$b;

    const/16 v24, 0x0

    const/16 v20, 0x4

    const/16 v19, 0x12

    const-string v21, "TYPE"

    const-string v22, "type"

    const-string v23, "tvg-type"

    invoke-direct/range {v18 .. v24}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v18, Lfh/g$b;->w:Lfh/g$b;

    new-instance v19, Lfh/g$b;

    const-string v25, "a"

    const/16 v21, 0x2

    const/16 v20, 0x13

    const-string v22, "ADULT"

    const-string v23, "adult"

    invoke-direct/range {v19 .. v25}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v19, Lfh/g$b;->x:Lfh/g$b;

    new-instance v20, Lfh/g$b;

    const/16 v26, 0x0

    const/16 v22, 0x6

    const/16 v21, 0x14

    const-string v23, "TVG_SHIFT"

    const-string v24, "tvg-shift"

    const/16 v25, 0x0

    invoke-direct/range {v20 .. v26}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v20, Lfh/g$b;->y:Lfh/g$b;

    new-instance v21, Lfh/g$b;

    const-string v27, "ua"

    const/16 v23, 0x2

    const/16 v22, 0x15

    const-string v24, "USER_AGENT"

    invoke-direct/range {v21 .. v27}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v21, Lfh/g$b;->z:Lfh/g$b;

    new-instance v22, Lfh/g$b;

    const-string v28, "ref"

    const/16 v24, 0x2

    const/16 v23, 0x16

    const-string v25, "REFERRER"

    const/16 v27, 0x0

    invoke-direct/range {v22 .. v28}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v22, Lfh/g$b;->A:Lfh/g$b;

    new-instance v23, Lfh/g$b;

    const-string v29, "at"

    const/16 v25, 0x2

    const/16 v24, 0x17

    const-string v26, "AUDIO_TRACK"

    const-string v27, "audio-track"

    const/16 v28, 0x0

    invoke-direct/range {v23 .. v29}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v23, Lfh/g$b;->B:Lfh/g$b;

    new-instance v24, Lfh/g$b;

    const-string v30, "vt"

    const/16 v26, 0x2

    const/16 v25, 0x18

    const-string v27, "VIDEO_TRACK"

    const-string v28, "video-track"

    const/16 v29, 0x0

    invoke-direct/range {v24 .. v30}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v24, Lfh/g$b;->C:Lfh/g$b;

    new-instance v25, Lfh/g$b;

    const-string v31, "bl-at"

    const/16 v27, 0x2

    const/16 v26, 0x19

    const-string v28, "BL_AUDIO_TRACK"

    const-string v29, "bl-audio-track"

    const/16 v30, 0x0

    invoke-direct/range {v25 .. v31}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v25, Lfh/g$b;->D:Lfh/g$b;

    new-instance v26, Lfh/g$b;

    const-string v32, "bl-vt"

    const/16 v28, 0x2

    const/16 v27, 0x1a

    const-string v29, "BL_VIDEO_TRACK"

    const-string v30, "bl-video-track"

    const/16 v31, 0x0

    invoke-direct/range {v26 .. v32}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v26, Lfh/g$b;->E:Lfh/g$b;

    new-instance v27, Lfh/g$b;

    const-string v33, "d-t"

    const/16 v29, 0x2

    const/16 v28, 0x1b

    const-string v30, "DRM_TYPE"

    const/16 v32, 0x0

    invoke-direct/range {v27 .. v33}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v27, Lfh/g$b;->F:Lfh/g$b;

    new-instance v28, Lfh/g$b;

    const-string v34, "d-k"

    const/16 v30, 0x2

    const/16 v29, 0x1c

    const-string v31, "DRM_KEY"

    const/16 v33, 0x0

    invoke-direct/range {v28 .. v34}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v28, Lfh/g$b;->G:Lfh/g$b;

    new-instance v29, Lfh/g$b;

    const-string v35, "d-u"

    const/16 v31, 0x2

    const/16 v30, 0x1d

    const-string v32, "DRM_URL"

    const/16 v34, 0x0

    invoke-direct/range {v29 .. v35}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v29, Lfh/g$b;->H:Lfh/g$b;

    new-instance v30, Lfh/g$b;

    const-string v36, "d-d"

    const/16 v32, 0x2

    const/16 v31, 0x1e

    const-string v33, "DRM_DATA"

    const/16 v35, 0x0

    invoke-direct/range {v30 .. v36}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v30, Lfh/g$b;->I:Lfh/g$b;

    new-instance v31, Lfh/g$b;

    const-string v37, "http-h"

    const/16 v33, 0x2

    const/16 v32, 0x1f

    const-string v34, "HTTP_HEADERS"

    const/16 v36, 0x0

    invoke-direct/range {v31 .. v37}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v31, Lfh/g$b;->J:Lfh/g$b;

    new-instance v32, Lfh/g$b;

    const-string v38, "http-h"

    const/16 v34, 0x2

    const/16 v33, 0x20

    const-string v35, "EXT_HTTP"

    const/16 v37, 0x0

    invoke-direct/range {v32 .. v38}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v32, Lfh/g$b;->K:Lfh/g$b;

    new-instance v33, Lfh/g$b;

    const-string v39, "lz-at-ur"

    const/16 v35, 0x2

    const/16 v34, 0x21

    const-string v36, "LAZY_ATTRS_URL"

    const/16 v38, 0x0

    invoke-direct/range {v33 .. v39}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v33, Lfh/g$b;->L:Lfh/g$b;

    new-instance v34, Lfh/g$b;

    const-string v40, "cdc"

    const/16 v36, 0x2

    const/16 v35, 0x22

    const-string v37, "CODEC"

    const-string v38, "codec"

    const/16 v39, 0x0

    invoke-direct/range {v34 .. v40}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v34, Lfh/g$b;->M:Lfh/g$b;

    new-instance v35, Lfh/g$b;

    const-string v41, "sfl"

    const/16 v37, 0x2

    const/16 v36, 0x23

    const-string v38, "SOURCE_FORMAT"

    const/16 v40, 0x0

    invoke-direct/range {v35 .. v41}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v35, Lfh/g$b;->N:Lfh/g$b;

    new-instance v36, Lfh/g$b;

    const/16 v42, 0x0

    const/16 v38, 0x6

    const/16 v37, 0x24

    const-string v39, "TVG_SERIE"

    const-string v40, "tvg-serie"

    const/16 v41, 0x0

    invoke-direct/range {v36 .. v42}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v36, Lfh/g$b;->O:Lfh/g$b;

    new-instance v37, Lfh/g$b;

    const/16 v43, 0x0

    const/16 v39, 0x6

    const/16 v38, 0x25

    const-string v40, "SERIE_TITLE"

    const-string v41, "serie-title"

    invoke-direct/range {v37 .. v43}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v37, Lfh/g$b;->P:Lfh/g$b;

    new-instance v38, Lfh/g$b;

    const/16 v44, 0x0

    const/16 v40, 0x6

    const/16 v39, 0x26

    const-string v41, "TVG_SEASON"

    const-string v42, "tvg-season"

    invoke-direct/range {v38 .. v44}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v38, Lfh/g$b;->Q:Lfh/g$b;

    new-instance v39, Lfh/g$b;

    const/16 v45, 0x0

    const/16 v41, 0x6

    const/16 v40, 0x27

    const-string v42, "TVG_EPISODE"

    const-string v43, "tvg-episode"

    invoke-direct/range {v39 .. v45}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v39, Lfh/g$b;->R:Lfh/g$b;

    new-instance v40, Lfh/g$b;

    const/16 v46, 0x0

    const/16 v42, 0x6

    const/16 v41, 0x28

    const-string v43, "TVG_TMDB"

    const-string v44, "tvg-tmdb"

    invoke-direct/range {v40 .. v46}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v40, Lfh/g$b;->S:Lfh/g$b;

    new-instance v41, Lfh/g$b;

    const/16 v47, 0x0

    const/16 v43, 0x6

    const/16 v42, 0x29

    const-string v44, "TVG_IMDB"

    const-string v45, "tvg-imdb"

    invoke-direct/range {v41 .. v47}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v41, Lfh/g$b;->T:Lfh/g$b;

    new-instance v42, Lfh/g$b;

    const-string v48, "s-p"

    const/16 v44, 0x2

    const/16 v43, 0x2a

    const-string v45, "SEEK_PREVIEW"

    const-string v46, "seek_preview"

    invoke-direct/range {v42 .. v48}, Lfh/g$b;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v42, Lfh/g$b;->U:Lfh/g$b;

    move-object/from16 v43, v0

    const/16 v0, 0x2b

    new-array v0, v0, [Lfh/g$b;

    const/16 v44, 0x0

    aput-object v43, v0, v44

    const/16 v43, 0x1

    aput-object v1, v0, v43

    const/4 v1, 0x2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    aput-object v3, v0, v1

    const/4 v1, 0x4

    aput-object v4, v0, v1

    const/4 v1, 0x5

    aput-object v5, v0, v1

    const/4 v1, 0x6

    aput-object v6, v0, v1

    const/4 v1, 0x7

    aput-object v7, v0, v1

    const/16 v1, 0x8

    aput-object v8, v0, v1

    const/16 v1, 0x9

    aput-object v9, v0, v1

    const/16 v1, 0xa

    aput-object v10, v0, v1

    const/16 v1, 0xb

    aput-object v11, v0, v1

    const/16 v1, 0xc

    aput-object v12, v0, v1

    const/16 v1, 0xd

    aput-object v13, v0, v1

    const/16 v1, 0xe

    aput-object v14, v0, v1

    const/16 v1, 0xf

    aput-object v15, v0, v1

    const/16 v1, 0x10

    aput-object v16, v0, v1

    const/16 v1, 0x11

    aput-object v17, v0, v1

    const/16 v1, 0x12

    aput-object v18, v0, v1

    const/16 v1, 0x13

    aput-object v19, v0, v1

    const/16 v1, 0x14

    aput-object v20, v0, v1

    const/16 v1, 0x15

    aput-object v21, v0, v1

    const/16 v1, 0x16

    aput-object v22, v0, v1

    const/16 v1, 0x17

    aput-object v23, v0, v1

    const/16 v1, 0x18

    aput-object v24, v0, v1

    const/16 v1, 0x19

    aput-object v25, v0, v1

    const/16 v1, 0x1a

    aput-object v26, v0, v1

    const/16 v1, 0x1b

    aput-object v27, v0, v1

    const/16 v1, 0x1c

    aput-object v28, v0, v1

    const/16 v1, 0x1d

    aput-object v29, v0, v1

    const/16 v1, 0x1e

    aput-object v30, v0, v1

    const/16 v1, 0x1f

    aput-object v31, v0, v1

    const/16 v1, 0x20

    aput-object v32, v0, v1

    const/16 v1, 0x21

    aput-object v33, v0, v1

    const/16 v1, 0x22

    aput-object v34, v0, v1

    const/16 v1, 0x23

    aput-object v35, v0, v1

    const/16 v1, 0x24

    aput-object v36, v0, v1

    const/16 v1, 0x25

    aput-object v37, v0, v1

    const/16 v1, 0x26

    aput-object v38, v0, v1

    const/16 v1, 0x27

    aput-object v39, v0, v1

    const/16 v1, 0x28

    aput-object v40, v0, v1

    const/16 v1, 0x29

    aput-object v41, v0, v1

    const/16 v1, 0x2a

    aput-object v42, v0, v1

    sput-object v0, Lfh/g$b;->V:[Lfh/g$b;

    new-instance v1, Ljc/a;

    invoke-direct {v1, v0}, Ljc/a;-><init>([Ljava/lang/Enum;)V

    sput-object v1, Lfh/g$b;->W:Ljc/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    and-int/lit8 v0, p2, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p5, v1

    :cond_6
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_b

    move-object p6, v1

    :cond_b
    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p4, p0, Lfh/g$b;->a:Ljava/lang/String;

    iput-object p5, p0, Lfh/g$b;->b:Ljava/lang/String;

    iput-object p6, p0, Lfh/g$b;->c:Ljava/lang/String;

    new-instance p1, Lah/u1;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lfh/g$b;->d:Lcc/n;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lfh/g$b;
    .registers 2

    const-class v0, Lfh/g$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lfh/g$b;

    return-object p0
.end method

.method public static values()[Lfh/g$b;
    .registers 1

    sget-object v0, Lfh/g$b;->V:[Lfh/g$b;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfh/g$b;

    return-object v0
.end method

###### Class fh.g.c (fh.g$c)
.class public final enum Lfh/g$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lfh/g$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum d:Lfh/g$c;

.field public static final enum e:Lfh/g$c;

.field public static final enum f:Lfh/g$c;

.field public static final enum g:Lfh/g$c;

.field public static final enum h:Lfh/g$c;

.field public static final enum i:Lfh/g$c;

.field public static final enum j:Lfh/g$c;

.field public static final enum k:Lfh/g$c;

.field public static final enum l:Lfh/g$c;

.field public static final enum m:Lfh/g$c;

.field public static final enum n:Lfh/g$c;

.field public static final enum o:Lfh/g$c;

.field public static final enum p:Lfh/g$c;

.field public static final enum q:Lfh/g$c;

.field public static final synthetic r:[Lfh/g$c;

.field public static final synthetic s:Ljc/a;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 31

    new-instance v0, Lfh/g$c;

    const-string v1, "URL_EPG"

    const/4 v2, 0x0

    const-string v3, "url-epg"

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lfh/g$c;->d:Lfh/g$c;

    new-instance v1, Lfh/g$c;

    const-string v3, "url-tvg"

    const-string v5, "x-tvg-url"

    const-string v6, "URL_TVG"

    const/4 v7, 0x1

    invoke-direct {v1, v6, v7, v3, v5}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lfh/g$c;->e:Lfh/g$c;

    new-instance v3, Lfh/g$c;

    const-string v5, "url-logo"

    const-string v6, "URL_LOGO"

    const/4 v8, 0x2

    invoke-direct {v3, v6, v8, v5, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lfh/g$c;->f:Lfh/g$c;

    new-instance v5, Lfh/g$c;

    const-string v6, "catchup"

    const-string v9, "CATCHUP"

    const/4 v10, 0x3

    invoke-direct {v5, v9, v10, v6, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lfh/g$c;->g:Lfh/g$c;

    new-instance v6, Lfh/g$c;

    const-string v9, "catchup-type"

    const-string v11, "CATCHUP_TYPE"

    const/4 v12, 0x4

    invoke-direct {v6, v11, v12, v9, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lfh/g$c;->h:Lfh/g$c;

    new-instance v9, Lfh/g$c;

    const-string v11, "catchup-time"

    const-string v13, "CATCHUP_TIME"

    const/4 v14, 0x5

    invoke-direct {v9, v13, v14, v11, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v9, Lfh/g$c;->i:Lfh/g$c;

    new-instance v11, Lfh/g$c;

    const-string v13, "catchup-days"

    const-string v15, "CATCHUP_DAYS"

    const/16 v16, 0x0

    const/4 v2, 0x6

    invoke-direct {v11, v15, v2, v13, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v11, Lfh/g$c;->j:Lfh/g$c;

    new-instance v13, Lfh/g$c;

    const-string v15, "catchup-source"

    const/16 v17, 0x6

    const-string v2, "CATCHUP_SOURCE"

    const/16 v18, 0x1

    const/4 v7, 0x7

    invoke-direct {v13, v2, v7, v15, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v13, Lfh/g$c;->k:Lfh/g$c;

    new-instance v2, Lfh/g$c;

    const-string v15, "refresh"

    const/16 v19, 0x7

    const-string v7, "REFRESH"

    const/16 v20, 0x2

    const/16 v8, 0x8

    invoke-direct {v2, v7, v8, v15, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lfh/g$c;->l:Lfh/g$c;

    new-instance v7, Lfh/g$c;

    const-string v15, "refresh_at"

    const/16 v21, 0x8

    const-string v8, "REFRESH_AT"

    const/16 v22, 0x3

    const/16 v10, 0x9

    invoke-direct {v7, v8, v10, v15, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lfh/g$c;->m:Lfh/g$c;

    new-instance v8, Lfh/g$c;

    const-string v15, "max-conn"

    const/16 v23, 0x9

    const-string v10, "MAX_CONN"

    const/16 v24, 0x4

    const/16 v12, 0xa

    invoke-direct {v8, v10, v12, v15, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v8, Lfh/g$c;->n:Lfh/g$c;

    new-instance v10, Lfh/g$c;

    const-string v15, "billed-till"

    const/16 v25, 0xa

    const-string v12, "BILLED_TILL"

    const/16 v26, 0x5

    const/16 v14, 0xb

    invoke-direct {v10, v12, v14, v15, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v10, Lfh/g$c;->o:Lfh/g$c;

    new-instance v12, Lfh/g$c;

    const-string v15, "billed-msg"

    const/16 v27, 0xb

    const-string v14, "BILLED_MSG"

    move-object/from16 v28, v0

    const/16 v0, 0xc

    invoke-direct {v12, v14, v0, v15, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v12, Lfh/g$c;->p:Lfh/g$c;

    new-instance v14, Lfh/g$c;

    const-string v15, "vod_library"

    const/16 v29, 0xc

    const-string v0, "VOD_LIBRARY"

    move-object/from16 v30, v1

    const/16 v1, 0xd

    invoke-direct {v14, v0, v1, v15, v4}, Lfh/g$c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v14, Lfh/g$c;->q:Lfh/g$c;

    const/16 v0, 0xe

    new-array v0, v0, [Lfh/g$c;

    aput-object v28, v0, v16

    aput-object v30, v0, v18

    aput-object v3, v0, v20

    aput-object v5, v0, v22

    aput-object v6, v0, v24

    aput-object v9, v0, v26

    aput-object v11, v0, v17

    aput-object v13, v0, v19

    aput-object v2, v0, v21

    aput-object v7, v0, v23

    aput-object v8, v0, v25

    aput-object v10, v0, v27

    aput-object v12, v0, v29

    aput-object v14, v0, v1

    sput-object v0, Lfh/g$c;->r:[Lfh/g$c;

    new-instance v1, Ljc/a;

    invoke-direct {v1, v0}, Ljc/a;-><init>([Ljava/lang/Enum;)V

    sput-object v1, Lfh/g$c;->s:Ljc/a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lfh/g$c;->a:Ljava/lang/String;

    iput-object p4, p0, Lfh/g$c;->b:Ljava/lang/String;

    new-instance p1, Lah/y0;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lfh/g$c;->c:Lcc/n;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lfh/g$c;
    .registers 2

    const-class v0, Lfh/g$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lfh/g$c;

    return-object p0
.end method

.method public static values()[Lfh/g$c;
    .registers 1

    sget-object v0, Lfh/g$c;->r:[Lfh/g$c;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfh/g$c;

    return-object v0
.end method
