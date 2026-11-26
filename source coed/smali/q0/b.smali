###### Class q0.b (q0.b)
.class public final Lq0/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lv/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/f<",
            "Lq0/b$d;",
            "Landroid/content/pm/ProviderInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final b:Ld7/y;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lv/f;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lv/f;-><init>(I)V

    sput-object v0, Lq0/b;->a:Lv/f;

    new-instance v0, Ld7/y;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ld7/y;-><init>(I)V

    sput-object v0, Lq0/b;->b:Ld7/y;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/util/List;)Lq0/i;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    const-string v0, "FontProvider.getFontFamilyResult"

    invoke-static {v0}, Lc2/a;->a(Ljava/lang/String;)V

    :try_start_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_5f

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lq0/c;

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1f

    if-lt v4, v5, :cond_3c

    iget-object v4, v3, Lq0/c;->e:Ljava/lang/String;

    invoke-static {v4}, Ll0/f;->c(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v5

    if-eqz v5, :cond_3c

    invoke-static {v5}, Ll0/f;->d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;

    move-result-object v5

    if-eqz v5, :cond_3c

    new-instance v5, Lq0/j;

    iget-object v3, v3, Lq0/c;->f:Ljava/lang/String;

    invoke-direct {v5, v4, v3}, Lq0/j;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    new-array v3, v3, [Lq0/j;

    aput-object v5, v3, v1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5c

    :cond_3c
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-static {v4, v3, v5}, Lq0/b;->b(Landroid/content/pm/PackageManager;Lq0/c;Landroid/content/res/Resources;)Landroid/content/pm/ProviderInfo;

    move-result-object v4

    if-nez v4, :cond_53

    new-instance p0, Lq0/i;

    invoke-direct {p0}, Lq0/i;-><init>()V
    :try_end_4f
    .catchall {:try_start_5 .. :try_end_4f} :catchall_68

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p0

    :cond_53
    :try_start_53
    iget-object v4, v4, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    invoke-static {p0, v3, v4}, Lq0/b;->c(Landroid/content/Context;Lq0/c;Ljava/lang/String;)[Lq0/j;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_5c
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_5f
    new-instance p0, Lq0/i;

    invoke-direct {p0, v0}, Lq0/i;-><init>(Ljava/util/ArrayList;)V
    :try_end_64
    .catchall {:try_start_53 .. :try_end_64} :catchall_68

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p0

    :catchall_68
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public static b(Landroid/content/pm/PackageManager;Lq0/c;Landroid/content/res/Resources;)Landroid/content/pm/ProviderInfo;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    sget-object v0, Lq0/b;->b:Ld7/y;

    sget-object v1, Lq0/b;->a:Lv/f;

    const-string v2, "Found content provider "

    const-string v3, "No package found for authority: "

    const-string v4, "FontProvider.getProvider"

    invoke-static {v4}, Lc2/a;->a(Ljava/lang/String;)V

    :try_start_d
    iget-object v4, p1, Lq0/c;->d:Ljava/util/List;
    :try_end_f
    .catchall {:try_start_d .. :try_end_f} :catchall_d9

    iget-object v5, p1, Lq0/c;->a:Ljava/lang/String;

    iget-object p1, p1, Lq0/c;->b:Ljava/lang/String;

    const/4 v6, 0x0

    if-eqz v4, :cond_17

    goto :goto_1b

    :cond_17
    :try_start_17
    invoke-static {p2, v6}, Lk0/f;->b(Landroid/content/res/Resources;I)Ljava/util/List;

    move-result-object v4

    :goto_1b
    new-instance p2, Lq0/b$d;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object v5, p2, Lq0/b$d;->a:Ljava/lang/String;

    iput-object p1, p2, Lq0/b$d;->b:Ljava/lang/String;

    iput-object v4, p2, Lq0/b$d;->c:Ljava/util/List;

    invoke-virtual {v1, p2}, Lv/f;->b(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/ProviderInfo;
    :try_end_2c
    .catchall {:try_start_17 .. :try_end_2c} :catchall_d9

    if-eqz v7, :cond_32

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object v7

    :cond_32
    :try_start_32
    invoke-virtual {p0, v5, v6}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object v7

    if-eqz v7, :cond_c7

    iget-object v3, v7, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ad

    iget-object p1, v7, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    const/16 v2, 0x40

    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, p0

    const/4 v3, 0x0

    :goto_51
    if-ge v3, v2, :cond_5f

    aget-object v5, p0, v3

    invoke-virtual {v5}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    :cond_5f
    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 p0, 0x0

    :goto_63
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    if-ge p0, v2, :cond_a8

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v4, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-eq v3, v5, :cond_82

    goto :goto_9b

    :cond_82
    const/4 v3, 0x0

    :goto_83
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_a1

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-static {v5, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-nez v5, :cond_9e

    :goto_9b
    add-int/lit8 p0, p0, 0x1

    goto :goto_63

    :cond_9e
    add-int/lit8 v3, v3, 0x1

    goto :goto_83

    :cond_a1
    invoke-virtual {v1, p2, v7}, Lv/f;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a4
    .catchall {:try_start_32 .. :try_end_a4} :catchall_d9

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object v7

    :cond_a8
    invoke-static {}, Landroid/os/Trace;->endSection()V

    const/4 p0, 0x0

    return-object p0

    :cond_ad
    :try_start_ad
    new-instance p0, Landroid/content/pm/PackageManager$NameNotFoundException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", but package was not "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c7
    new-instance p0, Landroid/content/pm/PackageManager$NameNotFoundException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_d9
    .catchall {:try_start_ad .. :try_end_d9} :catchall_d9

    :catchall_d9
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public static c(Landroid/content/Context;Lq0/c;Ljava/lang/String;)[Lq0/j;
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-string v2, "content"

    const-string v3, "FontProvider.query"

    invoke-static {v3}, Lc2/a;->a(Ljava/lang/String;)V

    :try_start_b
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Landroid/net/Uri$Builder;

    invoke-direct {v4}, Landroid/net/Uri$Builder;-><init>()V

    invoke-virtual {v4, v2}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v4

    new-instance v5, Landroid/net/Uri$Builder;

    invoke-direct {v5}, Landroid/net/Uri$Builder;-><init>()V

    invoke-virtual {v5, v2}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v2, "file"

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    if-ge v2, v5, :cond_44

    new-instance v2, Lq0/b$b;

    invoke-direct {v2, v0, v4}, Lq0/b$b;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    goto :goto_49

    :cond_44
    new-instance v2, Lq0/b$c;

    invoke-direct {v2, v0, v4}, Lq0/b$c;-><init>(Landroid/content/Context;Landroid/net/Uri;)V
    :try_end_49
    .catchall {:try_start_b .. :try_end_49} :catchall_118

    :goto_49
    const/4 v5, 0x0

    :try_start_4a
    const-string v6, "_id"

    const-string v7, "file_id"

    const-string v8, "font_ttc_index"

    const-string v9, "font_variation_settings"

    const-string v10, "font_weight"

    const-string v11, "font_italic"

    const-string v12, "result_code"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/String;

    move-result-object v0

    const-string v6, "ContentQueryWrapper.query"

    invoke-static {v6}, Lc2/a;->a(Ljava/lang/String;)V
    :try_end_61
    .catchall {:try_start_4a .. :try_end_61} :catchall_b1

    move-object/from16 v6, p1

    :try_start_63
    iget-object v6, v6, Lq0/c;->c:Ljava/lang/String;

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v4, v0, v6}, Lq0/b$a;->a(Landroid/net/Uri;[Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_6d
    .catchall {:try_start_63 .. :try_end_6d} :catchall_10a

    :try_start_6d
    invoke-static {}, Landroid/os/Trace;->endSection()V

    if-eqz v5, :cond_f5

    invoke-interface {v5}, Landroid/database/Cursor;->getCount()I

    move-result v6

    if-lez v6, :cond_f5

    const-string v3, "result_code"

    invoke-interface {v5, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const-string v7, "_id"

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    const-string v8, "file_id"

    invoke-interface {v5, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    const-string v9, "font_ttc_index"

    invoke-interface {v5, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    const-string v10, "font_weight"

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    const-string v11, "font_italic"

    invoke-interface {v5, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    :goto_a1
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v12

    if-eqz v12, :cond_f4

    const/4 v12, -0x1

    if-eq v3, v12, :cond_b3

    invoke-interface {v5, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    move/from16 v17, v13

    goto :goto_b5

    :catchall_b1
    move-exception v0

    goto :goto_10f

    :cond_b3
    const/16 v17, 0x0

    :goto_b5
    if-eq v9, v12, :cond_bd

    invoke-interface {v5, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    move v14, v13

    goto :goto_be

    :cond_bd
    const/4 v14, 0x0

    :goto_be
    if-ne v8, v12, :cond_cb

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    invoke-static {v4, v12, v13}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v12

    :goto_c8
    move-object v13, v12

    const/4 v12, -0x1

    goto :goto_d4

    :cond_cb
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    invoke-static {v1, v12, v13}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v12

    goto :goto_c8

    :goto_d4
    if-eq v10, v12, :cond_db

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    goto :goto_dd

    :cond_db
    const/16 v15, 0x190

    :goto_dd
    if-eq v11, v12, :cond_e9

    invoke-interface {v5, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    const/4 v0, 0x1

    if-ne v12, v0, :cond_e9

    const/16 v16, 0x1

    goto :goto_eb

    :cond_e9
    const/16 v16, 0x0

    :goto_eb
    new-instance v12, Lq0/j;

    invoke-direct/range {v12 .. v17}, Lq0/j;-><init>(Landroid/net/Uri;IIZI)V

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_f3
    .catchall {:try_start_6d .. :try_end_f3} :catchall_b1

    goto :goto_a1

    :cond_f4
    move-object v3, v6

    :cond_f5
    if-eqz v5, :cond_fa

    :try_start_f7
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_fa
    invoke-interface {v2}, Lq0/b$a;->close()V

    const/4 v0, 0x0

    new-array v0, v0, [Lq0/j;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lq0/j;
    :try_end_106
    .catchall {:try_start_f7 .. :try_end_106} :catchall_118

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object v0

    :catchall_10a
    move-exception v0

    :try_start_10b
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
    :try_end_10f
    .catchall {:try_start_10b .. :try_end_10f} :catchall_b1

    :goto_10f
    if-eqz v5, :cond_114

    :try_start_111
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_114
    invoke-interface {v2}, Lq0/b$a;->close()V

    throw v0
    :try_end_118
    .catchall {:try_start_111 .. :try_end_118} :catchall_118

    :catchall_118
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
.end method

###### Class q0.b.a (q0.b$a)
.class public interface abstract Lq0/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Landroid/net/Uri;[Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
.end method

.method public abstract close()V
.end method

###### Class q0.b.C0306b (q0.b$b)
.class public final Lq0/b$b;
.super Ljava/lang/Object;

# interfaces
.implements Lq0/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/content/ContentProviderClient;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p1

    iput-object p1, p0, Lq0/b$b;->a:Landroid/content/ContentProviderClient;

    return-void
.end method


# virtual methods
.method public final a(Landroid/net/Uri;[Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .registers 12

    const-string v3, "query = ?"

    const/4 v7, 0x0

    iget-object v0, p0, Lq0/b$b;->a:Landroid/content/ContentProviderClient;

    if-nez v0, :cond_8

    return-object v7

    :cond_8
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    :try_start_d
    invoke-virtual/range {v0 .. v6}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_11} :catch_12

    return-object p1

    :catch_12
    move-exception v0

    move-object p1, v0

    const-string p2, "FontsProvider"

    const-string p3, "Unable to query the content provider"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v7
.end method

.method public final close()V
    .registers 2

    iget-object v0, p0, Lq0/b$b;->a:Landroid/content/ContentProviderClient;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/content/ContentProviderClient;->release()Z

    :cond_7
    return-void
.end method

###### Class q0.b.c (q0.b$c)
.class public final Lq0/b$c;
.super Ljava/lang/Object;

# interfaces
.implements Lq0/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Landroid/content/ContentProviderClient;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p1

    iput-object p1, p0, Lq0/b$c;->a:Landroid/content/ContentProviderClient;

    return-void
.end method


# virtual methods
.method public final a(Landroid/net/Uri;[Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .registers 12

    const-string v3, "query = ?"

    const/4 v7, 0x0

    iget-object v0, p0, Lq0/b$c;->a:Landroid/content/ContentProviderClient;

    if-nez v0, :cond_8

    return-object v7

    :cond_8
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    :try_start_d
    invoke-virtual/range {v0 .. v6}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_11} :catch_12

    return-object p1

    :catch_12
    move-exception v0

    move-object p1, v0

    const-string p2, "FontsProvider"

    const-string p3, "Unable to query the content provider"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v7
.end method

.method public final close()V
    .registers 3

    iget-object v0, p0, Lq0/b$c;->a:Landroid/content/ContentProviderClient;

    if-eqz v0, :cond_1b

    instance-of v1, v0, Ljava/lang/AutoCloseable;

    if-eqz v1, :cond_e

    check-cast v0, Ljava/lang/AutoCloseable;

    invoke-interface {v0}, Ljava/lang/AutoCloseable;->close()V

    return-void

    :cond_e
    instance-of v1, v0, Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_18

    check-cast v0, Ljava/util/concurrent/ExecutorService;

    invoke-static {v0}, Lk0/e;->a(Ljava/util/concurrent/ExecutorService;)V

    return-void

    :cond_18
    invoke-virtual {v0}, Landroid/content/ContentProviderClient;->release()Z

    :cond_1b
    return-void
.end method

###### Class q0.b.d (q0.b$d)
.class public final Lq0/b$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation
.end field


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lq0/b$d;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lq0/b$d;

    iget-object v1, p0, Lq0/b$d;->a:Ljava/lang/String;

    iget-object v3, p1, Lq0/b$d;->a:Ljava/lang/String;

    invoke-static {v1, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lq0/b$d;->b:Ljava/lang/String;

    iget-object v3, p1, Lq0/b$d;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lq0/b$d;->c:Ljava/util/List;

    iget-object p1, p1, Lq0/b$d;->c:Ljava/util/List;

    invoke-static {v1, p1}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    return v0

    :cond_2b
    return v2
.end method

.method public final hashCode()I
    .registers 6

    iget-object v0, p0, Lq0/b$d;->a:Ljava/lang/String;

    iget-object v1, p0, Lq0/b$d;->b:Ljava/lang/String;

    iget-object v2, p0, Lq0/b$d;->c:Ljava/util/List;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    invoke-static {v3}, Lj$/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
