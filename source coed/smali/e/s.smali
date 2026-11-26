###### Class e.s (e.s)
.class public final Le/s;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Le/s;->a:I

    iput-object p1, p0, Le/s;->b:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 32

    move-object/from16 v1, p0

    iget v0, v1, Le/s;->a:I

    iget-object v2, v1, Le/s;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_2e8

    check-cast v2, Lwd/f;

    iget-object v0, v2, Lwd/f;->b:Ljava/lang/ClassLoader;

    iget-object v2, v2, Lwd/f;->c:Lvd/t;

    const-string v3, ""

    invoke-virtual {v0, v3}, Ljava/lang/ClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :cond_24
    :goto_24
    if-ge v7, v5, :cond_57

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v7, v7, 0x1

    check-cast v9, Ljava/net/URL;

    invoke-virtual {v9}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v10

    const-string v11, "file"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3c

    const/4 v8, 0x0

    goto :goto_51

    :cond_3c
    sget-object v8, Lvd/z;->b:Ljava/lang/String;

    new-instance v8, Ljava/io/File;

    invoke-virtual {v9}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/net/URI;)V

    invoke-static {v8}, Lvd/z$a;->a(Ljava/io/File;)Lvd/z;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v2, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v8, v9

    :goto_51
    if-eqz v8, :cond_24

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_24

    :cond_57
    const-string v3, "META-INF/MANIFEST.MF"

    invoke-virtual {v0, v3}, Ljava/lang/ClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v3

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v0, 0x0

    :goto_6b
    if-ge v0, v7, :cond_2db

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v10, v0, 0x1

    check-cast v9, Ljava/net/URL;

    invoke-virtual {v9}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v9, "jar:file:"

    invoke-static {v0, v9, v6}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_86

    :goto_81
    move/from16 v16, v7

    const/4 v6, 0x0

    goto/16 :goto_286

    :cond_86
    const-string v9, "!"

    const/4 v11, 0x6

    invoke-static {v11, v0, v9}, Lxc/n;->K(ILjava/lang/String;Ljava/lang/String;)I

    move-result v9

    const/4 v11, -0x1

    if-ne v9, v11, :cond_91

    goto :goto_81

    :cond_91
    sget-object v11, Lvd/z;->b:Ljava/lang/String;

    new-instance v11, Ljava/io/File;

    const/4 v12, 0x4

    invoke-virtual {v0, v12, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    invoke-direct {v11, v0}, Ljava/io/File;-><init>(Ljava/net/URI;)V

    invoke-static {v11}, Lvd/z$a;->a(Ljava/io/File;)Lvd/z;

    move-result-object v9

    sget-object v11, Lwd/g;->a:Lwd/g;

    const-string v0, "not a zip: size="

    invoke-virtual {v2, v9}, Lvd/t;->i(Lvd/z;)Lvd/j;

    move-result-object v12

    :try_start_ad
    invoke-virtual {v12}, Lvd/j;->size()J

    move-result-wide v13

    const/16 v15, 0x16

    move/from16 v16, v7

    int-to-long v6, v15

    sub-long/2addr v13, v6

    const-wide/16 v6, 0x0

    cmp-long v15, v13, v6

    if-ltz v15, :cond_2bc

    const-wide/32 v17, 0x10000

    move-object/from16 v19, v9

    sub-long v8, v13, v17

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    :goto_c8
    invoke-virtual {v12, v13, v14}, Lvd/j;->h(J)Lvd/j$a;

    move-result-object v0

    move-wide/from16 v17, v6

    new-instance v6, Lvd/c0;

    invoke-direct {v6, v0}, Lvd/c0;-><init>(Lvd/i0;)V
    :try_end_d3
    .catchall {:try_start_ad .. :try_end_d3} :catchall_209

    :try_start_d3
    invoke-virtual {v6}, Lvd/c0;->readIntLe()I

    move-result v0

    const v7, 0x6054b50

    if-ne v0, v7, :cond_29c

    invoke-virtual {v6}, Lvd/c0;->readShortLe()S

    move-result v0

    const v7, 0xffff

    and-int/2addr v0, v7

    invoke-virtual {v6}, Lvd/c0;->readShortLe()S

    move-result v8

    and-int/2addr v8, v7

    invoke-virtual {v6}, Lvd/c0;->readShortLe()S

    move-result v9

    and-int/2addr v9, v7

    move/from16 v21, v8

    const v20, 0xffff

    int-to-long v7, v9

    invoke-virtual {v6}, Lvd/c0;->readShortLe()S

    move-result v9
    :try_end_f8
    .catchall {:try_start_d3 .. :try_end_f8} :catchall_294

    and-int v9, v9, v20

    move/from16 v22, v0

    int-to-long v0, v9

    const-string v9, "unsupported zip: spanned"

    cmp-long v23, v7, v0

    if-nez v23, :cond_296

    if-nez v22, :cond_296

    if-nez v21, :cond_296

    const-wide/16 v0, 0x4

    :try_start_109
    invoke-virtual {v6, v0, v1}, Lvd/c0;->skip(J)V

    invoke-virtual {v6}, Lvd/c0;->readIntLe()I

    move-result v0

    int-to-long v0, v0

    const-wide v21, 0xffffffffL

    and-long v23, v0, v21

    invoke-virtual {v6}, Lvd/c0;->readShortLe()S

    move-result v0

    and-int v30, v0, v20

    new-instance v20, Lwd/d;

    move-wide/from16 v21, v7

    move/from16 v25, v30

    invoke-direct/range {v20 .. v25}, Lwd/d;-><init>(JJI)V

    move/from16 v0, v25

    int-to-long v7, v0

    invoke-virtual {v6, v7, v8}, Lvd/c0;->readUtf8(J)Ljava/lang/String;
    :try_end_12d
    .catchall {:try_start_109 .. :try_end_12d} :catchall_294

    :try_start_12d
    invoke-virtual {v6}, Lvd/c0;->close()V

    const/16 v1, 0x14

    int-to-long v6, v1

    sub-long/2addr v13, v6

    cmp-long v1, v13, v17

    if-lez v1, :cond_205

    invoke-virtual {v12, v13, v14}, Lvd/j;->h(J)Lvd/j$a;

    move-result-object v1

    new-instance v6, Lvd/c0;

    invoke-direct {v6, v1}, Lvd/c0;-><init>(Lvd/i0;)V
    :try_end_141
    .catchall {:try_start_12d .. :try_end_141} :catchall_209

    :try_start_141
    invoke-virtual {v6}, Lvd/c0;->readIntLe()I

    move-result v1

    const v7, 0x7064b50

    if-ne v1, v7, :cond_1f1

    invoke-virtual {v6}, Lvd/c0;->readIntLe()I

    move-result v1

    invoke-virtual {v6}, Lvd/c0;->readLongLe()J

    move-result-wide v7

    invoke-virtual {v6}, Lvd/c0;->readIntLe()I

    move-result v13

    const/4 v14, 0x1

    if-ne v13, v14, :cond_1eb

    if-nez v1, :cond_1eb

    invoke-virtual {v12, v7, v8}, Lvd/j;->h(J)Lvd/j$a;

    move-result-object v1

    new-instance v7, Lvd/c0;

    invoke-direct {v7, v1}, Lvd/c0;-><init>(Lvd/i0;)V
    :try_end_164
    .catchall {:try_start_141 .. :try_end_164} :catchall_1e8

    :try_start_164
    invoke-virtual {v7}, Lvd/c0;->readIntLe()I

    move-result v1

    const v8, 0x6064b50

    if-ne v1, v8, :cond_1b2

    const-wide/16 v13, 0xc

    invoke-virtual {v7, v13, v14}, Lvd/c0;->skip(J)V

    invoke-virtual {v7}, Lvd/c0;->readIntLe()I

    move-result v1

    invoke-virtual {v7}, Lvd/c0;->readIntLe()I

    move-result v8

    invoke-virtual {v7}, Lvd/c0;->readLongLe()J

    move-result-wide v26

    invoke-virtual {v7}, Lvd/c0;->readLongLe()J

    move-result-wide v13

    cmp-long v21, v26, v13

    if-nez v21, :cond_1aa

    if-nez v1, :cond_1aa

    if-nez v8, :cond_1aa

    const-wide/16 v8, 0x8

    invoke-virtual {v7, v8, v9}, Lvd/c0;->skip(J)V

    invoke-virtual {v7}, Lvd/c0;->readLongLe()J

    move-result-wide v28

    new-instance v25, Lwd/d;

    move/from16 v30, v0

    invoke-direct/range {v25 .. v30}, Lwd/d;-><init>(JJI)V
    :try_end_19a
    .catchall {:try_start_164 .. :try_end_19a} :catchall_1d9

    :try_start_19a
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_19c
    .catchall {:try_start_19a .. :try_end_19c} :catchall_1a5

    :try_start_19c
    invoke-virtual {v7}, Lvd/c0;->close()V
    :try_end_19f
    .catchall {:try_start_19c .. :try_end_19f} :catchall_1a1

    const/4 v0, 0x0

    goto :goto_1a2

    :catchall_1a1
    move-exception v0

    :goto_1a2
    move-object/from16 v20, v25

    goto :goto_1e4

    :catchall_1a5
    move-exception v0

    move-object v1, v0

    move-object/from16 v20, v25

    goto :goto_1db

    :cond_1aa
    :try_start_1aa
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_1b0
    move-object v1, v0

    goto :goto_1db

    :cond_1b2
    new-instance v0, Ljava/io/IOException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "bad zip: expected "

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Lwd/l;->b(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " but was "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lwd/l;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1d9
    .catchall {:try_start_1aa .. :try_end_1d9} :catchall_1d9

    :catchall_1d9
    move-exception v0

    goto :goto_1b0

    :goto_1db
    :try_start_1db
    invoke-virtual {v7}, Lvd/c0;->close()V
    :try_end_1de
    .catchall {:try_start_1db .. :try_end_1de} :catchall_1df

    goto :goto_1e3

    :catchall_1df
    move-exception v0

    :try_start_1e0
    invoke-static {v1, v0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_1e3
    move-object v0, v1

    :goto_1e4
    if-nez v0, :cond_1e7

    goto :goto_1f1

    :cond_1e7
    throw v0

    :catchall_1e8
    move-exception v0

    move-object v1, v0

    goto :goto_1fa

    :cond_1eb
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f1
    :goto_1f1
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_1f3
    .catchall {:try_start_1e0 .. :try_end_1f3} :catchall_1e8

    :try_start_1f3
    invoke-virtual {v6}, Lvd/c0;->close()V
    :try_end_1f6
    .catchall {:try_start_1f3 .. :try_end_1f6} :catchall_1f8

    const/4 v0, 0x0

    goto :goto_203

    :catchall_1f8
    move-exception v0

    goto :goto_203

    :goto_1fa
    :try_start_1fa
    invoke-virtual {v6}, Lvd/c0;->close()V
    :try_end_1fd
    .catchall {:try_start_1fa .. :try_end_1fd} :catchall_1fe

    goto :goto_202

    :catchall_1fe
    move-exception v0

    :try_start_1ff
    invoke-static {v1, v0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_202
    move-object v0, v1

    :goto_203
    if-nez v0, :cond_208

    :cond_205
    move-object/from16 v0, v20

    goto :goto_20d

    :cond_208
    throw v0

    :catchall_209
    move-exception v0

    move-object v1, v0

    goto/16 :goto_2d2

    :goto_20d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-wide v6, v0, Lwd/d;->b:J

    invoke-virtual {v12, v6, v7}, Lvd/j;->h(J)Lvd/j$a;

    move-result-object v6

    new-instance v7, Lvd/c0;

    invoke-direct {v7, v6}, Lvd/c0;-><init>(Lvd/i0;)V
    :try_end_21d
    .catchall {:try_start_1ff .. :try_end_21d} :catchall_209

    :try_start_21d
    iget-wide v8, v0, Lwd/d;->a:J

    :goto_21f
    cmp-long v6, v17, v8

    if-gez v6, :cond_25b

    invoke-static {v7}, Lwd/l;->c(Lvd/c0;)Lwd/h;

    move-result-object v6

    iget-wide v13, v6, Lwd/h;->h:J
    :try_end_229
    .catchall {:try_start_21d .. :try_end_229} :catchall_257

    move-object/from16 v20, v7

    move-wide/from16 v21, v8

    :try_start_22d
    iget-wide v7, v0, Lwd/d;->b:J

    cmp-long v9, v13, v7

    if-gez v9, :cond_24f

    invoke-virtual {v11, v6}, Lwd/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_246

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_246

    :catchall_243
    move-exception v0

    :goto_244
    move-object v6, v0

    goto :goto_266

    :cond_246
    :goto_246
    const-wide/16 v6, 0x1

    add-long v17, v17, v6

    move-object/from16 v7, v20

    move-wide/from16 v8, v21

    goto :goto_21f

    :cond_24f
    new-instance v0, Ljava/io/IOException;

    const-string v6, "bad zip: local file header offset >= central directory offset"

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_257
    move-exception v0

    move-object/from16 v20, v7

    goto :goto_244

    :cond_25b
    move-object/from16 v20, v7

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_25f
    .catchall {:try_start_22d .. :try_end_25f} :catchall_243

    :try_start_25f
    invoke-virtual/range {v20 .. v20}, Lvd/c0;->close()V
    :try_end_262
    .catchall {:try_start_25f .. :try_end_262} :catchall_264

    const/4 v0, 0x0

    goto :goto_26f

    :catchall_264
    move-exception v0

    goto :goto_26f

    :goto_266
    :try_start_266
    invoke-virtual/range {v20 .. v20}, Lvd/c0;->close()V
    :try_end_269
    .catchall {:try_start_266 .. :try_end_269} :catchall_26a

    goto :goto_26e

    :catchall_26a
    move-exception v0

    :try_start_26b
    invoke-static {v6, v0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_26e
    move-object v0, v6

    :goto_26f
    if-nez v0, :cond_293

    invoke-static {v1}, Lwd/l;->a(Ljava/util/ArrayList;)Ljava/util/LinkedHashMap;

    move-result-object v0

    new-instance v1, Lvd/k0;

    move-object/from16 v7, v19

    invoke-direct {v1, v7, v2, v0}, Lvd/k0;-><init>(Lvd/z;Lvd/t;Ljava/util/LinkedHashMap;)V
    :try_end_27c
    .catchall {:try_start_26b .. :try_end_27c} :catchall_209

    :try_start_27c
    invoke-virtual {v12}, Lvd/j;->close()V
    :try_end_27f
    .catchall {:try_start_27c .. :try_end_27f} :catchall_27f

    :catchall_27f
    sget-object v0, Lwd/f;->e:Lvd/z;

    new-instance v6, Lcc/j;

    invoke-direct {v6, v1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_286
    if-eqz v6, :cond_28b

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_28b
    move-object/from16 v1, p0

    move v0, v10

    move/from16 v7, v16

    const/4 v6, 0x0

    goto/16 :goto_6b

    :cond_293
    :try_start_293
    throw v0
    :try_end_294
    .catchall {:try_start_293 .. :try_end_294} :catchall_209

    :catchall_294
    move-exception v0

    goto :goto_2b8

    :cond_296
    :try_start_296
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_29c
    .catchall {:try_start_296 .. :try_end_29c} :catchall_294

    :cond_29c
    move-object/from16 v7, v19

    :try_start_29e
    invoke-virtual {v6}, Lvd/c0;->close()V

    const-wide/16 v0, -0x1

    add-long/2addr v13, v0

    cmp-long v0, v13, v8

    if-ltz v0, :cond_2b0

    move-object/from16 v1, p0

    move-object/from16 v19, v7

    move-wide/from16 v6, v17

    goto/16 :goto_c8

    :cond_2b0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "not a zip: end of central directory signature not found"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_2b8
    invoke-virtual {v6}, Lvd/c0;->close()V

    throw v0

    :cond_2bc
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Lvd/j;->size()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_2d2
    .catchall {:try_start_29e .. :try_end_2d2} :catchall_209

    :goto_2d2
    :try_start_2d2
    invoke-virtual {v12}, Lvd/j;->close()V
    :try_end_2d5
    .catchall {:try_start_2d2 .. :try_end_2d5} :catchall_2d6

    goto :goto_2da

    :catchall_2d6
    move-exception v0

    invoke-static {v1, v0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_2da
    throw v1

    :cond_2db
    invoke-static {v5, v4}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :pswitch_2e0
    check-cast v2, Le/u;

    invoke-virtual {v2}, Le/u;->c()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_2e8
    .packed-switch 0x0
        :pswitch_2e0
    .end packed-switch
.end method
