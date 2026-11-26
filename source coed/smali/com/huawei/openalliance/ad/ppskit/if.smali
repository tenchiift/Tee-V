###### Class com.huawei.openalliance.ad.ppskit.Cif (com.huawei.openalliance.ad.ppskit.if)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/if;
.super Landroid/database/sqlite/SQLiteOpenHelper;


# static fields
.field protected static a:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private b:Landroid/database/sqlite/SQLiteDatabase;

.field private c:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/if;->c:I

    return-void
.end method

.method private a(IZ)V
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->c()Lcom/huawei/openalliance/ad/ppskit/ig;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    if-eqz p2, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ig;->e()V

    goto :goto_14

    :catchall_f
    move-exception p1

    goto :goto_29

    :cond_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ig;->d()V

    :goto_14
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_19
    .catch Lcom/huawei/openalliance/ad/ppskit/jb; {:try_start_0 .. :try_end_19} :catch_1f
    .catchall {:try_start_0 .. :try_end_19} :catchall_f

    :goto_19
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catch_1f
    :try_start_1f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "initTables error"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_f

    goto :goto_19

    :goto_29
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw p1
.end method

.method private a(Landroid/database/sqlite/SQLiteDatabase;Lcom/huawei/openalliance/ad/ppskit/ij;)Z
    .registers 16

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_3
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ij;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ij;->b()[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ij;->c()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ij;->d()[Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ij;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ij;->f()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ij;->g()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ij;->h()Ljava/lang/String;

    move-result-object v12

    move-object v4, p1

    invoke-virtual/range {v4 .. v12}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_3c

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result p1
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_2e} :catch_39
    .catchall {:try_start_3 .. :try_end_2e} :catchall_36

    if-lez p1, :cond_31

    goto :goto_32

    :cond_31
    const/4 v1, 0x0

    :goto_32
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return v1

    :catchall_36
    move-exception v0

    move-object p1, v0

    goto :goto_57

    :catch_39
    move-exception v0

    move-object p1, v0

    goto :goto_40

    :cond_3c
    :goto_3c
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_56

    :goto_40
    :try_start_40
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p2

    const-string v0, "query exception\uff1a%s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_55
    .catchall {:try_start_40 .. :try_end_55} :catchall_36

    goto :goto_3c

    :goto_56
    return v2

    :goto_57
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p1
.end method

.method private g(Ljava/lang/String;)Z
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->c()Lcom/huawei/openalliance/ad/ppskit/ig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ig;->a(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public declared-synchronized a(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 8

    const-string v0, "update "

    monitor-enter p0

    :try_start_3
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_c

    goto :goto_3c

    :catchall_c
    move-exception p1

    :try_start_d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p2

    const-string p3, "update %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p4

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p4, v1, v2

    invoke-static {p2, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3b
    .catchall {:try_start_d .. :try_end_3b} :catchall_3e

    const/4 p1, 0x0

    :goto_3c
    monitor-exit p0

    return p1

    :catchall_3e
    move-exception p1

    :try_start_3f
    monitor-exit p0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_9} :catch_c
    .catchall {:try_start_1 .. :try_end_9} :catchall_a

    goto :goto_16

    :catchall_a
    move-exception p1

    goto :goto_18

    :catch_c
    :try_start_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "delete ex"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_a

    const/4 p1, 0x0

    :goto_16
    monitor-exit p0

    return p1

    :goto_18
    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_a

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Landroid/content/ContentValues;)J
    .registers 8

    const-string v0, "insert ex "

    monitor-enter p0

    :try_start_3
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, p2}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_d

    goto :goto_3a

    :catchall_d
    move-exception p1

    :try_start_e
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p2

    const-string v1, "insert ex %s"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {p2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x3

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V
    :try_end_38
    .catchall {:try_start_e .. :try_end_38} :catchall_3c

    const-wide/16 p1, -0x1

    :goto_3a
    monitor-exit p0

    return-wide p1

    :catchall_3c
    move-exception p1

    :try_start_3d
    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .registers 4

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-object p1

    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 16

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v7, p5

    move-object v8, p6

    invoke-virtual/range {v0 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_13

    monitor-exit p0

    return-object p1

    :catchall_13
    move-exception v0

    move-object p1, v0

    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_13

    throw p1
.end method

.method public abstract a()Ljava/lang/String;
.end method

.method public a(Ljava/lang/String;)V
    .registers 7

    const-string v0, " DROP TABLE _temp_"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->g(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_18

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const-string p1, "tableName: %s is invalid"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_18
    :try_start_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_29} :catch_2a

    return-void

    :catch_2a
    move-exception v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v2

    aput-object v0, v4, v3

    const-string p1, "delete temp tableName: %s failed, exception: %s"

    invoke-static {v1, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/content/ContentValues;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    if-eqz p4, :cond_4c

    :try_start_3
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_32

    if-eqz v0, :cond_a

    goto :goto_4c

    :cond_a
    :try_start_a
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_34

    :try_start_e
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_15
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, p3, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_15

    :catchall_29
    move-exception p1

    goto :goto_36

    :cond_2b
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_2e
    .catchall {:try_start_e .. :try_end_2e} :catchall_29

    :goto_2e
    :try_start_2e
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_43

    :catchall_32
    move-exception p1

    goto :goto_57

    :catchall_34
    move-exception p1

    const/4 v0, 0x0

    :goto_36
    :try_start_36
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p2

    const-string p3, "update "

    const/4 p4, 0x5

    invoke-static {p4, p2, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_45

    if-eqz v0, :cond_43

    goto :goto_2e

    :cond_43
    :goto_43
    monitor-exit p0

    return-void

    :catchall_45
    move-exception p1

    if-eqz v0, :cond_4b

    :try_start_48
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    :cond_4b
    throw p1

    :cond_4c
    :goto_4c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "nothing update, items is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_48 .. :try_end_55} :catchall_32

    monitor-exit p0

    return-void

    :goto_57
    :try_start_57
    monitor-exit p0
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_32

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    if-eqz p3, :cond_3d

    :try_start_3
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_33

    if-eqz v0, :cond_a

    goto :goto_3d

    :cond_a
    :try_start_a
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_35

    :try_start_e
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_15
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_15

    :catchall_29
    move-exception p1

    goto :goto_37

    :cond_2b
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_2e
    .catchall {:try_start_e .. :try_end_2e} :catchall_29

    :try_start_2e
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_33

    monitor-exit p0

    return-void

    :catchall_33
    move-exception p1

    goto :goto_48

    :catchall_35
    move-exception p1

    const/4 v0, 0x0

    :goto_37
    if-eqz v0, :cond_3c

    :try_start_39
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    :cond_3c
    throw p1

    :cond_3d
    :goto_3d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "noting delete, items is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_46
    .catchall {:try_start_39 .. :try_end_46} :catchall_33

    monitor-exit p0

    return-void

    :goto_48
    :try_start_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_33

    throw p1
.end method

.method public declared-synchronized a(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/ij;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    if-eqz p1, :cond_6f

    :try_start_3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_52

    if-eqz v0, :cond_a

    goto :goto_6f

    :cond_a
    const/4 v0, 0x0

    :try_start_b
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_54

    :try_start_f
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/ij;

    invoke-direct {p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Landroid/database/sqlite/SQLiteDatabase;Lcom/huawei/openalliance/ad/ppskit/ij;)Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ij;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ij;->k()Landroid/content/ContentValues;

    move-result-object v4

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ij;->i()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ij;->j()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_16

    :catchall_3c
    move-exception p1

    move-object v0, v1

    goto :goto_55

    :cond_3f
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ij;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ij;->k()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {v1, v3, v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    goto :goto_16

    :cond_4b
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_4e
    .catchall {:try_start_f .. :try_end_4e} :catchall_3c

    :try_start_4e
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_64

    :catchall_52
    move-exception p1

    goto :goto_6d

    :catchall_54
    move-exception p1

    :goto_55
    :try_start_55
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "insertOrUpdate "

    const/4 v3, 0x5

    invoke-static {v3, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_5f
    .catchall {:try_start_55 .. :try_end_5f} :catchall_66

    if-eqz v0, :cond_64

    :try_start_61
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_52

    :cond_64
    :goto_64
    monitor-exit p0

    return-void

    :catchall_66
    move-exception p1

    if-eqz v0, :cond_6c

    :try_start_69
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    :cond_6c
    throw p1

    :goto_6d
    monitor-exit p0
    :try_end_6e
    .catchall {:try_start_69 .. :try_end_6e} :catchall_52

    throw p1

    :cond_6f
    :goto_6f
    monitor-exit p0

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 7

    const-string v0, " DROP TABLE "

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->g(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_18

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const-string p1, "tableName: %s is invalid"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_18
    :try_start_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_29} :catch_2a

    return-void

    :catch_2a
    move-exception v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v2

    aput-object v0, v4, v3

    const-string p1, "delete table: %s fail, exception: %s"

    invoke-static {v1, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized b(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/ij;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_37

    if-eqz v0, :cond_9

    monitor-exit p0

    return-void

    :cond_9
    const/4 v0, 0x0

    :try_start_a
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_39

    :try_start_e
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/ij;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ij;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ij;->k()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {v1, v3, v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    goto :goto_15

    :catchall_2d
    move-exception p1

    move-object v0, v1

    goto :goto_3a

    :cond_30
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_33
    .catchall {:try_start_e .. :try_end_33} :catchall_2d

    :try_start_33
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    goto :goto_76

    :catchall_37
    move-exception p1

    goto :goto_7f

    :catchall_39
    move-exception p1

    :goto_3a
    :try_start_3a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "insert ex %s"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insert ex "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x3

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V
    :try_end_71
    .catchall {:try_start_3a .. :try_end_71} :catchall_78

    if-eqz v0, :cond_76

    :try_start_73
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_37

    :cond_76
    :goto_76
    monitor-exit p0

    return-void

    :catchall_78
    move-exception p1

    if-eqz v0, :cond_7e

    :try_start_7b
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    :cond_7e
    throw p1

    :goto_7f
    monitor-exit p0
    :try_end_80
    .catchall {:try_start_7b .. :try_end_80} :catchall_37

    throw p1
.end method

.method public abstract c()Lcom/huawei/openalliance/ad/ppskit/ig;
.end method

.method public c(Ljava/lang/String;)V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object p1

    const-string v0, "executeSQL error"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/jb;

    const-string v0, "execute sql failed"

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public declared-synchronized close()V
    .registers 2

    monitor-enter p0

    :try_start_1
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-gtz v0, :cond_f

    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_d

    goto :goto_f

    :catchall_d
    move-exception v0

    goto :goto_11

    :cond_f
    :goto_f
    monitor-exit p0

    return-void

    :goto_11
    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_d

    throw v0
.end method

.method public declared-synchronized d()V
    .registers 2

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->close()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public d(Ljava/lang/String;)[Ljava/lang/String;
    .registers 6

    const-string v0, "get new tableName: "

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->g(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50

    const-string v1, " select * from "

    const-string v2, " order by _id asc LIMIT 1"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_11
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    invoke-interface {v2}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object p1
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_1e} :catch_24
    .catchall {:try_start_11 .. :try_end_1e} :catchall_22

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    return-object p1

    :catchall_22
    move-exception p1

    goto :goto_4a

    :catch_24
    :try_start_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object v1

    const-string v3, "getColumnNames error"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " column names failed"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_4a
    .catchall {:try_start_24 .. :try_end_4a} :catchall_22

    :goto_4a
    if-eqz v2, :cond_4f

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_4f
    throw p1

    :cond_50
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "tableName: "

    const-string v2, " is invalid"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public e(Ljava/lang/String;)Z
    .registers 7

    const-string v0, "query tableName: "

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->g(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4f

    const/4 v1, 0x0

    :try_start_9
    const-string v2, "select count(1) as c from sqlite_master where type =\'table\' and name = ?"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_27

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result p1
    :try_end_24
    .catchall {:try_start_9 .. :try_end_24} :catchall_2b

    if-lez p1, :cond_27

    const/4 v3, 0x1

    :cond_27
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return v3

    :catchall_2b
    :try_start_2b
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_48
    .catchall {:try_start_2b .. :try_end_48} :catchall_48

    :catchall_48
    move-exception p1

    if-eqz v1, :cond_4e

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_4e
    throw p1

    :cond_4f
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "tableName: "

    const-string v2, " is invalid"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public f(Ljava/lang/String;)V
    .registers 5

    const-string v0, " ALTER TABLE "

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->g(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    :try_start_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " RENAME TO _temp_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_22

    return-void

    :catchall_22
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/if;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "modifyTableName fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "modify tableName: "

    const-string v2, " name failed"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3f
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "tableName: "

    const-string v2, " is invalid"

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->c:I

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/if;->a(IZ)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    return-void
.end method

.method public onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p1, 0x0

    invoke-direct {p0, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->a(IZ)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/if;->b:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p1, 0x0

    invoke-direct {p0, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->a(IZ)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    return-void
.end method
