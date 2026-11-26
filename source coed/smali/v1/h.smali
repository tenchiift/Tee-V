###### Class v1.h (v1.h)
.class public final Lv1/h;
.super Lz1/b$a;


# instance fields
.field public a:Lv1/a;

.field public final b:Landroidx/work/impl/WorkDatabase_Impl$a;


# direct methods
.method public constructor <init>(Lv1/a;Landroidx/work/impl/WorkDatabase_Impl$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/h;->a:Lv1/a;

    iput-object p2, p0, Lv1/h;->b:Landroidx/work/impl/WorkDatabase_Impl$a;

    return-void
.end method


# virtual methods
.method public final b(La2/a;II)V
    .registers 15

    iget-object v0, p0, Lv1/h;->a:Lv1/a;

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lv1/h;->b:Landroidx/work/impl/WorkDatabase_Impl$a;

    if-eqz v0, :cond_e7

    iget-object v0, v0, Lv1/a;->d:Lv1/g$d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-ne p2, p3, :cond_12

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_6d

    :cond_12
    if-le p3, p2, :cond_16

    const/4 v4, 0x1

    goto :goto_17

    :cond_16
    const/4 v4, 0x0

    :goto_17
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v6, p2

    :cond_1d
    if-eqz v4, :cond_22

    if-ge v6, p3, :cond_6c

    goto :goto_24

    :cond_22
    if-le v6, p3, :cond_6c

    :goto_24
    iget-object v7, v0, Lv1/g$d;->a:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/TreeMap;

    if-nez v7, :cond_33

    goto :goto_6a

    :cond_33
    if-eqz v4, :cond_3a

    invoke-virtual {v7}, Ljava/util/TreeMap;->descendingKeySet()Ljava/util/NavigableSet;

    move-result-object v8

    goto :goto_3e

    :cond_3a
    invoke-virtual {v7}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v8

    :goto_3e
    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_42
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_67

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-eqz v4, :cond_59

    if-gt v10, p3, :cond_42

    if-le v10, v6, :cond_42

    goto :goto_5d

    :cond_59
    if-lt v10, p3, :cond_42

    if-ge v10, v6, :cond_42

    :goto_5d
    invoke-virtual {v7, v9}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v6, v10

    const/4 v7, 0x1

    goto :goto_68

    :cond_67
    const/4 v7, 0x0

    :goto_68
    if-nez v7, :cond_1d

    :goto_6a
    const/4 v0, 0x0

    goto :goto_6d

    :cond_6c
    move-object v0, v5

    :goto_6d
    if-eqz v0, :cond_e7

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const-string p3, "SELECT name FROM sqlite_master WHERE type = \'trigger\'"

    invoke-virtual {p1, p3}, La2/a;->h(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p3

    :goto_7a
    :try_start_7a
    invoke-interface {p3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_8a

    invoke-interface {p3, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_87
    .catchall {:try_start_7a .. :try_end_87} :catchall_88

    goto :goto_7a

    :catchall_88
    move-exception p1

    goto :goto_e3

    :cond_8a
    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    :cond_91
    :goto_91
    if-ge v2, p3, :cond_ad

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    check-cast v1, Ljava/lang/String;

    const-string v4, "room_fts_content_sync_"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_91

    const-string v4, "DROP TRIGGER IF EXISTS "

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, La2/a;->d(Ljava/lang/String;)V

    goto :goto_91

    :cond_ad
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_b1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_c1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lw1/a;

    invoke-virtual {p3, p1}, Lw1/a;->a(Lz1/a;)V

    goto :goto_b1

    :cond_c1
    invoke-virtual {v3, p1}, Landroidx/work/impl/WorkDatabase_Impl$a;->b(Lz1/a;)Lv1/h$b;

    move-result-object p2

    iget-boolean p3, p2, Lv1/h$b;->a:Z

    if-eqz p3, :cond_cd

    invoke-virtual {p0, p1}, Lv1/h;->c(Lz1/a;)V

    return-void

    :cond_cd
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Migration didn\'t properly handle: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lv1/h$b;->b:Ljava/lang/String;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_e3
    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_e7
    iget-object v0, p0, Lv1/h;->a:Lv1/a;

    if-eqz v0, :cond_13d

    if-le p2, p3, :cond_f2

    iget-boolean v4, v0, Lv1/a;->i:Z

    if-eqz v4, :cond_f2

    goto :goto_f7

    :cond_f2
    iget-boolean v0, v0, Lv1/a;->h:Z

    if-eqz v0, :cond_f7

    goto :goto_f8

    :cond_f7
    :goto_f7
    const/4 v1, 0x0

    :goto_f8
    if-nez v1, :cond_13d

    const-string p2, "DROP TABLE IF EXISTS `Dependency`"

    invoke-virtual {p1, p2}, La2/a;->d(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `WorkSpec`"

    invoke-virtual {p1, p2}, La2/a;->d(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `WorkTag`"

    invoke-virtual {p1, p2}, La2/a;->d(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `SystemIdInfo`"

    invoke-virtual {p1, p2}, La2/a;->d(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `WorkName`"

    invoke-virtual {p1, p2}, La2/a;->d(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `WorkProgress`"

    invoke-virtual {p1, p2}, La2/a;->d(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `Preference`"

    invoke-virtual {p1, p2}, La2/a;->d(Ljava/lang/String;)V

    iget-object p2, v3, Landroidx/work/impl/WorkDatabase_Impl$a;->a:Landroidx/work/impl/WorkDatabase_Impl;

    sget p3, Landroidx/work/impl/WorkDatabase_Impl;->s:I

    iget-object p3, p2, Lv1/g;->g:Ljava/util/List;

    if-eqz p3, :cond_139

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    :goto_129
    if-ge v2, p3, :cond_139

    iget-object v0, p2, Lv1/g;->g:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv1/g$b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_129

    :cond_139
    invoke-virtual {v3, p1}, Landroidx/work/impl/WorkDatabase_Impl$a;->a(Lz1/a;)V

    return-void

    :cond_13d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, " to "

    const-string v1, " was required but not found. Please provide the necessary Migration path via RoomDatabase.Builder.addMigration(Migration ...) or allow for destructive migrations via one of the RoomDatabase.Builder.fallbackToDestructiveMigration* methods."

    const-string v2, "A migration from "

    invoke-static {v2, p2, v0, p3, v1}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Lz1/a;)V
    .registers 3

    check-cast p1, La2/a;

    const-string v0, "CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)"

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    const-string v0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'c103703e120ae8cc73c9248622f3cd1e\')"

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class v1.h.a (v1.h$a)
.class public abstract Lv1/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

###### Class v1.h.b (v1.h$b)
.class public final Lv1/h$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(ZLjava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lv1/h$b;->a:Z

    iput-object p2, p0, Lv1/h$b;->b:Ljava/lang/String;

    return-void
.end method
