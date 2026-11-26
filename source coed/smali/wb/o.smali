###### Class wb.o (wb.o)
.class public final Lwb/o;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lwb/m;)V
    .registers 4

    iget v0, p0, Lwb/m;->x:I

    if-nez v0, :cond_12

    :try_start_4
    iget-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-static {p0, v0}, Lwb/o;->m(Lwb/m;Ljava/nio/MappedByteBuffer;)V

    iget-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-static {p0, v0}, Lwb/o;->m(Lwb/m;Ljava/nio/MappedByteBuffer;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_e} :catch_f

    goto :goto_12

    :catch_f
    invoke-static {p0}, Lwb/o;->q(Lwb/m;)V

    :cond_12
    :goto_12
    invoke-static {p0}, Lwb/o;->n(Lwb/m;)V

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lwb/m;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lwb/m;->b:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lwb/s;->b(Ljava/io/File;)V

    return-void
.end method

.method public static b(Lwb/m;Ljava/nio/MappedByteBuffer;Ljava/nio/MappedByteBuffer;I)V
    .registers 6

    invoke-virtual {p1}, Ljava/nio/Buffer;->capacity()I

    move-result v0

    invoke-virtual {p2}, Ljava/nio/Buffer;->capacity()I

    move-result v1

    if-eq v0, v1, :cond_39

    iget-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    if-ne p2, v0, :cond_11

    iget-object v0, p0, Lwb/m;->t:Ljava/nio/channels/FileChannel;

    goto :goto_13

    :cond_11
    iget-object v0, p0, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    :goto_13
    invoke-virtual {p1}, Ljava/nio/Buffer;->capacity()I

    move-result v1

    invoke-static {v0, v1}, Lwb/o;->l(Ljava/nio/channels/FileChannel;I)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    if-nez v0, :cond_2f

    new-instance p1, Ljava/lang/Exception;

    const-string p2, "map failed"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string p2, "FastKV"

    iget-object p3, p0, Lwb/m;->b:Ljava/lang/String;

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {p0}, Lwb/o;->q(Lwb/m;)V

    return-void

    :cond_2f
    iget-object v1, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    if-ne p2, v1, :cond_36

    iput-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    goto :goto_38

    :cond_36
    iput-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    :goto_38
    move-object p2, v0

    :cond_39
    invoke-virtual {p1}, Ljava/nio/MappedByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-virtual {p2}, Ljava/nio/MappedByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-virtual {p1, p3}, Ljava/nio/MappedByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/Buffer;->capacity()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/nio/MappedByteBuffer;->limit(I)Ljava/nio/Buffer;

    return-void
.end method

.method public static c(Lwb/m;)V
    .registers 5

    iget-object v0, p0, Lwb/m;->b:Ljava/lang/String;

    iget-object p0, p0, Lwb/m;->a:Ljava/lang/String;

    :try_start_4
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".kvc"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lwb/s;->b(Ljava/io/File;)V

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lwb/s;->b(Ljava/io/File;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_36} :catch_37

    return-void

    :catch_37
    move-exception p0

    const-string v1, "FastKV"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static d(Lwb/m;Lwb/a;Lxb/a;)[B
    .registers 6

    iget-object v0, p0, Lwb/m;->b:Ljava/lang/String;

    iget-object p1, p1, Lwb/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    :try_start_6
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lwb/m;->a:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lwb/s;->d(Ljava/io/File;)[B

    move-result-object p0

    if-eqz p0, :cond_31

    if-eqz p2, :cond_2b

    invoke-interface {p2, p0}, Lxb/a;->d([B)[B

    move-result-object p0
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_28} :catch_29

    return-object p0

    :catch_29
    move-exception p0

    goto :goto_2c

    :cond_2b
    return-object p0

    :goto_2c
    const-string p1, "FastKV"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_31
    const/4 p0, 0x0

    return-object p0
.end method

.method public static e(II)I
    .registers 3

    const/high16 v0, 0x10000000

    if-ge p1, v0, :cond_f

    sget v0, Lwb/m;->B:I

    if-gt p1, v0, :cond_9

    return v0

    :cond_9
    :goto_9
    if-ge p0, p1, :cond_e

    shl-int/lit8 p0, p0, 0x1

    goto :goto_9

    :cond_e
    return p0

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "data size out of limit"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static f(Lwb/m;Lwb/h;Lxb/a;)Ljava/lang/Object;
    .registers 10

    iget-object v0, p0, Lwb/m;->b:Ljava/lang/String;

    const-string v1, "FastKV"

    const-string v2, "No encoder for tag:"

    iget-object v3, p1, Lwb/j;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    :try_start_a
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lwb/m;->a:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v4}, Lwb/s;->d(Ljava/io/File;)[B

    move-result-object v3

    if-eqz v3, :cond_5c

    if-eqz p2, :cond_2f

    invoke-interface {p2, v3}, Lxb/a;->d([B)[B

    move-result-object v3

    goto :goto_2f

    :catch_2d
    move-exception p0

    goto :goto_67

    :cond_2f
    :goto_2f
    const/4 p2, 0x0

    aget-byte p2, v3, p2

    and-int/lit16 p2, p2, 0xff

    iget-object v4, p0, Lwb/m;->i:Lwb/l;

    const/4 v5, 0x1

    invoke-virtual {v4, v5, v3, p2}, Lwb/l;->a(I[BI)Ljava/lang/String;

    move-result-object v4

    iget-object p0, p0, Lwb/m;->c:Ljava/util/HashMap;

    invoke-virtual {p0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lxb/b;

    if-eqz p0, :cond_4f

    iput-object p0, p1, Lwb/h;->f:Lxb/b;

    add-int/2addr p2, v5

    array-length p1, v3

    sub-int/2addr p1, p2

    invoke-interface {p0, p2, v3, p1}, Lxb/b;->a(I[BI)Ljava/util/LinkedHashSet;

    move-result-object p0

    return-object p0

    :cond_4f
    new-instance p0, Ljava/lang/Exception;

    invoke-virtual {v2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_6a

    :cond_5c
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "Read object data failed"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_66} :catch_2d

    goto :goto_6a

    :goto_67
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_6a
    const/4 p0, 0x0

    return-object p0
.end method

.method public static g(Lwb/m;Lwb/i;Lxb/a;)Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lwb/m;->b:Ljava/lang/String;

    iget-object p1, p1, Lwb/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    const/4 v1, 0x0

    :try_start_7
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lwb/m;->a:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lwb/s;->d(Ljava/io/File;)[B

    move-result-object p0

    if-eqz p0, :cond_34

    if-eqz p2, :cond_2c

    invoke-interface {p2, p0}, Lxb/a;->d([B)[B

    move-result-object p0

    goto :goto_2c

    :catch_2a
    move-exception p0

    goto :goto_35

    :cond_2c
    :goto_2c
    new-instance p1, Ljava/lang/String;

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, p2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_33} :catch_2a

    return-object p1

    :cond_34
    return-object v1

    :goto_35
    const-string p1, "FastKV"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method public static h(Lwb/m;)V
    .registers 21

    move-object/from16 v1, p0

    const-string v0, "rw"

    const-string v2, "FastKV"

    new-instance v3, Ljava/io/File;

    iget-object v4, v1, Lwb/m;->a:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v1, Lwb/m;->b:Ljava/lang/String;

    const-string v7, ".kva"

    invoke-static {v5, v6, v7}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    const-string v7, ".kvb"

    invoke-static {v6, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v4, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_25
    invoke-static {v3}, Lwb/s;->e(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_b3

    invoke-static {v5}, Lwb/s;->e(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_33

    goto/16 :goto_b3

    :cond_33
    new-instance v4, Ljava/io/RandomAccessFile;

    invoke-direct {v4, v3, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v7, Ljava/io/RandomAccessFile;

    invoke-direct {v7, v5, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v8

    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v10

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    iput-object v0, v1, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    iput-object v0, v1, Lwb/m;->t:Ljava/nio/channels/FileChannel;
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_51} :catch_a2

    :try_start_51
    iget-object v12, v1, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    sget-object v13, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v18, 0x0

    cmp-long v0, v8, v18

    if-lez v0, :cond_5e

    move-wide/from16 v16, v8

    goto :goto_63

    :cond_5e
    sget v4, Lwb/m;->B:I

    int-to-long v14, v4

    move-wide/from16 v16, v14

    :goto_63
    const-wide/16 v14, 0x0

    invoke-virtual/range {v12 .. v17}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v4

    iput-object v4, v1, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-object v14, v13

    iget-object v13, v1, Lwb/m;->t:Ljava/nio/channels/FileChannel;

    cmp-long v4, v10, v18

    if-lez v4, :cond_7a

    move-wide/from16 v17, v10

    goto :goto_81

    :cond_7a
    sget v12, Lwb/m;->B:I

    move-object v15, v13

    int-to-long v12, v12

    move-wide/from16 v17, v12

    move-object v13, v15

    :goto_81
    const-wide/16 v15, 0x0

    invoke-virtual/range {v13 .. v18}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v12

    iput-object v12, v1, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v12, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    :try_end_8c
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_8c} :catch_a8
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_8c} :catch_a2

    :try_start_8c
    new-instance v3, Lwb/l;

    iget-object v5, v1, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v5}, Ljava/nio/Buffer;->capacity()I

    move-result v5

    invoke-direct {v3, v5}, Lwb/l;-><init>(I)V

    iput-object v3, v1, Lwb/m;->i:Lwb/l;

    if-nez v0, :cond_a4

    if-nez v4, :cond_a4

    const/16 v0, 0xc

    iput v0, v1, Lwb/m;->e:I

    return-void

    :catch_a2
    move-exception v0

    goto :goto_c1

    :cond_a4
    invoke-static {v1, v8, v9, v10, v11}, Lwb/o;->k(Lwb/m;JJ)V

    return-void

    :catch_a8
    move-exception v0

    invoke-static {v2, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {v1}, Lwb/o;->q(Lwb/m;)V

    invoke-static {v1, v3, v5}, Lwb/o;->r(Lwb/m;Ljava/io/File;Ljava/io/File;)V

    return-void

    :cond_b3
    :goto_b3
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "open file failed"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {v1}, Lwb/o;->q(Lwb/m;)V
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_8c .. :try_end_c0} :catch_a2

    return-void

    :goto_c1
    invoke-static {v2, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {v1}, Lwb/o;->n(Lwb/m;)V

    invoke-static {v1}, Lwb/o;->q(Lwb/m;)V

    return-void
.end method

.method public static i(Lwb/m;)Z
    .registers 8

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lwb/m;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lwb/m;->b:Ljava/lang/String;

    const-string v4, ".kvc"

    invoke-static {v2, v3, v4}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v4, ".tmp"

    invoke-static {v3, v4}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x0

    :try_start_20
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_27

    goto :goto_30

    :cond_27
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2f

    move-object v0, v2

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    if-eqz v0, :cond_5d

    invoke-static {p0, v0}, Lwb/o;->j(Lwb/m;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget v0, p0, Lwb/m;->x:I

    if-nez v0, :cond_9c

    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    invoke-static {p0, v0}, Lwb/o;->s(Lwb/m;Lwb/l;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_53

    const-string v0, "recover from c file"

    invoke-static {p0, v0}, Ld7/j;->i(Lwb/m;Ljava/lang/String;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_4a} :catch_51

    :try_start_4a
    invoke-static {p0}, Lwb/o;->c(Lwb/m;)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_4d} :catch_4e

    return v1

    :catch_4e
    move-exception p0

    const/4 v4, 0x1

    goto :goto_9d

    :catch_51
    move-exception p0

    goto :goto_9d

    :cond_53
    :try_start_53
    iput v1, p0, Lwb/m;->x:I

    return v4

    :cond_56
    invoke-static {p0}, Lwb/o;->n(Lwb/m;)V

    invoke-static {p0}, Lwb/o;->c(Lwb/m;)V

    return v4

    :cond_5d
    iget v0, p0, Lwb/m;->x:I

    if-eqz v0, :cond_9c

    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".kva"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".kvb"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v1, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-static {p0, v0, v2}, Lwb/o;->r(Lwb/m;Ljava/io/File;Ljava/io/File;)V
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_9c} :catch_51

    :cond_9c
    return v4

    :goto_9d
    const-string v0, "FastKV"

    invoke-static {v0, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v4
.end method

.method public static j(Lwb/m;Ljava/io/File;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-eqz v5, :cond_70

    const-wide/32 v2, 0x10000000

    cmp-long v5, v0, v2

    if-ltz v5, :cond_13

    goto :goto_70

    :cond_13
    long-to-int v1, v0

    sget v0, Lwb/m;->B:I

    invoke-static {v0, v1}, Lwb/o;->e(II)I

    move-result v0

    iget-object v2, p0, Lwb/m;->i:Lwb/l;

    if-eqz v2, :cond_26

    iget-object v3, v2, Lwb/l;->b:[B

    array-length v3, v3

    if-ne v3, v0, :cond_26

    iput v4, v2, Lwb/l;->c:I

    goto :goto_2f

    :cond_26
    new-instance v2, Lwb/l;

    new-array v0, v0, [B

    invoke-direct {v2, v0, v4}, Lwb/l;-><init>([BI)V

    iput-object v2, p0, Lwb/m;->i:Lwb/l;

    :goto_2f
    iget-object v0, v2, Lwb/l;->b:[B

    invoke-static {p1, v0, v1}, Lwb/s;->g(Ljava/io/File;[BI)V

    invoke-virtual {v2}, Lwb/l;->c()I

    move-result p1

    if-gez p1, :cond_3b

    goto :goto_70

    :cond_3b
    const v0, -0x40000001    # -1.9999999f

    and-int/2addr v0, p1

    const/high16 v3, 0x40000000    # 2.0f

    and-int/2addr p1, v3

    const/4 v3, 0x1

    if-eqz p1, :cond_47

    const/4 p1, 0x1

    goto :goto_48

    :cond_47
    const/4 p1, 0x0

    :goto_48
    iget v5, v2, Lwb/l;->c:I

    invoke-virtual {v2, v5}, Lwb/l;->e(I)J

    move-result-wide v5

    iget v7, v2, Lwb/l;->c:I

    add-int/lit8 v7, v7, 0x8

    iput v7, v2, Lwb/l;->c:I

    add-int/lit8 v7, v0, 0xc

    iput v7, p0, Lwb/m;->e:I

    if-ltz v0, :cond_70

    const/16 v7, 0xc

    sub-int/2addr v1, v7

    if-gt v0, v1, :cond_70

    invoke-virtual {v2, v7, v0}, Lwb/l;->b(II)J

    move-result-wide v0

    cmp-long v2, v5, v0

    if-nez v2, :cond_70

    invoke-static {p0, p1}, Lwb/k;->c(Lwb/m;Z)Z

    move-result p1

    if-eqz p1, :cond_70

    iput-wide v5, p0, Lwb/m;->f:J

    return v3

    :cond_70
    :goto_70
    return v4
.end method

.method public static k(Lwb/m;JJ)V
    .registers 25

    move-object/from16 v0, p0

    iget-object v1, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget-object v2, v0, Lwb/m;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    const v3, -0x40000001    # -1.9999999f

    and-int v4, v1, v3

    const/high16 v5, 0x40000000    # 2.0f

    and-int/2addr v1, v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v1, :cond_18

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    iget-object v8, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v8

    iget-object v10, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v10

    and-int/2addr v3, v10

    and-int/2addr v5, v10

    if-eqz v5, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v6, 0x0

    :goto_2b
    iget-object v5, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v10

    const-string v5, "FastKV"

    const/16 v14, 0xc

    if-ltz v4, :cond_a6

    const-wide/16 v15, 0xc

    int-to-long v12, v4

    sub-long v17, p1, v15

    cmp-long v19, v12, v17

    if-gtz v19, :cond_a3

    add-int/lit8 v12, v4, 0xc

    iput v12, v0, Lwb/m;->e:I

    iget-object v12, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v12}, Ljava/nio/MappedByteBuffer;->rewind()Ljava/nio/Buffer;

    iget-object v12, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget-object v13, v0, Lwb/m;->i:Lwb/l;

    iget-object v13, v13, Lwb/l;->b:[B

    move-wide/from16 v17, v15

    iget v15, v0, Lwb/m;->e:I

    invoke-virtual {v12, v13, v7, v15}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    iget-object v12, v0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v12, v14, v4}, Lwb/l;->b(II)J

    move-result-wide v12

    cmp-long v4, v8, v12

    if-nez v4, :cond_a8

    invoke-static {v0, v1}, Lwb/k;->c(Lwb/m;Z)Z

    move-result v1

    if-eqz v1, :cond_a8

    iput-wide v8, v0, Lwb/m;->f:J

    cmp-long v1, p1, p3

    if-nez v1, :cond_8f

    iget v1, v0, Lwb/m;->e:I

    new-array v1, v1, [B

    iget-object v3, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v3}, Ljava/nio/MappedByteBuffer;->rewind()Ljava/nio/Buffer;

    iget-object v3, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget v4, v0, Lwb/m;->e:I

    invoke-virtual {v3, v1, v7, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    iget-object v3, v0, Lwb/m;->i:Lwb/l;

    iget-object v3, v3, Lwb/l;->b:[B

    :goto_80
    iget v4, v0, Lwb/m;->e:I

    if-ge v7, v4, :cond_8e

    aget-byte v4, v3, v7

    aget-byte v6, v1, v7

    if-eq v4, v6, :cond_8b

    goto :goto_8f

    :cond_8b
    add-int/lit8 v7, v7, 0x1

    goto :goto_80

    :cond_8e
    return-void

    :cond_8f
    :goto_8f
    new-instance v1, Ljava/lang/Exception;

    const-string v3, "B file error"

    invoke-direct {v1, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v5, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v1, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget-object v2, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget v3, v0, Lwb/m;->e:I

    invoke-static {v0, v1, v2, v3}, Lwb/o;->b(Lwb/m;Ljava/nio/MappedByteBuffer;Ljava/nio/MappedByteBuffer;I)V

    return-void

    :cond_a3
    move-wide/from16 v17, v15

    goto :goto_a8

    :cond_a6
    const-wide/16 v17, 0xc

    :cond_a8
    :goto_a8
    if-ltz v3, :cond_111

    int-to-long v8, v3

    sub-long v12, p3, v17

    cmp-long v1, v8, v12

    if-gtz v1, :cond_111

    iget-object v1, v0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iput v7, v0, Lwb/m;->o:I

    iget-object v1, v0, Lwb/m;->p:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    add-int/lit8 v1, v3, 0xc

    iput v1, v0, Lwb/m;->e:I

    iget-object v1, v0, Lwb/m;->i:Lwb/l;

    iget-object v1, v1, Lwb/l;->b:[B

    array-length v1, v1

    iget-object v4, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v4}, Ljava/nio/Buffer;->capacity()I

    move-result v4

    if-eq v1, v4, :cond_db

    new-instance v1, Lwb/l;

    iget-object v4, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v4}, Ljava/nio/Buffer;->capacity()I

    move-result v4

    invoke-direct {v1, v4}, Lwb/l;-><init>(I)V

    iput-object v1, v0, Lwb/m;->i:Lwb/l;

    :cond_db
    iget-object v1, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v1}, Ljava/nio/MappedByteBuffer;->rewind()Ljava/nio/Buffer;

    iget-object v1, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-object v4, v0, Lwb/m;->i:Lwb/l;

    iget-object v4, v4, Lwb/l;->b:[B

    iget v8, v0, Lwb/m;->e:I

    invoke-virtual {v1, v4, v7, v8}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    iget-object v1, v0, Lwb/m;->i:Lwb/l;

    invoke-virtual {v1, v14, v3}, Lwb/l;->b(II)J

    move-result-wide v3

    cmp-long v1, v10, v3

    if-nez v1, :cond_111

    invoke-static {v0, v6}, Lwb/k;->c(Lwb/m;Z)Z

    move-result v1

    if-eqz v1, :cond_111

    new-instance v1, Ljava/lang/Exception;

    const-string v3, "A file error"

    invoke-direct {v1, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v5, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v1, v0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-object v2, v0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget v3, v0, Lwb/m;->e:I

    invoke-static {v0, v1, v2, v3}, Lwb/o;->b(Lwb/m;Ljava/nio/MappedByteBuffer;Ljava/nio/MappedByteBuffer;I)V

    iput-wide v10, v0, Lwb/m;->f:J

    return-void

    :cond_111
    const-string v1, "both files error"

    invoke-static {v0, v1}, Ld7/j;->g(Lwb/m;Ljava/lang/String;)V

    invoke-static {v0}, Lwb/o;->a(Lwb/m;)V

    return-void
.end method

.method public static l(Ljava/nio/channels/FileChannel;I)Ljava/nio/MappedByteBuffer;
    .registers 8

    :try_start_0
    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v2, 0x0

    int-to-long v4, p1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p0

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_f} :catch_10

    return-object p0

    :catch_10
    const/4 p0, 0x0

    return-object p0
.end method

.method public static m(Lwb/m;Ljava/nio/MappedByteBuffer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/Buffer;->capacity()I

    move-result v0

    sget v1, Lwb/m;->B:I

    if-eq v0, v1, :cond_30

    iget-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    if-ne p1, v0, :cond_f

    iget-object v0, p0, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    goto :goto_11

    :cond_f
    iget-object v0, p0, Lwb/m;->t:Ljava/nio/channels/FileChannel;

    :goto_11
    int-to-long v2, v1

    :try_start_12
    invoke-virtual {v0, v2, v3}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;

    invoke-static {v0, v1}, Lwb/o;->l(Ljava/nio/channels/FileChannel;I)Ljava/nio/MappedByteBuffer;

    move-result-object v0
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_19} :catch_1a

    goto :goto_1b

    :catch_1a
    const/4 v0, 0x0

    :goto_1b
    if-eqz v0, :cond_28

    iget-object v1, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    if-ne p1, v1, :cond_24

    iput-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    goto :goto_26

    :cond_24
    iput-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    :goto_26
    move-object p1, v0

    goto :goto_30

    :cond_28
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Failed to truncate and remap buffer"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_30
    :goto_30
    iget-object p0, p0, Lwb/m;->d:Lxb/a;

    const/4 v0, 0x0

    if-eqz p0, :cond_38

    const/high16 p0, 0x40000000    # 2.0f

    goto :goto_39

    :cond_38
    const/4 p0, 0x0

    :goto_39
    invoke-virtual {p1, v0, p0}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/4 p0, 0x4

    const-wide/16 v0, 0x0

    invoke-virtual {p1, p0, v0, v1}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public static n(Lwb/m;)V
    .registers 7

    const/16 v0, 0xc

    iput v0, p0, Lwb/m;->e:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lwb/m;->f:J

    iget-object v2, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    const/4 v2, 0x0

    iput v2, p0, Lwb/m;->o:I

    iget-object v3, p0, Lwb/m;->p:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    iget-object v3, p0, Lwb/m;->i:Lwb/l;

    if-eqz v3, :cond_26

    iget-object v4, v3, Lwb/l;->b:[B

    array-length v4, v4

    sget v5, Lwb/m;->B:I

    if-eq v4, v5, :cond_21

    goto :goto_26

    :cond_21
    const/4 v4, 0x4

    invoke-virtual {v3, v4, v0, v1}, Lwb/l;->n(IJ)V

    goto :goto_2f

    :cond_26
    :goto_26
    new-instance v0, Lwb/l;

    sget v1, Lwb/m;->B:I

    invoke-direct {v0, v1}, Lwb/l;-><init>(I)V

    iput-object v0, p0, Lwb/m;->i:Lwb/l;

    :goto_2f
    iget-object v0, p0, Lwb/m;->i:Lwb/l;

    iget-object p0, p0, Lwb/m;->d:Lxb/a;

    if-eqz p0, :cond_38

    const/high16 p0, 0x40000000    # 2.0f

    goto :goto_39

    :cond_38
    const/4 p0, 0x0

    :goto_39
    invoke-virtual {v0, v2, p0}, Lwb/l;->m(II)V

    return-void
.end method

.method public static o(Lwb/m;)V
    .registers 11

    iget-object v0, p0, Lwb/m;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    new-array v0, v0, [Lxb/b;

    iget-object v1, p0, Lwb/m;->c:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, [Lxb/b;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "temp_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lwb/m;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v1, Lwb/m;

    iget-object v2, p0, Lwb/m;->a:Ljava/lang/String;

    iget-object v5, p0, Lwb/m;->d:Lxb/a;

    const/4 v6, 0x2

    invoke-direct/range {v1 .. v6}, Lwb/m;-><init>(Ljava/lang/String;Ljava/lang/String;[Lxb/b;Lxb/a;I)V

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_31
    iput-boolean v0, v1, Lwb/m;->y:Z
    :try_end_33
    .catchall {:try_start_31 .. :try_end_33} :catchall_1d0

    monitor-exit v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_43
    :goto_43
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_109

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    instance-of v7, v5, Lwb/i;

    const/4 v8, 0x0

    if-eqz v7, :cond_7d

    check-cast v5, Lwb/i;

    iget-boolean v7, v5, Lwb/j;->e:Z

    if-eqz v7, :cond_75

    iget-object v7, v5, Lwb/j;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v5, v8}, Lwb/o;->g(Lwb/m;Lwb/i;Lxb/a;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_43

    invoke-virtual {v1, v6, v5}, Lwb/m;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_43

    :cond_75
    iget-object v5, v5, Lwb/j;->b:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v1, v6, v5}, Lwb/m;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_43

    :cond_7d
    instance-of v7, v5, Lwb/c;

    if-eqz v7, :cond_89

    check-cast v5, Lwb/c;

    iget-boolean v5, v5, Lwb/c;->b:Z

    invoke-virtual {v1, v6, v5}, Lwb/m;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_43

    :cond_89
    instance-of v7, v5, Lwb/f;

    if-eqz v7, :cond_95

    check-cast v5, Lwb/f;

    iget v5, v5, Lwb/f;->b:I

    invoke-virtual {v1, v6, v5}, Lwb/m;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_43

    :cond_95
    instance-of v7, v5, Lwb/g;

    if-eqz v7, :cond_a1

    check-cast v5, Lwb/g;

    iget-wide v7, v5, Lwb/g;->b:J

    invoke-virtual {v1, v6, v7, v8}, Lwb/m;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_43

    :cond_a1
    instance-of v7, v5, Lwb/e;

    if-eqz v7, :cond_ad

    check-cast v5, Lwb/e;

    iget v5, v5, Lwb/e;->b:F

    invoke-virtual {v1, v6, v5}, Lwb/m;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_43

    :cond_ad
    instance-of v7, v5, Lwb/d;

    if-eqz v7, :cond_b9

    check-cast v5, Lwb/d;

    iget-wide v7, v5, Lwb/d;->b:D

    invoke-virtual {v1, v6, v7, v8}, Lwb/m;->i(Ljava/lang/String;D)V

    goto :goto_43

    :cond_b9
    instance-of v7, v5, Lwb/a;

    if-eqz v7, :cond_de

    check-cast v5, Lwb/a;

    iget-boolean v7, v5, Lwb/j;->e:Z

    if-eqz v7, :cond_d5

    iget-object v7, v5, Lwb/j;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v5, v8}, Lwb/o;->d(Lwb/m;Lwb/a;Lxb/a;)[B

    move-result-object v5

    if-eqz v5, :cond_43

    invoke-virtual {v1, v6, v5}, Lwb/m;->h(Ljava/lang/String;[B)V

    goto/16 :goto_43

    :cond_d5
    iget-object v5, v5, Lwb/j;->b:Ljava/lang/Object;

    check-cast v5, [B

    invoke-virtual {v1, v6, v5}, Lwb/m;->h(Ljava/lang/String;[B)V

    goto/16 :goto_43

    :cond_de
    instance-of v7, v5, Lwb/h;

    if-eqz v7, :cond_43

    check-cast v5, Lwb/h;

    iget-boolean v7, v5, Lwb/j;->e:Z

    if-eqz v7, :cond_fe

    iget-object v7, v5, Lwb/j;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v5, v8}, Lwb/o;->f(Lwb/m;Lwb/h;Lxb/a;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_43

    iget-object v5, v5, Lwb/h;->f:Lxb/b;

    if-eqz v5, :cond_43

    invoke-virtual {v1, v6, v7, v5}, Lwb/m;->j(Ljava/lang/String;Ljava/lang/Object;Lxb/b;)V

    goto/16 :goto_43

    :cond_fe
    iget-object v7, v5, Lwb/h;->f:Lxb/b;

    if-eqz v7, :cond_43

    iget-object v5, v5, Lwb/j;->b:Ljava/lang/Object;

    invoke-virtual {v1, v6, v5, v7}, Lwb/m;->j(Ljava/lang/String;Ljava/lang/Object;Lxb/b;)V

    goto/16 :goto_43

    :cond_109
    const-string v4, ""

    invoke-virtual {v1, v4}, Lwb/m;->contains(Ljava/lang/String;)Z

    iget-object v4, v1, Lwb/m;->i:Lwb/l;

    iput-object v4, p0, Lwb/m;->i:Lwb/l;

    iget-wide v4, v1, Lwb/m;->f:J

    iput-wide v4, p0, Lwb/m;->f:J

    iget v4, v1, Lwb/m;->e:I

    iput v4, p0, Lwb/m;->e:I

    iput v0, p0, Lwb/m;->o:I

    iget-object v4, p0, Lwb/m;->p:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    iget-object v4, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    iget-object v4, p0, Lwb/m;->g:Ljava/util/HashMap;

    iget-object v5, v1, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    iget-object v1, v1, Lwb/m;->i:Lwb/l;

    iget v4, p0, Lwb/m;->x:I

    if-nez v4, :cond_170

    iget-object v4, v1, Lwb/l;->b:[B

    array-length v4, v4

    iget-object v5, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    if-eqz v5, :cond_167

    invoke-virtual {v5}, Ljava/nio/Buffer;->capacity()I

    move-result v5

    if-ne v5, v4, :cond_167

    iget-object v5, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    if-eqz v5, :cond_167

    invoke-virtual {v5}, Ljava/nio/Buffer;->capacity()I

    move-result v5

    if-ne v5, v4, :cond_167

    iget-object v4, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v4, v0}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v4, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget-object v5, v1, Lwb/l;->b:[B

    iget v6, p0, Lwb/m;->e:I

    invoke-virtual {v4, v5, v0, v6}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    iget-object v4, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v4, v0}, Ljava/nio/MappedByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v4, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-object v1, v1, Lwb/l;->b:[B

    iget v5, p0, Lwb/m;->e:I

    invoke-virtual {v4, v1, v0, v5}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    goto :goto_170

    :cond_167
    invoke-static {p0, v1}, Lwb/o;->s(Lwb/m;Lwb/l;)Z

    move-result v1

    if-nez v1, :cond_170

    const/4 v1, 0x1

    iput v1, p0, Lwb/m;->x:I

    :cond_170
    :goto_170
    iget v1, p0, Lwb/m;->x:I

    if-eqz v1, :cond_177

    invoke-static {p0}, Lwb/o;->t(Lwb/m;)Z

    :cond_177
    new-instance v1, Ljava/io/File;

    iget-object v4, p0, Lwb/m;->a:Ljava/lang/String;

    invoke-direct {v1, v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lwb/m;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lwb/m;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1b2

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_1b2

    array-length v5, v4

    const/4 v6, 0x0

    :goto_19f
    if-ge v6, v5, :cond_1b2

    aget-object v7, v4, v6

    :try_start_1a3
    new-instance v8, Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v3, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7, v8}, Lwb/s;->f(Ljava/io/File;Ljava/io/File;)V
    :try_end_1af
    .catch Ljava/lang/Exception; {:try_start_1a3 .. :try_end_1af} :catch_1af

    :catch_1af
    add-int/lit8 v6, v6, 0x1

    goto :goto_19f

    :cond_1b2
    invoke-static {v1}, Lwb/s;->b(Ljava/io/File;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v4, 0x0

    :goto_1ba
    if-ge v4, v1, :cond_1cd

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v6}, Lwb/s;->b(Ljava/io/File;)V

    goto :goto_1ba

    :cond_1cd
    iput-boolean v0, p0, Lwb/m;->m:Z

    return-void

    :catchall_1d0
    move-exception v0

    move-object p0, v0

    :try_start_1d2
    monitor-exit v1
    :try_end_1d3
    .catchall {:try_start_1d2 .. :try_end_1d3} :catchall_1d0

    throw p0
.end method

.method public static p(IJ)J
    .registers 5

    and-int/lit8 p0, p0, 0x7

    shl-int/lit8 p0, p0, 0x3

    shl-long v0, p1, p0

    rsub-int/lit8 p0, p0, 0x40

    ushr-long p0, p1, p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static q(Lwb/m;)V
    .registers 2

    const/4 v0, 0x1

    iput v0, p0, Lwb/m;->x:I

    iget-object v0, p0, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    invoke-static {v0}, Lwb/s;->a(Ljava/io/Closeable;)V

    iget-object v0, p0, Lwb/m;->t:Ljava/nio/channels/FileChannel;

    invoke-static {v0}, Lwb/s;->a(Ljava/io/Closeable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    iput-object v0, p0, Lwb/m;->t:Ljava/nio/channels/FileChannel;

    iput-object v0, p0, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iput-object v0, p0, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    return-void
.end method

.method public static r(Lwb/m;Ljava/io/File;Ljava/io/File;)V
    .registers 5

    const-string v0, "FastKV"

    iget-object v1, p0, Lwb/m;->b:Ljava/lang/String;

    :try_start_4
    invoke-static {p0, p1}, Lwb/o;->j(Lwb/m;Ljava/io/File;)Z

    move-result p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_8} :catch_b

    if-eqz p1, :cond_f

    goto :goto_18

    :catch_b
    move-exception p1

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_f
    invoke-static {p0}, Lwb/o;->n(Lwb/m;)V

    :try_start_12
    invoke-static {p0, p2}, Lwb/o;->j(Lwb/m;Ljava/io/File;)Z

    move-result p1
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_16} :catch_19

    if-eqz p1, :cond_1d

    :goto_18
    return-void

    :catch_19
    move-exception p1

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1d
    invoke-static {p0}, Lwb/o;->n(Lwb/m;)V

    return-void
.end method

.method public static s(Lwb/m;Lwb/l;)Z
    .registers 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, Lwb/m;->b:Ljava/lang/String;

    iget-object v3, v1, Lwb/m;->a:Ljava/lang/String;

    const-string v4, "rw"

    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_c
    iget-object v7, v0, Lwb/l;->b:[B

    array-length v7, v7

    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ".kva"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v3, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ".kvb"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v3, v10}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v8}, Lwb/s;->e(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_9b

    invoke-static {v9}, Lwb/s;->e(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_9b

    new-instance v3, Ljava/io/RandomAccessFile;

    invoke-direct {v3, v8, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_4c} :catch_97

    int-to-long v14, v7

    :try_start_4d
    invoke-virtual {v3, v14, v15}, Ljava/io/RandomAccessFile;->setLength(J)V

    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v10

    iput-object v10, v1, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    sget-object v11, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v12, 0x0

    invoke-virtual/range {v10 .. v15}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v7

    iput-object v7, v1, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    iget-object v7, v1, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iget-object v10, v0, Lwb/l;->b:[B

    iget v12, v1, Lwb/m;->e:I

    invoke-virtual {v7, v10, v5, v12}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    new-instance v7, Ljava/io/RandomAccessFile;

    invoke-direct {v7, v9, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_73} :catch_94

    :try_start_73
    invoke-virtual {v7, v14, v15}, Ljava/io/RandomAccessFile;->setLength(J)V

    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v10

    iput-object v10, v1, Lwb/m;->t:Ljava/nio/channels/FileChannel;

    const-wide/16 v12, 0x0

    invoke-virtual/range {v10 .. v15}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v4

    iput-object v4, v1, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    iget-object v4, v1, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    iget-object v0, v0, Lwb/l;->b:[B

    iget v8, v1, Lwb/m;->e:I

    invoke-virtual {v4, v0, v5, v8}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_90} :catch_92

    const/4 v0, 0x1

    return v0

    :catch_92
    move-exception v0

    goto :goto_a3

    :catch_94
    move-exception v0

    move-object v7, v6

    goto :goto_a3

    :catch_97
    move-exception v0

    move-object v3, v6

    move-object v7, v3

    goto :goto_a3

    :cond_9b
    :try_start_9b
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "open file failed"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_9b .. :try_end_a3} :catch_97

    :goto_a3
    invoke-static {v3}, Lwb/s;->a(Ljava/io/Closeable;)V

    invoke-static {v7}, Lwb/s;->a(Ljava/io/Closeable;)V

    iput-object v6, v1, Lwb/m;->s:Ljava/nio/channels/FileChannel;

    iput-object v6, v1, Lwb/m;->t:Ljava/nio/channels/FileChannel;

    iput-object v6, v1, Lwb/m;->u:Ljava/nio/MappedByteBuffer;

    iput-object v6, v1, Lwb/m;->v:Ljava/nio/MappedByteBuffer;

    const-string v1, "FastKV"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v5
.end method

.method public static t(Lwb/m;)Z
    .registers 12

    const-string v0, "FastKV"

    iget-object v1, p0, Lwb/m;->b:Ljava/lang/String;

    iget-object v2, p0, Lwb/m;->a:Ljava/lang/String;

    const/4 v3, 0x0

    :try_start_7
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".tmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v4}, Lwb/s;->e(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_b8

    new-instance v5, Ljava/io/RandomAccessFile;

    const-string v6, "rw"

    invoke-direct {v5, v4, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_2a} :catch_ac

    :try_start_2a
    iget v6, p0, Lwb/m;->e:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Ljava/io/RandomAccessFile;->setLength(J)V

    iget-object v6, p0, Lwb/m;->i:Lwb/l;

    iget-object v6, v6, Lwb/l;->b:[B

    iget v7, p0, Lwb/m;->e:I

    invoke-virtual {v5, v6, v3, v7}, Ljava/io/RandomAccessFile;->write([BII)V

    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V
    :try_end_40
    .catchall {:try_start_2a .. :try_end_40} :catchall_ae

    :try_start_40
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V

    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".kvc"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    const/4 v6, 0x1

    if-eqz v2, :cond_61

    goto :goto_73

    :cond_61
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_75

    :cond_6d
    invoke-virtual {v4, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_75

    :goto_73
    const/4 v2, 0x1

    goto :goto_76

    :cond_75
    const/4 v2, 0x0

    :goto_76
    if-eqz v2, :cond_a1

    iget-object v2, p0, Lwb/m;->l:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a0

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_85
    if-ge v5, v4, :cond_9d

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    check-cast v7, Ljava/lang/String;

    invoke-static {}, Lwb/n;->a()Ljava/util/concurrent/Executor;

    move-result-object v8

    new-instance v9, Lcb/e;

    const/4 v10, 0x4

    invoke-direct {v9, v10, p0, v7}, Lcb/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v8, v9}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_85

    :cond_9d
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    :cond_a0
    return v6

    :cond_a1
    new-instance p0, Ljava/lang/Exception;

    const-string v2, "rename failed"

    invoke-direct {p0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_ab} :catch_ac

    return v3

    :catch_ac
    move-exception p0

    goto :goto_b9

    :catchall_ae
    move-exception p0

    :try_start_af
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b2
    .catchall {:try_start_af .. :try_end_b2} :catchall_b3

    goto :goto_b7

    :catchall_b3
    move-exception v2

    :try_start_b4
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b7
    throw p0
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_b4 .. :try_end_b8} :catch_ac

    :cond_b8
    return v3

    :goto_b9
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v3
.end method
