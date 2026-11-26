###### Class og.e (og.e)
.class public final Log/e;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lid/i;

.field public static final b:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lid/i;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lid/i;-><init>(I)V

    sput-object v0, Log/e;->a:Lid/i;

    new-instance v0, Lag/z;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lag/z;-><init>(I)V

    sput-object v0, Log/e;->b:Lag/z;

    return-void
.end method

.method public static final a(Landroid/content/Context;Ljh/j;)Ld2/d$a;
    .registers 7

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-class v1, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const p0, 0x10008000

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object p0, p1, Ljh/j;->c:Lfg/c;

    invoke-virtual {p0}, Lfg/c;->e()Ljava/lang/String;

    move-result-object p0

    const-string v1, "_auto_open_vod_id"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance p0, Ld2/d$a;

    invoke-direct {p0}, Ld2/d$a;-><init>()V

    iget-object v1, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const-string v2, "type"

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const-string v3, "title"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->p:Ljava/lang/String;

    if-eqz v1, :cond_45

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_4d

    :cond_45
    sget-object v1, Lvh/f1;->d:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    :goto_4d
    iget-object v2, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const/4 v3, 0x0

    if-nez v1, :cond_54

    move-object v1, v3

    goto :goto_58

    :cond_54
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_58
    const-string v4, "poster_art_uri"

    invoke-virtual {v2, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    if-nez v0, :cond_6b

    goto :goto_6f

    :cond_6b
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_6f
    const-string v0, "intent_uri"

    invoke-virtual {v1, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const-string v1, "poster_art_aspect_ratio"

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget p1, p1, Ljh/j;->e:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const-string v1, "internal_provider_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public static b(Lstudio/scillarium/ottnavigator/b;Landroid/net/Uri;)V
    .registers 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    check-cast p1, Ljava/io/Closeable;

    :try_start_14
    move-object v1, p1

    check-cast v1, Landroid/database/Cursor;

    if-eqz v1, :cond_3a

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_3a

    const-string v2, "_ID"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    :cond_25
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-nez v3, :cond_25

    goto :goto_3a

    :catchall_37
    move-exception v0

    move-object p0, v0

    goto :goto_7e

    :cond_3a
    :goto_3a
    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_3c
    .catchall {:try_start_14 .. :try_end_3c} :catchall_37

    const/4 v1, 0x0

    invoke-static {p1, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7d

    new-instance p1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_54
    if-ge v2, v1, :cond_74

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    sget-object v5, Ld2/e$b;->a:Landroid/net/Uri;

    invoke-static {v5, v3, v4}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v3

    invoke-static {v3}, Landroid/content/ContentProviderOperation;->newDelete(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_54

    :cond_74
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "android.media.tv"

    invoke-virtual {p0, v0, p1}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    :cond_7d
    return-void

    :goto_7e
    :try_start_7e
    throw p0
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_7f

    :catchall_7f
    move-exception v0

    invoke-static {p1, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;)V
    .registers 16

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    new-instance v0, Landroid/content/Intent;

    const-class v2, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sget-object v2, Log/e;->b:Lag/z;

    invoke-virtual {v2, p1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    const-wide/16 v4, -0x1

    const/4 v6, 0x0

    const-string v7, "display_name"

    if-eqz v3, :cond_27

    goto/16 :goto_9b

    :cond_27
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    sget-object v9, Ld2/e$a;->a:Landroid/net/Uri;

    const-string v3, "_id"

    filled-new-array {v3, v7}, [Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v8 .. v13}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    if-eqz v8, :cond_9a

    check-cast v8, Ljava/io/Closeable;

    :try_start_3e
    move-object v9, v8

    check-cast v9, Landroid/database/Cursor;

    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v10

    if-eqz v10, :cond_8d

    :cond_47
    invoke-static {v9}, Ld2/c;->a(Landroid/database/Cursor;)Ld2/c;

    move-result-object v10

    iget-object v11, v10, Ld2/c;->a:Landroid/content/ContentValues;

    invoke-virtual {v11, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_58

    goto :goto_59

    :cond_58
    move-object v10, v6

    :goto_59
    if-eqz v10, :cond_87

    iget-object v9, v10, Ld2/c;->a:Landroid/content/ContentValues;

    invoke-virtual {v9, v3}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v10

    if-nez v10, :cond_65

    move-wide v10, v4

    goto :goto_69

    :cond_65
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    :goto_69
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v2, p1, v10}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v9, v3}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    if-nez v3, :cond_78

    move-wide v9, v4

    goto :goto_7c

    :cond_78
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    :goto_7c
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3
    :try_end_80
    .catchall {:try_start_3e .. :try_end_80} :catchall_84

    invoke-interface {v8}, Ljava/io/Closeable;->close()V

    goto :goto_9b

    :catchall_84
    move-exception v0

    move-object p0, v0

    goto :goto_93

    :cond_87
    :try_start_87
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v10

    if-nez v10, :cond_47

    :cond_8d
    sget-object v3, Lcc/r;->a:Lcc/r;
    :try_end_8f
    .catchall {:try_start_87 .. :try_end_8f} :catchall_84

    invoke-interface {v8}, Ljava/io/Closeable;->close()V

    goto :goto_9a

    :goto_93
    :try_start_93
    throw p0
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_94

    :catchall_94
    move-exception v0

    move-object p1, v0

    invoke-static {v8, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1

    :cond_9a
    :goto_9a
    move-object v3, v6

    :goto_9b
    if-nez v3, :cond_12c

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v8

    iget v8, v8, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-static {v3, v8}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_af

    goto/16 :goto_12b

    :cond_af
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    const-string v9, "TYPE_PREVIEW"

    const-string v10, "type"

    invoke-virtual {v8, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v7, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_c1

    goto :goto_c5

    :cond_c1
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_c5
    const-string v0, "app_link_intent_uri"

    invoke-virtual {v8, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_ca
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v6, Ld2/e$a;->a:Landroid/net/Uri;

    new-instance v7, Ld2/c;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iput-object v8, v7, Ld2/c;->a:Landroid/content/ContentValues;

    invoke-virtual {v7}, Ld2/c;->b()Landroid/content/ContentValues;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0
    :try_end_df
    .catch Ljava/lang/Exception; {:try_start_ca .. :try_end_df} :catch_12b

    if-nez v0, :cond_e2

    goto :goto_12b

    :cond_e2
    invoke-static {v0}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    cmp-long v0, v6, v4

    if-nez v0, :cond_ef

    goto :goto_12b

    :cond_ef
    invoke-virtual {v2, p1, v8}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v6, v7}, Landroid/media/tv/TvContract;->buildChannelLogoUri(J)Landroid/net/Uri;

    move-result-object p1

    :try_start_f6
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_fe
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_f6 .. :try_end_fe} :catch_10f
    .catch Ljava/io/IOException; {:try_start_f6 .. :try_end_fe} :catch_10c

    :try_start_fe
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {v3, v0, v2, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_108
    .catchall {:try_start_fe .. :try_end_108} :catchall_111

    :try_start_108
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_10b
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_108 .. :try_end_10b} :catch_10f
    .catch Ljava/io/IOException; {:try_start_108 .. :try_end_10b} :catch_10c

    goto :goto_126

    :catch_10c
    move-exception v0

    :goto_10d
    move-object p1, v0

    goto :goto_11f

    :catch_10f
    move-exception v0

    goto :goto_10d

    :catchall_111
    move-exception v0

    move-object v2, v0

    if-eqz p1, :cond_11e

    :try_start_115
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_119

    goto :goto_11e

    :catchall_119
    move-exception v0

    move-object p1, v0

    :try_start_11b
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_11e
    :goto_11e
    throw v2
    :try_end_11f
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_11b .. :try_end_11f} :catch_10f
    .catch Ljava/io/IOException; {:try_start_11b .. :try_end_11f} :catch_10c

    :goto_11f
    const-string v0, "ChannelLogoUtils"

    const-string v2, "Failed to store the logo to the system content provider.\n"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_126
    invoke-static {v1, v6, v7}, Ld2/e;->b(Lstudio/scillarium/ottnavigator/b;J)V

    move-object v3, v8

    goto :goto_12c

    :catch_12b
    :goto_12b
    return-void

    :cond_12c
    :goto_12c
    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->d:Lah/p2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static d()Z
    .registers 2

    sget-boolean v0, Lkg/v0$a;->i:Z

    if-nez v0, :cond_5

    goto :goto_36

    :cond_5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_36

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->g()Z

    move-result v0

    if-nez v0, :cond_14

    goto :goto_36

    :cond_14
    sget-object v0, Lkg/g3;->C:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_35

    sget-object v0, Lkg/g3;->D:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_35

    sget-object v0, Lkg/g3;->E:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_35

    sget-object v0, Lkg/g3;->F:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_36

    :cond_35
    return v1

    :cond_36
    :goto_36
    const/4 v0, 0x0

    return v0
.end method

.method public static e(Lstudio/scillarium/ottnavigator/b;Lng/e;Lah/u$a;)Ld2/d$a;
    .registers 7

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-class v1, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const p0, 0x10008000

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string p0, "_auto_open_ch_id"

    iget-object v1, p1, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance p0, Ld2/d$a;

    invoke-direct {p0}, Ld2/d$a;-><init>()V

    iget-object v1, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const-string v2, "type"

    const/4 v3, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object v1, p1, Lng/e;->c:Ljava/lang/String;

    iget-object v2, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const-string v3, "title"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p2, Lah/u$a;->a:Landroid/net/Uri;

    if-nez p2, :cond_3e

    sget-object p2, Lvh/f1;->c:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/Uri;

    :cond_3e
    iget-object v1, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const/4 v2, 0x0

    if-nez p2, :cond_45

    move-object p2, v2

    goto :goto_49

    :cond_45
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_49
    const-string v3, "poster_art_uri"

    invoke-virtual {v1, v3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    if-nez v0, :cond_5d

    move-object v0, v2

    goto :goto_61

    :cond_5d
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_61
    const-string v3, "intent_uri"

    invoke-virtual {v1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const-string v1, "poster_art_aspect_ratio"

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object v0, p1, Lng/e;->a:Ljava/lang/String;

    iget-object v1, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    const-string v3, "internal_provider_id"

    invoke-virtual {v1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lkg/g3;->G:Lkg/g3;

    invoke-virtual {v0, p2}, Lkg/g3;->l(Z)Z

    move-result p2

    if-eqz p2, :cond_ad

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p2

    if-eqz p2, :cond_ad

    invoke-static {p1}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object p2

    if-eqz p2, :cond_ad

    invoke-virtual {p2, p1}, Log/m;->f(Lng/e;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_ad

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iget-object p2, p0, Ld2/b$a;->a:Landroid/content/ContentValues;

    if-nez p1, :cond_a4

    goto :goto_a8

    :cond_a4
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_a8
    const-string p1, "preview_video_uri"

    invoke-virtual {p2, p1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_ad
    return-object p0
.end method

.method public static f()V
    .registers 22

    invoke-static {}, Log/e;->d()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    sget-object v1, Log/e;->a:Lid/i;

    iget v0, v1, Lid/i;->a:I

    sget-object v2, Lid/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    :cond_d
    :goto_d
    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v3

    if-le v3, v0, :cond_20

    :cond_13
    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v3

    if-le v3, v0, :cond_d

    invoke-virtual {v2, v1, v3, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_13

    goto :goto_d

    :cond_20
    if-gtz v3, :cond_23

    return-void

    :cond_23
    add-int/lit8 v4, v3, -0x1

    invoke-virtual {v2, v1, v3, v4}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_d

    :try_start_2b
    sget-object v0, Lkg/g3;->H:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->d:Lah/p2;

    const-string v4, "123"

    invoke-static {v3, v4}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    cmp-long v10, v4, v7

    if-eqz v10, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object v6, v9

    :goto_4c
    if-eqz v0, :cond_62

    const-string v4, "132"

    invoke-static {v3, v4}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    cmp-long v11, v4, v7

    if-eqz v11, :cond_5d

    goto :goto_63

    :cond_5d
    move-object v10, v9

    goto :goto_63

    :catchall_5f
    move-exception v0

    goto/16 :goto_2d3

    :cond_62
    move-object v10, v6

    :goto_63
    if-eqz v0, :cond_76

    const-string v0, "133"

    invoke-static {v3, v0}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    cmp-long v5, v3, v7

    if-eqz v5, :cond_74

    goto :goto_77

    :cond_74
    move-object v0, v9

    goto :goto_77

    :cond_76
    move-object v0, v6

    :goto_77
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    if-eqz v6, :cond_8a

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Ld2/e;->a(J)Landroid/net/Uri;

    move-result-object v4

    invoke-static {v3, v4}, Log/e;->b(Lstudio/scillarium/ottnavigator/b;Landroid/net/Uri;)V

    :cond_8a
    if-eqz v10, :cond_97

    invoke-virtual {v10}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Ld2/e;->a(J)Landroid/net/Uri;

    move-result-object v4

    invoke-static {v3, v4}, Log/e;->b(Lstudio/scillarium/ottnavigator/b;Landroid/net/Uri;)V

    :cond_97
    if-eqz v0, :cond_a4

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Ld2/e;->a(J)Landroid/net/Uri;

    move-result-object v4

    invoke-static {v3, v4}, Log/e;->b(Lstudio/scillarium/ottnavigator/b;Landroid/net/Uri;)V

    :cond_a4
    sget-object v4, Lkg/g3;->C:Lkg/g3;

    invoke-virtual {v4, v2}, Lkg/g3;->l(Z)Z

    move-result v4
    :try_end_aa
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2b .. :try_end_aa} :catch_2d7
    .catchall {:try_start_2b .. :try_end_aa} :catchall_5f

    const-string v5, "channel_id"

    const-string v11, "_auto_open_ch_id"

    const v12, 0x10008000

    const-class v13, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v4, :cond_1cf

    :try_start_b5
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v4

    if-eqz v4, :cond_1cf

    if-eqz v0, :cond_1cf

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c9

    const/4 v4, 0x3

    goto :goto_cb

    :cond_c9
    const/16 v4, 0xa

    :goto_cb
    const/16 v16, 0x2

    invoke-static/range {v16 .. v16}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lah/k5;->b(Ljava/util/List;)Ljava/util/List;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Ljava/lang/Iterable;

    new-instance v8, Ldc/r;

    invoke-direct {v8, v7}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v7, Lkg/f2;

    const/16 v14, 0x19

    invoke-direct {v7, v14}, Lkg/f2;-><init>(I)V

    invoke-static {v8, v7}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v7

    invoke-static {v7, v4}, Lwc/q;->E(Lwc/h;I)Lwc/h;

    move-result-object v4

    new-instance v7, Lkg/g2;

    const/16 v8, 0x1b

    invoke-direct {v7, v8}, Lkg/g2;-><init>(I)V

    invoke-static {v4, v7}, Lwc/q;->D(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v4

    invoke-static {v4}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_106
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1cf

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcc/o;

    iget-object v8, v7, Lcc/o;->a:Ljava/lang/Object;

    check-cast v8, Lng/h;

    iget-object v14, v7, Lcc/o;->b:Ljava/lang/Object;

    check-cast v14, Lng/e;

    iget-object v7, v7, Lcc/o;->c:Ljava/lang/Object;

    check-cast v7, Lah/u$a;

    const/16 v17, 0x3

    invoke-virtual {v8}, Lng/h;->A()Lfg/c;

    move-result-object v15

    invoke-static {v9, v15, v2}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v15

    if-eqz v15, :cond_137

    invoke-virtual {v15}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v18

    move-object/from16 v20, v10

    const-wide/16 v9, 0x3e8

    long-to-double v9, v9

    mul-double v9, v9, v18

    double-to-long v9, v9

    goto :goto_13b

    :cond_137
    move-object/from16 v20, v10

    const-wide/16 v9, 0x0

    :goto_13b
    new-instance v15, Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v15, v2, v13}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v15, v12}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v2, v14, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v15, v11, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "_auto_open_vid_from"

    move-object/from16 v21, v13

    invoke-virtual {v8}, Lng/h;->u()J

    move-result-wide v12

    invoke-virtual {v15, v2, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v2, "_auto_open_vid_pos"

    invoke-virtual {v15, v2, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    invoke-static {v3, v14, v7}, Log/e;->e(Lstudio/scillarium/ottnavigator/b;Lng/e;Lah/u$a;)Ld2/d$a;

    move-result-object v2

    iget-object v2, v2, Ld2/b$a;->a:Landroid/content/ContentValues;

    const/4 v7, 0x1

    invoke-virtual {v15, v7}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    const-string v12, "intent_uri"

    if-nez v7, :cond_171

    const/4 v7, 0x0

    goto :goto_175

    :cond_171
    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_175
    invoke-virtual {v2, v12, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8}, Lng/h;->r()Ljava/lang/String;

    move-result-object v7

    const-string v12, "title"

    invoke-virtual {v2, v12, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v7, v8, Lng/h;->e:Ljava/lang/String;

    if-nez v7, :cond_187

    const-string v7, ""

    :cond_187
    const-string v12, "short_description"

    invoke-virtual {v2, v12, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v5, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {v8}, Lng/h;->p()J

    move-result-wide v7

    long-to-int v8, v7

    const-string v7, "duration_millis"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    long-to-int v7, v9

    const-string v8, "last_playback_position_millis"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v7, "poster_art_aspect_ratio"

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    sget-object v8, Ld2/e$b;->a:Landroid/net/Uri;

    new-instance v9, Ld2/d;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    iput-object v2, v9, Ld2/b;->a:Landroid/content/ContentValues;

    invoke-virtual {v9}, Ld2/d;->a()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {v7, v8, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-object/from16 v10, v20

    move-object/from16 v13, v21

    const/4 v2, 0x1

    const/4 v9, 0x0

    const v12, 0x10008000

    goto/16 :goto_106

    :cond_1cf
    move-object/from16 v20, v10

    move-object/from16 v21, v13

    const/16 v17, 0x3

    sget-object v0, Lkg/g3;->D:Lkg/g3;

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_252

    if-eqz v20, :cond_252

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object/from16 v9, v20

    invoke-virtual {v9, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ef

    const/4 v15, 0x3

    goto :goto_1f1

    :cond_1ef
    const/16 v15, 0xa

    :goto_1f1
    invoke-static {v15}, Log/a;->b(I)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_1fa
    if-ge v8, v7, :cond_252

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    check-cast v10, Lcc/j;

    iget-object v12, v10, Lcc/j;->a:Ljava/lang/Object;

    check-cast v12, Lng/e;

    iget-object v10, v10, Lcc/j;->b:Ljava/lang/Object;

    check-cast v10, Lah/u$a;

    iget-object v13, v12, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0, v13}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_24d

    new-instance v13, Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v14

    move-object/from16 v15, v21

    invoke-direct {v13, v14, v15}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v14, 0x10008000

    invoke-virtual {v13, v14}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v14, v12, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v13, v11, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v3, v12, v10}, Log/e;->e(Lstudio/scillarium/ottnavigator/b;Lng/e;Lah/u$a;)Ld2/d$a;

    move-result-object v10

    iget-object v10, v10, Ld2/b$a;->a:Landroid/content/ContentValues;

    invoke-virtual {v10, v5, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v13

    sget-object v14, Ld2/e$b;->a:Landroid/net/Uri;

    new-instance v2, Ld2/d;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v10, v2, Ld2/b;->a:Landroid/content/ContentValues;

    invoke-virtual {v2}, Ld2/d;->a()Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {v13, v14, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    iget-object v2, v12, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_24f

    :cond_24d
    move-object/from16 v15, v21

    :goto_24f
    move-object/from16 v21, v15

    goto :goto_1fa

    :cond_252
    move-object/from16 v15, v21

    sget-object v0, Lkg/g3;->E:Lkg/g3;

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_2cf

    if-eqz v6, :cond_2cf

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sget-object v2, Lkg/g3;->H:Lkg/g3;

    invoke-virtual {v2, v7}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_26f

    const/16 v14, 0x32

    goto :goto_271

    :cond_26f
    const/16 v14, 0xa

    :goto_271
    invoke-static {v14}, Log/a;->a(I)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v7, 0x0

    :goto_27a
    if-ge v7, v4, :cond_2cf

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lcc/j;

    iget-object v9, v8, Lcc/j;->a:Ljava/lang/Object;

    check-cast v9, Lng/e;

    iget-object v8, v8, Lcc/j;->b:Ljava/lang/Object;

    check-cast v8, Lah/u$a;

    iget-object v10, v9, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2cb

    new-instance v10, Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v10, v12, v15}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v14, 0x10008000

    invoke-virtual {v10, v14}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v12, v9, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v10, v11, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v3, v9, v8}, Log/e;->e(Lstudio/scillarium/ottnavigator/b;Lng/e;Lah/u$a;)Ld2/d$a;

    move-result-object v8

    iget-object v8, v8, Ld2/b$a;->a:Landroid/content/ContentValues;

    invoke-virtual {v8, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    sget-object v12, Ld2/e$b;->a:Landroid/net/Uri;

    new-instance v13, Ld2/d;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    iput-object v8, v13, Ld2/b;->a:Landroid/content/ContentValues;

    invoke-virtual {v13}, Ld2/d;->a()Landroid/content/ContentValues;

    move-result-object v8

    invoke-virtual {v10, v12, v8}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    iget-object v8, v9, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_2ca
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b5 .. :try_end_2ca} :catch_2d7
    .catchall {:try_start_b5 .. :try_end_2ca} :catchall_5f

    goto :goto_27a

    :cond_2cb
    const v14, 0x10008000

    goto :goto_27a

    :cond_2cf
    invoke-virtual {v1}, Lid/i;->release()V

    return-void

    :goto_2d3
    invoke-virtual {v1}, Lid/i;->release()V

    throw v0

    :catch_2d7
    invoke-virtual {v1}, Lid/i;->release()V

    return-void
.end method
