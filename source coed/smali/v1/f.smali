###### Class v1.f (v1.f)
.class public final Lv1/f;
.super Ljava/lang/Object;


# static fields
.field public static final j:[Ljava/lang/String;


# instance fields
.field public final a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final b:[Ljava/lang/String;

.field public final c:Landroidx/work/impl/WorkDatabase_Impl;

.field public final d:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public volatile e:Z

.field public volatile f:La2/e;

.field public final g:Lv1/f$b;

.field public final h:Lp/b;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "RestrictedApi"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lp/b<",
            "Lv1/f$c;",
            "Lv1/f$d;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Lv1/f$a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "DELETE"

    const-string v1, "INSERT"

    const-string v2, "UPDATE"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lv1/f;->j:[Ljava/lang/String;

    return-void
.end method

.method public varargs constructor <init>(Landroidx/work/impl/WorkDatabase_Impl;Ljava/util/HashMap;Ljava/util/HashMap;[Ljava/lang/String;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p3, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p3, p0, Lv1/f;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-boolean v0, p0, Lv1/f;->e:Z

    new-instance p3, Lp/b;

    invoke-direct {p3}, Lp/b;-><init>()V

    iput-object p3, p0, Lv1/f;->h:Lp/b;

    new-instance p3, Lv1/f$a;

    invoke-direct {p3, p0}, Lv1/f$a;-><init>(Lv1/f;)V

    iput-object p3, p0, Lv1/f;->i:Lv1/f$a;

    iput-object p1, p0, Lv1/f;->c:Landroidx/work/impl/WorkDatabase_Impl;

    new-instance p1, Lv1/f$b;

    array-length p3, p4

    invoke-direct {p1, p3}, Lv1/f$b;-><init>(I)V

    iput-object p1, p0, Lv1/f;->g:Lv1/f$b;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lv1/f;->a:Ljava/util/HashMap;

    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    array-length p1, p4

    new-array p3, p1, [Ljava/lang/String;

    iput-object p3, p0, Lv1/f;->b:[Ljava/lang/String;

    :goto_39
    if-ge v0, p1, :cond_66

    aget-object p3, p4, v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    iget-object v2, p0, Lv1/f;->a:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, p3, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object v2, p4, v0

    invoke-virtual {p2, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_5f

    iget-object p3, p0, Lv1/f;->b:[Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p3, v0

    goto :goto_63

    :cond_5f
    iget-object v1, p0, Lv1/f;->b:[Ljava/lang/String;

    aput-object p3, v1, v0

    :goto_63
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    :cond_66
    invoke-virtual {p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6e
    :goto_6e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    sget-object p4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p3, p4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lv1/f;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6e

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2, p4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    iget-object p4, p0, Lv1/f;->a:Ljava/util/HashMap;

    invoke-virtual {p4, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p4, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6e

    :cond_a2
    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 4

    iget-object v0, p0, Lv1/f;->c:Landroidx/work/impl/WorkDatabase_Impl;

    iget-object v0, v0, Lv1/g;->a:La2/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    iget-object v0, v0, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_28

    iget-boolean v0, p0, Lv1/f;->e:Z

    if-nez v0, :cond_1a

    iget-object v0, p0, Lv1/f;->c:Landroidx/work/impl/WorkDatabase_Impl;

    iget-object v0, v0, Lv1/g;->c:Lz1/b;

    invoke-interface {v0}, Lz1/b;->I()Lz1/a;

    :cond_1a
    iget-boolean v0, p0, Lv1/f;->e:Z

    if-nez v0, :cond_26

    const-string v0, "ROOM"

    const-string v2, "database is not initialized even though it is open"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_26
    const/4 v0, 0x1

    return v0

    :cond_28
    return v1
.end method

.method public final b(Lz1/a;I)V
    .registers 12

    const-string v0, "INSERT OR IGNORE INTO room_table_modification_log VALUES("

    const-string v1, ", 0)"

    invoke-static {p2, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast p1, La2/a;

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lv1/f;->b:[Ljava/lang/String;

    aget-object v0, v0, p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_18
    const/4 v4, 0x3

    if-ge v3, v4, :cond_72

    sget-object v4, Lv1/f;->j:[Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v5, "CREATE TEMP TRIGGER IF NOT EXISTS "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "`"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "room_table_modification_trigger_"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-static {v1, v0, v6, v4, v5}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, " AFTER "

    const-string v6, " ON `"

    invoke-static {v1, v5, v4, v6, v0}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "room_table_modification_log"

    const-string v5, " SET "

    const-string v6, "` BEGIN UPDATE "

    const-string v7, "invalidated"

    invoke-static {v1, v6, v4, v5, v7}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "table_id"

    const-string v5, " = "

    const-string v6, " = 1"

    const-string v8, " WHERE "

    invoke-static {v1, v6, v8, v4, v5}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " AND "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " = 0"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "; END"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, La2/a;->d(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_72
    return-void
.end method

.method public final c(Lz1/a;)V
    .registers 15

    move-object v0, p1

    check-cast v0, La2/a;

    iget-object v0, v0, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v0

    if-eqz v0, :cond_c

    return-void

    :cond_c
    :goto_c
    :try_start_c
    iget-object v0, p0, Lv1/f;->c:Landroidx/work/impl/WorkDatabase_Impl;

    iget-object v0, v0, Lv1/g;->h:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V
    :try_end_17
    .catch Ljava/lang/IllegalStateException; {:try_start_c .. :try_end_17} :catch_26
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_c .. :try_end_17} :catch_23

    :try_start_17
    iget-object v1, p0, Lv1/f;->g:Lv1/f$b;

    invoke-virtual {v1}, Lv1/f$b;->a()[I

    move-result-object v1
    :try_end_1d
    .catchall {:try_start_17 .. :try_end_1d} :catchall_97

    if-nez v1, :cond_29

    :try_start_1f
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_22
    .catch Ljava/lang/IllegalStateException; {:try_start_1f .. :try_end_22} :catch_26
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1f .. :try_end_22} :catch_23

    return-void

    :catch_23
    move-exception p1

    goto/16 :goto_a1

    :catch_26
    move-exception p1

    goto/16 :goto_a1

    :cond_29
    :try_start_29
    array-length v2, v1

    move-object v3, p1

    check-cast v3, La2/a;

    invoke-virtual {v3}, La2/a;->a()V
    :try_end_30
    .catchall {:try_start_29 .. :try_end_30} :catchall_97

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_32
    if-ge v5, v2, :cond_83

    :try_start_34
    aget v6, v1, v5

    const/4 v7, 0x1

    if-eq v6, v7, :cond_7b

    const/4 v7, 0x2

    if-eq v6, v7, :cond_3d

    goto :goto_7e

    :cond_3d
    iget-object v6, p0, Lv1/f;->b:[Ljava/lang/String;

    aget-object v6, v6, v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lv1/f;->j:[Ljava/lang/String;

    const/4 v9, 0x0

    :goto_49
    const/4 v10, 0x3

    if-ge v9, v10, :cond_7e

    aget-object v10, v8, v9

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v11, "DROP TRIGGER IF EXISTS "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "`"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "room_table_modification_trigger_"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "_"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move-object v11, p1

    check-cast v11, La2/a;

    invoke-virtual {v11, v10}, La2/a;->d(Ljava/lang/String;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_49

    :cond_7b
    invoke-virtual {p0, p1, v5}, Lv1/f;->b(Lz1/a;I)V

    :cond_7e
    :goto_7e
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    :catchall_81
    move-exception p1

    goto :goto_99

    :cond_83
    invoke-virtual {v3}, La2/a;->k()V
    :try_end_86
    .catchall {:try_start_34 .. :try_end_86} :catchall_81

    :try_start_86
    invoke-virtual {v3}, La2/a;->b()V

    iget-object v1, p0, Lv1/f;->g:Lv1/f$b;

    monitor-enter v1
    :try_end_8c
    .catchall {:try_start_86 .. :try_end_8c} :catchall_97

    :try_start_8c
    iput-boolean v4, v1, Lv1/f$b;->e:Z

    monitor-exit v1
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_94

    :try_start_8f
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_92
    .catch Ljava/lang/IllegalStateException; {:try_start_8f .. :try_end_92} :catch_26
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_8f .. :try_end_92} :catch_23

    goto/16 :goto_c

    :catchall_94
    move-exception p1

    :try_start_95
    monitor-exit v1
    :try_end_96
    .catchall {:try_start_95 .. :try_end_96} :catchall_94

    :try_start_96
    throw p1

    :catchall_97
    move-exception p1

    goto :goto_9d

    :goto_99
    invoke-virtual {v3}, La2/a;->b()V

    throw p1
    :try_end_9d
    .catchall {:try_start_96 .. :try_end_9d} :catchall_97

    :goto_9d
    :try_start_9d
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1
    :try_end_a1
    .catch Ljava/lang/IllegalStateException; {:try_start_9d .. :try_end_a1} :catch_26
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_9d .. :try_end_a1} :catch_23

    :goto_a1
    const-string v0, "ROOM"

    const-string v1, "Cannot run invalidation tracker. Is the db closed?"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

###### Class v1.f.a (v1.f$a)
.class public final Lv1/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lv1/f;


# direct methods
.method public constructor <init>(Lv1/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/f$a;->a:Lv1/f;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/HashSet;
    .registers 5

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lv1/f$a;->a:Lv1/f;

    iget-object v1, v1, Lv1/f;->c:Landroidx/work/impl/WorkDatabase_Impl;

    new-instance v2, Lvg/o0;

    const-string v3, "SELECT * FROM room_table_modification_log WHERE invalidated = 1;"

    invoke-direct {v2, v3}, Lvg/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v1

    :goto_14
    :try_start_14
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_29

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_27

    goto :goto_14

    :catchall_27
    move-exception v0

    goto :goto_3a

    :cond_29
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_39

    iget-object v1, p0, Lv1/f$a;->a:Lv1/f;

    iget-object v1, v1, Lv1/f;->f:La2/e;

    invoke-virtual {v1}, La2/e;->i()V

    :cond_39
    return-object v0

    :goto_3a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0
.end method

.method public final run()V
    .registers 6

    iget-object v0, p0, Lv1/f$a;->a:Lv1/f;

    iget-object v0, v0, Lv1/f;->c:Landroidx/work/impl/WorkDatabase_Impl;

    iget-object v0, v0, Lv1/g;->h:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    const/4 v1, 0x0

    :try_start_b
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    iget-object v2, p0, Lv1/f$a;->a:Lv1/f;

    invoke-virtual {v2}, Lv1/f;->a()Z

    move-result v2
    :try_end_14
    .catch Ljava/lang/IllegalStateException; {:try_start_b .. :try_end_14} :catch_64
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_b .. :try_end_14} :catch_62
    .catchall {:try_start_b .. :try_end_14} :catchall_60

    if-nez v2, :cond_1a

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :cond_1a
    :try_start_1a
    iget-object v2, p0, Lv1/f$a;->a:Lv1/f;

    iget-object v2, v2, Lv1/f;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2
    :try_end_24
    .catch Ljava/lang/IllegalStateException; {:try_start_1a .. :try_end_24} :catch_64
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1a .. :try_end_24} :catch_62
    .catchall {:try_start_1a .. :try_end_24} :catchall_60

    if-nez v2, :cond_2a

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :cond_2a
    :try_start_2a
    iget-object v2, p0, Lv1/f$a;->a:Lv1/f;

    iget-object v2, v2, Lv1/f;->c:Landroidx/work/impl/WorkDatabase_Impl;

    iget-object v2, v2, Lv1/g;->c:Lz1/b;

    invoke-interface {v2}, Lz1/b;->I()Lz1/a;

    move-result-object v2

    check-cast v2, La2/a;

    iget-object v2, v2, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v2
    :try_end_3c
    .catch Ljava/lang/IllegalStateException; {:try_start_2a .. :try_end_3c} :catch_64
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2a .. :try_end_3c} :catch_62
    .catchall {:try_start_2a .. :try_end_3c} :catchall_60

    if-eqz v2, :cond_42

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :cond_42
    :try_start_42
    iget-object v2, p0, Lv1/f$a;->a:Lv1/f;

    iget-object v2, v2, Lv1/f;->c:Landroidx/work/impl/WorkDatabase_Impl;

    iget-boolean v3, v2, Lv1/g;->f:Z

    if-eqz v3, :cond_6b

    iget-object v2, v2, Lv1/g;->c:Lz1/b;

    invoke-interface {v2}, Lz1/b;->I()Lz1/a;

    move-result-object v2

    check-cast v2, La2/a;

    invoke-virtual {v2}, La2/a;->a()V
    :try_end_55
    .catch Ljava/lang/IllegalStateException; {:try_start_42 .. :try_end_55} :catch_64
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_42 .. :try_end_55} :catch_62
    .catchall {:try_start_42 .. :try_end_55} :catchall_60

    :try_start_55
    invoke-virtual {p0}, Lv1/f$a;->a()Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v2}, La2/a;->k()V
    :try_end_5c
    .catchall {:try_start_55 .. :try_end_5c} :catchall_66

    :try_start_5c
    invoke-virtual {v2}, La2/a;->b()V

    goto :goto_6f

    :catchall_60
    move-exception v1

    goto :goto_b0

    :catch_62
    move-exception v2

    goto :goto_73

    :catch_64
    move-exception v2

    goto :goto_73

    :catchall_66
    move-exception v3

    invoke-virtual {v2}, La2/a;->b()V

    throw v3

    :cond_6b
    invoke-virtual {p0}, Lv1/f$a;->a()Ljava/util/HashSet;

    move-result-object v1
    :try_end_6f
    .catch Ljava/lang/IllegalStateException; {:try_start_5c .. :try_end_6f} :catch_64
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_5c .. :try_end_6f} :catch_62
    .catchall {:try_start_5c .. :try_end_6f} :catchall_60

    :goto_6f
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_7b

    :goto_73
    :try_start_73
    const-string v3, "ROOM"

    const-string v4, "Cannot run invalidation tracker. Is the db closed?"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_60

    goto :goto_6f

    :goto_7b
    if-eqz v1, :cond_af

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_af

    iget-object v0, p0, Lv1/f$a;->a:Lv1/f;

    iget-object v0, v0, Lv1/f;->h:Lp/b;

    monitor-enter v0

    :try_start_88
    iget-object v1, p0, Lv1/f$a;->a:Lv1/f;

    iget-object v1, v1, Lv1/f;->h:Lp/b;

    invoke-virtual {v1}, Lp/b;->iterator()Ljava/util/Iterator;

    move-result-object v1

    check-cast v1, Lp/b$e;

    invoke-virtual {v1}, Lp/b$e;->hasNext()Z

    move-result v2

    if-nez v2, :cond_9c

    monitor-exit v0

    goto :goto_af

    :catchall_9a
    move-exception v1

    goto :goto_ad

    :cond_9c
    invoke-virtual {v1}, Lp/b$e;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv1/f$d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    throw v1

    :goto_ad
    monitor-exit v0
    :try_end_ae
    .catchall {:try_start_88 .. :try_end_ae} :catchall_9a

    throw v1

    :cond_af
    :goto_af
    return-void

    :goto_b0
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

###### Class v1.f.b (v1.f$b)
.class public final Lv1/f$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:[J

.field public final b:[Z

.field public final c:[I

.field public d:Z

.field public e:Z


# direct methods
.method public constructor <init>(I)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, p1, [J

    iput-object v0, p0, Lv1/f$b;->a:[J

    new-array v1, p1, [Z

    iput-object v1, p0, Lv1/f$b;->b:[Z

    new-array p1, p1, [I

    iput-object p1, p0, Lv1/f$b;->c:[I

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3}, Ljava/util/Arrays;->fill([JJ)V

    const/4 p1, 0x0

    invoke-static {v1, p1}, Ljava/util/Arrays;->fill([ZZ)V

    return-void
.end method


# virtual methods
.method public final a()[I
    .registers 10

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lv1/f$b;->d:Z

    if-eqz v0, :cond_41

    iget-boolean v0, p0, Lv1/f$b;->e:Z

    if-eqz v0, :cond_a

    goto :goto_41

    :cond_a
    iget-object v0, p0, Lv1/f$b;->a:[J

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_f
    const/4 v3, 0x1

    if-ge v2, v0, :cond_39

    iget-object v4, p0, Lv1/f$b;->a:[J

    aget-wide v5, v4, v2

    const-wide/16 v7, 0x0

    cmp-long v4, v5, v7

    if-lez v4, :cond_1e

    const/4 v4, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v4, 0x0

    :goto_1f
    iget-object v5, p0, Lv1/f$b;->b:[Z

    aget-boolean v6, v5, v2

    if-eq v4, v6, :cond_30

    iget-object v6, p0, Lv1/f$b;->c:[I

    if-eqz v4, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v3, 0x2

    :goto_2b
    aput v3, v6, v2

    goto :goto_34

    :catchall_2e
    move-exception v0

    goto :goto_44

    :cond_30
    iget-object v3, p0, Lv1/f$b;->c:[I

    aput v1, v3, v2

    :goto_34
    aput-boolean v4, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_39
    iput-boolean v3, p0, Lv1/f$b;->e:Z

    iput-boolean v1, p0, Lv1/f$b;->d:Z

    iget-object v0, p0, Lv1/f$b;->c:[I

    monitor-exit p0

    return-object v0

    :cond_41
    :goto_41
    const/4 v0, 0x0

    monitor-exit p0

    return-object v0

    :goto_44
    monitor-exit p0
    :try_end_45
    .catchall {:try_start_1 .. :try_end_45} :catchall_2e

    throw v0
.end method

###### Class v1.f.c (v1.f$c)
.class public abstract Lv1/f$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation


# virtual methods
.method public abstract a(Ljava/util/Set;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

###### Class v1.f.d (v1.f$d)
.class public final Lv1/f$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation
