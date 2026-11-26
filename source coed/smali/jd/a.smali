###### Class jd.a (jd.a)
.class public final Ljd/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljg/n0;


# direct methods
.method public static final c(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    .registers 2

    if-eqz p0, :cond_10

    if-nez p1, :cond_8

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    return-void

    :cond_8
    :try_start_8
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    return-void

    :catchall_c
    move-exception p0

    invoke-static {p1, p0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_10
    return-void
.end method

.method public static d(Landroid/database/Cursor;Ljava/lang/String;)I
    .registers 4

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_7

    return v0

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "`"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static final e(Ljava/io/PrintWriter;Ljava/util/Set;Ljava/lang/Throwable;Ljava/util/Set;)V
    .registers 6

    if-eqz p2, :cond_41

    invoke-interface {p3, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\t[CIRCULAR REFERENCE:"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p2, 0x5d

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    :cond_1f
    invoke-interface {p3, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Caused by: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-static {p0, p1, v0}, Ljd/a;->f(Ljava/io/PrintWriter;Ljava/util/Set;[Ljava/lang/StackTraceElement;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    invoke-static {p0, p1, p2, p3}, Ljd/a;->e(Ljava/io/PrintWriter;Ljava/util/Set;Ljava/lang/Throwable;Ljava/util/Set;)V

    :cond_41
    return-void
.end method

.method public static final f(Ljava/io/PrintWriter;Ljava/util/Set;[Ljava/lang/StackTraceElement;)V
    .registers 10

    array-length v0, p2

    if-nez v0, :cond_4

    return-void

    :cond_4
    array-length v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_32

    aget-object v3, p2, v2

    if-eqz p1, :cond_14

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_14

    goto :goto_2f

    :cond_14
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_18
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_18

    goto :goto_33

    :cond_2f
    :goto_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_32
    const/4 v2, -0x1

    :goto_33
    if-gez v2, :cond_36

    goto :goto_37

    :cond_36
    move v1, v2

    :goto_37
    if-lez v1, :cond_4e

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " more ... "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4a
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_51

    :cond_4e
    const-string p1, "\t"

    goto :goto_4a

    :goto_51
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "at "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v0, p2, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    array-length p1, p2

    add-int/lit8 p1, p1, -0x1

    sub-int/2addr p1, v1

    if-lez p1, :cond_81

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, " ... "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " more"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    :cond_81
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public static g(Ljava/lang/String;Ljava/lang/String;)D
    .registers 20

    invoke-static/range {p0 .. p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_a5

    :cond_8
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-lez v0, :cond_1b

    goto :goto_1c

    :cond_1b
    const/4 v1, 0x0

    :goto_1c
    if-eqz v1, :cond_a5

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v4, v2, 0x1

    new-array v5, v4, [[I

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_31
    if-ge v7, v4, :cond_3c

    add-int/lit8 v8, v3, 0x1

    new-array v8, v8, [I

    aput-object v8, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_31

    :cond_3c
    if-ltz v2, :cond_48

    const/4 v4, 0x0

    :goto_3f
    aget-object v7, v5, v4

    aput v4, v7, v6

    if-eq v4, v2, :cond_48

    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    :cond_48
    const/4 v4, 0x1

    if-gt v4, v3, :cond_55

    const/4 v7, 0x1

    :goto_4c
    aget-object v8, v5, v6

    aput v7, v8, v7

    if-eq v7, v3, :cond_55

    add-int/lit8 v7, v7, 0x1

    goto :goto_4c

    :cond_55
    if-gt v4, v2, :cond_9c

    const/4 v7, 0x1

    :goto_58
    if-gt v4, v3, :cond_90

    const/4 v8, 0x1

    :goto_5b
    add-int/lit8 v9, v7, -0x1

    move-object/from16 v10, p0

    invoke-virtual {v10, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    add-int/lit8 v12, v8, -0x1

    move-object/from16 v13, p1

    invoke-virtual {v13, v12}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-ne v11, v14, :cond_6f

    const/4 v11, 0x0

    goto :goto_70

    :cond_6f
    const/4 v11, 0x1

    :goto_70
    aget-object v14, v5, v7

    aget-object v9, v5, v9

    aget v15, v9, v8

    add-int/2addr v15, v4

    aget v16, v14, v12

    const/16 v17, 0x1

    add-int/lit8 v4, v16, 0x1

    aget v9, v9, v12

    add-int/2addr v9, v11

    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v15, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    aput v4, v14, v8

    if-eq v8, v3, :cond_96

    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x1

    goto :goto_5b

    :cond_90
    move-object/from16 v10, p0

    move-object/from16 v13, p1

    const/16 v17, 0x1

    :cond_96
    if-eq v7, v2, :cond_9c

    add-int/lit8 v7, v7, 0x1

    const/4 v4, 0x1

    goto :goto_58

    :cond_9c
    aget-object v2, v5, v2

    aget v2, v2, v3

    int-to-double v2, v2

    sub-double v2, v0, v2

    div-double/2addr v2, v0

    return-wide v2

    :cond_a5
    :goto_a5
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0
.end method

.method public static final h(Ljava/lang/String;)V
    .registers 2

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public a()Z
    .registers 5

    sget v0, Ljg/a;->b:I

    const/16 v1, 0x80

    and-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    if-eqz v0, :cond_19

    sget v0, Ljg/a;->b:I

    and-int/2addr v0, v3

    if-ne v0, v3, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    if-nez v0, :cond_19

    return v3

    :cond_19
    return v2
.end method

.method public b()Ljava/lang/String;
    .registers 3

    sget v0, Ljg/a;->b:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_14

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1303a0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    const/4 v0, 0x0

    return-object v0
.end method
