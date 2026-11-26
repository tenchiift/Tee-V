###### Class mf.a (mf.a)
.class public final Lmf/a;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/content/Context;Lqf/b;Lqf/c;Lmf/l;Lmf/g;Lmf/b;)V
    .registers 28

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-ge v0, v3, :cond_c

    goto/16 :goto_262

    :cond_c
    const-string v0, "activity"

    move-object/from16 v3, p0

    invoke-virtual {v3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_18
    invoke-virtual {v0, v4, v3, v3}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1c} :catch_262

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_24
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_262

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/app/ApplicationExitInfo;

    invoke-virtual {v7}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v0

    const/4 v8, 0x6

    if-eq v0, v8, :cond_39

    goto :goto_24

    :cond_39
    invoke-virtual {v7}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    invoke-virtual {v7}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    goto :goto_24

    :cond_47
    invoke-virtual {v1}, Lqf/b;->b()V

    iget-wide v9, v1, Lqf/b;->g:J

    invoke-virtual {v7}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v11

    cmp-long v0, v11, v9

    if-gez v0, :cond_58

    invoke-virtual {v7}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    goto :goto_24

    :cond_58
    :try_start_58
    invoke-virtual {v7}, Landroid/app/ApplicationExitInfo;->getTraceInputStream()Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_7e

    sget-object v9, Lxc/a;->b:Ljava/nio/charset/Charset;

    new-instance v10, Ljava/io/InputStreamReader;

    invoke-direct {v10, v0, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    new-instance v9, Ljava/io/BufferedReader;

    const/16 v0, 0x2000

    invoke-direct {v9, v10, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_6c} :catch_74

    :try_start_6c
    invoke-static {v9}, Lnc/f;->c(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0
    :try_end_70
    .catchall {:try_start_6c .. :try_end_70} :catchall_76

    :try_start_70
    invoke-interface {v9}, Ljava/io/Closeable;->close()V
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_73} :catch_74

    goto :goto_7f

    :catch_74
    nop

    goto :goto_7e

    :catchall_76
    move-exception v0

    move-object v10, v0

    :try_start_78
    throw v10
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_79

    :catchall_79
    move-exception v0

    :try_start_7a
    invoke-static {v9, v10}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_7e} :catch_74

    :cond_7e
    :goto_7e
    move-object v0, v4

    :goto_7f
    if-eqz v0, :cond_87

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_8e

    :cond_87
    move-object/from16 v20, v5

    move-object/from16 v21, v6

    const/4 v5, 0x0

    goto/16 :goto_25c

    :cond_8e
    invoke-virtual {v7}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    invoke-virtual {v1}, Lqf/b;->b()V

    iget-object v13, v1, Lqf/b;->h:Lze/h;

    if-nez v13, :cond_9b

    sget-object v0, Ltf/c;->a:Ltf/c;

    goto :goto_24

    :cond_9b
    invoke-virtual {v7}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v9

    move-object/from16 v7, p5

    iget-object v11, v7, Lmf/b;->a:Landroid/content/Context;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_b4

    const-string v12, "tracer"

    goto :goto_ce

    :cond_b4
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "tracer-"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v15, 0x3a

    const/16 v4, 0x2d

    invoke-virtual {v12, v15, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_ce
    new-instance v4, Ljava/io/File;

    invoke-virtual {v11}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v11

    invoke-direct {v4, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v11, "main_snapshots"

    invoke-static {v4, v11}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v11

    sget-object v12, Ldc/u;->a:Ldc/u;

    if-eqz v11, :cond_eb

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-nez v11, :cond_f1

    :cond_eb
    move-object/from16 v20, v5

    move-object/from16 v21, v6

    goto/16 :goto_1aa

    :cond_f1
    :try_start_f1
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_194

    move-object v14, v11

    check-cast v14, [Ljava/lang/Comparable;

    array-length v15, v14
    :try_end_fb
    .catchall {:try_start_f1 .. :try_end_fb} :catchall_186

    const/4 v3, 0x1

    if-le v15, v3, :cond_104

    :try_start_fe
    invoke-static {v14}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V
    :try_end_101
    .catchall {:try_start_fe .. :try_end_101} :catchall_102

    goto :goto_104

    :catchall_102
    nop

    goto :goto_11f

    :cond_104
    :goto_104
    :try_start_104
    array-length v14, v11

    div-int/lit8 v14, v14, 0x2

    sub-int/2addr v14, v3

    if-gez v14, :cond_10b

    goto :goto_127

    :cond_10b
    array-length v15, v11
    :try_end_10c
    .catchall {:try_start_104 .. :try_end_10c} :catchall_186

    sub-int/2addr v15, v3

    if-ltz v14, :cond_127

    const/4 v8, 0x0

    :goto_110
    :try_start_110
    aget-object v17, v11, v8

    aget-object v18, v11, v15

    aput-object v18, v11, v8

    aput-object v17, v11, v15
    :try_end_118
    .catchall {:try_start_110 .. :try_end_118} :catchall_102

    add-int/lit8 v15, v15, -0x1

    if-eq v8, v14, :cond_127

    add-int/lit8 v8, v8, 0x1

    goto :goto_110

    :goto_11f
    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    goto/16 :goto_1a2

    :cond_127
    :goto_127
    :try_start_127
    invoke-static {}, Lag/h0;->l()Lec/b;

    move-result-object v8

    array-length v14, v11

    const/4 v15, 0x0

    :goto_12d
    if-ge v15, v14, :cond_189

    aget-object v17, v11, v15

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3
    :try_end_135
    .catchall {:try_start_127 .. :try_end_135} :catchall_186

    move-object/from16 v19, v4

    :try_start_137
    sget-object v4, Lmf/b;->b:Lxc/g;

    iget-object v4, v4, Lxc/g;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v20
    :try_end_143
    .catchall {:try_start_137 .. :try_end_143} :catchall_183

    if-nez v20, :cond_149

    move-object/from16 v20, v5

    const/4 v5, 0x0

    goto :goto_150

    :cond_149
    move-object/from16 v20, v5

    :try_start_14b
    new-instance v5, Lxc/f;

    invoke-direct {v5, v4, v3}, Lxc/f;-><init>(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)V

    :goto_150
    if-nez v5, :cond_155

    move-object/from16 v21, v6

    goto :goto_174

    :cond_155
    invoke-virtual {v5}, Lxc/f;->a()Ljava/util/List;

    move-result-object v3

    check-cast v3, Lxc/f$a;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lxc/f$a;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    new-instance v3, Lmf/b$a;
    :try_end_168
    .catchall {:try_start_14b .. :try_end_168} :catchall_180

    move-object/from16 v21, v6

    :try_start_16a
    invoke-static/range {v17 .. v17}, Lnc/d;->A(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lmf/b$a;-><init>(JLjava/lang/String;)V

    invoke-virtual {v8, v3}, Lec/b;->add(Ljava/lang/Object;)Z

    :goto_174
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v4, v19

    move-object/from16 v5, v20

    move-object/from16 v6, v21

    const/4 v3, 0x1

    goto :goto_12d

    :catchall_17e
    :goto_17e
    nop

    goto :goto_1a2

    :catchall_180
    :goto_180
    move-object/from16 v21, v6

    goto :goto_17e

    :catchall_183
    :goto_183
    move-object/from16 v20, v5

    goto :goto_180

    :catchall_186
    move-object/from16 v19, v4

    goto :goto_183

    :cond_189
    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    invoke-static {v8}, Lag/h0;->j(Lec/b;)Lec/b;

    move-result-object v12

    goto :goto_1aa

    :cond_194
    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    const-string v3, "Required value was null."

    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-direct {v4, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_1a2
    .catchall {:try_start_16a .. :try_end_1a2} :catchall_17e

    :goto_1a2
    invoke-static/range {v19 .. v19}, Lnc/d;->w(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_1aa

    sget-object v3, Ltf/c;->a:Ltf/c;

    :cond_1aa
    :goto_1aa
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1b5

    sget-object v3, Ltf/c;->a:Ltf/c;

    const/4 v5, 0x0

    goto/16 :goto_229

    :cond_1b5
    const-string v3, "\nDALVIK THREADS"

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-static {v0, v3, v5, v5, v4}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v3

    const/4 v4, -0x1

    if-gez v3, :cond_1c1

    goto :goto_1e2

    :cond_1c1
    const-string v6, "\n\"main\""

    const/4 v8, 0x4

    invoke-static {v0, v6, v3, v5, v8}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v6

    if-gez v6, :cond_1d8

    add-int/lit8 v3, v3, 0x1

    const-string v6, "\n"

    invoke-static {v0, v6, v3, v5, v8}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v3

    if-gez v3, :cond_1d5

    goto :goto_1e2

    :cond_1d5
    add-int/lit8 v4, v3, 0x1

    goto :goto_1e2

    :cond_1d8
    add-int/lit8 v6, v6, 0x1

    const-string v3, "\n\n\""

    invoke-static {v0, v3, v6, v5, v8}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v3

    add-int/lit8 v4, v3, 0x2

    :goto_1e2
    if-gez v4, :cond_1e7

    sget-object v3, Ltf/c;->a:Ltf/c;

    goto :goto_229

    :cond_1e7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0, v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1f3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/16 v11, 0xa

    if-eqz v8, :cond_21b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lmf/b$a;

    const-string v12, "\"SNAPSHOT main\" tid=1 ("

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v8, Lmf/b$a;->a:J

    sub-long v14, v9, v14

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, "ms before)\n"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v8, Lmf/b$a;->b:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1f3

    :cond_21b
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v3, v0, v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_229
    sget-object v3, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v12

    sget-object v0, Lmf/l$c;->c:Lmf/l$c;

    invoke-virtual {v2, v0}, Lmf/l;->a(Lmf/l$c;)V

    iget-object v0, v2, Lmf/l;->d:Ldc/i;

    if-eqz v0, :cond_254

    invoke-virtual/range {p2 .. p2}, Lqf/c;->b()Ljava/util/List;

    move-result-object v14

    sget-object v15, Ldc/v;->a:Ldc/v;

    const/16 v11, 0xa

    move-object/from16 v10, p4

    move-object/from16 v16, v0

    invoke-virtual/range {v10 .. v16}, Lmf/g;->c(I[BLze/h;Ljava/util/List;Ljava/util/Map;Ljava/util/List;)Lmf/c;

    sget-object v0, Lqf/a$a;->c:Lqf/a$a;

    invoke-virtual {v1, v0}, Lqf/b;->f(Lqf/a$a;)V

    :goto_24c
    move-object/from16 v5, v20

    move-object/from16 v6, v21

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto/16 :goto_24

    :cond_254
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot get prev logs after clear"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_25c
    invoke-virtual {v7}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    sget-object v0, Ltf/c;->a:Ltf/c;

    goto :goto_24c

    :catch_262
    :cond_262
    :goto_262
    return-void
.end method

.method public static b(Landroid/view/Window;Z)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    if-eqz p1, :cond_d

    and-int/lit16 v1, v1, -0x101

    goto :goto_f

    :cond_d
    or-int/lit16 v1, v1, 0x100

    :goto_f
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    invoke-virtual {p0, p1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    return-void
.end method
