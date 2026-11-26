###### Class oh.i2 (oh.i2)
.class public final Loh/i2;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Loh/h3;

.field public final c:Ljava/lang/String;

.field public final d:Log/a0$a;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Loh/h3;Ljava/lang/String;Log/a0$a;)V
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide v2, 0x6ac800000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x6acc00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x6ad300000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x6adf00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Loh/i2;->a:Landroid/app/Activity;

    move-object/from16 v2, p2

    iput-object v2, v0, Loh/i2;->b:Loh/h3;

    move-object/from16 v2, p3

    iput-object v2, v0, Loh/i2;->c:Ljava/lang/String;

    move-object/from16 v2, p4

    iput-object v2, v0, Loh/i2;->d:Log/a0$a;

    new-instance v5, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13044f

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x6ae900000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Lah/p1;

    const/16 v7, 0x9

    invoke-direct {v6, v0, v7}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    const/4 v8, 0x4

    invoke-direct {v5, v2, v6, v8}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v2, 0x7f13042b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x6af900000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v8, 0x2

    invoke-static {v5, v2, v6, v8}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    const v2, 0x7f130516

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v8, 0x6b0900000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lah/q1;

    const/4 v8, 0x3

    invoke-direct {v2, v0, v8}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    const v22, 0xfffe

    const/16 v8, 0x9

    const/4 v7, 0x0

    const/16 v9, 0x9

    const/4 v8, 0x0

    const/16 v10, 0x9

    const/4 v9, 0x0

    const/16 v11, 0x9

    const/4 v10, 0x0

    const/16 v12, 0x9

    const/4 v11, 0x0

    const/16 v13, 0x9

    const/4 v12, 0x0

    const/16 v14, 0x9

    const/4 v13, 0x0

    const/16 v15, 0x9

    const/4 v14, 0x0

    const/16 v16, 0x9

    const/4 v15, 0x0

    const/16 v17, 0x9

    const/16 v16, 0x0

    const/16 v18, 0x9

    const/16 v17, 0x0

    const/16 v19, 0x9

    const/16 v18, 0x0

    const/16 v20, 0x9

    const/16 v19, 0x0

    const/16 v21, 0x9

    const/16 v20, 0x0

    move-object/from16 v21, v2

    const/16 v2, 0x9

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1d

    if-lt v6, v7, :cond_10a

    const-wide v7, 0x6b1800000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lgh/k;

    const/4 v9, 0x6

    invoke-direct {v8, v0, v9}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    const v22, 0xfffe

    move v9, v6

    move-object v6, v7

    const/4 v7, 0x0

    move-object/from16 v21, v8

    const/4 v8, 0x0

    move v10, v9

    const/4 v9, 0x0

    move v11, v10

    const/4 v10, 0x0

    move v12, v11

    const/4 v11, 0x0

    move v13, v12

    const/4 v12, 0x0

    move v14, v13

    const/4 v13, 0x0

    move v15, v14

    const/4 v14, 0x0

    move/from16 v16, v15

    const/4 v15, 0x0

    move/from16 v17, v16

    const/16 v16, 0x0

    move/from16 v18, v17

    const/16 v17, 0x0

    move/from16 v19, v18

    const/16 v18, 0x0

    move/from16 v20, v19

    const/16 v19, 0x0

    move/from16 v23, v20

    const/16 v20, 0x0

    move/from16 v2, v23

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_10b

    :cond_10a
    move v2, v6

    :goto_10b
    const/16 v6, 0x1e

    if-lt v2, v6, :cond_110

    goto :goto_142

    :cond_110
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v2, 0x6b2300000000L    # 5.81999785588045E-310

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lah/m2;

    const/16 v8, 0x9

    invoke-direct {v2, v0, v8}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const v22, 0xfffe

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v2

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_142
    invoke-virtual {v5, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static a(Loh/i2;Lsh/x;)Lcc/r;
    .registers 12

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide v1, 0x6b7b00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x6b7f00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v6

    iget-object v1, p0, Loh/i2;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-wide v1, 0x6b8d00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v1, 0x0

    new-array v8, v1, [Ljava/lang/String;

    const-wide v1, 0x6b8e00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_95

    check-cast v1, Ljava/io/Closeable;

    :try_start_42
    move-object v2, v1

    check-cast v2, Landroid/database/Cursor;

    :goto_45
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_88

    const-wide v4, 0x6b8f00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    const-wide v6, 0x6b9300000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {v7, v4, v5}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v4

    const-wide v7, 0x6ba100000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v5, Lcc/o;

    const/4 v7, 0x0

    invoke-direct {v5, v6, v4, v7}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_45

    :catchall_85
    move-exception v0

    move-object p0, v0

    goto :goto_8e

    :cond_88
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_8a
    .catchall {:try_start_42 .. :try_end_8a} :catchall_85

    invoke-interface {v1}, Ljava/io/Closeable;->close()V

    goto :goto_95

    :goto_8e
    :try_start_8e
    throw p0
    :try_end_8f
    .catchall {:try_start_8e .. :try_end_8f} :catchall_8f

    :catchall_8f
    move-exception v0

    move-object p1, v0

    invoke-static {v1, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1

    :cond_95
    :goto_95
    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Loh/i2$c;

    invoke-direct {v3, p1, p0, v0}, Loh/i2$c;-><init>(Lsh/x;Loh/i2;Ljava/util/ArrayList;)V

    const-wide/16 p0, 0x0

    cmp-long v0, v1, p0

    if-gtz v0, :cond_b7

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_c2

    :cond_b7
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_c2
    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0
.end method

.method public static final b(Loh/i2;Ljava/util/ArrayList;)V
    .registers 28

    move-object/from16 v2, p0

    iget-object v6, v2, Loh/i2;->a:Landroid/app/Activity;

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v0, :cond_33

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v4, 0x7f1303f6

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x6b3300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v6, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-virtual {v6}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, v2, Loh/i2;->b:Loh/h3;

    invoke-virtual {v0, v6, v1}, Loh/h3;->s(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_32
    return-void

    :cond_33
    new-instance v7, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v4, 0x7f13044f

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x6b4300000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v3, 0x6

    invoke-direct {v7, v0, v1, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    new-instance v0, Loh/j2;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Loh/j2;-><init>(I)V

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v25

    :goto_60
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/o;

    iget-object v1, v0, Lcc/o;->a:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    iget-object v1, v0, Lcc/o;->b:Ljava/lang/Object;

    check-cast v1, Landroid/net/Uri;

    iget-object v0, v0, Lcc/o;->c:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ljava/io/File;

    new-instance v0, Ljh/h;

    const/4 v5, 0x2

    invoke-direct/range {v0 .. v5}, Ljh/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v24, 0xfffe

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v23, v0

    move-object v8, v4

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v2, p0

    goto :goto_60

    :cond_a1
    invoke-virtual {v7, v6}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method public final c(Ljava/io/InputStream;)V
    .registers 6

    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    iget-object v3, p0, Loh/i2;->c:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v1, 0x4000

    :try_start_18
    new-array v1, v1, [B

    :goto_1a
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-lez v2, :cond_25

    goto :goto_26

    :cond_25
    const/4 v3, 0x0

    :goto_26
    if-eqz v3, :cond_33

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1a

    :catchall_31
    move-exception p1

    goto :goto_39

    :cond_33
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_35
    .catchall {:try_start_18 .. :try_end_35} :catchall_31

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :goto_39
    :try_start_39
    throw p1
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_3a

    :catchall_3a
    move-exception v1

    invoke-static {v0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public final d(Ljava/lang/String;)V
    .registers 6

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    const-string v0, "file "

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_22

    :cond_d
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lvh/j1;->b(J)Ljava/lang/String;

    move-result-object p1

    const-string v0, "file ["

    const-string v1, "]"

    invoke-static {v0, p1, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_22
    iget-object v0, p0, Loh/i2;->d:Log/a0$a;

    iput-object p1, v0, Log/a0$a;->d:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, v0, Log/a0$a;->k:Z

    sget-object p1, Log/a0;->a:Log/a0;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Log/a0;->o(Log/a0$a;Landroid/content/SharedPreferences;)V

    sget-object p1, Lstudio/scillarium/ottnavigator/EditProviderActivity;->m:Ljava/lang/ref/WeakReference;

    iget-object p1, v0, Log/a0$a;->l:Log/v;

    if-eqz p1, :cond_36

    move-object v1, p1

    :cond_36
    iget-object p1, p0, Loh/i2;->b:Loh/h3;

    iget-object v2, p0, Loh/i2;->a:Landroid/app/Activity;

    invoke-static {v2, v1, v0, p1}, Lstudio/scillarium/ottnavigator/EditProviderActivity$a;->a(Landroid/app/Activity;Log/v;Log/a0$a;Loh/h3;)V

    return-void
.end method

###### Class oh.i2.a (oh.i2$a)
.class public final Loh/i2$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Loh/i2;

.field public final synthetic c:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lsh/x;Loh/i2;Ljava/util/ArrayList;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/i2$a;->a:Lsh/x;

    iput-object p2, p0, Loh/i2$a;->b:Loh/i2;

    iput-object p3, p0, Loh/i2$a;->c:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Loh/i2$a;->a:Lsh/x;

    invoke-virtual {v0}, Lsh/x;->b()V

    iget-object v0, p0, Loh/i2$a;->b:Loh/i2;

    iget-object v1, p0, Loh/i2$a;->c:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Loh/i2;->b(Loh/i2;Ljava/util/ArrayList;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.i2.b (oh.i2$b)
.class public final Loh/i2$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/i2;


# direct methods
.method public constructor <init>(Loh/i2;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/i2$b;->a:Loh/i2;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 13

    :try_start_0
    iget-object v0, p0, Loh/i2$b;->a:Loh/i2;

    iget-object v0, v0, Loh/i2;->a:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0x746f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x749300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-wide v3, 0x74b400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-wide v3, 0x74b800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x74d800000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v4, 0x74ec00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v4, 0x750200000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v4, 0x752000000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v4, 0x752e00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v4, 0x753e00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    filled-new-array/range {v6 .. v11}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const/16 v2, 0x3f6

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_77
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_77} :catch_7d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_77} :catch_78

    goto :goto_7d

    :catch_78
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_7d
    :goto_7d
    return-void
.end method

###### Class oh.i2.c (oh.i2$c)
.class public final Loh/i2$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Loh/i2;

.field public final synthetic c:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lsh/x;Loh/i2;Ljava/util/ArrayList;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/i2$c;->a:Lsh/x;

    iput-object p2, p0, Loh/i2$c;->b:Loh/i2;

    iput-object p3, p0, Loh/i2$c;->c:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Loh/i2$c;->a:Lsh/x;

    invoke-virtual {v0}, Lsh/x;->b()V

    iget-object v0, p0, Loh/i2$c;->b:Loh/i2;

    iget-object v1, p0, Loh/i2$c;->c:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Loh/i2;->b(Loh/i2;Ljava/util/ArrayList;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
