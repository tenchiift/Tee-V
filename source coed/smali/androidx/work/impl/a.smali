###### Class androidx.work.impl.a (androidx.work.impl.a)
.class public final Landroidx/work/impl/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Landroidx/work/impl/a$a;

.field public static final b:Landroidx/work/impl/a$b;

.field public static final c:Landroidx/work/impl/a$c;

.field public static final d:Landroidx/work/impl/a$d;

.field public static final e:Landroidx/work/impl/a$e;

.field public static final f:Landroidx/work/impl/a$f;

.field public static final g:Landroidx/work/impl/a$g;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Landroidx/work/impl/a$a;

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lw1/a;-><init>(II)V

    sput-object v0, Landroidx/work/impl/a;->a:Landroidx/work/impl/a$a;

    new-instance v0, Landroidx/work/impl/a$b;

    const/4 v1, 0x3

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lw1/a;-><init>(II)V

    sput-object v0, Landroidx/work/impl/a;->b:Landroidx/work/impl/a$b;

    new-instance v0, Landroidx/work/impl/a$c;

    const/4 v1, 0x5

    invoke-direct {v0, v2, v1}, Lw1/a;-><init>(II)V

    sput-object v0, Landroidx/work/impl/a;->c:Landroidx/work/impl/a$c;

    new-instance v0, Landroidx/work/impl/a$d;

    const/4 v1, 0x6

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lw1/a;-><init>(II)V

    sput-object v0, Landroidx/work/impl/a;->d:Landroidx/work/impl/a$d;

    new-instance v0, Landroidx/work/impl/a$e;

    const/16 v1, 0x8

    invoke-direct {v0, v2, v1}, Lw1/a;-><init>(II)V

    sput-object v0, Landroidx/work/impl/a;->e:Landroidx/work/impl/a$e;

    new-instance v0, Landroidx/work/impl/a$f;

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lw1/a;-><init>(II)V

    sput-object v0, Landroidx/work/impl/a;->f:Landroidx/work/impl/a$f;

    new-instance v0, Landroidx/work/impl/a$g;

    const/16 v1, 0xb

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lw1/a;-><init>(II)V

    sput-object v0, Landroidx/work/impl/a;->g:Landroidx/work/impl/a$g;

    return-void
.end method

###### Class androidx.work.impl.a.C0044a (androidx.work.impl.a$a)
.class public final Landroidx/work/impl/a$a;
.super Lw1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(Lz1/a;)V
    .registers 3

    check-cast p1, La2/a;

    const-string v0, "CREATE TABLE IF NOT EXISTS `SystemIdInfo` (`work_spec_id` TEXT NOT NULL, `system_id` INTEGER NOT NULL, PRIMARY KEY(`work_spec_id`), FOREIGN KEY(`work_spec_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE )"

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    const-string v0, "INSERT INTO SystemIdInfo(work_spec_id, system_id) SELECT work_spec_id, alarm_id AS system_id FROM alarmInfo"

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    const-string v0, "DROP TABLE IF EXISTS alarmInfo"

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    const-string v0, "INSERT OR IGNORE INTO worktag(tag, work_spec_id) SELECT worker_class_name AS tag, id AS work_spec_id FROM workspec"

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class androidx.work.impl.a.b (androidx.work.impl.a$b)
.class public final Landroidx/work/impl/a$b;
.super Lw1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(Lz1/a;)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_d

    const-string v0, "UPDATE workspec SET schedule_requested_at=0 WHERE state NOT IN (2, 3, 5) AND schedule_requested_at=-1 AND interval_duration<>0"

    check-cast p1, La2/a;

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

