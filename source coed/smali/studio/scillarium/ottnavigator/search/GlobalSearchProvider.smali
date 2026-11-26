###### Class studio.scillarium.ottnavigator.search.GlobalSearchProvider (studio.scillarium.ottnavigator.search.GlobalSearchProvider)
.class public final Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;
.super Landroid/content/ContentProvider;


# static fields
.field public static final d:[Ljava/lang/String;


# instance fields
.field public final a:Lcc/n;

.field public final b:Lcc/n;

.field public final c:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    const-string v11, "suggest_intent_data_id"

    const-string v12, "suggest_intent_extra_data"

    const-string v0, "_id"

    const-string v1, "suggest_text_1"

    const-string v2, "suggest_text_2"

    const-string v3, "suggest_result_card_image"

    const-string v4, "suggest_content_type"

    const-string v5, "suggest_video_width"

    const-string v6, "suggest_video_height"

    const-string v7, "suggest_production_year"

    const-string v8, "suggest_duration"

    const-string v9, "suggest_intent_action"

    const-string v10, "suggest_intent_data"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->d:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    new-instance v0, Lah/i4;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->a:Lcc/n;

    new-instance v0, Lah/f0;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->b:Lcc/n;

    new-instance v0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;

    invoke-direct {v0, p0}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;-><init>(Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->c:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;

    return-void
.end method

.method public static final a(Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;)V
    .registers 5

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lah/u3;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1, v2}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

.method public static b(ILng/e;)[Ljava/lang/Object;
    .registers 10

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_10

    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    if-nez v1, :cond_12

    :cond_10
    const-string v1, "Live TV"

    :cond_12
    iget-object v2, p1, Lng/e;->e:Ljava/lang/String;

    const/16 v3, 0x780

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x438

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p1, Lng/e;->a:Ljava/lang/String;

    const-string v6, "ottnav://channel/"

    invoke-static {v6, v5}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object p1, p1, Lng/e;->a:Ljava/lang/String;

    const/16 v6, 0xd

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object p0, v6, v7

    const/4 p0, 0x1

    aput-object v0, v6, p0

    const/4 p0, 0x2

    aput-object v1, v6, p0

    const/4 p0, 0x3

    aput-object v2, v6, p0

    const-string p0, "video/broadcast"

    const/4 v0, 0x4

    aput-object p0, v6, v0

    const/4 p0, 0x5

    aput-object v3, v6, p0

    const/4 p0, 0x6

    aput-object v4, v6, p0

    const/4 p0, 0x7

    const/4 v0, 0x0

    aput-object v0, v6, p0

    const/16 p0, 0x8

    aput-object v0, v6, p0

    const-string p0, "android.intent.action.VIEW"

    const/16 v0, 0x9

    aput-object p0, v6, v0

    const/16 p0, 0xa

    aput-object v5, v6, p0

    const/16 p0, 0xb

    aput-object p1, v6, p0

    const-string p0, "channel"

    const/16 p1, 0xc

    aput-object p0, v6, p1

    return-object v6
.end method

.method public static c(Ljava/lang/String;)[Ljava/lang/Object;
    .registers 6

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "Loading "

    const-string v2, " content..."

    invoke-static {v1, p0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Please wait while OTT loads "

    const-string v3, " data"

    invoke-static {v2, p0, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0xd

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v2

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object p0, v4, v0

    const/4 p0, 0x3

    const/4 v0, 0x0

    aput-object v0, v4, p0

    const-string p0, "text/plain"

    const/4 v1, 0x4

    aput-object p0, v4, v1

    const/4 p0, 0x5

    aput-object v3, v4, p0

    const/4 p0, 0x6

    aput-object v3, v4, p0

    const/4 p0, 0x7

    aput-object v0, v4, p0

    const/16 p0, 0x8

    aput-object v0, v4, p0

    const/16 p0, 0x9

    aput-object v0, v4, p0

    const/16 p0, 0xa

    aput-object v0, v4, p0

    const/16 p0, 0xb

    aput-object v0, v4, p0

    const-string p0, "loading"

    const/16 v0, 0xc

    aput-object p0, v4, v0

    return-object v4
.end method

.method public static d(ILjh/j;)[Ljava/lang/Object;
    .registers 9

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v0}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    iget-object p1, p1, Ljh/j;->i:Ljava/lang/String;

    const/16 v2, 0x780

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x438

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "ottnav://vod/"

    invoke-static {v4, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xd

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p0, v5, v6

    const/4 p0, 0x1

    aput-object v1, v5, p0

    const-string p0, "VOD Content"

    const/4 v1, 0x2

    aput-object p0, v5, v1

    const/4 p0, 0x3

    aput-object p1, v5, p0

    const-string p0, "video/*"

    const/4 p1, 0x4

    aput-object p0, v5, p1

    const/4 p0, 0x5

    aput-object v2, v5, p0

    const/4 p0, 0x6

    aput-object v3, v5, p0

    const/4 p0, 0x7

    const/4 p1, 0x0

    aput-object p1, v5, p0

    const/16 p0, 0x8

    aput-object p1, v5, p0

    const-string p0, "android.intent.action.VIEW"

    const/16 p1, 0x9

    aput-object p0, v5, p1

    const/16 p0, 0xa

    aput-object v4, v5, p0

    const/16 p0, 0xb

    aput-object v0, v5, p0

    const-string p0, "vod"

    const/16 p1, 0xc

    aput-object p0, v5, p1

    return-object v5
.end method


# virtual methods
.method public final delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

.method public final getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_12

    const-string p1, "vnd.android.cursor.dir/vnd.android.search.suggest"

    return-object p1

    :cond_12
    const/4 p1, 0x0

    return-object p1
.end method

.method public final insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public final onCreate()Z
    .registers 2

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->c:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;

    invoke-static {v0}, Lah/d1;->a(Lah/d1$a;)V

    const/4 v0, 0x1

    return v0
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 13

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->b:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/UriMatcher;

    invoke-virtual {p2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p2

    const/4 p3, 0x0

    const/4 p4, 0x1

    if-ne p2, p4, :cond_1ac

    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1ac

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Landroid/database/MatrixCursor;

    sget-object p5, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->d:[Ljava/lang/String;

    invoke-direct {p2, p5}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    sget p5, Ljg/a;->b:I

    const/4 v0, 0x2

    and-int/2addr p5, v0

    const/4 v1, 0x0

    const/16 v2, 0x32

    if-ne p5, v0, :cond_79

    :try_start_2c
    sget-object p5, Lah/e2;->a:Lah/e2;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p5, Lah/e2;->e:Lah/i0;

    sget-object v0, Lng/b;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/c;

    const/16 v3, 0x3e

    invoke-static {p5, v0, v1, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object p5

    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    const/4 v0, 0x0

    :cond_46
    :goto_46
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_82

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_46

    add-int/lit8 v4, v0, 0x1

    invoke-static {v0, v3}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->b(ILng/e;)[Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_6f} :catch_74

    if-lt v4, v2, :cond_72

    goto :goto_82

    :cond_72
    move v0, v4

    goto :goto_46

    :catch_74
    move-exception p5

    invoke-static {p5, p3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_82

    :cond_79
    const-string p5, "live"

    invoke-static {p5}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->c(Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object p5

    invoke-virtual {p2, p5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_82
    :goto_82
    sget p5, Ljg/a;->b:I

    const/16 v0, 0x80

    and-int/2addr p5, v0

    if-ne p5, v0, :cond_1a2

    :try_start_89
    sget-object p5, Lkg/g3;->m3:Lkg/g3;

    invoke-virtual {p5, p4}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int p5, v3

    if-le p5, v2, :cond_93

    goto :goto_94

    :cond_93
    move v2, p5

    :goto_94
    new-instance p5, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p5, p4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sget-object p4, Log/a0;->c:Ljava/util/List;

    check-cast p4, Ljava/lang/Iterable;

    instance-of v0, p4, Ljava/util/Collection;

    const/4 v3, 0x3

    const/16 v4, 0x3e8

    if-eqz v0, :cond_b2

    move-object v0, p4

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b2

    goto/16 :goto_15d

    :catch_af
    move-exception p1

    goto/16 :goto_19e

    :cond_b2
    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_b6
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_15d

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/a0$a;

    iget-object v0, v0, Log/a0$a;->j:Log/m;

    if-eqz v0, :cond_c7

    goto :goto_c8

    :cond_c7
    move-object v0, p3

    :goto_c8
    invoke-virtual {v0}, Log/m;->k()Lpc/r;

    move-result-object v0

    if-eqz v0, :cond_b6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    if-lt p4, v3, :cond_15d

    sget-object p4, Log/a0;->c:Ljava/util/List;

    check-cast p4, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_e1
    :goto_e1
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_fe

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Log/a0$a;

    iget-object v5, v5, Log/a0$a;->j:Log/m;

    if-eqz v5, :cond_f3

    goto :goto_f4

    :cond_f3
    move-object v5, p3

    :goto_f4
    invoke-virtual {v5}, Log/m;->k()Lpc/r;

    move-result-object v5

    if-eqz v5, :cond_e1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e1

    :cond_fe
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p4

    :cond_102
    :goto_102
    if-ge v1, p4, :cond_1ab

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, Log/a0$a;
    :try_end_10c
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_10c} :catch_af

    :try_start_10c
    iget-object v3, v3, Log/a0$a;->j:Log/m;

    if-eqz v3, :cond_111

    goto :goto_112

    :cond_111
    move-object v3, p3

    :goto_112
    invoke-virtual {v3}, Log/m;->k()Lpc/r;

    move-result-object v3

    if-eqz v3, :cond_135

    invoke-virtual {p5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v5, p5, p1, v6}, Lpc/r;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_135

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3, v2}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    goto :goto_137

    :catch_133
    move-exception v3

    goto :goto_159

    :cond_135
    sget-object v3, Ldc/u;->a:Ldc/u;

    :goto_137
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_102

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljh/j;
    :try_end_147
    .catch Ljava/lang/Exception; {:try_start_10c .. :try_end_147} :catch_133

    add-int/lit8 v6, v4, 0x1

    :try_start_149
    invoke-static {v4, v5}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->d(ILjh/j;)[Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p2, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_150
    .catch Ljava/lang/Exception; {:try_start_149 .. :try_end_150} :catch_157

    add-int/lit16 v4, v2, 0x3e8

    if-lt v6, v4, :cond_155

    goto :goto_1ab

    :cond_155
    move v4, v6

    goto :goto_13b

    :catch_157
    move-exception v3

    move v4, v6

    :goto_159
    :try_start_159
    invoke-static {v3, p3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_102

    :cond_15d
    :goto_15d
    sget-object p4, Lah/e2;->a:Lah/e2;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p4, Lah/e2;->h:Lah/d5;

    invoke-static {p4, p3, v3}, Lah/d5;->r(Lah/d5;Lpc/l;I)Ljava/util/HashSet;

    move-result-object p4

    invoke-virtual {p4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p4

    const/16 p5, 0x3e8

    :cond_16e
    :goto_16e
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1ab

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljh/j;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Ljh/j;->c:Lfg/c;

    iget-object v6, v6, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_16e

    add-int/lit8 v3, p5, 0x1

    invoke-static {p5, v0}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->d(ILjh/j;)[Ljava/lang/Object;

    move-result-object p5

    invoke-virtual {p2, p5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_197
    .catch Ljava/lang/Exception; {:try_start_159 .. :try_end_197} :catch_af

    add-int/lit16 p5, v2, 0x3e8

    if-lt v3, p5, :cond_19c

    goto :goto_1ab

    :cond_19c
    move p5, v3

    goto :goto_16e

    :goto_19e
    invoke-static {p1, p3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_1ab

    :cond_1a2
    const-string p1, "vod"

    invoke-static {p1}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->c(Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_1ab
    :goto_1ab
    return-object p2

    :cond_1ac
    return-object p3
.end method

.method public final shutdown()V
    .registers 3

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->c:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    invoke-super {p0}, Landroid/content/ContentProvider;->shutdown()V

    return-void
.end method

.method public final update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

###### Class studio.scillarium.ottnavigator.search.GlobalSearchProvider.a (studio.scillarium.ottnavigator.search.GlobalSearchProvider$a)
.class public final Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;
.super Ljava/lang/Object;

# interfaces
.implements Lah/d1$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;->a:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final c()V
    .registers 1

    return-void
.end method

.method public final d()V
    .registers 1

    return-void
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;->a:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->a(Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;)V

    return-void
.end method

.method public final f()V
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;->a:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->a(Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;)V

    return-void
.end method

.method public final g()V
    .registers 1

    return-void
.end method

.method public final h()V
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;->a:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->a(Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;)V

    return-void
.end method

.method public final i()V
    .registers 1

    return-void
.end method

.method public final j()V
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider$a;->a:Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->a(Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;)V

    return-void
.end method

.method public final k(Lng/h;)V
    .registers 2

    return-void
.end method

.method public final l(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public final m()V
    .registers 1

    return-void
.end method

.method public final n(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
    .registers 2

    return-void
.end method

.method public final o()V
    .registers 1

    return-void
.end method

.method public final p()V
    .registers 1

    return-void
.end method
