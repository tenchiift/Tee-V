###### Class wb.k (wb.k)
.class public final Lwb/k;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lwb/m;Lwb/l;Lxb/a;BLjava/lang/String;I)V
    .registers 9

    iget-object p0, p0, Lwb/m;->g:Ljava/util/HashMap;

    const/4 v0, 0x1

    if-eq p3, v0, :cond_6e

    const/4 v0, 0x2

    if-eq p3, v0, :cond_5c

    const/4 v0, 0x3

    if-eq p3, v0, :cond_46

    const/4 v0, 0x4

    if-eq p3, v0, :cond_2c

    new-instance p3, Lwb/d;

    iget v0, p1, Lwb/l;->c:I

    invoke-virtual {p1, v0}, Lwb/l;->e(I)J

    move-result-wide v0

    iget v2, p1, Lwb/l;->c:I

    add-int/lit8 v2, v2, 0x8

    iput v2, p1, Lwb/l;->c:I

    if-eqz p2, :cond_21

    invoke-interface {p2, v0, v1}, Lxb/a;->f(J)J

    :cond_21
    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p1

    invoke-direct {p3, p5, p1, p2}, Lwb/d;-><init>(ID)V

    invoke-virtual {p0, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_2c
    new-instance p3, Lwb/g;

    iget v0, p1, Lwb/l;->c:I

    invoke-virtual {p1, v0}, Lwb/l;->e(I)J

    move-result-wide v0

    iget v2, p1, Lwb/l;->c:I

    add-int/lit8 v2, v2, 0x8

    iput v2, p1, Lwb/l;->c:I

    if-eqz p2, :cond_3f

    invoke-interface {p2, v0, v1}, Lxb/a;->f(J)J

    :cond_3f
    invoke-direct {p3, p5, v0, v1}, Lwb/g;-><init>(IJ)V

    invoke-virtual {p0, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_46
    new-instance p3, Lwb/e;

    invoke-virtual {p1}, Lwb/l;->c()I

    move-result p1

    if-eqz p2, :cond_51

    invoke-interface {p2, p1}, Lxb/a;->e(I)I

    :cond_51
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-direct {p3, p5, p1}, Lwb/e;-><init>(IF)V

    invoke-virtual {p0, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_5c
    new-instance p3, Lwb/f;

    invoke-virtual {p1}, Lwb/l;->c()I

    move-result p1

    if-eqz p2, :cond_67

    invoke-interface {p2, p1}, Lxb/a;->e(I)I

    :cond_67
    invoke-direct {p3, p5, p1}, Lwb/f;-><init>(II)V

    invoke-virtual {p0, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_6e
    new-instance p2, Lwb/c;

    iget-object p3, p1, Lwb/l;->b:[B

    iget v1, p1, Lwb/l;->c:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p1, Lwb/l;->c:I

    aget-byte p1, p3, v1

    if-ne p1, v0, :cond_7d

    goto :goto_7e

    :cond_7d
    const/4 v0, 0x0

    :goto_7e
    invoke-direct {p2, p5, v0}, Lwb/c;-><init>(IZ)V

    invoke-virtual {p0, p4, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static b(Lwb/m;Lwb/l;Lxb/a;BLjava/lang/String;IIB)V
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    iget-object v5, v1, Lwb/m;->g:Ljava/util/HashMap;

    const/16 v6, 0x9

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eq v3, v6, :cond_1d

    const/16 v6, 0xa

    if-eq v3, v6, :cond_1d

    const/16 v6, 0xb

    if-ne v3, v6, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v6, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 v6, 0x1

    :goto_1e
    if-eqz v6, :cond_26

    invoke-virtual {v2}, Lwb/l;->c()I

    move-result v9

    :goto_24
    move v14, v9

    goto :goto_2f

    :cond_26
    invoke-virtual {v2}, Lwb/l;->f()S

    move-result v9

    const v10, 0xffff

    and-int/2addr v9, v10

    goto :goto_24

    :goto_2f
    if-eqz v6, :cond_33

    const/4 v6, 0x4

    goto :goto_34

    :cond_33
    const/4 v6, 0x2

    :goto_34
    and-int/lit8 v9, p7, 0x40

    if-eqz v9, :cond_3a

    const/4 v15, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v15, 0x0

    :goto_3b
    if-eqz v15, :cond_4a

    const/16 v9, 0x20

    if-ne v14, v9, :cond_42

    goto :goto_4a

    :cond_42
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "name size not match"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4a
    :goto_4a
    const/4 v9, 0x6

    const/4 v10, 0x7

    packed-switch v3, :pswitch_data_13c

    goto :goto_56

    :pswitch_50
    const/16 v3, 0x8

    goto :goto_56

    :pswitch_53
    const/4 v3, 0x7

    goto :goto_56

    :pswitch_55
    const/4 v3, 0x6

    :goto_56
    if-eq v3, v9, :cond_121

    if-eq v3, v10, :cond_f2

    if-eqz v15, :cond_6e

    invoke-virtual {v2, v14}, Lwb/l;->g(I)Ljava/lang/String;

    move-result-object v13

    new-instance v10, Lwb/h;

    add-int v12, p5, v6

    const/4 v15, 0x1

    move/from16 v11, p6

    invoke-direct/range {v10 .. v15}, Lwb/j;-><init>(IILjava/lang/Object;IZ)V

    invoke-virtual {v5, v4, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_6e
    if-nez v0, :cond_74

    iget-object v0, v1, Lwb/m;->i:Lwb/l;

    move v3, v14

    goto :goto_8e

    :cond_74
    new-array v3, v14, [B

    iget-object v9, v1, Lwb/m;->i:Lwb/l;

    iget-object v10, v9, Lwb/l;->b:[B

    iget v9, v9, Lwb/l;->c:I

    invoke-static {v10, v9, v3, v8, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-interface {v0, v3}, Lxb/a;->d([B)[B

    move-result-object v0

    new-instance v3, Lwb/l;

    invoke-direct {v3, v0, v8}, Lwb/l;-><init>([BI)V

    array-length v0, v0

    move-object/from16 v16, v3

    move v3, v0

    move-object/from16 v0, v16

    :goto_8e
    iget-object v8, v0, Lwb/l;->b:[B

    iget v9, v0, Lwb/l;->c:I

    add-int/lit8 v10, v9, 0x1

    iput v10, v0, Lwb/l;->c:I

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    invoke-virtual {v0, v8}, Lwb/l;->g(I)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v1, Lwb/m;->c:Ljava/util/HashMap;

    invoke-virtual {v10, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lxb/b;

    add-int/2addr v8, v7

    sub-int/2addr v3, v8

    if-ltz v3, :cond_ea

    if-eqz v10, :cond_ce

    :try_start_ac
    iget-object v7, v0, Lwb/l;->b:[B

    iget v0, v0, Lwb/l;->c:I

    invoke-interface {v10, v0, v7, v3}, Lxb/b;->a(I[BI)Ljava/util/LinkedHashSet;

    move-result-object v13

    move-object v0, v10

    new-instance v10, Lwb/h;

    add-int/lit8 v12, p5, 0x2

    const/4 v15, 0x0

    move/from16 v11, p6

    invoke-direct/range {v10 .. v15}, Lwb/j;-><init>(IILjava/lang/Object;IZ)V

    iput-object v0, v10, Lwb/h;->f:Lxb/b;

    invoke-virtual {v5, v4, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_c4} :catch_c5

    goto :goto_e4

    :catch_c5
    move-exception v0

    const-string v3, "FastKV"

    iget-object v1, v1, Lwb/m;->b:Ljava/lang/String;

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_e4

    :cond_ce
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "object with tag: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " without encoder"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ld7/j;->g(Lwb/m;Ljava/lang/String;)V

    :goto_e4
    add-int v0, p5, v6

    add-int/2addr v0, v14

    iput v0, v2, Lwb/l;->c:I

    return-void

    :cond_ea
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "parse dara failed"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f2
    if-eqz v15, :cond_fa

    invoke-virtual {v2, v14}, Lwb/l;->g(I)Ljava/lang/String;

    move-result-object v0

    :goto_f8
    move-object v13, v0

    goto :goto_114

    :cond_fa
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-array v1, v14, [B

    iget-object v3, v2, Lwb/l;->b:[B

    iget v7, v2, Lwb/l;->c:I

    invoke-static {v3, v7, v1, v8, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, v2, Lwb/l;->c:I

    add-int/2addr v3, v14

    iput v3, v2, Lwb/l;->c:I

    if-eqz v0, :cond_112

    invoke-interface {v0, v1}, Lxb/a;->d([B)[B

    move-result-object v0

    goto :goto_f8

    :cond_112
    move-object v0, v1

    goto :goto_f8

    :goto_114
    new-instance v10, Lwb/a;

    add-int v12, p5, v6

    move/from16 v11, p6

    invoke-direct/range {v10 .. v15}, Lwb/j;-><init>(IILjava/lang/Object;IZ)V

    invoke-virtual {v5, v4, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_121
    if-eqz v15, :cond_129

    invoke-virtual {v2, v14}, Lwb/l;->g(I)Ljava/lang/String;

    move-result-object v0

    :goto_127
    move-object v13, v0

    goto :goto_12e

    :cond_129
    invoke-virtual {v2, v0, v14}, Lwb/l;->h(Lxb/a;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_127

    :goto_12e
    new-instance v10, Lwb/i;

    add-int v12, p5, v6

    move/from16 v11, p6

    invoke-direct/range {v10 .. v15}, Lwb/j;-><init>(IILjava/lang/Object;IZ)V

    invoke-virtual {v5, v4, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_13c
    .packed-switch 0x9
        :pswitch_55
        :pswitch_53
        :pswitch_50
    .end packed-switch
.end method

.method public static c(Lwb/m;Z)Z
    .registers 18

    move-object/from16 v0, p0

    iget-object v8, v0, Lwb/m;->d:Lxb/a;

    const-string v9, "FastKV"

    const/4 v10, 0x0

    if-eqz p1, :cond_11

    if-nez v8, :cond_11

    const-string v1, "miss cipher"

    invoke-static {v0, v1}, Ld7/j;->g(Lwb/m;Ljava/lang/String;)V

    return v10

    :cond_11
    if-eqz p1, :cond_15

    move-object v2, v8

    goto :goto_17

    :cond_15
    const/4 v1, 0x0

    move-object v2, v1

    :goto_17
    iget-object v1, v0, Lwb/m;->i:Lwb/l;

    iget-object v11, v0, Lwb/m;->b:Ljava/lang/String;

    const/16 v12, 0xc

    iput v12, v1, Lwb/l;->c:I

    :goto_1f
    :try_start_1f
    iget v6, v1, Lwb/l;->c:I

    iget v3, v0, Lwb/m;->e:I
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_23} :catch_51

    const-string v4, "parse dara failed"

    const/4 v5, 0x1

    if-ge v6, v3, :cond_ac

    :try_start_28
    iget-object v3, v1, Lwb/l;->b:[B

    add-int/lit8 v7, v6, 0x1

    iput v7, v1, Lwb/l;->c:I

    move v13, v7

    aget-byte v7, v3, v6

    and-int/lit8 v14, v7, 0x3f

    int-to-byte v14, v14

    if-lt v14, v5, :cond_a6

    const/16 v15, 0xb

    if-gt v14, v15, :cond_a6

    add-int/lit8 v4, v6, 0x2

    iput v4, v1, Lwb/l;->c:I

    aget-byte v3, v3, v13

    and-int/lit16 v3, v3, 0xff

    if-eqz v3, :cond_9e

    const/4 v13, 0x5

    if-gez v7, :cond_8a

    add-int/2addr v4, v3

    iput v4, v1, Lwb/l;->c:I

    if-gt v14, v13, :cond_54

    sget-object v3, Lwb/m;->A:[I

    aget v3, v3, v14

    goto :goto_6f

    :catch_51
    move-exception v0

    goto/16 :goto_c1

    :cond_54
    const/16 v3, 0x9

    if-eq v14, v3, :cond_60

    const/16 v3, 0xa

    if-eq v14, v3, :cond_60

    if-ne v14, v15, :cond_5f

    goto :goto_60

    :cond_5f
    const/4 v5, 0x0

    :cond_60
    :goto_60
    if-eqz v5, :cond_67

    invoke-virtual {v1}, Lwb/l;->c()I

    move-result v3

    goto :goto_6f

    :cond_67
    invoke-virtual {v1}, Lwb/l;->f()S

    move-result v3

    const v4, 0xffff

    and-int/2addr v3, v4

    :goto_6f
    iget v4, v1, Lwb/l;->c:I

    add-int/2addr v4, v3

    iput v4, v1, Lwb/l;->c:I

    iget v3, v0, Lwb/m;->o:I

    sub-int v5, v4, v6

    add-int/2addr v5, v3

    iput v5, v0, Lwb/m;->o:I

    iget-object v3, v0, Lwb/m;->p:Ljava/util/ArrayList;

    new-instance v5, Lwb/q;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput v6, v5, Lwb/q;->a:I

    iput v4, v5, Lwb/q;->b:I

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_8a
    invoke-virtual {v1, v2, v3}, Lwb/l;->h(Lxb/a;I)Ljava/lang/String;

    move-result-object v4

    iget v5, v1, Lwb/l;->c:I

    if-gt v14, v13, :cond_99

    move v3, v14

    invoke-static/range {v0 .. v5}, Lwb/k;->a(Lwb/m;Lwb/l;Lxb/a;BLjava/lang/String;I)V

    move-object/from16 v0, p0

    goto :goto_1f

    :cond_99
    move v3, v14

    invoke-static/range {v0 .. v7}, Lwb/k;->b(Lwb/m;Lwb/l;Lxb/a;BLjava/lang/String;IIB)V

    goto :goto_1f

    :cond_9e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "invalid key size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a6
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_ac} :catch_51

    :cond_ac
    if-eq v6, v3, :cond_b7

    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v9, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v10

    :cond_b7
    if-nez p1, :cond_be

    if-eqz v8, :cond_be

    if-eq v3, v12, :cond_be

    const/4 v10, 0x1

    :cond_be
    iput-boolean v10, v0, Lwb/m;->m:Z

    return v5

    :goto_c1
    invoke-static {v9, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v10
.end method