###### Class androidx.work.impl.a.c (androidx.work.impl.a$c)
.class public final Landroidx/work/impl/a$c;
.super Lw1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(Lz1/a;)V
    .registers 3

    check-cast p1, La2/a;

    const-string v0, "ALTER TABLE workspec ADD COLUMN `trigger_content_update_delay` INTEGER NOT NULL DEFAULT -1"

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    const-string v0, "ALTER TABLE workspec ADD COLUMN `trigger_max_content_delay` INTEGER NOT NULL DEFAULT -1"

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class androidx.work.impl.a.d (androidx.work.impl.a$d)
.class public final Landroidx/work/impl/a$d;
.super Lw1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(Lz1/a;)V
    .registers 3

    const-string v0, "CREATE TABLE IF NOT EXISTS `WorkProgress` (`work_spec_id` TEXT NOT NULL, `progress` BLOB NOT NULL, PRIMARY KEY(`work_spec_id`), FOREIGN KEY(`work_spec_id`) REFERENCES `WorkSpec`(`id`) ON UPDATE CASCADE ON DELETE CASCADE )"

    check-cast p1, La2/a;

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class androidx.work.impl.a.e (androidx.work.impl.a$e)
.class public final Landroidx/work/impl/a$e;
.super Lw1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(Lz1/a;)V
    .registers 3

    const-string v0, "CREATE INDEX IF NOT EXISTS `index_WorkSpec_period_start_time` ON `workspec` (`period_start_time`)"

    check-cast p1, La2/a;

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class androidx.work.impl.a.f (androidx.work.impl.a$f)
.class public final Landroidx/work/impl/a$f;
.super Lw1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(Lz1/a;)V
    .registers 3

    const-string v0, "ALTER TABLE workspec ADD COLUMN `run_in_foreground` INTEGER NOT NULL DEFAULT 0"

    check-cast p1, La2/a;

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class androidx.work.impl.a.g (androidx.work.impl.a$g)
.class public final Landroidx/work/impl/a$g;
.super Lw1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(Lz1/a;)V
    .registers 3

    const-string v0, "ALTER TABLE workspec ADD COLUMN `out_of_quota_policy` INTEGER NOT NULL DEFAULT 0"

    check-cast p1, La2/a;

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class androidx.work.impl.a.h (androidx.work.impl.a$h)
.class public final Landroidx/work/impl/a$h;
.super Lw1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# instance fields
.field public final c:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 4

    invoke-direct {p0, p2, p3}, Lw1/a;-><init>(II)V

    iput-object p1, p0, Landroidx/work/impl/a$h;->c:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a(Lz1/a;)V
    .registers 7

    iget v0, p0, Lw1/a;->b:I

    const/16 v1, 0xa

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "reschedule_needed"

    if-lt v0, v1, :cond_1f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v4, v1, v2

    aput-object v0, v1, v3

    check-cast p1, La2/a;

    const-string v0, "INSERT OR REPLACE INTO `Preference` (`key`, `long_value`) VALUES (@key, @long_value)"

    iget-object p1, p1, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p1, v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1f
    iget-object p1, p0, Landroidx/work/impl/a$h;->c:Landroid/content/Context;

    const-string v0, "androidx.work.util.preferences"

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

###### Class androidx.work.impl.a.i (androidx.work.impl.a$i)
.class public final Landroidx/work/impl/a$i;
.super Lw1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "i"
.end annotation


# instance fields
.field public final c:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const/16 v0, 0x9

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lw1/a;-><init>(II)V

    iput-object p1, p0, Landroidx/work/impl/a$i;->c:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a(Lz1/a;)V
    .registers 16

    check-cast p1, La2/a;

    const-string v0, "CREATE TABLE IF NOT EXISTS `Preference` (`key` TEXT NOT NULL, `long_value` INTEGER, PRIMARY KEY(`key`))"

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    iget-object v0, p1, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    iget-object v1, p0, Landroidx/work/impl/a$i;->c:Landroid/content/Context;

    const-string v2, "androidx.work.util.preferences"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "reschedule_needed"

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x2

    const-string v8, "INSERT OR REPLACE INTO `Preference` (`key`, `long_value`) VALUES (@key, @long_value)"

    const-string v9, "last_cancel_all_time_ms"

    if-nez v5, :cond_26

    invoke-interface {v2, v9}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_62

    :cond_26
    const-wide/16 v10, 0x0

    invoke-interface {v2, v9, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_34

    const-wide/16 v10, 0x1

    :cond_34
    invoke-virtual {p1}, La2/a;->a()V

    :try_start_37
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v12, v7, [Ljava/lang/Object;

    aput-object v9, v12, v3

    aput-object v5, v12, v6

    invoke-virtual {v0, v8, v12}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v9, v7, [Ljava/lang/Object;

    aput-object v4, v9, v3

    aput-object v5, v9, v6

    invoke-virtual {v0, v8, v9}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p1}, La2/a;->k()V
    :try_end_5f
    .catchall {:try_start_37 .. :try_end_5f} :catchall_b6

    invoke-virtual {p1}, La2/a;->b()V

    :cond_62
    const-string v2, "androidx.work.util.id"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "next_job_scheduler_id"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_78

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_77

    goto :goto_78

    :cond_77
    return-void

    :cond_78
    :goto_78
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "next_alarm_manager_id"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    invoke-virtual {p1}, La2/a;->a()V

    :try_start_85
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v10, v7, [Ljava/lang/Object;

    aput-object v2, v10, v3

    aput-object v4, v10, v6

    invoke-virtual {v0, v8, v10}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v4, v7, [Ljava/lang/Object;

    aput-object v5, v4, v3

    aput-object v2, v4, v6

    invoke-virtual {v0, v8, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p1}, La2/a;->k()V
    :try_end_ad
    .catchall {:try_start_85 .. :try_end_ad} :catchall_b1

    invoke-virtual {p1}, La2/a;->b()V

    return-void

    :catchall_b1
    move-exception v0

    invoke-virtual {p1}, La2/a;->b()V

    throw v0

    :catchall_b6
    move-exception v0

    invoke-virtual {p1}, La2/a;->b()V

    throw v0
.end method
