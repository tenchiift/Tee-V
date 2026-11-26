###### Class vd.k0 (vd.k0)
.class public final Lvd/k0;
.super Lvd/l;


# static fields
.field public static final e:Lvd/z;


# instance fields
.field public final b:Lvd/z;

.field public final c:Lvd/l;

.field public final d:Ljava/util/LinkedHashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lvd/z;->b:Ljava/lang/String;

    const-string v0, "/"

    invoke-static {v0}, Lvd/z$a;->b(Ljava/lang/String;)Lvd/z;

    move-result-object v0

    sput-object v0, Lvd/k0;->e:Lvd/z;

    return-void
.end method

.method public constructor <init>(Lvd/z;Lvd/t;Ljava/util/LinkedHashMap;)V
    .registers 4

    invoke-direct {p0}, Lvd/l;-><init>()V

    iput-object p1, p0, Lvd/k0;->b:Lvd/z;

    iput-object p2, p0, Lvd/k0;->c:Lvd/l;

    iput-object p3, p0, Lvd/k0;->d:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final a(Lvd/z;)Lvd/g0;
    .registers 3

    new-instance p1, Ljava/io/IOException;

    const-string v0, "zip file systems are read-only"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Lvd/z;Lvd/z;)V
    .registers 3

    new-instance p1, Ljava/io/IOException;

    const-string p2, "zip file systems are read-only"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Lvd/z;)V
    .registers 3

    new-instance p1, Ljava/io/IOException;

    const-string v0, "zip file systems are read-only"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d(Lvd/z;)V
    .registers 3

    new-instance p1, Ljava/io/IOException;

    const-string v0, "zip file systems are read-only"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final f(Lvd/z;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lvd/z;",
            ")",
            "Ljava/util/List<",
            "Lvd/z;",
            ">;"
        }
    .end annotation

    sget-object v0, Lvd/k0;->e:Lvd/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lwd/c;->b(Lvd/z;Lvd/z;Z)Lvd/z;

    move-result-object v0

    iget-object v1, p0, Lvd/k0;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwd/h;

    if-eqz v0, :cond_1b

    iget-object p1, v0, Lwd/h;->q:Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1b
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "not a directory: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final h(Lvd/z;)Lvd/k;
    .registers 28

    move-object/from16 v1, p0

    sget-object v0, Lvd/k0;->e:Lvd/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    move-object/from16 v3, p1

    invoke-static {v0, v3, v2}, Lwd/c;->b(Lvd/z;Lvd/z;Z)Lvd/z;

    move-result-object v0

    iget-object v3, v1, Lvd/k0;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwd/h;

    const/4 v3, 0x0

    if-nez v0, :cond_1a

    return-object v3

    :cond_1a
    iget-wide v4, v0, Lwd/h;->h:J

    const-wide/16 v6, -0x1

    cmp-long v8, v4, v6

    if-eqz v8, :cond_6a

    iget-object v6, v1, Lvd/k0;->c:Lvd/l;

    iget-object v7, v1, Lvd/k0;->b:Lvd/z;

    invoke-virtual {v6, v7}, Lvd/l;->i(Lvd/z;)Lvd/j;

    move-result-object v6

    :try_start_2a
    invoke-virtual {v6, v4, v5}, Lvd/j;->h(J)Lvd/j$a;

    move-result-object v4

    new-instance v5, Lvd/c0;

    invoke-direct {v5, v4}, Lvd/c0;-><init>(Lvd/i0;)V
    :try_end_33
    .catchall {:try_start_2a .. :try_end_33} :catchall_59

    :try_start_33
    invoke-static {v5, v0}, Lwd/l;->e(Lvd/c0;Lwd/h;)Lwd/h;

    move-result-object v4
    :try_end_37
    .catchall {:try_start_33 .. :try_end_37} :catchall_3e

    :try_start_37
    invoke-virtual {v5}, Lvd/c0;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3c

    move-object v0, v3

    goto :goto_4a

    :catchall_3c
    move-exception v0

    goto :goto_4a

    :catchall_3e
    move-exception v0

    move-object v4, v0

    :try_start_40
    invoke-virtual {v5}, Lvd/c0;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception v0

    :try_start_45
    invoke-static {v4, v0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_59

    :goto_48
    move-object v0, v4

    move-object v4, v3

    :goto_4a
    if-nez v0, :cond_58

    :try_start_4c
    invoke-virtual {v6}, Lvd/j;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_51

    move-object v0, v3

    goto :goto_52

    :catchall_51
    move-exception v0

    :goto_52
    move-object/from16 v25, v4

    move-object v4, v0

    move-object/from16 v0, v25

    goto :goto_66

    :cond_58
    :try_start_58
    throw v0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_59

    :catchall_59
    move-exception v0

    move-object v4, v0

    if-eqz v6, :cond_65

    :try_start_5d
    invoke-virtual {v6}, Lvd/j;->close()V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_61

    goto :goto_65

    :catchall_61
    move-exception v0

    invoke-static {v4, v0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_65
    :goto_65
    move-object v0, v3

    :goto_66
    if-nez v4, :cond_69

    goto :goto_6a

    :cond_69
    throw v4

    :cond_6a
    :goto_6a
    new-instance v4, Lvd/k;

    iget-boolean v6, v0, Lwd/h;->b:Z

    xor-int/lit8 v5, v6, 0x1

    if-eqz v6, :cond_74

    move-object v8, v3

    goto :goto_7b

    :cond_74
    iget-wide v7, v0, Lwd/h;->f:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    move-object v8, v7

    :goto_7b
    iget-object v7, v0, Lwd/h;->m:Ljava/lang/Long;

    const-wide v9, 0xa9730b66800L

    const/16 v11, 0x2710

    const-wide/16 v12, 0x3e8

    if-eqz v7, :cond_95

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    const/4 v7, 0x1

    int-to-long v2, v11

    div-long/2addr v14, v2

    sub-long/2addr v14, v9

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    goto :goto_a7

    :cond_95
    const/4 v7, 0x1

    iget-object v2, v0, Lwd/h;->p:Ljava/lang/Integer;

    if-eqz v2, :cond_a6

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v2, v2

    mul-long v2, v2, v12

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    goto :goto_a7

    :cond_a6
    const/4 v2, 0x0

    :goto_a7
    iget-object v3, v0, Lwd/h;->k:Ljava/lang/Long;

    if-eqz v3, :cond_bb

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    move-wide/from16 v16, v9

    int-to-long v9, v11

    div-long/2addr v14, v9

    sub-long v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    :goto_b9
    move-object v10, v3

    goto :goto_111

    :cond_bb
    move-wide/from16 v16, v9

    iget-object v3, v0, Lwd/h;->n:Ljava/lang/Integer;

    if-eqz v3, :cond_cd

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-long v9, v3

    mul-long v9, v9, v12

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    goto :goto_b9

    :cond_cd
    iget v3, v0, Lwd/h;->j:I

    const/4 v9, -0x1

    if-eq v3, v9, :cond_d6

    iget v10, v0, Lwd/h;->i:I

    if-ne v3, v9, :cond_d8

    :cond_d6
    const/4 v10, 0x0

    goto :goto_111

    :cond_d8
    shr-int/lit8 v9, v10, 0x9

    and-int/lit8 v9, v9, 0x7f

    add-int/lit16 v9, v9, 0x7bc

    shr-int/lit8 v14, v10, 0x5

    and-int/lit8 v14, v14, 0xf

    and-int/lit8 v21, v10, 0x1f

    shr-int/lit8 v10, v3, 0xb

    and-int/lit8 v22, v10, 0x1f

    shr-int/lit8 v10, v3, 0x5

    and-int/lit8 v23, v10, 0x3f

    and-int/lit8 v3, v3, 0x1f

    shl-int/lit8 v24, v3, 0x1

    new-instance v3, Ljava/util/GregorianCalendar;

    invoke-direct {v3}, Ljava/util/GregorianCalendar;-><init>()V

    const/16 v10, 0xe

    const/4 v15, 0x0

    invoke-virtual {v3, v10, v15}, Ljava/util/Calendar;->set(II)V

    add-int/lit8 v20, v14, -0x1

    move-object/from16 v18, v3

    move/from16 v19, v9

    invoke-virtual/range {v18 .. v24}, Ljava/util/Calendar;->set(IIIIII)V

    invoke-virtual/range {v18 .. v18}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    goto :goto_b9

    :goto_111
    iget-object v3, v0, Lwd/h;->l:Ljava/lang/Long;

    if-eqz v3, :cond_123

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    int-to-long v14, v11

    div-long/2addr v12, v14

    sub-long v12, v12, v16

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    :goto_121
    move-object v11, v3

    goto :goto_134

    :cond_123
    iget-object v0, v0, Lwd/h;->o:Ljava/lang/Integer;

    if-eqz v0, :cond_133

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v14, v0

    mul-long v14, v14, v12

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    goto :goto_121

    :cond_133
    const/4 v11, 0x0

    :goto_134
    const/4 v7, 0x0

    move-object v9, v2

    invoke-direct/range {v4 .. v11}, Lvd/k;-><init>(ZZLvd/z;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V

    return-object v4
.end method

.method public final i(Lvd/z;)Lvd/j;
    .registers 3

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "not implemented yet!"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final j(Lvd/z;)Lvd/g0;
    .registers 3

    new-instance p1, Ljava/io/IOException;

    const-string v0, "zip file systems are read-only"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k(Lvd/z;)Lvd/i0;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lvd/k0;->e:Lvd/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lwd/c;->b(Lvd/z;Lvd/z;Z)Lvd/z;

    move-result-object v0

    iget-object v2, p0, Lvd/k0;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwd/h;

    if-eqz v0, :cond_67

    iget-wide v2, v0, Lwd/h;->f:J

    iget-object p1, p0, Lvd/k0;->c:Lvd/l;

    iget-object v4, p0, Lvd/k0;->b:Lvd/z;

    invoke-virtual {p1, v4}, Lvd/l;->i(Lvd/z;)Lvd/j;

    move-result-object p1

    const/4 v4, 0x0

    :try_start_1f
    iget-wide v5, v0, Lwd/h;->h:J

    invoke-virtual {p1, v5, v6}, Lvd/j;->h(J)Lvd/j$a;

    move-result-object v5

    new-instance v6, Lvd/c0;

    invoke-direct {v6, v5}, Lvd/c0;-><init>(Lvd/i0;)V
    :try_end_2a
    .catchall {:try_start_1f .. :try_end_2a} :catchall_31

    :try_start_2a
    invoke-virtual {p1}, Lvd/j;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2f

    move-object p1, v4

    goto :goto_3e

    :catchall_2f
    move-exception p1

    goto :goto_3e

    :catchall_31
    move-exception v5

    if-eqz p1, :cond_3c

    :try_start_34
    invoke-virtual {p1}, Lvd/j;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3c

    :catchall_38
    move-exception p1

    invoke-static {v5, p1}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_3c
    :goto_3c
    move-object v6, v4

    move-object p1, v5

    :goto_3e
    if-nez p1, :cond_66

    invoke-static {v6, v4}, Lwd/l;->e(Lvd/c0;Lwd/h;)Lwd/h;

    iget p1, v0, Lwd/h;->g:I

    if-nez p1, :cond_4d

    new-instance p1, Lwd/e;

    invoke-direct {p1, v6, v2, v3, v1}, Lwd/e;-><init>(Lvd/i0;JZ)V

    goto :goto_65

    :cond_4d
    new-instance p1, Lvd/q;

    new-instance v4, Lwd/e;

    iget-wide v7, v0, Lwd/h;->e:J

    invoke-direct {v4, v6, v7, v8, v1}, Lwd/e;-><init>(Lvd/i0;JZ)V

    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    invoke-direct {p1, v4, v0}, Lvd/q;-><init>(Lvd/i0;Ljava/util/zip/Inflater;)V

    new-instance v0, Lwd/e;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v2, v3, v1}, Lwd/e;-><init>(Lvd/i0;JZ)V

    move-object p1, v0

    :goto_65
    return-object p1

    :cond_66
    throw p1

    :cond_67
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "no such file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
