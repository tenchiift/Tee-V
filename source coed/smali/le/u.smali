###### Class le.u (le.u)
.class public final Lle/u;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Lle/h;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Lde/a;

.field public final b:Lle/u$b;

.field public final c:Lle/u$a;

.field public final d:I

.field public final e:J

.field public final f:Lle/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TD;"
        }
    .end annotation
.end field

.field public transient g:[B

.field public transient h:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Lde/a;Lle/u$b;IJLle/h;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/a;",
            "Lle/u$b;",
            "IJTD;)V"
        }
    .end annotation

    sget-object v3, Lle/u$a;->c:Lle/u$a;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move-wide v5, p4

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lle/u;-><init>(Lde/a;Lle/u$b;Lle/u$a;IJLle/h;)V

    return-void
.end method

.method public constructor <init>(Lde/a;Lle/u$b;Lle/u$a;IJLle/h;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lle/u;->a:Lde/a;

    iput-object p2, p0, Lle/u;->b:Lle/u$b;

    iput-object p3, p0, Lle/u;->c:Lle/u$a;

    iput p4, p0, Lle/u;->d:I

    iput-wide p5, p0, Lle/u;->e:J

    iput-object p7, p0, Lle/u;->f:Lle/h;

    return-void
.end method

.method public static b(Ljava/util/AbstractCollection;Ljava/lang/Class;Ljava/util/Collection;)V
    .registers 4

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lle/u;

    invoke-virtual {v0, p1}, Lle/u;->c(Ljava/lang/Class;)Lle/u;

    move-result-object v0

    if-nez v0, :cond_17

    goto :goto_4

    :cond_17
    invoke-interface {p0, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_1b
    return-void
.end method

.method public static e(Ljava/io/DataInputStream;[B)Lle/u;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/DataInputStream;",
            "[B)",
            "Lle/u<",
            "Lle/h;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v2

    invoke-static {v2}, Lle/u$b;->a(I)Lle/u$b;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v4

    and-int/lit16 v3, v4, 0x7fff

    sget-object v5, Lle/u$a;->e:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lle/u$a;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v5

    int-to-long v5, v5

    const/16 v7, 0x10

    shl-long/2addr v5, v7

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v5, v8

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v8

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    const/4 v10, 0x4

    const/4 v11, 0x1

    if-eq v9, v11, :cond_2c5

    const/4 v12, 0x2

    if-eq v9, v12, :cond_2bb

    const/4 v12, 0x5

    if-eq v9, v12, :cond_2b1

    const-wide v12, 0xffffffffL

    const/4 v14, 0x6

    if-eq v9, v14, :cond_285

    const/16 v15, 0xc

    if-eq v9, v15, :cond_27b

    const/16 v15, 0x1c

    if-eq v9, v15, :cond_26f

    const/16 v15, 0x21

    if-eq v9, v15, :cond_258

    const/16 v15, 0x27

    if-eq v9, v15, :cond_24d

    const/16 v15, 0x29

    if-eq v9, v15, :cond_204

    const/16 v11, 0x2b

    if-eq v9, v11, :cond_1f1

    const/16 v11, 0x3b

    if-eq v9, v11, :cond_1e5

    const/16 v11, 0x52

    if-eq v9, v11, :cond_1d2

    const/16 v11, 0xf

    if-eq v9, v11, :cond_1c3

    if-eq v9, v7, :cond_1b7

    packed-switch v9, :pswitch_data_2d8

    packed-switch v9, :pswitch_data_2e2

    new-instance v7, Lle/z;

    invoke-direct {v7, v0, v8}, Lle/z;-><init>(Ljava/io/DataInputStream;I)V

    goto/16 :goto_2d1

    :pswitch_7b
    sget-object v7, Lle/x;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v10

    add-int/lit8 v8, v8, -0x3

    new-array v11, v8, [B

    invoke-virtual {v0, v11}, Ljava/io/DataInputStream;->read([B)I

    move-result v0

    if-ne v0, v8, :cond_9b

    new-instance v0, Lle/x;

    invoke-direct {v0, v7, v9, v10, v11}, Lle/x;-><init>(BBB[B)V

    :goto_98
    move-object v7, v0

    goto/16 :goto_2d1

    :cond_9b
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :pswitch_a1
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v8

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v9

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v10

    new-array v11, v10, [B

    invoke-virtual {v0, v11}, Ljava/io/DataInputStream;->read([B)I

    move-result v0

    if-eq v0, v10, :cond_c2

    if-nez v10, :cond_bc

    goto :goto_c2

    :cond_bc
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_c2
    :goto_c2
    new-instance v0, Lle/n;

    invoke-direct {v0, v7, v8, v9, v11}, Lle/n;-><init>(BBI[B)V

    goto :goto_98

    :pswitch_c8
    sget-object v7, Lle/m;->k:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v16

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v17

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v18

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v7

    new-array v9, v7, [B

    invoke-virtual {v0, v9}, Ljava/io/DataInputStream;->read([B)I

    move-result v10

    if-ne v10, v7, :cond_115

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v10

    new-array v11, v10, [B

    invoke-virtual {v0, v11}, Ljava/io/DataInputStream;->read([B)I

    move-result v12

    if-ne v12, v10, :cond_10f

    add-int/2addr v7, v14

    add-int/2addr v7, v10

    sub-int/2addr v8, v7

    new-array v7, v8, [B

    invoke-virtual {v0, v7}, Ljava/io/DataInputStream;->read([B)I

    move-result v0

    if-ne v0, v8, :cond_109

    invoke-static {v7}, Lle/o;->d([B)Ljava/util/ArrayList;

    move-result-object v21

    new-instance v15, Lle/m;

    move-object/from16 v19, v9

    move-object/from16 v20, v11

    invoke-direct/range {v15 .. v21}, Lle/m;-><init>(BBI[B[BLjava/util/ArrayList;)V

    move-object v7, v15

    goto/16 :goto_2d1

    :cond_109
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_10f
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_115
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :pswitch_11b
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readShort()S

    move-result v7

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v9

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v11

    sub-int/2addr v8, v10

    new-array v8, v8, [B

    invoke-virtual {v0, v8}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v0, Lle/f;

    invoke-direct {v0, v7, v9, v11, v8}, Lle/f;-><init>(SBB[B)V

    goto/16 :goto_98

    :pswitch_134
    sget-object v7, Lle/o;->f:Ljava/util/logging/Logger;

    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v7

    invoke-virtual {v7}, Lde/a;->x()I

    move-result v9

    sub-int/2addr v8, v9

    new-array v9, v8, [B

    invoke-virtual {v0, v9}, Ljava/io/DataInputStream;->read([B)I

    move-result v0

    if-ne v0, v8, :cond_153

    invoke-static {v9}, Lle/o;->d([B)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v8, Lle/o;

    invoke-direct {v8, v7, v0}, Lle/o;-><init>(Lde/a;Ljava/util/ArrayList;)V

    :goto_150
    move-object v7, v8

    goto/16 :goto_2d1

    :cond_153
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :pswitch_159
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v7

    invoke-static {v7}, Lle/u$b;->a(I)Lle/u$b;

    move-result-object v15

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v16

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v17

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    int-to-long v9, v7

    and-long v18, v9, v12

    new-instance v7, Ljava/util/Date;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v9

    int-to-long v9, v9

    and-long/2addr v9, v12

    const-wide/16 v20, 0x3e8

    mul-long v9, v9, v20

    invoke-direct {v7, v9, v10}, Ljava/util/Date;-><init>(J)V

    new-instance v9, Ljava/util/Date;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v10

    int-to-long v10, v10

    and-long/2addr v10, v12

    mul-long v10, v10, v20

    invoke-direct {v9, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v22

    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Lde/a;->x()I

    move-result v10

    sub-int/2addr v8, v10

    add-int/lit8 v8, v8, -0x12

    new-array v10, v8, [B

    invoke-virtual {v0, v10}, Ljava/io/DataInputStream;->read([B)I

    move-result v0

    if-ne v0, v8, :cond_1b1

    new-instance v14, Lle/s;

    move-object/from16 v20, v7

    move-object/from16 v21, v9

    move-object/from16 v24, v10

    invoke-direct/range {v14 .. v24}, Lle/s;-><init>(Lle/u$b;BBJLjava/util/Date;Ljava/util/Date;ILde/a;[B)V

    move-object v7, v14

    goto/16 :goto_2d1

    :cond_1b1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_1b7
    new-array v7, v8, [B

    invoke-virtual {v0, v7}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v0, Lle/y;

    invoke-direct {v0, v7}, Lle/y;-><init>([B)V

    goto/16 :goto_98

    :cond_1c3
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v7

    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v0

    new-instance v8, Lle/k;

    invoke-direct {v8, v7, v0}, Lle/k;-><init>(ILde/a;)V

    goto/16 :goto_150

    :cond_1d2
    invoke-static {v0, v8}, Lle/i;->c(Ljava/io/DataInputStream;I)Lle/i$a;

    move-result-object v0

    new-instance v7, Lle/d;

    iget v8, v0, Lle/i$a;->a:I

    iget-byte v9, v0, Lle/i$a;->b:B

    iget-byte v10, v0, Lle/i$a;->c:B

    iget-object v0, v0, Lle/i$a;->d:[B

    invoke-direct {v7, v9, v10, v8, v0}, Lle/i;-><init>(BBI[B)V

    goto/16 :goto_2d1

    :cond_1e5
    new-array v7, v8, [B

    invoke-virtual {v0, v7}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v0, Lle/p;

    invoke-direct {v0, v7}, Lle/p;-><init>([B)V

    goto/16 :goto_98

    :cond_1f1
    invoke-static {v0, v8}, Lle/i;->c(Ljava/io/DataInputStream;I)Lle/i$a;

    move-result-object v0

    new-instance v7, Lle/g;

    iget v8, v0, Lle/i$a;->a:I

    iget-byte v9, v0, Lle/i$a;->b:B

    iget-byte v10, v0, Lle/i$a;->c:B

    iget-object v0, v0, Lle/i$a;->d:[B

    invoke-direct {v7, v9, v10, v8, v0}, Lle/i;-><init>(BBI[B)V

    goto/16 :goto_2d1

    :cond_204
    if-nez v8, :cond_209

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_246

    :cond_209
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v10}, Ljava/util/ArrayList;-><init>(I)V

    :goto_20e
    if-lez v8, :cond_245

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v9

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v10

    new-array v12, v10, [B

    invoke-virtual {v0, v12}, Ljava/io/DataInputStream;->read([B)I

    sget-object v13, Lie/a$b;->d:Ljava/util/HashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lie/a$b;

    if-nez v13, :cond_22d

    sget-object v13, Lie/a$b;->b:Lie/a$b;

    :cond_22d
    invoke-virtual {v13}, Ljava/lang/Enum;->ordinal()I

    move-result v13

    if-eq v13, v11, :cond_239

    new-instance v13, Lie/d;

    invoke-direct {v13, v9, v12}, Lie/b;-><init>(I[B)V

    goto :goto_23e

    :cond_239
    new-instance v13, Lie/c;

    invoke-direct {v13, v12}, Lie/b;-><init>([B)V

    :goto_23e
    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x4

    sub-int/2addr v8, v10

    goto :goto_20e

    :cond_245
    move-object v0, v7

    :goto_246
    new-instance v7, Lle/q;

    invoke-direct {v7, v0}, Lle/q;-><init>(Ljava/util/List;)V

    goto/16 :goto_2d1

    :cond_24d
    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v0

    new-instance v7, Lle/e;

    invoke-direct {v7, v0}, Lle/t;-><init>(Lde/a;)V

    goto/16 :goto_2d1

    :cond_258
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v7

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v8

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v9

    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v0

    new-instance v10, Lle/w;

    invoke-direct {v10, v7, v8, v9, v0}, Lle/w;-><init>(IIILde/a;)V

    move-object v7, v10

    goto :goto_2d1

    :cond_26f
    new-array v7, v7, [B

    invoke-virtual {v0, v7}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v0, Lle/b;

    invoke-direct {v0, v7}, Lle/j;-><init>([B)V

    goto/16 :goto_98

    :cond_27b
    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v0

    new-instance v7, Lle/r;

    invoke-direct {v7, v0}, Lle/t;-><init>(Lde/a;)V

    goto :goto_2d1

    :cond_285
    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v9

    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v10

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    int-to-long v7, v7

    and-long/2addr v7, v12

    move-wide v11, v12

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v13

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v14

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v15

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    move-wide/from16 v16, v11

    int-to-long v11, v0

    and-long v16, v11, v16

    move-wide v11, v7

    new-instance v8, Lle/v;

    invoke-direct/range {v8 .. v17}, Lle/v;-><init>(Lde/a;Lde/a;JIIIJ)V

    goto/16 :goto_150

    :cond_2b1
    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v0

    new-instance v7, Lle/c;

    invoke-direct {v7, v0}, Lle/t;-><init>(Lde/a;)V

    goto :goto_2d1

    :cond_2bb
    invoke-static/range {p0 .. p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object v0

    new-instance v7, Lle/l;

    invoke-direct {v7, v0}, Lle/t;-><init>(Lde/a;)V

    goto :goto_2d1

    :cond_2c5
    new-array v7, v10, [B

    invoke-virtual {v0, v7}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v0, Lle/a;

    invoke-direct {v0, v7}, Lle/j;-><init>([B)V

    goto/16 :goto_98

    :goto_2d1
    new-instance v0, Lle/u;

    invoke-direct/range {v0 .. v7}, Lle/u;-><init>(Lde/a;Lle/u$b;Lle/u$a;IJLle/h;)V

    return-object v0

    nop

    :pswitch_data_2d8
    .packed-switch 0x2e
        :pswitch_159
        :pswitch_134
        :pswitch_11b
    .end packed-switch

    :pswitch_data_2e2
    .packed-switch 0x32
        :pswitch_c8
        :pswitch_a1
        :pswitch_7b
    .end packed-switch
.end method


# virtual methods
.method public final a(Ljava/lang/Class;)Lle/u;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Lle/h;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lle/u<",
            "TE;>;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lle/u;->c(Ljava/lang/Class;)Lle/u;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "The instance "

    const-string v3, " can not be cast to a Record with"

    invoke-static {v2, v1, v3, p1}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c(Ljava/lang/Class;)Lle/u;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Lle/h;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lle/u<",
            "TE;>;"
        }
    .end annotation

    iget-object v0, p0, Lle/u;->b:Lle/u$b;

    iget-object v0, v0, Lle/u$b;->b:Ljava/lang/Class;

    if-ne v0, p1, :cond_7

    return-object p0

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method public final d(Lce/b;)Z
    .registers 4

    iget-object v0, p1, Lce/b;->b:Lle/u$b;

    iget-object v1, p0, Lle/u;->b:Lle/u$b;

    if-eq v0, v1, :cond_a

    sget-object v1, Lle/u$b;->n:Lle/u$b;

    if-ne v0, v1, :cond_20

    :cond_a
    iget-object v0, p1, Lce/b;->c:Lle/u$a;

    iget-object v1, p0, Lle/u;->c:Lle/u$a;

    if-eq v0, v1, :cond_14

    sget-object v1, Lle/u$a;->d:Lle/u$a;

    if-ne v0, v1, :cond_20

    :cond_14
    iget-object p1, p1, Lce/b;->a:Lde/a;

    iget-object v0, p0, Lle/u;->a:Lde/a;

    invoke-virtual {p1, v0}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    const/4 p1, 0x1

    return p1

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    instance-of v0, p1, Lle/u;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x1

    if-ne p1, p0, :cond_a

    return v0

    :cond_a
    check-cast p1, Lle/u;

    iget-object v2, p0, Lle/u;->a:Lde/a;

    iget-object v3, p1, Lle/u;->a:Lde/a;

    invoke-virtual {v2, v3}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    return v1

    :cond_17
    iget-object v2, p0, Lle/u;->b:Lle/u$b;

    iget-object v3, p1, Lle/u;->b:Lle/u$b;

    if-eq v2, v3, :cond_1e

    return v1

    :cond_1e
    iget-object v2, p0, Lle/u;->c:Lle/u$a;

    iget-object v3, p1, Lle/u;->c:Lle/u$a;

    if-eq v2, v3, :cond_25

    return v1

    :cond_25
    iget-object v2, p0, Lle/u;->f:Lle/h;

    iget-object p1, p1, Lle/u;->f:Lle/h;

    invoke-virtual {v2, p1}, Lle/h;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_30

    return v1

    :cond_30
    return v0
.end method

.method public final f()[B
    .registers 3

    iget-object v0, p0, Lle/u;->g:[B

    if-nez v0, :cond_30

    iget-object v0, p0, Lle/u;->a:Lde/a;

    invoke-virtual {v0}, Lde/a;->x()I

    move-result v0

    add-int/lit8 v0, v0, 0xa

    iget-object v1, p0, Lle/u;->f:Lle/h;

    invoke-virtual {v1}, Lle/h;->b()V

    iget-object v1, v1, Lle/h;->a:[B

    array-length v1, v1

    add-int/2addr v1, v0

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_1f
    invoke-virtual {p0, v1}, Lle/u;->g(Ljava/io/DataOutputStream;)V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_29

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lle/u;->g:[B

    goto :goto_30

    :catch_29
    move-exception v0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1

    :cond_30
    :goto_30
    iget-object v0, p0, Lle/u;->g:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public final g(Ljava/io/DataOutputStream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lle/u;->f:Lle/h;

    if-eqz v0, :cond_32

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iget-object p1, p0, Lle/u;->a:Lde/a;

    invoke-virtual {p1, v1}, Lde/a;->z(Ljava/io/DataOutputStream;)V

    iget-object p1, p0, Lle/u;->b:Lle/u$b;

    iget p1, p1, Lle/u$b;->a:I

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget p1, p0, Lle/u;->d:I

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget-wide v2, p0, Lle/u;->e:J

    long-to-int p1, v2

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-virtual {v0}, Lle/h;->b()V

    iget-object p1, v0, Lle/h;->a:[B

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    invoke-virtual {v0}, Lle/h;->b()V

    iget-object p1, v0, Lle/h;->a:[B

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    return-void

    :cond_32
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Empty Record has no byte representation"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lle/u;->h:Ljava/lang/Integer;

    if-nez v0, :cond_2d

    iget-object v0, p0, Lle/u;->a:Lde/a;

    invoke-virtual {v0}, Lde/a;->hashCode()I

    move-result v0

    add-int/lit8 v0, v0, 0x25

    mul-int/lit8 v0, v0, 0x25

    iget-object v1, p0, Lle/u;->b:Lle/u$b;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x25

    iget-object v0, p0, Lle/u;->c:Lle/u$a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x25

    iget-object v1, p0, Lle/u;->f:Lle/h;

    invoke-virtual {v1}, Lle/h;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lle/u;->h:Ljava/lang/Integer;

    :cond_2d
    iget-object v0, p0, Lle/u;->h:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 8

    iget-object v0, p0, Lle/u;->a:Lde/a;

    iget-object v0, v0, Lde/a;->b:Ljava/lang/String;

    iget-object v1, p0, Lle/u;->c:Lle/u$a;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lle/u;->b:Lle/u$b;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lle/u;->f:Lle/h;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".\t"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lle/u;->e:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "\t"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4, v1, v0, v2, v0}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class le.u.a (le.u$a)
.class public final enum Lle/u$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lle/u$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lle/u$a;

.field public static final enum c:Lle/u$a;

.field public static final enum d:Lle/u$a;

.field public static final e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lle/u$a;",
            ">;"
        }
    .end annotation
.end field

.field public static final synthetic f:[Lle/u$a;


# instance fields
.field public final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 12

    new-instance v0, Lle/u$a;

    const-string v1, "IN"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lle/u$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lle/u$a;->b:Lle/u$a;

    new-instance v1, Lle/u$a;

    const-string v4, "CH"

    const/4 v5, 0x3

    invoke-direct {v1, v4, v3, v5}, Lle/u$a;-><init>(Ljava/lang/String;II)V

    new-instance v4, Lle/u$a;

    const-string v6, "HS"

    const/4 v7, 0x2

    const/4 v8, 0x4

    invoke-direct {v4, v6, v7, v8}, Lle/u$a;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lle/u$a;

    const-string v9, "NONE"

    const/16 v10, 0xfe

    invoke-direct {v6, v9, v5, v10}, Lle/u$a;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lle/u$a;->c:Lle/u$a;

    new-instance v9, Lle/u$a;

    const-string v10, "ANY"

    const/16 v11, 0xff

    invoke-direct {v9, v10, v8, v11}, Lle/u$a;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lle/u$a;->d:Lle/u$a;

    const/4 v10, 0x5

    new-array v10, v10, [Lle/u$a;

    aput-object v0, v10, v2

    aput-object v1, v10, v3

    aput-object v4, v10, v7

    aput-object v6, v10, v5

    aput-object v9, v10, v8

    sput-object v10, Lle/u$a;->f:[Lle/u$a;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lle/u$a;->e:Ljava/util/HashMap;

    invoke-static {}, Lle/u$a;->values()[Lle/u$a;

    move-result-object v0

    array-length v1, v0

    :goto_4d
    if-ge v2, v1, :cond_5f

    aget-object v3, v0, v2

    sget-object v4, Lle/u$a;->e:Ljava/util/HashMap;

    iget v5, v3, Lle/u$a;->a:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4d

    :cond_5f
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lle/u$a;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lle/u$a;
    .registers 2

    const-class v0, Lle/u$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lle/u$a;

    return-object p0
.end method

.method public static values()[Lle/u$a;
    .registers 1

    sget-object v0, Lle/u$a;->f:[Lle/u$a;

    invoke-virtual {v0}, [Lle/u$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lle/u$a;

    return-object v0
.end method

###### Class le.u.b (le.u$b)
.class public final enum Lle/u$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lle/u$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum c:Lle/u$b;

.field public static final enum d:Lle/u$b;

.field public static final enum e:Lle/u$b;

.field public static final enum f:Lle/u$b;

.field public static final enum g:Lle/u$b;

.field public static final enum h:Lle/u$b;

.field public static final enum i:Lle/u$b;

.field public static final enum j:Lle/u$b;

.field public static final enum k:Lle/u$b;

.field public static final enum l:Lle/u$b;

.field public static final enum m:Lle/u$b;

.field public static final enum n:Lle/u$b;

.field public static final o:Ljava/util/HashMap;

.field public static final p:Ljava/util/HashMap;

.field public static final synthetic q:[Lle/u$b;


# instance fields
.field public final a:I

.field public final b:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 109

    new-instance v0, Lle/u$b;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v0, Lle/u$b;->c:Lle/u$b;

    new-instance v1, Lle/u$b;

    const-class v3, Lle/a;

    const-string v5, "A"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v6, v3}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v1, Lle/u$b;->d:Lle/u$b;

    new-instance v3, Lle/u$b;

    const-class v5, Lle/l;

    const-string v7, "NS"

    const/4 v8, 0x2

    invoke-direct {v3, v7, v8, v8, v5}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v3, Lle/u$b;->e:Lle/u$b;

    new-instance v5, Lle/u$b;

    const-string v7, "MD"

    const/4 v9, 0x3

    invoke-direct {v5, v7, v9, v9, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v7, Lle/u$b;

    const-string v10, "MF"

    const/4 v11, 0x4

    invoke-direct {v7, v10, v11, v11, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v10, Lle/u$b;

    const/4 v11, 0x5

    const-class v12, Lle/c;

    const-string v13, "CNAME"

    invoke-direct {v10, v13, v11, v11, v12}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v10, Lle/u$b;->f:Lle/u$b;

    new-instance v11, Lle/u$b;

    const/4 v12, 0x6

    const-class v13, Lle/v;

    const-string v14, "SOA"

    invoke-direct {v11, v14, v12, v12, v13}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v11, Lle/u$b;->g:Lle/u$b;

    new-instance v12, Lle/u$b;

    const-string v13, "MB"

    const/4 v14, 0x7

    invoke-direct {v12, v13, v14, v14, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v13, Lle/u$b;

    const-string v14, "MG"

    const/16 v15, 0x8

    invoke-direct {v13, v14, v15, v15, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v14, Lle/u$b;

    const-string v15, "MR"

    const/16 v16, 0x0

    const/16 v2, 0x9

    invoke-direct {v14, v15, v2, v2, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-string v15, "NULL"

    const/16 v17, 0x1

    const/16 v6, 0xa

    invoke-direct {v2, v15, v6, v6, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v6, Lle/u$b;

    const-string v15, "WKS"

    const/16 v18, 0x2

    const/16 v8, 0xb

    invoke-direct {v6, v15, v8, v8, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v8, Lle/u$b;

    const/16 v15, 0xc

    const/16 v19, 0x3

    const-class v9, Lle/r;

    const-string v4, "PTR"

    invoke-direct {v8, v4, v15, v15, v9}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v4, Lle/u$b;

    const-string v9, "HINFO"

    const/16 v15, 0xd

    move-object/from16 v21, v0

    const/4 v0, 0x0

    invoke-direct {v4, v9, v15, v15, v0}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v9, Lle/u$b;

    const-string v15, "MINFO"

    move-object/from16 v22, v1

    const/16 v1, 0xe

    invoke-direct {v9, v15, v1, v1, v0}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v1, 0xf

    const-class v15, Lle/k;

    move-object/from16 v23, v2

    const-string v2, "MX"

    invoke-direct {v0, v2, v1, v1, v15}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x10

    const-class v15, Lle/y;

    move-object/from16 v24, v0

    const-string v0, "TXT"

    invoke-direct {v1, v0, v2, v2, v15}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v2, "RP"

    const/16 v15, 0x11

    move-object/from16 v25, v1

    const/4 v1, 0x0

    invoke-direct {v0, v2, v15, v15, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-string v15, "AFSDB"

    move-object/from16 v26, v0

    const/16 v0, 0x12

    invoke-direct {v2, v15, v0, v0, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v15, "X25"

    move-object/from16 v27, v2

    const/16 v2, 0x13

    invoke-direct {v0, v15, v2, v2, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-string v15, "ISDN"

    move-object/from16 v28, v0

    const/16 v0, 0x14

    invoke-direct {v2, v15, v0, v0, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v15, "RT"

    move-object/from16 v29, v2

    const/16 v2, 0x15

    invoke-direct {v0, v15, v2, v2, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-string v15, "NSAP"

    move-object/from16 v30, v0

    const/16 v0, 0x16

    invoke-direct {v2, v15, v0, v0, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v15, "NSAP_PTR"

    move-object/from16 v31, v2

    const/16 v2, 0x17

    invoke-direct {v0, v15, v2, v2, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-string v15, "SIG"

    move-object/from16 v32, v0

    const/16 v0, 0x18

    invoke-direct {v2, v15, v0, v0, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v15, "KEY"

    move-object/from16 v33, v2

    const/16 v2, 0x19

    invoke-direct {v0, v15, v2, v2, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-string v15, "PX"

    move-object/from16 v34, v0

    const/16 v0, 0x1a

    invoke-direct {v2, v15, v0, v0, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v15, "GPOS"

    move-object/from16 v35, v2

    const/16 v2, 0x1b

    invoke-direct {v0, v15, v2, v2, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const/16 v15, 0x1c

    const-class v1, Lle/b;

    move-object/from16 v36, v0

    const-string v0, "AAAA"

    invoke-direct {v2, v0, v15, v15, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v2, Lle/u$b;->h:Lle/u$b;

    new-instance v0, Lle/u$b;

    const-string v1, "LOC"

    const/16 v15, 0x1d

    move-object/from16 v37, v2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v15, v15, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v15, "NXT"

    move-object/from16 v38, v0

    const/16 v0, 0x1e

    invoke-direct {v1, v15, v0, v0, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v15, "EID"

    move-object/from16 v39, v1

    const/16 v1, 0x1f

    invoke-direct {v0, v15, v1, v1, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v15, "NIMLOC"

    move-object/from16 v40, v0

    const/16 v0, 0x20

    invoke-direct {v1, v15, v0, v0, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v15, 0x21

    const-class v2, Lle/w;

    move-object/from16 v41, v1

    const-string v1, "SRV"

    invoke-direct {v0, v1, v15, v15, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v2, "ATMA"

    const/16 v15, 0x22

    move-object/from16 v42, v0

    const/4 v0, 0x0

    invoke-direct {v1, v2, v15, v15, v0}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-string v15, "NAPTR"

    move-object/from16 v43, v1

    const/16 v1, 0x23

    invoke-direct {v2, v15, v1, v1, v0}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v15, "KX"

    move-object/from16 v44, v2

    const/16 v2, 0x24

    invoke-direct {v1, v15, v2, v2, v0}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-string v15, "CERT"

    move-object/from16 v45, v1

    const/16 v1, 0x25

    invoke-direct {v2, v15, v1, v1, v0}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v15, "A6"

    move-object/from16 v46, v2

    const/16 v2, 0x26

    invoke-direct {v1, v15, v2, v2, v0}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const/16 v15, 0x27

    const-class v0, Lle/e;

    move-object/from16 v47, v1

    const-string v1, "DNAME"

    invoke-direct {v2, v1, v15, v15, v0}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v1, "SINK"

    const/16 v15, 0x28

    move-object/from16 v48, v2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v15, v15, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v15, 0x29

    const-class v2, Lle/q;

    move-object/from16 v49, v0

    const-string v0, "OPT"

    invoke-direct {v1, v0, v15, v15, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v1, Lle/u$b;->i:Lle/u$b;

    new-instance v0, Lle/u$b;

    const-string v2, "APL"

    const/16 v15, 0x2a

    move-object/from16 v50, v1

    const/4 v1, 0x0

    invoke-direct {v0, v2, v15, v15, v1}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-class v15, Lle/g;

    const-string v1, "DS"

    move-object/from16 v51, v0

    const/16 v0, 0x2b

    invoke-direct {v2, v1, v0, v0, v15}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v2, Lle/u$b;->j:Lle/u$b;

    new-instance v1, Lle/u$b;

    const-string v15, "SSHFP"

    const/16 v52, 0x2b

    const/16 v0, 0x2c

    move-object/from16 v53, v2

    const/4 v2, 0x0

    invoke-direct {v1, v15, v0, v0, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v15, Lle/u$b;

    const/16 v54, 0x2c

    const-string v0, "IPSECKEY"

    move-object/from16 v55, v1

    const/16 v1, 0x2d

    invoke-direct {v15, v0, v1, v1, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-class v2, Lle/s;

    const/16 v56, 0x2d

    const-string v1, "RRSIG"

    move-object/from16 v57, v3

    const/16 v3, 0x2e

    invoke-direct {v0, v1, v3, v3, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v0, Lle/u$b;->k:Lle/u$b;

    new-instance v1, Lle/u$b;

    const-class v2, Lle/o;

    const/16 v58, 0x2e

    const-string v3, "NSEC"

    move-object/from16 v59, v0

    const/16 v0, 0x2f

    invoke-direct {v1, v3, v0, v0, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-class v3, Lle/f;

    const/16 v60, 0x2f

    const-string v0, "DNSKEY"

    move-object/from16 v61, v1

    const/16 v1, 0x30

    invoke-direct {v2, v0, v1, v1, v3}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v2, Lle/u$b;->l:Lle/u$b;

    new-instance v0, Lle/u$b;

    const-string v3, "DHCID"

    const/16 v62, 0x30

    const/16 v1, 0x31

    move-object/from16 v63, v2

    const/4 v2, 0x0

    invoke-direct {v0, v3, v1, v1, v2}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-class v3, Lle/m;

    const/16 v64, 0x31

    const-string v1, "NSEC3"

    move-object/from16 v65, v0

    const/16 v0, 0x32

    invoke-direct {v2, v1, v0, v0, v3}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v2, Lle/u$b;->m:Lle/u$b;

    new-instance v1, Lle/u$b;

    const-class v3, Lle/n;

    const/16 v66, 0x32

    const-string v0, "NSEC3PARAM"

    move-object/from16 v67, v2

    const/16 v2, 0x33

    invoke-direct {v1, v0, v2, v2, v3}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-class v3, Lle/x;

    const/16 v68, 0x33

    const-string v2, "TLSA"

    move-object/from16 v69, v1

    const/16 v1, 0x34

    invoke-direct {v0, v2, v1, v1, v3}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v2, Lle/u$b;

    const-string v3, "HIP"

    const/16 v70, 0x34

    const/16 v1, 0x35

    move-object/from16 v71, v0

    const/16 v0, 0x37

    move-object/from16 v72, v4

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v0, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v3, "NINFO"

    const/16 v0, 0x36

    move-object/from16 v73, v2

    const/16 v2, 0x38

    invoke-direct {v1, v3, v0, v2, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v3, "RKEY"

    const/16 v2, 0x39

    move-object/from16 v75, v1

    const/16 v1, 0x37

    invoke-direct {v0, v3, v1, v2, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v3, "TALINK"

    const/16 v2, 0x3a

    move-object/from16 v77, v0

    const/16 v0, 0x38

    invoke-direct {v1, v3, v0, v2, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v3, "CDS"

    const/16 v2, 0x3b

    move-object/from16 v79, v1

    const/16 v1, 0x39

    invoke-direct {v0, v3, v1, v2, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v3, "CDNSKEY"

    const/16 v2, 0x3c

    move-object/from16 v81, v0

    const/16 v0, 0x3a

    invoke-direct {v1, v3, v0, v2, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-class v3, Lle/p;

    const-string v2, "OPENPGPKEY"

    const/16 v4, 0x3d

    move-object/from16 v84, v1

    const/16 v1, 0x3b

    invoke-direct {v0, v2, v1, v4, v3}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v2, "CSYNC"

    const/16 v3, 0x3e

    move-object/from16 v83, v0

    const/16 v0, 0x3c

    const/4 v4, 0x0

    invoke-direct {v1, v2, v0, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const-string v2, "SPF"

    const/16 v3, 0x63

    move-object/from16 v87, v1

    const/16 v1, 0x3d

    invoke-direct {v0, v2, v1, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const-string v2, "UINFO"

    const/16 v3, 0x64

    move-object/from16 v88, v0

    const/16 v0, 0x3e

    invoke-direct {v1, v2, v0, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v2, 0x3f

    const/16 v3, 0x65

    move-object/from16 v89, v1

    const-string v1, "UID"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x40

    const/16 v3, 0x66

    move-object/from16 v90, v0

    const-string v0, "GID"

    invoke-direct {v1, v0, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v2, 0x41

    const/16 v3, 0x67

    move-object/from16 v91, v1

    const-string v1, "UNSPEC"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x42

    const/16 v3, 0x68

    move-object/from16 v92, v0

    const-string v0, "NID"

    invoke-direct {v1, v0, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v2, 0x43

    const/16 v3, 0x69

    move-object/from16 v93, v1

    const-string v1, "L32"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x44

    const/16 v3, 0x6a

    move-object/from16 v94, v0

    const-string v0, "L64"

    invoke-direct {v1, v0, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v2, 0x45

    const/16 v3, 0x6b

    move-object/from16 v95, v1

    const-string v1, "LP"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x46

    const/16 v3, 0x6c

    move-object/from16 v96, v0

    const-string v0, "EUI48"

    invoke-direct {v1, v0, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v2, 0x47

    const/16 v3, 0x6d

    move-object/from16 v97, v1

    const-string v1, "EUI64"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x48

    const/16 v3, 0xf9

    move-object/from16 v98, v0

    const-string v0, "TKEY"

    invoke-direct {v1, v0, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v2, 0x49

    const/16 v3, 0xfa

    move-object/from16 v99, v1

    const-string v1, "TSIG"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x4a

    const/16 v3, 0xfb

    move-object/from16 v100, v0

    const-string v0, "IXFR"

    invoke-direct {v1, v0, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v2, 0x4b

    const/16 v3, 0xfc

    move-object/from16 v101, v1

    const-string v1, "AXFR"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x4c

    const/16 v3, 0xfd

    move-object/from16 v102, v0

    const-string v0, "MAILB"

    invoke-direct {v1, v0, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v2, 0x4d

    const/16 v3, 0xfe

    move-object/from16 v103, v1

    const-string v1, "MAILA"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x4e

    const/16 v3, 0xff

    move-object/from16 v104, v0

    const-string v0, "ANY"

    invoke-direct {v1, v0, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v1, Lle/u$b;->n:Lle/u$b;

    new-instance v0, Lle/u$b;

    const/16 v2, 0x4f

    const/16 v3, 0x100

    move-object/from16 v105, v1

    const-string v1, "URI"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const/16 v2, 0x50

    const/16 v3, 0x101

    move-object/from16 v106, v0

    const-string v0, "CAA"

    invoke-direct {v1, v0, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v0, Lle/u$b;

    const/16 v2, 0x51

    const v3, 0x8000

    move-object/from16 v107, v1

    const-string v1, "TA"

    invoke-direct {v0, v1, v2, v3, v4}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    new-instance v1, Lle/u$b;

    const v2, 0x8001

    const-class v3, Lle/d;

    const-string v4, "DLV"

    move-object/from16 v108, v0

    const/16 v0, 0x52

    invoke-direct {v1, v4, v0, v2, v3}, Lle/u$b;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    const/16 v0, 0x53

    new-array v0, v0, [Lle/u$b;

    aput-object v21, v0, v16

    aput-object v22, v0, v17

    aput-object v57, v0, v18

    aput-object v5, v0, v19

    const/4 v2, 0x4

    aput-object v7, v0, v2

    const/4 v2, 0x5

    aput-object v10, v0, v2

    const/4 v2, 0x6

    aput-object v11, v0, v2

    const/4 v2, 0x7

    aput-object v12, v0, v2

    const/16 v2, 0x8

    aput-object v13, v0, v2

    const/16 v2, 0x9

    aput-object v14, v0, v2

    const/16 v2, 0xa

    aput-object v23, v0, v2

    const/16 v2, 0xb

    aput-object v6, v0, v2

    const/16 v2, 0xc

    aput-object v8, v0, v2

    const/16 v2, 0xd

    aput-object v72, v0, v2

    const/16 v2, 0xe

    aput-object v9, v0, v2

    const/16 v2, 0xf

    aput-object v24, v0, v2

    const/16 v2, 0x10

    aput-object v25, v0, v2

    const/16 v2, 0x11

    aput-object v26, v0, v2

    const/16 v2, 0x12

    aput-object v27, v0, v2

    const/16 v2, 0x13

    aput-object v28, v0, v2

    const/16 v2, 0x14

    aput-object v29, v0, v2

    const/16 v2, 0x15

    aput-object v30, v0, v2

    const/16 v2, 0x16

    aput-object v31, v0, v2

    const/16 v2, 0x17

    aput-object v32, v0, v2

    const/16 v2, 0x18

    aput-object v33, v0, v2

    const/16 v2, 0x19

    aput-object v34, v0, v2

    const/16 v2, 0x1a

    aput-object v35, v0, v2

    const/16 v2, 0x1b

    aput-object v36, v0, v2

    const/16 v2, 0x1c

    aput-object v37, v0, v2

    const/16 v2, 0x1d

    aput-object v38, v0, v2

    const/16 v2, 0x1e

    aput-object v39, v0, v2

    const/16 v2, 0x1f

    aput-object v40, v0, v2

    const/16 v2, 0x20

    aput-object v41, v0, v2

    const/16 v2, 0x21

    aput-object v42, v0, v2

    const/16 v2, 0x22

    aput-object v43, v0, v2

    const/16 v2, 0x23

    aput-object v44, v0, v2

    const/16 v2, 0x24

    aput-object v45, v0, v2

    const/16 v2, 0x25

    aput-object v46, v0, v2

    const/16 v2, 0x26

    aput-object v47, v0, v2

    const/16 v2, 0x27

    aput-object v48, v0, v2

    const/16 v2, 0x28

    aput-object v49, v0, v2

    const/16 v2, 0x29

    aput-object v50, v0, v2

    const/16 v2, 0x2a

    aput-object v51, v0, v2

    aput-object v53, v0, v52

    aput-object v55, v0, v54

    aput-object v15, v0, v56

    aput-object v59, v0, v58

    aput-object v61, v0, v60

    aput-object v63, v0, v62

    aput-object v65, v0, v64

    aput-object v67, v0, v66

    aput-object v69, v0, v68

    aput-object v71, v0, v70

    const/16 v2, 0x35

    aput-object v73, v0, v2

    const/16 v2, 0x36

    aput-object v75, v0, v2

    const/16 v20, 0x37

    aput-object v77, v0, v20

    const/16 v74, 0x38

    aput-object v79, v0, v74

    const/16 v76, 0x39

    aput-object v81, v0, v76

    const/16 v78, 0x3a

    aput-object v84, v0, v78

    const/16 v80, 0x3b

    aput-object v83, v0, v80

    const/16 v82, 0x3c

    aput-object v87, v0, v82

    const/16 v85, 0x3d

    aput-object v88, v0, v85

    const/16 v86, 0x3e

    aput-object v89, v0, v86

    const/16 v2, 0x3f

    aput-object v90, v0, v2

    const/16 v2, 0x40

    aput-object v91, v0, v2

    const/16 v2, 0x41

    aput-object v92, v0, v2

    const/16 v2, 0x42

    aput-object v93, v0, v2

    const/16 v2, 0x43

    aput-object v94, v0, v2

    const/16 v2, 0x44

    aput-object v95, v0, v2

    const/16 v2, 0x45

    aput-object v96, v0, v2

    const/16 v2, 0x46

    aput-object v97, v0, v2

    const/16 v2, 0x47

    aput-object v98, v0, v2

    const/16 v2, 0x48

    aput-object v99, v0, v2

    const/16 v2, 0x49

    aput-object v100, v0, v2

    const/16 v2, 0x4a

    aput-object v101, v0, v2

    const/16 v2, 0x4b

    aput-object v102, v0, v2

    const/16 v2, 0x4c

    aput-object v103, v0, v2

    const/16 v2, 0x4d

    aput-object v104, v0, v2

    const/16 v2, 0x4e

    aput-object v105, v0, v2

    const/16 v2, 0x4f

    aput-object v106, v0, v2

    const/16 v2, 0x50

    aput-object v107, v0, v2

    const/16 v2, 0x51

    aput-object v108, v0, v2

    const/16 v2, 0x52

    aput-object v1, v0, v2

    sput-object v0, Lle/u$b;->q:[Lle/u$b;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lle/u$b;->o:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lle/u$b;->p:Ljava/util/HashMap;

    invoke-static {}, Lle/u$b;->values()[Lle/u$b;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_55d
    if-ge v2, v1, :cond_578

    aget-object v3, v0, v2

    sget-object v4, Lle/u$b;->o:Ljava/util/HashMap;

    iget v5, v3, Lle/u$b;->a:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, v3, Lle/u$b;->b:Ljava/lang/Class;

    if-eqz v4, :cond_575

    sget-object v5, Lle/u$b;->p:Ljava/util/HashMap;

    invoke-virtual {v5, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_575
    add-int/lit8 v2, v2, 0x1

    goto :goto_55d

    :cond_578
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;IILjava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<D:",
            "Lle/h;",
            ">(I",
            "Ljava/lang/Class<",
            "TD;>;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lle/u$b;->a:I

    iput-object p4, p0, Lle/u$b;->b:Ljava/lang/Class;

    return-void
.end method

.method public static a(I)Lle/u$b;
    .registers 2

    sget-object v0, Lle/u$b;->o:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lle/u$b;

    if-nez p0, :cond_10

    sget-object p0, Lle/u$b;->c:Lle/u$b;

    :cond_10
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lle/u$b;
    .registers 2

    const-class v0, Lle/u$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lle/u$b;

    return-object p0
.end method

.method public static values()[Lle/u$b;
    .registers 1

    sget-object v0, Lle/u$b;->q:[Lle/u$b;

    invoke-virtual {v0}, [Lle/u$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lle/u$b;

    return-object v0
.end method
