###### Class a2.b (a2.b)
.class public final La2/b;
.super Ljava/lang/Object;

# interfaces
.implements Lz1/b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Lz1/b$a;

.field public final d:Z

.field public final e:Ljava/lang/Object;

.field public f:La2/b$a;

.field public g:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lz1/b$a;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La2/b;->a:Landroid/content/Context;

    iput-object p2, p0, La2/b;->b:Ljava/lang/String;

    iput-object p3, p0, La2/b;->c:Lz1/b$a;

    iput-boolean p4, p0, La2/b;->d:Z

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La2/b;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final I()Lz1/a;
    .registers 2

    invoke-virtual {p0}, La2/b;->a()La2/b$a;

    move-result-object v0

    invoke-virtual {v0}, La2/b$a;->b()Lz1/a;

    move-result-object v0

    return-object v0
.end method

.method public final a()La2/b$a;
    .registers 7

    iget-object v0, p0, La2/b;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, La2/b;->f:La2/b$a;

    if-nez v1, :cond_4b

    const/4 v1, 0x1

    new-array v1, v1, [La2/a;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v2, v3, :cond_37

    iget-object v2, p0, La2/b;->b:Ljava/lang/String;

    if-eqz v2, :cond_37

    iget-boolean v2, p0, La2/b;->d:Z

    if-eqz v2, :cond_37

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, La2/b;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v3

    iget-object v4, p0, La2/b;->b:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, La2/b$a;

    iget-object v4, p0, La2/b;->a:Landroid/content/Context;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, La2/b;->c:Lz1/b$a;

    invoke-direct {v3, v4, v2, v1, v5}, La2/b$a;-><init>(Landroid/content/Context;Ljava/lang/String;[La2/a;Lz1/b$a;)V

    iput-object v3, p0, La2/b;->f:La2/b$a;

    goto :goto_44

    :catchall_35
    move-exception v1

    goto :goto_4f

    :cond_37
    new-instance v2, La2/b$a;

    iget-object v3, p0, La2/b;->a:Landroid/content/Context;

    iget-object v4, p0, La2/b;->b:Ljava/lang/String;

    iget-object v5, p0, La2/b;->c:Lz1/b$a;

    invoke-direct {v2, v3, v4, v1, v5}, La2/b$a;-><init>(Landroid/content/Context;Ljava/lang/String;[La2/a;Lz1/b$a;)V

    iput-object v2, p0, La2/b;->f:La2/b$a;

    :goto_44
    iget-object v1, p0, La2/b;->f:La2/b$a;

    iget-boolean v2, p0, La2/b;->g:Z

    invoke-virtual {v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;->setWriteAheadLoggingEnabled(Z)V

    :cond_4b
    iget-object v1, p0, La2/b;->f:La2/b$a;

    monitor-exit v0

    return-object v1

    :goto_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_3 .. :try_end_50} :catchall_35

    throw v1
.end method

.method public final close()V
    .registers 2

    invoke-virtual {p0}, La2/b;->a()La2/b$a;

    move-result-object v0

    invoke-virtual {v0}, La2/b$a;->close()V

    return-void
.end method

.method public final setWriteAheadLoggingEnabled(Z)V
    .registers 4

    iget-object v0, p0, La2/b;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, La2/b;->f:La2/b$a;

    if-eqz v1, :cond_d

    invoke-virtual {v1, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->setWriteAheadLoggingEnabled(Z)V

    goto :goto_d

    :catchall_b
    move-exception p1

    goto :goto_11

    :cond_d
    :goto_d
    iput-boolean p1, p0, La2/b;->g:Z

    monitor-exit v0

    return-void

    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_b

    throw p1
.end method

###### Class a2.b.a (a2.b$a)
.class public final La2/b$a;
.super Landroid/database/sqlite/SQLiteOpenHelper;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:[La2/a;

.field public final b:Lz1/b$a;

.field public c:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;[La2/a;Lz1/b$a;)V
    .registers 11

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, La2/b$a$a;

    invoke-direct {v5, p4, p3}, La2/b$a$a;-><init>(Lz1/b$a;[La2/a;)V

    const/4 v3, 0x0

    const/16 v4, 0xc

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)V

    iput-object p4, v0, La2/b$a;->b:Lz1/b$a;

    iput-object p3, v0, La2/b$a;->a:[La2/a;

    return-void
.end method

.method public static a([La2/a;Landroid/database/sqlite/SQLiteDatabase;)La2/a;
    .registers 4

    const/4 v0, 0x0

    aget-object v1, p0, v0

    if-eqz v1, :cond_a

    iget-object v1, v1, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    if-ne v1, p1, :cond_a

    goto :goto_11

    :cond_a
    new-instance v1, La2/a;

    invoke-direct {v1, p1}, La2/a;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    aput-object v1, p0, v0

    :goto_11
    aget-object p0, p0, v0

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized b()Lz1/a;
    .registers 3

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, La2/b$a;->c:Z

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget-boolean v1, p0, La2/b$a;->c:Z

    if-eqz v1, :cond_17

    invoke-virtual {p0}, La2/b$a;->close()V

    invoke-virtual {p0}, La2/b$a;->b()Lz1/a;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_2 .. :try_end_13} :catchall_15

    monitor-exit p0

    return-object v0

    :catchall_15
    move-exception v0

    goto :goto_1f

    :cond_17
    :try_start_17
    iget-object v1, p0, La2/b$a;->a:[La2/a;

    invoke-static {v1, v0}, La2/b$a;->a([La2/a;Landroid/database/sqlite/SQLiteDatabase;)La2/a;

    move-result-object v0
    :try_end_1d
    .catchall {:try_start_17 .. :try_end_1d} :catchall_15

    monitor-exit p0

    return-object v0

    :goto_1f
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_15

    throw v0
.end method

.method public final declared-synchronized close()V
    .registers 4

    monitor-enter p0

    :try_start_1
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    iget-object v0, p0, La2/b$a;->a:[La2/a;

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-object v2, v0, v1
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    monitor-exit p0

    return-void

    :catchall_c
    move-exception v0

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v0
.end method

.method public final onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    iget-object v0, p0, La2/b$a;->a:[La2/a;

    invoke-static {v0, p1}, La2/b$a;->a([La2/a;Landroid/database/sqlite/SQLiteDatabase;)La2/a;

    iget-object p1, p0, La2/b$a;->b:Lz1/b$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 7

    iget-object v0, p0, La2/b$a;->a:[La2/a;

    invoke-static {v0, p1}, La2/b$a;->a([La2/a;Landroid/database/sqlite/SQLiteDatabase;)La2/a;

    move-result-object p1

    iget-object v0, p0, La2/b$a;->b:Lz1/b$a;

    check-cast v0, Lv1/h;

    iget-object v1, v0, Lv1/h;->b:Landroidx/work/impl/WorkDatabase_Impl$a;

    const-string v2, "SELECT count(*) FROM sqlite_master WHERE name != \'android_metadata\'"

    invoke-virtual {p1, v2}, La2/a;->h(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_12
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_23

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v3
    :try_end_1d
    .catchall {:try_start_12 .. :try_end_1d} :catchall_21

    if-nez v3, :cond_23

    const/4 v3, 0x1

    goto :goto_24

    :catchall_21
    move-exception p1

    goto :goto_6b

    :cond_23
    const/4 v3, 0x0

    :goto_24
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1, p1}, Landroidx/work/impl/WorkDatabase_Impl$a;->a(Lz1/a;)V

    if-nez v3, :cond_4b

    invoke-virtual {v1, p1}, Landroidx/work/impl/WorkDatabase_Impl$a;->b(Lz1/a;)Lv1/h$b;

    move-result-object v2

    iget-boolean v3, v2, Lv1/h$b;->a:Z

    if-eqz v3, :cond_35

    goto :goto_4b

    :cond_35
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Pre-packaged database has an invalid schema: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lv1/h$b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4b
    :goto_4b
    invoke-virtual {v0, p1}, Lv1/h;->c(Lz1/a;)V

    iget-object p1, v1, Landroidx/work/impl/WorkDatabase_Impl$a;->a:Landroidx/work/impl/WorkDatabase_Impl;

    sget v0, Landroidx/work/impl/WorkDatabase_Impl;->s:I

    iget-object v0, p1, Lv1/g;->g:Ljava/util/List;

    if-eqz v0, :cond_6a

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_5a
    if-ge v4, v0, :cond_6a

    iget-object v1, p1, Lv1/g;->g:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv1/g$b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v4, v4, 0x1

    goto :goto_5a

    :cond_6a
    return-void

    :goto_6b
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw p1
.end method

.method public final onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, La2/b$a;->c:Z

    iget-object v0, p0, La2/b$a;->a:[La2/a;

    invoke-static {v0, p1}, La2/b$a;->a([La2/a;Landroid/database/sqlite/SQLiteDatabase;)La2/a;

    move-result-object p1

    iget-object v0, p0, La2/b$a;->b:Lz1/b$a;

    check-cast v0, Lv1/h;

    invoke-virtual {v0, p1, p2, p3}, Lv1/h;->b(La2/a;II)V

    return-void
.end method

.method public final onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 11

    iget-boolean v0, p0, La2/b$a;->c:Z

    if-nez v0, :cond_f4

    iget-object v0, p0, La2/b$a;->b:Lz1/b$a;

    iget-object v1, p0, La2/b$a;->a:[La2/a;

    invoke-static {v1, p1}, La2/b$a;->a([La2/a;Landroid/database/sqlite/SQLiteDatabase;)La2/a;

    move-result-object p1

    check-cast v0, Lv1/h;

    iget-object v1, v0, Lv1/h;->b:Landroidx/work/impl/WorkDatabase_Impl$a;

    const-string v2, "SELECT 1 FROM sqlite_master WHERE type = \'table\' AND name=\'room_master_table\'"

    invoke-virtual {p1, v2}, La2/a;->h(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_16
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_29

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v3
    :try_end_22
    .catchall {:try_start_16 .. :try_end_22} :catchall_26

    if-eqz v3, :cond_29

    const/4 v3, 0x1

    goto :goto_2a

    :catchall_26
    move-exception p1

    goto/16 :goto_f0

    :cond_29
    const/4 v3, 0x0

    :goto_2a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    const/4 v2, 0x0

    if-eqz v3, :cond_69

    new-instance v1, Lvg/o0;

    const-string v3, "SELECT identity_hash FROM room_master_table WHERE id = 42 LIMIT 1"

    invoke-direct {v1, v3}, Lvg/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, La2/a;->i(Lz1/c;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_3b
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_48

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_45
    .catchall {:try_start_3b .. :try_end_45} :catchall_46

    goto :goto_49

    :catchall_46
    move-exception p1

    goto :goto_65

    :cond_48
    move-object v3, v2

    :goto_49
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    const-string v1, "c103703e120ae8cc73c9248622f3cd1e"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_74

    const-string v1, "49f946663a8deb7054212b8adda248c6"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    goto :goto_74

    :cond_5d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Room cannot verify the data integrity. Looks like you\'ve changed schema but forgot to update the version number. You can simply fix this by increasing the version number."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_65
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_69
    invoke-virtual {v1, p1}, Landroidx/work/impl/WorkDatabase_Impl$a;->b(Lz1/a;)Lv1/h$b;

    move-result-object v1

    iget-boolean v3, v1, Lv1/h$b;->a:Z

    if-eqz v3, :cond_da

    invoke-virtual {v0, p1}, Lv1/h;->c(Lz1/a;)V

    :cond_74
    :goto_74
    iget-object v1, v0, Lv1/h;->b:Landroidx/work/impl/WorkDatabase_Impl$a;

    iget-object v3, v1, Landroidx/work/impl/WorkDatabase_Impl$a;->a:Landroidx/work/impl/WorkDatabase_Impl;

    sget v6, Landroidx/work/impl/WorkDatabase_Impl;->s:I

    iput-object p1, v3, Lv1/g;->a:La2/a;

    const-string v3, "PRAGMA foreign_keys = ON"

    invoke-virtual {p1, v3}, La2/a;->d(Ljava/lang/String;)V

    iget-object v3, v1, Landroidx/work/impl/WorkDatabase_Impl$a;->a:Landroidx/work/impl/WorkDatabase_Impl;

    iget-object v3, v3, Lv1/g;->d:Lv1/f;

    monitor-enter v3

    :try_start_86
    iget-boolean v6, v3, Lv1/f;->e:Z

    if-eqz v6, :cond_95

    const-string v4, "ROOM"

    const-string v6, "Invalidation tracker is initialized twice :/."

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v3

    goto :goto_b9

    :catchall_93
    move-exception p1

    goto :goto_d8

    :cond_95
    const-string v6, "PRAGMA temp_store = MEMORY;"

    invoke-virtual {p1, v6}, La2/a;->d(Ljava/lang/String;)V

    const-string v6, "PRAGMA recursive_triggers=\'ON\';"

    invoke-virtual {p1, v6}, La2/a;->d(Ljava/lang/String;)V

    const-string v6, "CREATE TEMP TABLE room_table_modification_log(table_id INTEGER PRIMARY KEY, invalidated INTEGER NOT NULL DEFAULT 0)"

    invoke-virtual {p1, v6}, La2/a;->d(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lv1/f;->c(Lz1/a;)V

    const-string v6, "UPDATE room_table_modification_log SET invalidated = 0 WHERE invalidated = 1 "

    new-instance v7, La2/e;

    iget-object v8, p1, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v8, v6}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v6

    invoke-direct {v7, v6}, La2/e;-><init>(Landroid/database/sqlite/SQLiteStatement;)V

    iput-object v7, v3, Lv1/f;->f:La2/e;

    iput-boolean v4, v3, Lv1/f;->e:Z

    monitor-exit v3
    :try_end_b9
    .catchall {:try_start_86 .. :try_end_b9} :catchall_93

    :goto_b9
    iget-object v3, v1, Landroidx/work/impl/WorkDatabase_Impl$a;->a:Landroidx/work/impl/WorkDatabase_Impl;

    iget-object v3, v3, Lv1/g;->g:Ljava/util/List;

    if-eqz v3, :cond_d5

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    :goto_c3
    if-ge v5, v3, :cond_d5

    iget-object v4, v1, Landroidx/work/impl/WorkDatabase_Impl$a;->a:Landroidx/work/impl/WorkDatabase_Impl;

    iget-object v4, v4, Lv1/g;->g:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lv1/g$b;

    invoke-virtual {v4, p1}, Lv1/g$b;->a(La2/a;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_c3

    :cond_d5
    iput-object v2, v0, Lv1/h;->a:Lv1/a;

    return-void

    :goto_d8
    :try_start_d8
    monitor-exit v3
    :try_end_d9
    .catchall {:try_start_d8 .. :try_end_d9} :catchall_93

    throw p1

    :cond_da
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Pre-packaged database has an invalid schema: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Lv1/h$b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_f0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_f4
    return-void
.end method

.method public final onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, La2/b$a;->c:Z

    iget-object v0, p0, La2/b$a;->a:[La2/a;

    invoke-static {v0, p1}, La2/b$a;->a([La2/a;Landroid/database/sqlite/SQLiteDatabase;)La2/a;

    move-result-object p1

    iget-object v0, p0, La2/b$a;->b:Lz1/b$a;

    invoke-virtual {v0, p1, p2, p3}, Lz1/b$a;->b(La2/a;II)V

    return-void
.end method

###### Class a2.b.a.C0002a (a2.b$a$a)
.class public final La2/b$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/database/DatabaseErrorHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lz1/b$a;

.field public final synthetic b:[La2/a;


# direct methods
.method public constructor <init>(Lz1/b$a;[La2/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La2/b$a$a;->a:Lz1/b$a;

    iput-object p2, p0, La2/b$a$a;->b:[La2/a;

    return-void
.end method


# virtual methods
.method public final onCorruption(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 4

    iget-object v0, p0, La2/b$a$a;->b:[La2/a;

    invoke-static {v0, p1}, La2/b$a;->a([La2/a;Landroid/database/sqlite/SQLiteDatabase;)La2/a;

    move-result-object p1

    iget-object v0, p0, La2/b$a$a;->a:Lz1/b$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Corruption reported by sqlite on database: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SupportSQLite"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p1, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-nez v1, :cond_34

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lz1/b$a;->a(Ljava/lang/String;)V

    return-void

    :cond_34
    const/4 v1, 0x0

    :try_start_35
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->getAttachedDbs()Ljava/util/List;

    move-result-object v1
    :try_end_39
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_35 .. :try_end_39} :catch_3c
    .catchall {:try_start_35 .. :try_end_39} :catchall_3a

    goto :goto_3c

    :catchall_3a
    move-exception p1

    goto :goto_40

    :catch_3c
    :goto_3c
    :try_start_3c
    invoke-virtual {p1}, La2/a;->close()V
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_3f} :catch_62
    .catchall {:try_start_3c .. :try_end_3f} :catchall_3a

    goto :goto_63

    :goto_40
    if-eqz v1, :cond_5a

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_46
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lz1/b$a;->a(Ljava/lang/String;)V

    goto :goto_46

    :cond_5a
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lz1/b$a;->a(Ljava/lang/String;)V

    :cond_61
    throw p1

    :catch_62
    nop

    :goto_63
    if-eqz v1, :cond_7d

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_69
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_84

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lz1/b$a;->a(Ljava/lang/String;)V

    goto :goto_69

    :cond_7d
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lz1/b$a;->a(Ljava/lang/String;)V

    :cond_84
    return-void
.end method
