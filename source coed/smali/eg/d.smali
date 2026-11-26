###### Class eg.d (eg.d)
.class public final Leg/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/io/File;

.field public final b:Z

.field public final c:Lag/l;

.field public final d:Ljava/util/concurrent/locks/ReentrantLock;

.field public final e:Lj$/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj$/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Leg/d$a;",
            ">;"
        }
    .end annotation
.end field

.field public final f:[B

.field public final g:[I

.field public final h:[I

.field public final i:[I

.field public final j:I

.field public final k:F

.field public final l:F

.field public final m:J

.field public n:Ljava/io/RandomAccessFile;

.field public final o:[Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final p:[Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/ArrayList<",
            "Leg/d$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/File;Z)V
    .registers 22

    move-object/from16 v1, p0

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    move-object/from16 v0, p1

    iput-object v0, v1, Leg/d;->a:Ljava/io/File;

    move/from16 v0, p2

    iput-boolean v0, v1, Leg/d;->b:Z

    new-instance v0, Lag/l;

    const/16 v2, 0x10

    invoke-direct {v0, v2}, Lag/l;-><init>(I)V

    iput-object v0, v1, Leg/d;->c:Lag/l;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, v1, Leg/d;->d:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, v1, Leg/d;->e:Lj$/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x200

    new-array v0, v2, [B

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2a
    const/4 v5, 0x1

    if-ge v4, v2, :cond_32

    aput-byte v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2a

    :cond_32
    iput-object v0, v1, Leg/d;->f:[B

    new-array v0, v2, [I

    iput-object v0, v1, Leg/d;->g:[I

    new-array v0, v2, [I

    iput-object v0, v1, Leg/d;->h:[I

    new-array v0, v2, [I

    iput-object v0, v1, Leg/d;->i:[I

    const/16 v0, 0x258

    iput v0, v1, Leg/d;->j:I

    const v0, 0x3f4ccccd    # 0.8f

    iput v0, v1, Leg/d;->k:F

    const v0, 0x3e99999a    # 0.3f

    iput v0, v1, Leg/d;->l:F

    const-wide/32 v6, 0x19000

    iput-wide v6, v1, Leg/d;->m:J

    new-array v0, v2, [Ljava/util/TreeMap;

    iput-object v0, v1, Leg/d;->o:[Ljava/util/TreeMap;

    new-array v0, v2, [Ljava/util/ArrayList;

    iput-object v0, v1, Leg/d;->p:[Ljava/util/ArrayList;

    iget-object v0, v1, Leg/d;->a:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    iget-object v4, v1, Leg/d;->e:Lj$/util/concurrent/ConcurrentHashMap;

    new-instance v6, Ljava/io/File;

    iget-object v0, v1, Leg/d;->a:Ljava/io/File;

    const-string v7, "id.bl"

    invoke-direct {v6, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0

    const-wide/16 v8, 0x0

    const/high16 v10, 0x10000

    if-nez v0, :cond_78

    sget-object v0, Lag/g0;->c:Lcc/n;

    goto :goto_d8

    :cond_78
    invoke-virtual {v4}, Lj$/util/concurrent/ConcurrentHashMap;->clear()V

    :try_start_7b
    new-instance v11, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v11, v0, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_85} :catch_c0

    :goto_85
    :try_start_85
    invoke-static {v11}, Leg/e;->c(Ljava/io/BufferedInputStream;)Leg/e$a;

    move-result-object v0

    if-nez v0, :cond_8c

    goto :goto_b4

    :cond_8c
    instance-of v12, v0, Leg/e$a$b;

    if-eqz v12, :cond_9b

    check-cast v0, Leg/e$a$b;

    iget-object v0, v0, Leg/e$a$b;->a:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_85

    :catchall_98
    move-exception v0

    move-object v12, v0

    goto :goto_ba

    :cond_9b
    instance-of v12, v0, Leg/e$a$a;

    if-eqz v12, :cond_ac

    move-object v12, v0

    check-cast v12, Leg/e$a$a;

    iget-object v12, v12, Leg/e$a$a;->a:Ljava/lang/String;

    check-cast v0, Leg/e$a$a;

    iget-object v0, v0, Leg/e$a$a;->b:Leg/d$a;

    invoke-virtual {v4, v12, v0}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_85

    :cond_ac
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_b2} :catch_b2
    .catchall {:try_start_85 .. :try_end_b2} :catchall_98

    :catch_b2
    :try_start_b2
    sget-object v0, Lag/g0;->c:Lcc/n;

    :goto_b4
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_b6
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_98

    :try_start_b6
    invoke-virtual {v11}, Ljava/io/BufferedInputStream;->close()V
    :try_end_b9
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_b9} :catch_c0

    goto :goto_c2

    :goto_ba
    :try_start_ba
    throw v12
    :try_end_bb
    .catchall {:try_start_ba .. :try_end_bb} :catchall_bb

    :catchall_bb
    move-exception v0

    :try_start_bc
    invoke-static {v11, v12}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_bc .. :try_end_c0} :catch_c0

    :catch_c0
    sget-object v0, Lag/g0;->c:Lcc/n;

    :goto_c2
    invoke-virtual {v4}, Lj$/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d6

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v11

    cmp-long v0, v11, v8

    if-lez v0, :cond_d6

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    goto :goto_d8

    :cond_d6
    sget-object v0, Lag/g0;->c:Lcc/n;

    :goto_d8
    iget-boolean v0, v1, Leg/d;->b:Z

    const/16 v4, 0x3e8

    if-nez v0, :cond_1ce

    iget-object v0, v1, Leg/d;->e:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v6, v1, Leg/d;->a:Ljava/io/File;

    const-string v11, "id.tmp."

    iget-object v12, v1, Leg/d;->d:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v13, 0x0

    :try_start_ea
    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_10f

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v15
    :try_end_f9
    .catch Ljava/lang/Exception; {:try_start_ea .. :try_end_f9} :catch_108
    .catchall {:try_start_ea .. :try_end_f9} :catchall_105

    const-wide/32 v17, 0x200000

    cmp-long v7, v15, v17

    if-gez v7, :cond_10f

    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto/16 :goto_1ce

    :catchall_105
    move-exception v0

    goto/16 :goto_1ca

    :catch_108
    move-exception v0

    move-wide/from16 p1, v8

    :goto_10b
    const/16 v17, 0x1

    goto/16 :goto_1c6

    :cond_10f
    :try_start_10f
    new-instance v7, Ljava/io/File;
    :try_end_111
    .catch Ljava/lang/Exception; {:try_start_10f .. :try_end_111} :catch_108
    .catchall {:try_start_10f .. :try_end_111} :catchall_105

    move-wide/from16 p1, v8

    :try_start_113
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const/4 v11, 0x1

    int-to-long v5, v4

    div-long/2addr v8, v5

    long-to-int v5, v8

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/io/BufferedOutputStream;

    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v8, v9, v10}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_13d
    .catch Ljava/lang/Exception; {:try_start_113 .. :try_end_13d} :catch_1c3
    .catchall {:try_start_113 .. :try_end_13d} :catchall_105

    :try_start_13d
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    const/16 v10, 0x40

    invoke-direct {v9, v10}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-virtual {v0}, Lj$/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_14c
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_186

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Map$Entry;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16
    :try_end_15c
    .catchall {:try_start_13d .. :try_end_15c} :catchall_182

    const/16 v17, 0x1

    :try_start_15e
    move-object/from16 v11, v16

    check-cast v11, Ljava/lang/String;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Leg/d$a;

    iget v4, v15, Leg/d$a;->d:I

    if-eqz v4, :cond_175

    if-le v5, v4, :cond_175

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17e

    :catchall_172
    move-exception v0

    :goto_173
    move-object v4, v0

    goto :goto_1bd

    :cond_175
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->reset()V

    invoke-static {v9, v11, v15}, Leg/e;->d(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;Leg/d$a;)V

    invoke-virtual {v9, v8}, Ljava/io/ByteArrayOutputStream;->writeTo(Ljava/io/OutputStream;)V

    :goto_17e
    const/16 v4, 0x3e8

    const/4 v11, 0x1

    goto :goto_14c

    :catchall_182
    move-exception v0

    const/16 v17, 0x1

    goto :goto_173

    :cond_186
    const/16 v17, 0x1

    sget-object v4, Lcc/r;->a:Lcc/r;
    :try_end_18a
    .catchall {:try_start_15e .. :try_end_18a} :catchall_172

    :try_start_18a
    invoke-interface {v8}, Ljava/io/Closeable;->close()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_192
    if-ge v5, v4, :cond_1a2

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v5, v5, 0x1

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v0, v8}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19f
    .catch Ljava/lang/Exception; {:try_start_18a .. :try_end_19f} :catch_1a0
    .catchall {:try_start_18a .. :try_end_19f} :catchall_105

    goto :goto_192

    :catch_1a0
    move-exception v0

    goto :goto_1c6

    :cond_1a2
    :try_start_1a2
    iget-object v0, v1, Leg/d;->n:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_1a9

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1a9
    .catch Ljava/lang/Exception; {:try_start_1a2 .. :try_end_1a9} :catch_1a9
    .catchall {:try_start_1a2 .. :try_end_1a9} :catchall_105

    :catch_1a9
    :cond_1a9
    :try_start_1a9
    iput-object v13, v1, Leg/d;->n:Ljava/io/RandomAccessFile;

    invoke-virtual {v7, v14}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1ba

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    sget-object v0, Lag/g0;->c:Lcc/n;
    :try_end_1b6
    .catch Ljava/lang/Exception; {:try_start_1a9 .. :try_end_1b6} :catch_1a0
    .catchall {:try_start_1a9 .. :try_end_1b6} :catchall_105

    :goto_1b6
    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_1d2

    :cond_1ba
    :try_start_1ba
    sget-object v0, Lag/g0;->c:Lcc/n;
    :try_end_1bc
    .catch Ljava/lang/Exception; {:try_start_1ba .. :try_end_1bc} :catch_1a0
    .catchall {:try_start_1ba .. :try_end_1bc} :catchall_105

    goto :goto_1b6

    :goto_1bd
    :try_start_1bd
    throw v4
    :try_end_1be
    .catchall {:try_start_1bd .. :try_end_1be} :catchall_1be

    :catchall_1be
    move-exception v0

    :try_start_1bf
    invoke-static {v8, v4}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1c3
    .catch Ljava/lang/Exception; {:try_start_1bf .. :try_end_1c3} :catch_1a0
    .catchall {:try_start_1bf .. :try_end_1c3} :catchall_105

    :catch_1c3
    move-exception v0

    goto/16 :goto_10b

    :goto_1c6
    :try_start_1c6
    invoke-static {v0, v13}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V
    :try_end_1c9
    .catchall {:try_start_1c6 .. :try_end_1c9} :catchall_105

    goto :goto_1b6

    :goto_1ca
    invoke-virtual {v12}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :cond_1ce
    :goto_1ce
    move-wide/from16 p1, v8

    const/16 v17, 0x1

    :goto_1d2
    iget-boolean v0, v1, Leg/d;->b:Z

    iget-object v4, v1, Leg/d;->f:[B

    new-array v5, v2, [Z

    iget-object v6, v1, Leg/d;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1e4
    :goto_1e4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_21b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Leg/d$a;

    iget-short v8, v7, Leg/d$a;->a:S

    iget-byte v9, v7, Leg/d$a;->f:B

    and-int/lit8 v9, v9, 0x7f

    aget-boolean v10, v5, v8

    if-nez v10, :cond_200

    int-to-byte v9, v9

    aput-byte v9, v4, v8

    aput-boolean v17, v5, v8

    goto :goto_20d

    :cond_200
    aget-byte v10, v4, v8

    and-int/lit8 v10, v10, 0x7f

    add-int/lit8 v10, v10, 0x1

    rem-int/lit16 v10, v10, 0x80

    if-ne v9, v10, :cond_20d

    int-to-byte v9, v9

    aput-byte v9, v4, v8

    :cond_20d
    :goto_20d
    if-nez v0, :cond_1e4

    iget v7, v7, Leg/d$a;->c:I

    if-lez v7, :cond_1e4

    iget-object v9, v1, Leg/d;->h:[I

    aget v10, v9, v8

    add-int/2addr v10, v7

    aput v10, v9, v8

    goto :goto_1e4

    :cond_21b
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-boolean v0, v1, Leg/d;->b:Z

    if-nez v0, :cond_303

    iget-object v0, v1, Leg/d;->i:[I

    iget-object v4, v1, Leg/d;->g:[I

    iget-object v5, v1, Leg/d;->a:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_287

    array-length v7, v6

    const/4 v8, 0x0

    :goto_22f
    if-ge v8, v7, :cond_287

    aget-object v9, v6, v8

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    new-array v12, v11, [C

    const/16 v13, 0x2e

    aput-char v13, v12, v3

    const/4 v13, 0x6

    invoke-static {v10, v12, v13}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v12

    const/4 v13, 0x2

    if-ne v12, v13, :cond_281

    invoke-interface {v10, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    const/16 v13, 0xa

    invoke-static {v13, v12}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    if-eqz v12, :cond_281

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    const/4 v11, 0x1

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v13, v10}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_282

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-ltz v12, :cond_282

    if-ge v12, v2, :cond_282

    iget-object v13, v1, Leg/d;->f:[B

    aget-byte v13, v13, v12

    and-int/lit8 v13, v13, 0x7f

    if-ne v10, v13, :cond_282

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v9

    long-to-int v10, v9

    aput v10, v4, v12

    goto :goto_282

    :cond_281
    const/4 v11, 0x1

    :cond_282
    :goto_282
    add-int/lit8 v8, v8, 0x1

    const/16 v17, 0x1

    goto :goto_22f

    :cond_287
    new-instance v6, Ljava/io/File;

    const-string v7, "cts.bl"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_295

    goto :goto_2b2

    :cond_295
    :try_start_295
    invoke-static {v6}, Lnc/d;->y(Ljava/io/File;)[B

    move-result-object v5

    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v6

    array-length v5, v5

    div-int/lit8 v5, v5, 0x4

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v7, 0x0

    :goto_2a5
    if-ge v7, v5, :cond_2b2

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    aput v8, v0, v7
    :try_end_2ad
    .catch Ljava/lang/Exception; {:try_start_295 .. :try_end_2ad} :catch_2b0

    add-int/lit8 v7, v7, 0x1

    goto :goto_2a5

    :catch_2b0
    sget-object v5, Lag/g0;->c:Lcc/n;

    :cond_2b2
    :goto_2b2
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    const/16 v7, 0x3e8

    int-to-long v7, v7

    div-long/2addr v5, v7

    long-to-int v6, v5

    const/4 v5, 0x0

    :goto_2c1
    if-ge v5, v2, :cond_2d0

    aget v7, v4, v5

    if-lez v7, :cond_2cd

    aget v7, v0, v5

    if-nez v7, :cond_2cd

    aput v6, v0, v5

    :cond_2cd
    add-int/lit8 v5, v5, 0x1

    goto :goto_2c1

    :cond_2d0
    array-length v0, v4

    const/4 v2, 0x0

    :goto_2d2
    if-ge v2, v0, :cond_2d9

    aget v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2d2

    :cond_2d9
    array-length v0, v4

    move-wide/from16 v5, p1

    const/4 v2, 0x0

    :goto_2dd
    if-ge v2, v0, :cond_2e6

    aget v7, v4, v2

    int-to-long v7, v7

    add-long/2addr v5, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_2dd

    :cond_2e6
    iget-object v0, v1, Leg/d;->h:[I

    array-length v2, v0

    move-wide/from16 v7, p1

    const/4 v4, 0x0

    :goto_2ec
    if-ge v4, v2, :cond_2f5

    aget v9, v0, v4

    int-to-long v9, v9

    add-long/2addr v7, v9

    add-int/lit8 v4, v4, 0x1

    goto :goto_2ec

    :cond_2f5
    sub-long v7, v5, v7

    cmp-long v0, v5, p1

    if-lez v0, :cond_301

    const/16 v0, 0x64

    int-to-long v9, v0

    mul-long v7, v7, v9

    div-long/2addr v7, v5

    :cond_301
    sget-object v0, Lag/g0;->c:Lcc/n;

    :cond_303
    iget-boolean v0, v1, Leg/d;->b:Z

    if-nez v0, :cond_30f

    new-instance v0, Leg/a;

    invoke-direct {v0, v1, v3}, Leg/a;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    :cond_30f
    return-void
.end method

.method public static l(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    array-length v2, v1

    const/16 v3, 0x7f

    if-gt v2, v3, :cond_c

    return-object p0

    :cond_c
    sget-object p0, Lag/g0;->c:Lcc/n;

    new-instance p0, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v3, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const v0, 0xfffd

    invoke-static {p0, v0}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x1

    invoke-static {v0, p0}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_22
    return-object p0
.end method


# virtual methods
.method public final a(III)V
    .registers 10

    const/16 v0, 0x10

    if-ge p3, v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Leg/d;->p:[Ljava/util/ArrayList;

    aget-object v1, v0, p1

    if-nez v1, :cond_14

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    aput-object v1, v0, p1

    :cond_14
    new-instance p1, Leg/d$b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x7d0

    add-long/2addr v2, v4

    invoke-direct {p1, p2, v2, v3, p3}, Leg/d$b;-><init>(IJI)V

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b(Ljava/lang/String;Leg/d$a;)V
    .registers 7

    iget-object v0, p0, Leg/d;->d:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_5
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x8

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-static {v1, p1, p2}, Leg/e;->d(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;Leg/d$a;)V

    invoke-virtual {p0}, Leg/d;->h()Ljava/io/RandomAccessFile;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_25} :catch_2b
    .catchall {:try_start_5 .. :try_end_25} :catchall_29

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_29
    move-exception p1

    goto :goto_34

    :catch_2b
    move-exception p1

    const/4 p2, 0x0

    :try_start_2d
    invoke-static {p1, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_29

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_34
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public final c(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Leg/d;->d:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_5
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-static {v1, p1}, Leg/e;->e(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    invoke-virtual {p0}, Leg/d;->h()Ljava/io/RandomAccessFile;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_27} :catch_2d
    .catchall {:try_start_5 .. :try_end_27} :catchall_2b

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_2b
    move-exception p1

    goto :goto_36

    :catch_2d
    move-exception p1

    const/4 v1, 0x0

    :try_start_2f
    invoke-static {p1, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_2b

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_36
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public final d(I[B)J
    .registers 9

    iget-object v0, p0, Leg/d;->f:[B

    aget-byte v0, v0, p1

    and-int/lit8 v0, v0, 0x7f

    new-instance v1, Ljava/io/File;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 p1, 0x1

    aput-object v0, v4, p1

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%03d.%d"

    invoke-static {v2, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Leg/d;->a:Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    invoke-direct {p1, v1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_31
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {p1, p2}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_3b
    .catchall {:try_start_31 .. :try_end_3b} :catchall_3f

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V

    return-wide v0

    :catchall_3f
    move-exception p2

    :try_start_40
    throw p2
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_41

    :catchall_41
    move-exception v0

    invoke-static {p1, p2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final e(I)V
    .registers 30

    move-object/from16 v1, p0

    move/from16 v0, p1

    iget-object v2, v1, Leg/d;->e:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v3, v1, Leg/d;->d:Ljava/util/concurrent/locks/ReentrantLock;

    iget-object v4, v1, Leg/d;->f:[B

    aget-byte v5, v4, v0

    and-int/lit8 v5, v5, 0x7f

    add-int/lit8 v6, v5, 0x1

    rem-int/lit16 v6, v6, 0x80

    int-to-byte v7, v5

    int-to-byte v8, v6

    new-instance v9, Ljava/io/File;

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v13, 0x2

    new-array v14, v13, [Ljava/lang/Object;

    const/4 v15, 0x0

    aput-object v11, v14, v15

    const/4 v11, 0x1

    aput-object v12, v14, v11

    invoke-static {v14, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v12

    const-string v14, "%03d.%d"

    invoke-static {v10, v14, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const/16 v16, 0x1

    iget-object v11, v1, Leg/d;->a:Ljava/io/File;

    invoke-direct {v9, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v12, Ljava/io/File;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v18, 0x0

    new-array v15, v13, [Ljava/lang/Object;

    aput-object v17, v15, v18

    aput-object v6, v15, v16

    invoke-static {v15, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    invoke-static {v10, v14, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v12, v11, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_57
    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Lj$/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_64
    :goto_64
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_90

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Leg/d$a;

    iget-short v15, v14, Leg/d$a;->a:S

    if-ne v15, v0, :cond_64

    iget-byte v14, v14, Leg/d$a;->f:B

    if-ne v14, v7, :cond_64

    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v10, v14, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_64

    :catch_8a
    move-exception v0

    move-object/from16 v26, v12

    :goto_8d
    const/4 v2, 0x0

    goto/16 :goto_257

    :cond_90
    invoke-virtual {v10}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v7

    new-instance v10, Leg/d$c;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    invoke-static {v7, v10}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v10
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_a1} :catch_8a

    iget-object v11, v1, Leg/d;->p:[Ljava/util/ArrayList;

    iget-object v13, v1, Leg/d;->o:[Ljava/util/TreeMap;

    iget-object v15, v1, Leg/d;->i:[I

    const/16 v16, 0x0

    iget-object v6, v1, Leg/d;->h:[I

    iget-object v14, v1, Leg/d;->g:[I

    if-eqz v10, :cond_d7

    :try_start_af
    aput-byte v8, v4, v0

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    aput v18, v14, v0

    aput v18, v6, v0

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const/16 v4, 0x3e8

    int-to-long v4, v4

    div-long/2addr v2, v4

    long-to-int v3, v2

    aput v3, v15, v0

    aput-object v16, v13, v0

    aput-object v16, v11, v0

    invoke-virtual {v1}, Leg/d;->i()V
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_af .. :try_end_cf} :catch_d0

    return-void

    :catch_d0
    move-exception v0

    move-object/from16 v26, v12

    :goto_d3
    move-object/from16 v2, v16

    goto/16 :goto_257

    :cond_d7
    :try_start_d7
    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v19

    new-instance v10, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v10, v9, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_e2
    .catch Ljava/lang/Exception; {:try_start_d7 .. :try_end_e2} :catch_8a

    :try_start_e2
    new-instance v1, Ljava/io/RandomAccessFile;

    move-object/from16 v21, v3

    const-string v3, "rw"

    invoke-direct {v1, v12, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_eb
    .catchall {:try_start_e2 .. :try_end_eb} :catchall_24d

    :try_start_eb
    new-instance v3, Lkotlin/jvm/internal/z;

    invoke-direct {v3}, Lkotlin/jvm/internal/z;-><init>()V

    move-object/from16 v22, v4

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_fd
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_162

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Ljava/util/Map$Entry;

    invoke-interface/range {v23 .. v23}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v25, v6

    move-object/from16 v6, v24

    check-cast v6, Ljava/lang/String;

    invoke-interface/range {v23 .. v23}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v24, v7

    move-object/from16 v7, v23

    check-cast v7, Leg/d$a;

    move-object/from16 v23, v11

    iget v11, v7, Leg/d$a;->c:I

    new-array v11, v11, [B
    :try_end_123
    .catchall {:try_start_eb .. :try_end_123} :catchall_15e

    move-object/from16 v26, v12

    :try_start_125
    iget v12, v7, Leg/d$a;->b:I

    move-object/from16 v27, v13

    int-to-long v12, v12

    invoke-virtual {v10, v12, v13}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v10, v11}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-virtual {v1, v11}, Ljava/io/RandomAccessFile;->write([B)V

    iget-wide v11, v3, Lkotlin/jvm/internal/z;->a:J

    long-to-int v12, v11

    const/16 v11, 0x1d

    const/4 v13, 0x0

    invoke-static {v7, v12, v13, v8, v11}, Leg/d$a;->a(Leg/d$a;IIBI)Leg/d$a;

    move-result-object v11

    new-instance v12, Lcc/j;

    invoke-direct {v12, v6, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-wide v11, v3, Lkotlin/jvm/internal/z;->a:J

    iget v6, v7, Leg/d$a;->c:I

    int-to-long v6, v6

    add-long/2addr v11, v6

    iput-wide v11, v3, Lkotlin/jvm/internal/z;->a:J

    move-object/from16 v11, v23

    move-object/from16 v7, v24

    move-object/from16 v6, v25

    move-object/from16 v12, v26

    move-object/from16 v13, v27

    const/16 v18, 0x0

    goto :goto_fd

    :catchall_15a
    move-exception v0

    :goto_15b
    move-object v2, v0

    goto/16 :goto_247

    :catchall_15e
    move-exception v0

    move-object/from16 v26, v12

    goto :goto_15b

    :cond_162
    move-object/from16 v25, v6

    move-object/from16 v23, v11

    move-object/from16 v26, v12

    move-object/from16 v27, v13

    const/4 v13, 0x0

    invoke-virtual/range {v21 .. v21}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_16e
    .catchall {:try_start_125 .. :try_end_16e} :catchall_15a

    :try_start_16e
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/16 v11, 0x1e

    mul-int/lit8 v7, v7, 0x1e

    invoke-direct {v6, v7}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v12, 0x0

    :goto_180
    if-ge v12, v7, :cond_1a5

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    add-int/lit8 v12, v12, 0x1

    const/16 v24, 0x1e

    move-object/from16 v11, v18

    check-cast v11, Lcc/j;

    iget-object v13, v11, Lcc/j;->a:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v11, v11, Lcc/j;->b:Ljava/lang/Object;

    check-cast v11, Leg/d$a;

    invoke-static {v6, v13, v11}, Leg/e;->d(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;Leg/d$a;)V

    const/16 v11, 0x1e

    const/4 v13, 0x0

    goto :goto_180

    :catchall_19d
    move-exception v0

    goto/16 :goto_243

    :catch_1a0
    move-exception v0

    move-object/from16 v2, v16

    goto/16 :goto_230

    :cond_1a5
    const/16 v24, 0x1e

    invoke-virtual/range {p0 .. p0}, Leg/d;->h()Ljava/io/RandomAccessFile;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_1b9
    .catch Ljava/lang/Exception; {:try_start_16e .. :try_end_1b9} :catch_1a0
    .catchall {:try_start_16e .. :try_end_1b9} :catchall_19d

    :try_start_1b9
    invoke-virtual/range {v21 .. v21}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    aput-byte v8, v22, v0

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_1c3
    if-ge v7, v6, :cond_1d9

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lcc/j;

    iget-object v11, v8, Lcc/j;->a:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v8, v8, Lcc/j;->b:Ljava/lang/Object;

    check-cast v8, Leg/d$a;

    invoke-virtual {v2, v11, v8}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1c3

    :cond_1d9
    aput-object v16, v27, v0

    aput-object v16, v23, v0

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    const-wide/16 v11, 0x3e8

    long-to-double v11, v11

    mul-double v6, v6, v11

    double-to-long v6, v6

    new-instance v2, Lah/y0;

    invoke-direct {v2, v9, v0, v5}, Lah/y0;-><init>(Ljava/io/File;II)V

    invoke-static {v6, v7, v2}, Lag/g0;->c(JLpc/a;)V

    invoke-virtual/range {v26 .. v26}, Ljava/io/File;->length()J

    move-result-wide v4

    long-to-int v2, v4

    aput v2, v14, v0

    iget-wide v2, v3, Lkotlin/jvm/internal/z;->a:J

    long-to-int v3, v2

    aput v3, v25, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v2, v6

    const/16 v6, 0x3e8

    int-to-long v6, v6

    div-long/2addr v2, v6

    long-to-int v3, v2

    aput v3, v15, v0

    invoke-virtual/range {p0 .. p0}, Leg/d;->i()V

    sub-long v2, v19, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v19, v4

    if-lez v0, :cond_221

    const/16 v0, 0x64

    int-to-long v4, v0

    mul-long v2, v2, v4

    div-long v2, v2, v19

    :cond_221
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_223
    .catchall {:try_start_1b9 .. :try_end_223} :catchall_15a

    :try_start_223
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_226
    .catchall {:try_start_223 .. :try_end_226} :catchall_22d

    :try_start_226
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->close()V
    :try_end_229
    .catch Ljava/lang/Exception; {:try_start_226 .. :try_end_229} :catch_22a

    return-void

    :catch_22a
    move-exception v0

    goto/16 :goto_d3

    :catchall_22d
    move-exception v0

    :goto_22e
    move-object v1, v0

    goto :goto_251

    :goto_230
    :try_start_230
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V
    :try_end_233
    .catchall {:try_start_230 .. :try_end_233} :catchall_19d

    :try_start_233
    invoke-virtual/range {v21 .. v21}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-virtual/range {v26 .. v26}, Ljava/io/File;->delete()Z
    :try_end_239
    .catchall {:try_start_233 .. :try_end_239} :catchall_15a

    :try_start_239
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_23c
    .catchall {:try_start_239 .. :try_end_23c} :catchall_22d

    :try_start_23c
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->close()V
    :try_end_23f
    .catch Ljava/lang/Exception; {:try_start_23c .. :try_end_23f} :catch_240

    return-void

    :catch_240
    move-exception v0

    goto/16 :goto_8d

    :goto_243
    :try_start_243
    invoke-virtual/range {v21 .. v21}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
    :try_end_247
    .catchall {:try_start_243 .. :try_end_247} :catchall_15a

    :goto_247
    :try_start_247
    throw v2
    :try_end_248
    .catchall {:try_start_247 .. :try_end_248} :catchall_248

    :catchall_248
    move-exception v0

    :try_start_249
    invoke-static {v1, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_24d
    .catchall {:try_start_249 .. :try_end_24d} :catchall_22d

    :catchall_24d
    move-exception v0

    move-object/from16 v26, v12

    goto :goto_22e

    :goto_251
    :try_start_251
    throw v1
    :try_end_252
    .catchall {:try_start_251 .. :try_end_252} :catchall_252

    :catchall_252
    move-exception v0

    :try_start_253
    invoke-static {v10, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_257
    .catch Ljava/lang/Exception; {:try_start_253 .. :try_end_257} :catch_240

    :goto_257
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    invoke-virtual/range {v26 .. v26}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public final f(II)Ljava/lang/Integer;
    .registers 19

    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Leg/d;->p:[Ljava/util/ArrayList;

    aget-object v3, v2, p1

    const/16 v4, 0x10

    iget-object v5, v0, Leg/d;->o:[Ljava/util/TreeMap;

    const/4 v6, 0x0

    if-nez v3, :cond_11

    goto/16 :goto_cb

    :cond_11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_19
    :goto_19
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Leg/d$b;

    iget-wide v11, v10, Leg/d$b;->c:J

    cmp-long v13, v7, v11

    if-ltz v13, :cond_19

    invoke-interface {v9}, Ljava/util/Iterator;->remove()V

    iget v11, v10, Leg/d$b;->a:I

    iget v10, v10, Leg/d$b;->b:I

    if-ge v10, v4, :cond_35

    goto :goto_19

    :cond_35
    aget-object v12, v5, p1

    if-nez v12, :cond_40

    new-instance v12, Ljava/util/TreeMap;

    invoke-direct {v12}, Ljava/util/TreeMap;-><init>()V

    aput-object v12, v5, p1

    :cond_40
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/TreeMap;->lowerEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v13

    if-eqz v13, :cond_7e

    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    add-int/2addr v15, v14

    if-ne v15, v11, :cond_7e

    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    add-int/2addr v10, v15

    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7f

    :cond_7e
    move v14, v11

    :goto_7f
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/util/TreeMap;->higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v11

    if-eqz v11, :cond_ac

    add-int v13, v14, v10

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    if-nez v15, :cond_94

    goto :goto_ac

    :cond_94
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-ne v13, v15, :cond_ac

    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    add-int/2addr v10, v13

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ac
    :goto_ac
    invoke-virtual {v12}, Ljava/util/TreeMap;->size()I

    move-result v11

    const/16 v13, 0x80

    if-lt v11, v13, :cond_b6

    goto/16 :goto_19

    :cond_b6
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v12, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_19

    :cond_c3
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_cb

    aput-object v6, v2, p1

    :cond_cb
    :goto_cb
    aget-object v2, v5, p1

    if-nez v2, :cond_d0

    return-object v6

    :cond_d0
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const v7, 0x7fffffff

    move-object v8, v6

    :cond_dc
    :goto_dc
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_106

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    if-gt v1, v9, :cond_dc

    if-ge v9, v7, :cond_dc

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move v7, v9

    goto :goto_dc

    :cond_106
    if-nez v8, :cond_109

    return-object v6

    :cond_109
    invoke-virtual {v2, v8}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sub-int/2addr v7, v1

    if-lt v7, v4, :cond_11f

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11f
    invoke-virtual {v2}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_127

    aput-object v6, v5, p1

    :cond_127
    return-object v8
.end method

.method public final g(ILjava/lang/String;)[B
    .registers 13

    iget-object v0, p0, Leg/d;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p2}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leg/d$a;

    const/4 v2, 0x0

    if-nez v1, :cond_d

    goto/16 :goto_85

    :cond_d
    iget-short v3, v1, Leg/d$a;->a:S

    iget v4, v1, Leg/d$a;->d:I

    if-lez v4, :cond_22

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/16 v7, 0x3e8

    int-to-long v7, v7

    div-long/2addr v5, v7

    long-to-int v6, v5

    if-le v6, v4, :cond_22

    invoke-virtual {v0, p2}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2

    :cond_22
    iget-object v4, p0, Leg/d;->f:[B

    aget-byte v4, v4, v3

    and-int/lit8 v4, v4, 0x7f

    iget-byte v5, v1, Leg/d$a;->f:B

    and-int/lit8 v5, v5, 0x7f

    add-int/lit8 v6, v4, 0x7f

    rem-int/lit16 v6, v6, 0x80

    if-eq v5, v4, :cond_38

    if-ne v5, v6, :cond_35

    goto :goto_38

    :cond_35
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-object v2

    :cond_38
    :goto_38
    new-instance v4, Ljava/io/File;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v3, v8, v9

    const/4 v3, 0x1

    aput-object v5, v8, v3

    invoke-static {v8, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    const-string v7, "%03d.%d"

    invoke-static {v6, v7, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Leg/d;->a:Ljava/io/File;

    invoke-direct {v4, v6, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_5c
    new-instance v5, Ljava/io/RandomAccessFile;

    const-string v6, "r"

    invoke-direct {v5, v4, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_63} :catch_94

    :try_start_63
    iget v4, v1, Leg/d$a;->c:I

    new-array v4, v4, [B

    iget v6, v1, Leg/d$a;->b:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v5, v4}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_70
    .catchall {:try_start_63 .. :try_end_70} :catchall_8d

    :try_start_70
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V

    invoke-virtual {v0, p2}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Leg/d$a;

    if-eq v0, v1, :cond_86

    if-eqz v0, :cond_85

    if-lez p1, :cond_85

    sub-int/2addr p1, v3

    invoke-virtual {p0, p1, p2}, Leg/d;->g(ILjava/lang/String;)[B

    move-result-object p1

    return-object p1

    :cond_85
    :goto_85
    return-object v2

    :cond_86
    sget-object p1, Lag/v;->a:Lag/v;

    invoke-static {p1, v4}, Lag/w;->v(Lk7/c;[B)[B

    move-result-object p1
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_8c} :catch_94

    return-object p1

    :catchall_8d
    move-exception p1

    :try_start_8e
    throw p1
    :try_end_8f
    .catchall {:try_start_8e .. :try_end_8f} :catchall_8f

    :catchall_8f
    move-exception p2

    :try_start_90
    invoke-static {v5, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_90 .. :try_end_94} :catch_94

    :catch_94
    sget-object p1, Lag/g0;->c:Lcc/n;

    return-object v2
.end method

.method public final h()Ljava/io/RandomAccessFile;
    .registers 5

    iget-object v0, p0, Leg/d;->n:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/io/RandomAccessFile;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Leg/d;->a:Ljava/io/File;

    const-string v3, "id.bl"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "rw"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Leg/d;->n:Ljava/io/RandomAccessFile;

    return-object v0
.end method

.method public final i()V
    .registers 6

    const/16 v0, 0x800

    :try_start_2
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Leg/d;->i:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_14

    aget v4, v1, v3

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_14
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Leg/d;->a:Ljava/io/File;

    const-string v3, "cts.bl"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-static {v1, v0}, Lnc/d;->C(Ljava/io/File;[B)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_24} :catch_25

    return-void

    :catch_25
    sget-object v0, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final j(Ljava/lang/String;[BLjava/lang/Long;)V
    .registers 15

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_f0

    invoke-static {p1}, Leg/d;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    rem-int/lit16 v0, v0, 0x200

    iget-object v1, p0, Leg/d;->c:Lag/l;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lag/l;->a(Ljava/lang/Object;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget-object v2, p0, Leg/d;->h:[I

    iget-object v3, p0, Leg/d;->e:Lj$/util/concurrent/ConcurrentHashMap;

    if-eqz p2, :cond_cc

    :try_start_27
    array-length v4, p2

    if-nez v4, :cond_2c

    goto/16 :goto_cc

    :cond_2c
    const/4 v4, 0x0

    if-eqz p3, :cond_3f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/16 v7, 0x3e8

    int-to-long v7, v7

    div-long/2addr v5, v7

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    add-long/2addr v7, v5

    long-to-int p3, v7

    move v8, p3

    goto :goto_40

    :cond_3f
    const/4 v8, 0x0

    :goto_40
    sget-object p3, Lag/v;->a:Lag/v;

    invoke-static {p3, p2}, Lag/w;->m(Lk7/c;[B)[B

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v9

    invoke-virtual {v3, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Leg/d$a;

    if-eqz p3, :cond_76

    iget v5, p3, Leg/d$a;->e:I

    if-ne v5, v9, :cond_76

    iget v5, p3, Leg/d$a;->c:I

    array-length v6, p2

    if-ne v5, v6, :cond_76

    if-lez v8, :cond_72

    iget p2, p3, Leg/d$a;->d:I

    if-eq v8, p2, :cond_72

    const/16 p2, 0x37

    invoke-static {p3, v4, v8, v4, p2}, Leg/d$a;->a(Leg/d$a;IIBI)Leg/d$a;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Leg/d;->b(Ljava/lang/String;Leg/d$a;)V

    invoke-virtual {v3, p1, p2}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6d
    .catchall {:try_start_27 .. :try_end_6d} :catchall_6e

    goto :goto_72

    :catchall_6e
    move-exception v0

    move-object p1, v0

    goto/16 :goto_ec

    :cond_72
    :goto_72
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :cond_76
    :try_start_76
    array-length v4, p2

    invoke-virtual {p0, v0, v4}, Leg/d;->f(II)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_8a

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {p0, v0, p2, v5}, Leg/d;->m(I[BI)V

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_88
    move v6, v4

    goto :goto_98

    :cond_8a
    invoke-virtual {p0, v0, p2}, Leg/d;->d(I[B)J

    move-result-wide v4

    long-to-int v4, v4

    iget-object v5, p0, Leg/d;->g:[I

    aget v6, v5, v0

    array-length v7, p2

    add-int/2addr v6, v7

    aput v6, v5, v0

    goto :goto_88

    :goto_98
    iget-object v4, p0, Leg/d;->f:[B

    aget-byte v10, v4, v0

    new-instance v4, Leg/d$a;

    int-to-short v5, v0

    array-length v7, p2

    invoke-direct/range {v4 .. v10}, Leg/d$a;-><init>(SIIIIB)V

    invoke-virtual {p0, p1, v4}, Leg/d;->b(Ljava/lang/String;Leg/d$a;)V

    invoke-virtual {v3, p1, v4}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_b7

    aget p1, v2, v0

    iget v3, p3, Leg/d$a;->c:I

    sub-int/2addr p1, v3

    aput p1, v2, v0

    iget p1, p3, Leg/d$a;->b:I

    invoke-virtual {p0, v0, p1, v3}, Leg/d;->a(III)V

    :cond_b7
    aget p1, v2, v0

    array-length p2, p2

    add-int/2addr p1, p2

    aput p1, v2, v0

    invoke-virtual {p0, v0}, Leg/d;->k(I)Z

    move-result p1

    if-eqz p1, :cond_e6

    new-instance p1, Leg/b;

    invoke-direct {p1, p0, v0}, Leg/b;-><init>(Leg/d;I)V

    invoke-static {p1}, Lag/g0;->d(Lpc/a;)V

    goto :goto_e6

    :cond_cc
    :goto_cc
    invoke-virtual {v3, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Leg/d$a;

    if-eqz p2, :cond_e6

    invoke-virtual {p0, p1}, Leg/d;->c(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    aget p1, v2, v0

    iget p3, p2, Leg/d$a;->c:I

    sub-int/2addr p1, p3

    aput p1, v2, v0

    iget p1, p2, Leg/d$a;->b:I

    invoke-virtual {p0, v0, p1, p3}, Leg/d;->a(III)V

    :cond_e6
    :goto_e6
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_e8
    .catchall {:try_start_76 .. :try_end_e8} :catchall_6e

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_ec
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1

    :cond_f0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Key cannot be empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k(I)Z
    .registers 9

    iget-boolean v0, p0, Leg/d;->b:Z

    if-eqz v0, :cond_5

    goto :goto_45

    :cond_5
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/16 v2, 0x3e8

    int-to-long v2, v2

    div-long/2addr v0, v2

    long-to-int v1, v0

    iget-object v0, p0, Leg/d;->g:[I

    aget v0, v0, p1

    iget-object v2, p0, Leg/d;->h:[I

    aget v2, v2, p1

    iget-object v3, p0, Leg/d;->i:[I

    aget p1, v3, p1

    sub-int/2addr v1, p1

    iget p1, p0, Leg/d;->j:I

    if-ge v1, p1, :cond_25

    goto :goto_45

    :cond_25
    int-to-long v3, v0

    iget-wide v5, p0, Leg/d;->m:J

    cmp-long p1, v3, v5

    if-gez p1, :cond_2d

    goto :goto_45

    :cond_2d
    int-to-float p1, v2

    int-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    const p1, 0x15180

    div-int/2addr v1, p1

    const/4 p1, 0x3

    if-lt v1, p1, :cond_3d

    iget p1, p0, Leg/d;->l:F

    goto :goto_3f

    :cond_3d
    iget p1, p0, Leg/d;->k:F

    :goto_3f
    cmpl-float p1, v0, p1

    if-ltz p1, :cond_45

    const/4 p1, 0x1

    return p1

    :cond_45
    :goto_45
    const/4 p1, 0x0

    return p1
.end method

.method public final m(I[BI)V
    .registers 10

    iget-object v0, p0, Leg/d;->f:[B

    aget-byte v0, v0, p1

    and-int/lit8 v0, v0, 0x7f

    new-instance v1, Ljava/io/File;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 p1, 0x1

    aput-object v0, v4, p1

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%03d.%d"

    invoke-static {v2, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Leg/d;->a:Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p1, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    invoke-direct {p1, v1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    int-to-long v0, p3

    :try_start_32
    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {p1, p2}, Ljava/io/RandomAccessFile;->write([B)V

    sget-object p2, Lcc/r;->a:Lcc/r;
    :try_end_3a
    .catchall {:try_start_32 .. :try_end_3a} :catchall_3e

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :catchall_3e
    move-exception p2

    :try_start_3f
    throw p2
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_40

    :catchall_40
    move-exception p3

    invoke-static {p1, p2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p3
.end method

###### Class eg.d.a (eg.d$a)
.class public final Leg/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:S

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:B


# direct methods
.method public constructor <init>(SIIIIB)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-short p1, p0, Leg/d$a;->a:S

    iput p2, p0, Leg/d$a;->b:I

    iput p3, p0, Leg/d$a;->c:I

    iput p4, p0, Leg/d$a;->d:I

    iput p5, p0, Leg/d$a;->e:I

    iput-byte p6, p0, Leg/d$a;->f:B

    return-void
.end method

.method public static a(Leg/d$a;IIBI)Leg/d$a;
    .registers 12

    iget-short v1, p0, Leg/d$a;->a:S

    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_8

    iget p1, p0, Leg/d$a;->b:I

    :cond_8
    move v2, p1

    iget v3, p0, Leg/d$a;->c:I

    and-int/lit8 p1, p4, 0x8

    if-eqz p1, :cond_11

    iget p2, p0, Leg/d$a;->d:I

    :cond_11
    move v4, p2

    iget v5, p0, Leg/d$a;->e:I

    and-int/lit8 p1, p4, 0x20

    if-eqz p1, :cond_1a

    iget-byte p3, p0, Leg/d$a;->f:B

    :cond_1a
    move v6, p3

    new-instance v0, Leg/d$a;

    invoke-direct/range {v0 .. v6}, Leg/d$a;-><init>(SIIIIB)V

    return-object v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Leg/d$a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Leg/d$a;

    iget-short v1, p0, Leg/d$a;->a:S

    iget-short v3, p1, Leg/d$a;->a:S

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Leg/d$a;->b:I

    iget v3, p1, Leg/d$a;->b:I

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget v1, p0, Leg/d$a;->c:I

    iget v3, p1, Leg/d$a;->c:I

    if-eq v1, v3, :cond_21

    return v2

    :cond_21
    iget v1, p0, Leg/d$a;->d:I

    iget v3, p1, Leg/d$a;->d:I

    if-eq v1, v3, :cond_28

    return v2

    :cond_28
    iget v1, p0, Leg/d$a;->e:I

    iget v3, p1, Leg/d$a;->e:I

    if-eq v1, v3, :cond_2f

    return v2

    :cond_2f
    iget-byte v1, p0, Leg/d$a;->f:B

    iget-byte p1, p1, Leg/d$a;->f:B

    if-eq v1, p1, :cond_36

    return v2

    :cond_36
    return v0
.end method

.method public final hashCode()I
    .registers 3

    iget-short v0, p0, Leg/d$a;->a:S

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Leg/d$a;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Leg/d$a;->c:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Leg/d$a;->d:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Leg/d$a;->e:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-byte v1, p0, Leg/d$a;->f:B

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    const-string v0, ", offset="

    const-string v1, ", size="

    const-string v2, "IndexEntry(shardId="

    iget-short v3, p0, Leg/d$a;->a:S

    iget v4, p0, Leg/d$a;->b:I

    invoke-static {v2, v3, v0, v4, v1}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Leg/d$a;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ttl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Leg/d$a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hash="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Leg/d$a;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", shardVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Leg/d$a;->f:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class eg.d.b (eg.d$b)
.class public final Leg/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:J


# direct methods
.method public constructor <init>(IJI)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Leg/d$b;->a:I

    iput p4, p0, Leg/d$b;->b:I

    iput-wide p2, p0, Leg/d$b;->c:J

    return-void
.end method

###### Class eg.d.c (eg.d$c)
.class public final Leg/d$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Leg/d$a;

    iget p1, p1, Leg/d$a;->b:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Leg/d$a;

    iget p2, p2, Leg/d$a;->b:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class eg.b (eg.b)
.class public final synthetic Leg/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Leg/d;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Leg/d;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leg/b;->a:Leg/d;

    iput p2, p0, Leg/b;->b:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Leg/b;->a:Leg/d;

    iget-object v1, v0, Leg/d;->c:Lag/l;

    iget v2, p0, Leg/b;->b:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lag/l;->a(Ljava/lang/Object;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_11
    invoke-virtual {v0, v2}, Leg/d;->k(I)Z

    move-result v3
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_24

    if-nez v3, :cond_1b

    :goto_17
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_21

    :cond_1b
    :try_start_1b
    invoke-virtual {v0, v2}, Leg/d;->e(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_24

    goto :goto_17

    :goto_21
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :catchall_24
    move-exception v0

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method
