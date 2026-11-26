###### Class vg.x (vg.x)
.class public Lvg/x;
.super Log/m;


# instance fields
.field public final b:Ljava/lang/Integer;

.field public final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/lang/Integer;

.field public final e:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field public f:Z

.field public g:Ljava/lang/Double;

.field public h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public i:Lfh/a;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/Integer;

.field public m:Ljava/lang/Integer;

.field public n:Ljava/lang/String;

.field public o:Z

.field public p:Ljava/lang/String;

.field public q:Ljava/lang/Integer;

.field public r:I

.field public s:Ljava/lang/String;

.field public t:J


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-direct {p0, v0, v0, v0, v1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V
    .registers 7

    and-int/lit8 v0, p4, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 v0, p4, 0x4

    if-eqz v0, :cond_f

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :cond_f
    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_14

    move-object p3, v1

    :cond_14
    invoke-direct {p0}, Log/m;-><init>()V

    iput-object p1, p0, Lvg/x;->b:Ljava/lang/Integer;

    iput-object v1, p0, Lvg/x;->c:Ljava/util/List;

    iput-object p2, p0, Lvg/x;->d:Ljava/lang/Integer;

    iput-object p3, p0, Lvg/x;->e:Lpc/a;

    const/4 p1, -0x1

    iput p1, p0, Lvg/x;->r:I

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lvg/x;->t:J

    return-void
.end method


# virtual methods
.method public F()Ljava/util/List;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v6, ""

    const-string v7, "$c_start"

    const/4 v8, 0x0

    :try_start_7
    invoke-virtual {v1}, Lvg/x;->R()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_469

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_15

    goto/16 :goto_469

    :cond_15
    invoke-virtual {v1, v0}, Lvg/x;->Q(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v9

    if-nez v9, :cond_24

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :catch_21
    move-exception v0

    goto/16 :goto_46f

    :cond_24
    const/16 v2, 0x400

    invoke-virtual {v9, v2}, Ljava/io/BufferedReader;->mark(I)V

    const/16 v2, 0x3e8

    new-array v2, v2, [C

    invoke-virtual {v9, v2}, Ljava/io/Reader;->read([C)I

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v9}, Ljava/io/BufferedReader;->reset()V

    const-string v2, "<?xml"

    const/4 v10, 0x1

    invoke-static {v3, v2, v10}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const-wide v11, 0xb6900000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_78

    const/16 v11, 0x2e

    invoke-static {v11, v5, v5}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_78

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_5f

    goto :goto_79

    :cond_5f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    const-wide v12, 0xb6b00000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v5, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-wide v11, 0xb7b00000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_79

    :cond_78
    move-object v5, v8

    :goto_79
    invoke-virtual {v1}, Lvg/x;->O()I

    move-result v4
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7d} :catch_21

    const-string v12, "#SERVICE "

    const/4 v15, 0x0

    const/4 v14, 0x2

    if-lez v4, :cond_8a

    :try_start_83
    invoke-virtual {v1}, Lvg/x;->O()I

    move-result v0

    move v13, v0

    goto/16 :goto_182

    :cond_8a
    const-string v4, "#EXTM3U"

    invoke-static {v3, v4, v15}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_17a

    const-string v4, "m3u"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_17a

    const-string v4, "m3u8"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a4

    goto/16 :goto_17a

    :cond_a4
    const-string v4, "{"

    invoke-static {v3, v4, v15}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    const/16 v17, 0x9

    if-eqz v4, :cond_c2

    const-string v4, "provider"

    invoke-static {v3, v4, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_c2

    const-string v4, "categories"

    invoke-static {v3, v4, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_c2

    :goto_be
    const/16 v13, 0x9

    goto/16 :goto_182

    :cond_c2
    const-string v4, "otc"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_cb

    goto :goto_be

    :cond_cb
    const-string v4, "json"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_dc

    const-string v4, "otc.json"

    invoke-static {v0, v4, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_dc

    goto :goto_be

    :cond_dc
    if-eqz v2, :cond_f1

    const-string v0, "<items>"

    invoke-static {v3, v0, v10}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_f1

    const-string v0, "<category>"

    invoke-static {v3, v0, v10}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_f1

    const/4 v13, 0x2

    goto/16 :goto_182

    :cond_f1
    if-eqz v2, :cond_106

    const-string v0, "<webtvs>"

    invoke-static {v3, v0, v10}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_106

    const-string v0, "<webtv "

    invoke-static {v3, v0, v10}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_106

    const/4 v13, 0x3

    goto/16 :goto_182

    :cond_106
    const-string v0, "xspf"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17e

    const-string v0, "<trackList>"

    invoke-static {v3, v0, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_11f

    const-string v0, "<track>"

    invoke-static {v3, v0, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_11f

    goto :goto_17e

    :cond_11f
    if-eqz v2, :cond_161

    const-string v0, "list"

    const-string v2, "item"

    const-string v4, "key"

    const-string v13, "value"

    filled-new-array {v0, v2, v4, v13}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwc/m;->y([Ljava/lang/Object;)Lwc/h;

    move-result-object v0

    invoke-interface {v0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_135
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "<"

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ">"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_135

    goto :goto_161

    :cond_15e
    const/4 v0, 0x7

    const/4 v13, 0x7

    goto :goto_182

    :cond_161
    :goto_161
    const-string v0, "txt"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16b

    const/4 v13, 0x4

    goto :goto_182

    :cond_16b
    const-string v0, "tv"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17c

    invoke-static {v3, v12, v15}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_17a

    goto :goto_17c

    :cond_17a
    :goto_17a
    const/4 v13, 0x1

    goto :goto_182

    :cond_17c
    :goto_17c
    const/4 v13, 0x6

    goto :goto_182

    :cond_17e
    :goto_17e
    const/16 v0, 0x8

    const/16 v13, 0x8

    :goto_182
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lkotlin/jvm/internal/w;

    invoke-direct {v2}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v3, Lkotlin/jvm/internal/a0;

    invoke-direct {v3}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v0, Lgh/f;

    const/16 v18, 0x0

    new-instance v15, Lah/e4;

    invoke-direct {v15, v1, v14}, Lah/e4;-><init>(Ljava/lang/Object;I)V

    new-instance v14, Ljg/w;

    const/4 v11, 0x5

    invoke-direct {v14, v3, v11}, Ljg/w;-><init>(Ljava/lang/Object;I)V

    move-object v11, v0

    new-instance v0, Lvg/w;

    invoke-direct/range {v0 .. v5}, Lvg/w;-><init>(Lvg/x;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/a0;Ljava/util/HashMap;Ljava/util/ArrayList;)V

    invoke-virtual {v1}, Lvg/x;->T()Lc4/a0;

    move-result-object v3

    invoke-direct {v11, v15, v14, v0, v3}, Lgh/f;-><init>(Lpc/l;Ljg/w;Lpc/p;Lc4/a0;)V
    :try_end_1b2
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_1b2} :catch_21

    const-class v3, Lfh/g$b;

    packed-switch v13, :pswitch_data_484

    :pswitch_1b7
    :try_start_1b7
    sget-object v0, Lag/g0;->c:Lcc/n;

    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_1c0
    :goto_1c0
    const/4 v10, 0x0

    goto/16 :goto_431

    :pswitch_1c3
    new-instance v0, Lgh/d;

    invoke-direct {v0, v11}, Lgh/d;-><init>(Lgh/f;)V
    :try_end_1c8
    .catch Ljava/lang/Exception; {:try_start_1b7 .. :try_end_1c8} :catch_21

    :try_start_1c8
    invoke-static {v9}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object v3
    :try_end_1cc
    .catch Ljava/lang/Exception; {:try_start_1c8 .. :try_end_1cc} :catch_1e7

    :try_start_1cc
    new-instance v4, Lah/m3;

    invoke-direct {v4, v10, v0, v3}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v4}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V
    :try_end_1d4
    .catch Ljava/lang/Exception; {:try_start_1cc .. :try_end_1d4} :catch_1d7
    .catchall {:try_start_1cc .. :try_end_1d4} :catchall_1e9

    goto :goto_1e1

    :goto_1d5
    move-object v4, v0

    goto :goto_1eb

    :catch_1d7
    move-exception v0

    :try_start_1d8
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Landroid/util/JsonReader;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_1e1
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_1e3
    .catchall {:try_start_1d8 .. :try_end_1e3} :catchall_1e9

    :try_start_1e3
    invoke-virtual {v3}, Landroid/util/JsonReader;->close()V
    :try_end_1e6
    .catch Ljava/lang/Exception; {:try_start_1e3 .. :try_end_1e6} :catch_1e7

    goto :goto_1f4

    :catch_1e7
    move-exception v0

    goto :goto_1f1

    :catchall_1e9
    move-exception v0

    goto :goto_1d5

    :goto_1eb
    :try_start_1eb
    throw v4
    :try_end_1ec
    .catchall {:try_start_1eb .. :try_end_1ec} :catchall_1ec

    :catchall_1ec
    move-exception v0

    :try_start_1ed
    invoke-static {v3, v4}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1f1
    .catch Ljava/lang/Exception; {:try_start_1ed .. :try_end_1f1} :catch_1e7

    :goto_1f1
    :try_start_1f1
    invoke-static {v0, v8}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_1f4
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_1c0

    :pswitch_1f7
    invoke-static {v9, v11}, Lvg/z;->a(Ljava/io/BufferedReader;Lgh/f;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_1c0

    :pswitch_1fd
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v0, Lvh/h1;->a:Lvh/h1;

    invoke-static {v0, v9}, Lvh/h1;->d(Lvh/h1;Ljava/io/BufferedReader;)Lkh/b;

    move-result-object v4
    :try_end_208
    .catch Ljava/lang/Exception; {:try_start_1f1 .. :try_end_208} :catch_21

    :try_start_208
    invoke-static {v4, v3}, Lcom/google/android/gms/common/api/internal/n;->f(Lkh/b;Ljava/util/LinkedHashMap;)V
    :try_end_20b
    .catch Ljava/lang/Exception; {:try_start_208 .. :try_end_20b} :catch_211
    .catchall {:try_start_208 .. :try_end_20b} :catchall_20f

    :goto_20b
    :try_start_20b
    invoke-virtual {v4}, Lkh/b;->close()V
    :try_end_20e
    .catch Ljava/lang/Exception; {:try_start_20b .. :try_end_20e} :catch_21

    goto :goto_216

    :catchall_20f
    move-exception v0

    goto :goto_239

    :catch_211
    move-exception v0

    :try_start_212
    invoke-static {v0, v8}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V
    :try_end_215
    .catchall {:try_start_212 .. :try_end_215} :catchall_20f

    goto :goto_20b

    :goto_216
    :try_start_216
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21d

    goto :goto_21e

    :cond_21d
    move-object v3, v8

    :goto_21e
    if-eqz v3, :cond_1c0

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x1f4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    new-instance v0, Llh/r;

    const/16 v4, 0xa

    invoke-direct {v0, v4, v1, v3}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v6, v7, v0}, Lag/g0;->c(JLpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_1c0

    :goto_239
    invoke-virtual {v4}, Lkh/b;->close()V

    throw v0

    :pswitch_23d
    new-instance v4, Ljava/util/EnumMap;

    invoke-direct {v4, v3}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    :goto_242
    sget-object v3, Lfh/g;->a:Lcc/n;

    invoke-static {v9}, Lfh/g$a;->c(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_24c

    goto/16 :goto_1c0

    :cond_24c
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_253

    goto :goto_242

    :cond_253
    invoke-static {v3, v12, v10}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_2be

    new-array v6, v10, [C

    const/16 v7, 0x3a

    aput-char v7, v6, v18

    const/4 v7, 0x6

    invoke-static {v3, v6, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x2

    if-lt v6, v7, :cond_2be

    invoke-static {v3}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    sub-int/2addr v11, v7

    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v7, "%3a"

    const-string v11, ":"

    invoke-static {v3, v7, v11, v10}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_2be

    sget-object v7, Lvg/z;->a:Ljava/util/List;

    check-cast v7, Ljava/lang/Iterable;

    instance-of v11, v7, Ljava/util/Collection;

    if-eqz v11, :cond_29c

    move-object v11, v7

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_29c

    goto :goto_2be

    :cond_29c
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2a0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2be

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    const/4 v13, 0x0

    invoke-static {v3, v11, v13}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_2c1

    invoke-virtual {v4}, Ljava/util/EnumMap;->clear()V

    sget-object v7, Lfh/g$b;->e:Lfh/g$b;

    invoke-virtual {v4, v7, v6}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v4, v3}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2be
    :goto_2be
    const/16 v18, 0x0

    goto :goto_242

    :cond_2c1
    const/16 v18, 0x0

    goto :goto_2a0

    :pswitch_2c4
    new-instance v4, Ljava/util/EnumMap;

    invoke-direct {v4, v3}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    move-object v3, v8

    :goto_2ca
    sget-object v11, Lfh/g;->a:Lcc/n;

    invoke-static {v9}, Lfh/g$a;->c(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_2d4

    goto/16 :goto_1c0

    :cond_2d4
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_2dd

    :cond_2da
    :goto_2da
    const/4 v10, 0x0

    goto/16 :goto_3f5

    :cond_2dd
    const/16 v12, 0x2c

    invoke-static {v11, v12}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v13

    if-nez v13, :cond_2e6

    goto :goto_2da

    :cond_2e6
    new-array v13, v10, [C

    const/4 v14, 0x0

    aput-char v12, v13, v14

    const/4 v12, 0x6

    invoke-static {v11, v13, v12}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    if-ne v13, v10, :cond_317

    invoke-interface {v11, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v13, v7, v14}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v13, :cond_317

    invoke-interface {v11, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3, v7, v6, v14}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    const-string v11, "$c_end"

    invoke-static {v3, v11, v6, v14}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2ca

    :cond_317
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    const/4 v14, 0x2

    if-ne v13, v14, :cond_336

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    const-string v14, "#group#"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_336

    const/4 v13, 0x0

    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2ca

    :cond_336
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    const/4 v14, 0x2

    if-gt v14, v13, :cond_359

    const/4 v14, 0x4

    if-ge v13, v14, :cond_35a

    const/4 v13, 0x0

    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    const-string v13, "group"

    invoke-static {v15, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_35a

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_2ca

    :cond_359
    const/4 v14, 0x4

    :cond_35a
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    const/4 v15, 0x2

    if-lt v13, v15, :cond_2da

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    const/4 v12, 0x3

    if-lt v13, v12, :cond_378

    const/4 v13, 0x0

    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_379

    :cond_378
    move-object v12, v8

    :goto_379
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    const/4 v14, 0x3

    if-lt v13, v14, :cond_38b

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    goto :goto_396

    :cond_38b
    const/4 v13, 0x0

    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/String;

    invoke-static/range {v16 .. v16}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    :goto_396
    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v16

    if-lez v16, :cond_2da

    sget-object v16, Lvg/z;->a:Ljava/util/List;

    move-object/from16 v14, v16

    check-cast v14, Ljava/lang/Iterable;

    instance-of v15, v14, Ljava/util/Collection;

    if-eqz v15, :cond_3b5

    move-object v15, v14

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_3b5

    goto/16 :goto_2da

    :cond_3b5
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3b9
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_2da

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-static {v11}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v8, v19

    check-cast v8, Ljava/lang/String;

    const/4 v10, 0x0

    invoke-static {v8, v15, v10}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_3f2

    invoke-virtual {v4}, Ljava/util/EnumMap;->clear()V

    if-eqz v12, :cond_3de

    sget-object v8, Lfh/g$b;->j:Lfh/g$b;

    invoke-virtual {v4, v8, v12}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3de
    sget-object v8, Lfh/g$b;->e:Lfh/g$b;

    invoke-virtual {v4, v8, v13}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v3, :cond_3ea

    sget-object v8, Lfh/g$b;->g:Lfh/g$b;

    invoke-virtual {v4, v8, v3}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3ea
    invoke-static {v11}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v0, v4, v8}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3f5

    :cond_3f2
    const/4 v8, 0x0

    const/4 v10, 0x1

    goto :goto_3b9

    :goto_3f5
    const/4 v8, 0x0

    const/4 v10, 0x1

    goto/16 :goto_2ca

    :pswitch_3f9
    const/4 v10, 0x0

    sget-object v0, Lvh/h1;->a:Lvh/h1;

    invoke-static {v0, v9}, Lvh/h1;->d(Lvh/h1;Ljava/io/BufferedReader;)Lkh/b;

    move-result-object v3
    :try_end_400
    .catch Ljava/lang/Exception; {:try_start_216 .. :try_end_400} :catch_21

    :try_start_400
    invoke-static {v3, v11}, Lfh/j0;->a(Lkh/b;Lgh/f;)V
    :try_end_403
    .catch Ljava/lang/Exception; {:try_start_400 .. :try_end_403} :catch_406
    .catchall {:try_start_400 .. :try_end_403} :catchall_404

    goto :goto_40a

    :catchall_404
    move-exception v0

    goto :goto_40e

    :catch_406
    move-exception v0

    :try_start_407
    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V
    :try_end_40a
    .catchall {:try_start_407 .. :try_end_40a} :catchall_404

    :goto_40a
    :try_start_40a
    invoke-virtual {v3}, Lkh/b;->close()V

    goto :goto_431

    :goto_40e
    invoke-virtual {v3}, Lkh/b;->close()V

    throw v0

    :pswitch_412
    const/4 v10, 0x0

    sget-object v0, Lvh/h1;->a:Lvh/h1;

    invoke-static {v0, v9}, Lvh/h1;->d(Lvh/h1;Ljava/io/BufferedReader;)Lkh/b;

    move-result-object v3
    :try_end_419
    .catch Ljava/lang/Exception; {:try_start_40a .. :try_end_419} :catch_21

    :try_start_419
    invoke-static {v3, v11}, Lfh/s;->a(Lkh/b;Lgh/f;)V
    :try_end_41c
    .catch Ljava/lang/Exception; {:try_start_419 .. :try_end_41c} :catch_41f
    .catchall {:try_start_419 .. :try_end_41c} :catchall_41d

    goto :goto_423

    :catchall_41d
    move-exception v0

    goto :goto_427

    :catch_41f
    move-exception v0

    :try_start_420
    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V
    :try_end_423
    .catchall {:try_start_420 .. :try_end_423} :catchall_41d

    :goto_423
    :try_start_423
    invoke-virtual {v3}, Lkh/b;->close()V

    goto :goto_431

    :goto_427
    invoke-virtual {v3}, Lkh/b;->close()V

    throw v0

    :pswitch_42b
    const/4 v10, 0x0

    new-instance v0, Lfh/g;

    invoke-direct {v0, v9, v11}, Lfh/g;-><init>(Ljava/io/BufferedReader;Lgh/f;)V

    :goto_431
    invoke-virtual {v9}, Ljava/io/BufferedReader;->close()V

    iget-boolean v0, v1, Lvg/x;->f:Z

    if-eqz v0, :cond_44f

    iget-boolean v0, v2, Lkotlin/jvm/internal/w;->a:Z

    if-nez v0, :cond_44f

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v15, 0x0

    :goto_441
    if-ge v15, v0, :cond_44f

    invoke-virtual {v5, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v15, v15, 0x1

    check-cast v2, Lng/e;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lng/e;->k:Z

    goto :goto_441

    :cond_44f
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_468

    iget-boolean v0, v1, Lvg/x;->o:Z

    if-eqz v0, :cond_468

    iget-object v0, v1, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_45e

    goto :goto_45f

    :cond_45e
    const/4 v0, 0x0

    :goto_45f
    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    const-string v2, "womlv"

    const-string v3, "1"

    invoke-virtual {v0, v2, v3}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_468
    return-object v5

    :cond_469
    :goto_469
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    :try_end_46e
    .catch Ljava/lang/Exception; {:try_start_423 .. :try_end_46e} :catch_21

    return-object v0

    :goto_46f
    sget-object v2, Lag/g0;->c:Lcc/n;

    instance-of v2, v0, Ljava/net/ProtocolException;

    if-nez v2, :cond_47a

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_47b

    :cond_47a
    const/4 v2, 0x0

    :goto_47b
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :pswitch_data_484
    .packed-switch 0x1
        :pswitch_42b
        :pswitch_412
        :pswitch_3f9
        :pswitch_2c4
        :pswitch_1b7
        :pswitch_23d
        :pswitch_1fd
        :pswitch_1f7
        :pswitch_1c3
    .end packed-switch
.end method

.method public G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Lah/d5$a;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    iget-boolean p1, p0, Lvg/x;->o:Z

    sget-object v0, Ldc/u;->a:Ldc/u;

    const/4 v1, 0x0

    if-nez p1, :cond_1e

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_c

    goto :goto_d

    :cond_c
    move-object p1, v1

    :goto_d
    iget-object p1, p1, Log/a0$a;->m:Lag/z;

    const-string v2, "womlv"

    invoke-virtual {p1, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v2, "1"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e

    return-object v0

    :cond_1e
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lvg/x;->p:Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v2, :cond_34

    const-string v4, ","

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x6

    invoke-static {v2, v4, v3, v5}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    goto :goto_40

    :cond_34
    invoke-virtual {p0}, Lvg/x;->R()Landroid/net/Uri;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    :goto_40
    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_46
    :goto_46
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_14b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0, v4}, Lvg/x;->P(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v5

    if-eqz v5, :cond_46

    const/16 v6, 0x400

    :try_start_5a
    invoke-virtual {v5, v6}, Ljava/io/BufferedReader;->mark(I)V

    const/16 v6, 0x3e8

    new-array v6, v6, [C

    invoke-virtual {v5, v6}, Ljava/io/Reader;->read([C)I

    invoke-virtual {v5}, Ljava/io/BufferedReader;->reset()V

    sget-object v7, Ljh/b;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v6}, Ljava/lang/String;-><init>([C)V

    invoke-static {v4, v7}, Ljh/b$a;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iput-object v7, p0, Lvg/x;->q:Ljava/lang/Integer;

    const/4 v7, 0x1

    if-eq v6, v7, :cond_ad

    const/4 v7, 0x2

    if-eq v6, v7, :cond_9d

    const/4 v7, 0x3

    if-eq v6, v7, :cond_93

    const/4 v7, 0x4

    if-eq v6, v7, :cond_86

    move-object v4, v0

    goto :goto_bf

    :cond_86
    new-instance v6, Ljh/t;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v6, v4, v1, p2, v3}, Ljh/t;->a(Ljava/lang/String;Ljh/j;Lah/d5$a;I)Ljava/util/ArrayList;

    move-result-object v4

    goto :goto_bf

    :catchall_90
    move-exception p1

    goto/16 :goto_145

    :cond_93
    new-instance v6, Ljh/f0;

    invoke-direct {v6, v1}, Ljh/f0;-><init>(Ljava/util/Map;)V

    invoke-virtual {v6, v4, p2}, Ljh/f0;->e(Ljava/lang/String;Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object v4

    goto :goto_bf

    :cond_9d
    new-instance v4, Ljh/a0;

    iget-object v6, p0, Log/m;->a:Log/a0$a;

    if-eqz v6, :cond_a4

    goto :goto_a5

    :cond_a4
    move-object v6, v1

    :goto_a5
    invoke-direct {v4, v6, p2}, Ljh/a0;-><init>(Log/a0$a;Lah/d5$a;)V

    invoke-virtual {v4, v1, v5}, Ljh/a0;->f(Lag/c0;Ljava/io/BufferedReader;)Ljava/util/ArrayList;

    move-result-object v4

    goto :goto_bf

    :cond_ad
    iget-object v4, p0, Lvg/x;->p:Ljava/lang/String;

    if-eqz v4, :cond_bb

    new-instance v4, Ljh/n;

    invoke-direct {v4, v5}, Ljh/n;-><init>(Ljava/io/BufferedReader;)V

    invoke-virtual {v4}, Ljh/n;->b()Ljava/util/List;

    move-result-object v4

    goto :goto_bf

    :cond_bb
    invoke-static {v5}, Ljh/m;->a(Ljava/io/BufferedReader;)Ljava/util/ArrayList;

    move-result-object v4

    :goto_bf
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_cc

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_13e

    :cond_cc
    new-instance v6, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_da
    if-ge v8, v7, :cond_ec

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Ljh/j;

    iget-object v9, v9, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_da

    :cond_ec
    invoke-static {v6}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v6

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_f6
    :goto_f6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljh/j;

    iget-object v8, v7, Ljh/j;->c:Lfg/c;

    iget-object v8, v8, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v6, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13a

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :cond_111
    if-ge v9, v8, :cond_12b

    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    move-object v11, v10

    check-cast v11, Ljh/j;

    iget-object v11, v11, Ljh/j;->c:Lfg/c;

    iget-object v11, v11, Lfg/c;->a:Ljava/lang/String;

    iget-object v12, v7, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v11, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_111

    goto :goto_12c

    :cond_12b
    move-object v10, v1

    :goto_12c
    check-cast v10, Ljh/j;

    if-eqz v10, :cond_f6

    iget-object v8, v10, Ljh/j;->d:Lag/y;

    if-eqz v8, :cond_f6

    iget-object v7, v7, Ljh/j;->d:Lag/y;

    invoke-virtual {v8, v7}, Lag/y;->addAll(Ljava/util/Collection;)Z

    goto :goto_f6

    :cond_13a
    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f6

    :cond_13e
    :goto_13e
    sget-object v4, Lcc/r;->a:Lcc/r;
    :try_end_140
    .catchall {:try_start_5a .. :try_end_140} :catchall_90

    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    goto/16 :goto_46

    :goto_145
    :try_start_145
    throw p1
    :try_end_146
    .catchall {:try_start_145 .. :try_end_146} :catchall_146

    :catchall_146
    move-exception p2

    invoke-static {v5, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    :cond_14b
    return-object p1
.end method

.method public J()I
    .registers 2

    iget-object v0, p0, Lvg/x;->l:Ljava/lang/Integer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_9
    iget-object v0, p0, Lvg/x;->b:Ljava/lang/Integer;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_12
    const/4 v0, 0x1

    return v0
.end method

.method public final K()Z
    .registers 9

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lvg/x;->t:J

    const-wide/16 v4, 0x1

    const/4 v6, 0x0

    cmp-long v7, v4, v2

    if-gtz v7, :cond_18

    cmp-long v4, v2, v0

    if-gtz v4, :cond_18

    const/4 v0, 0x1

    return v0

    :cond_18
    return v6
.end method

.method public N()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0
.end method

.method public O()I
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lvg/x;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    return v1

    :cond_e
    iget-object v0, p0, Lvg/x;->d:Ljava/lang/Integer;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_17
    return v1
.end method

.method public P(Ljava/lang/String;)Ljava/io/BufferedReader;
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0xe

    invoke-static {p1, v0, v0, v1}, Lbg/f;->o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;

    move-result-object p1

    return-object p1
.end method

.method public Q(Ljava/lang/String;)Ljava/io/BufferedReader;
    .registers 13

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0}, Lvg/x;->N()Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_17

    goto :goto_18

    :cond_17
    move-object v1, v3

    :goto_18
    const/4 v2, 0x0

    const-string v4, "/"

    const-string v5, "://"

    if-eqz v1, :cond_54

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_52

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {p1, v5}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v5}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x2f

    const-string v10, ""

    invoke-static {v9, v8, v10}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v5, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-eqz v9, :cond_4a

    invoke-static {v6, v4, v8}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_4e

    :cond_4a
    invoke-static {v7, v5, v6, v4, v8}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_4e
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_52
    sget-object p1, Lag/g0;->c:Lcc/n;

    :cond_54
    invoke-static {v0}, Ldc/s;->y0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    move-object v1, v3

    :goto_62
    if-ge v2, v0, :cond_b4

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    check-cast v1, Ljava/lang/String;

    :try_start_6c
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    iget-object v7, p0, Log/m;->a:Log/a0$a;

    if-eqz v7, :cond_76

    goto :goto_77

    :cond_76
    move-object v7, v3

    :goto_77
    iget-object v7, v7, Log/a0$a;->m:Lag/z;

    const-string v8, "ua"

    invoke-virtual {v7, v8}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_8b

    const-string v8, "User-Agent"

    invoke-virtual {v6, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8b

    :catch_89
    nop

    goto :goto_ae

    :cond_8b
    :goto_8b
    sget-object v7, Lbg/f;->a:Lbg/f;

    sget-object v7, Lkg/g3;->t1:Lkg/g3;

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Lkg/g3;->t(Z)J

    move-result-wide v7

    long-to-int v8, v7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    if-lez v8, :cond_9c

    goto :goto_9d

    :cond_9c
    move-object v7, v3

    :goto_9d
    const/4 v8, 0x4

    invoke-static {v1, v6, v7, v8}, Lbg/f;->o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;

    move-result-object v6

    invoke-static {v1, v5}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lvg/x;->s:Ljava/lang/String;
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_ac} :catch_89

    move-object v1, v6

    goto :goto_af

    :goto_ae
    move-object v1, v3

    :goto_af
    if-nez v1, :cond_b4

    sget-object v6, Lag/g0;->c:Lcc/n;

    goto :goto_62

    :cond_b4
    return-object v1
.end method

.method public R()Landroid/net/Uri;
    .registers 5

    iget-object v0, p0, Lvg/x;->e:Lpc/a;

    if-eqz v0, :cond_b

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    return-object v0

    :cond_b
    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    goto :goto_12

    :cond_11
    move-object v0, v1

    :goto_12
    iget-object v0, v0, Log/a0$a;->e:Ljava/lang/String;

    if-nez v0, :cond_17

    return-object v1

    :cond_17
    const-wide v1, 0xad300000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0xad700000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_32

    goto :goto_38

    :cond_32
    const-string v1, "http://"

    invoke-static {v1, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_38
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public S(Lng/e;Ljava/util/Map;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/e;",
            "Ljava/util/Map<",
            "Lfh/g$b;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    const/4 v0, 0x1

    if-nez p1, :cond_7

    goto/16 :goto_91

    :cond_7
    iget-object v1, p0, Lvg/x;->p:Ljava/lang/String;

    if-nez v1, :cond_91

    const-string v1, "/movie/"

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_8b

    const-string v1, "/movies/"

    invoke-static {p1, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_8b

    const-string v1, "/series/"

    invoke-static {p1, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_25

    goto :goto_8b

    :cond_25
    sget-object v1, Lfh/g$b;->w:Lfh/g$b;

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "movie"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8b

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "series"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8b

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4a

    goto :goto_8b

    :cond_4a
    sget-object p2, Lvg/z;->d:Ljava/util/Set;

    const-wide v3, 0xb6900000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_85

    const/16 v3, 0x2e

    invoke-static {v3, p1, p1}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_85

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_6c

    goto :goto_86

    :cond_6c
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-wide v4, 0xb6b00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0xb7b00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_86

    :cond_85
    const/4 p1, 0x0

    :goto_86
    invoke-static {p2, p1}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p1

    goto :goto_8c

    :cond_8b
    :goto_8b
    const/4 p1, 0x1

    :goto_8c
    if-eqz p1, :cond_91

    iput-boolean v0, p0, Lvg/x;->o:Z

    return v2

    :cond_91
    :goto_91
    return v0
.end method

.method public T()Lc4/a0;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final U(Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    iget-object v0, p0, Lvg/x;->g:Ljava/lang/Double;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    goto :goto_b

    :cond_9
    const-wide/16 v0, 0x0

    :goto_b
    const/4 v2, 0x0

    invoke-static {v2, p1}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p1

    mul-int/lit8 p1, p1, 0x18

    invoke-static {v2, p2}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p2

    div-int/lit8 p2, p2, 0x3c

    div-int/lit8 p2, p2, 0x3c

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    iput-object p2, p0, Lvg/x;->g:Ljava/lang/Double;

    return p1
.end method

.method public final a()Log/m$a;
    .registers 5

    new-instance v0, Log/m$a;

    iget-object v1, p0, Lvg/x;->m:Ljava/lang/Integer;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    if-eqz v1, :cond_11

    iget-object v1, p0, Lvg/x;->m:Ljava/lang/Integer;

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    iget-object v2, p0, Lvg/x;->n:Ljava/lang/String;

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Log/m$a;-><init>(Ljava/lang/Integer;Ljava/lang/String;I)V

    return-object v0
.end method

.method public final d()D
    .registers 6

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    const-string v2, "a:d"

    invoke-virtual {v0, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2d

    const/16 v0, 0x18

    int-to-double v3, v0

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_19

    move-object v1, v0

    :cond_19
    iget-object v0, v1, Log/a0$a;->m:Lag/z;

    invoke-virtual {v0, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_28

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    goto :goto_2a

    :cond_28
    const-wide/16 v0, 0x0

    :goto_2a
    mul-double v3, v3, v0

    return-wide v3

    :cond_2d
    iget-object v0, p0, Lvg/x;->g:Ljava/lang/Double;

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0

    :cond_36
    const-wide/high16 v0, 0x4052000000000000L    # 72.0

    return-wide v0
.end method

.method public final e()I
    .registers 2

    iget v0, p0, Lvg/x;->r:I

    return v0
.end method

.method public f(Lng/e;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-static {p1, v1, v1, v0}, Lug/b;->a(Lng/e;Ljava/lang/Integer;Ljh/j;I)V

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    new-instance v0, Lfh/i0$b;

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_e

    goto :goto_f

    :cond_e
    move-object v2, v1

    :goto_f
    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v3}, Lfh/i0$b;-><init>(Log/a0$a;II)V

    if-nez p1, :cond_16

    return-object v1

    :cond_16
    sget-object v1, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0}, Lfh/i0$a;->b(Ljava/lang/String;Lfh/i0$b;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public h(Lhh/o;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhh/o;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    sget-object v0, Ldc/u;->a:Ldc/u;

    iget-object v1, p0, Lvg/x;->c:Ljava/util/List;

    if-eqz v1, :cond_e

    check-cast v1, Ljava/util/Collection;

    goto :goto_f

    :cond_e
    move-object v1, v0

    :goto_f
    invoke-virtual {p1, v1}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Lvg/x;->h:Ljava/util/List;

    if-eqz v1, :cond_19

    move-object v0, v1

    check-cast v0, Ljava/util/Collection;

    :cond_19
    invoke-virtual {p1, v0}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    invoke-static {p1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final l(JLng/e;)Ljava/lang/String;
    .registers 8

    const-string v0, "s-p"

    invoke-virtual {p3, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x0

    if-nez p3, :cond_a

    return-object v0

    :cond_a
    new-instance v1, Lfh/i0$b;

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_11

    move-object v0, v2

    :cond_11
    const-wide/16 v2, 0x3e8

    div-long/2addr p1, v2

    long-to-int p2, p1

    invoke-direct {v1, v0, p2, p2}, Lfh/i0$b;-><init>(Log/a0$a;II)V

    sget-object p1, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p3, v1}, Lfh/i0$a;->b(Ljava/lang/String;Lfh/i0$b;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 11

    iget v0, p2, Lng/h;->c:I

    int-to-long v0, v0

    long-to-int v1, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Lug/b;->a(Lng/e;Ljava/lang/Integer;Ljh/j;I)V

    sget-object v0, Lfh/a;->b:Lfh/a$c;

    const-string v1, "c"

    invoke-virtual {p1, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lfh/a$c;->a(Ljava/lang/String;)Lfh/a;

    move-result-object v0

    if-nez v0, :cond_36

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_23

    goto :goto_24

    :cond_23
    move-object v0, v2

    :goto_24
    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    const-string v1, "a:t"

    invoke-virtual {v0, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lfh/a$c;->a(Ljava/lang/String;)Lfh/a;

    move-result-object v0

    if-nez v0, :cond_36

    iget-object v0, p0, Lvg/x;->i:Lfh/a;

    :cond_36
    const-string v1, "c-s"

    invoke-virtual {p1, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_40

    iget-object v1, p0, Lvg/x;->j:Ljava/lang/String;

    :cond_40
    if-eqz v1, :cond_4f

    const/16 v3, 0x2f

    invoke-static {v1, v3}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-nez v3, :cond_4f

    sget-object v3, Lfh/a;->j:Lfh/a$a;

    if-eq v0, v3, :cond_4f

    move-object v1, v2

    :cond_4f
    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    iget v3, p2, Lng/h;->c:I

    int-to-long v3, v3

    int-to-long v5, p3

    add-long/2addr v3, v5

    iget p2, p2, Lng/h;->d:I

    int-to-long p2, p2

    new-instance v5, Lfh/i0$b;

    iget-object v6, p0, Log/m;->a:Log/a0$a;

    if-eqz v6, :cond_60

    goto :goto_61

    :cond_60
    move-object v6, v2

    :goto_61
    long-to-int v4, v3

    long-to-int p3, p2

    invoke-direct {v5, v6, v4, p3}, Lfh/i0$b;-><init>(Log/a0$a;II)V

    if-nez v0, :cond_6b

    sget-object p2, Lfh/a;->d:Lfh/a$e;

    goto :goto_6c

    :cond_6b
    move-object p2, v0

    :goto_6c
    if-nez v0, :cond_70

    const/4 p3, -0x1

    goto :goto_78

    :cond_70
    sget-object p3, Log/m$b;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget p3, p3, v0

    :goto_78
    const/4 v0, 0x1

    if-ne p3, v0, :cond_80

    invoke-static {p1, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_84

    :cond_80
    if-nez v1, :cond_83

    goto :goto_84

    :cond_83
    move-object p1, v1

    :goto_84
    sget-object p3, Lfh/a;->d:Lfh/a$e;

    if-ne p2, p3, :cond_8c

    if-nez v1, :cond_8c

    sget-object p2, Lfh/a;->i:Lfh/a$j;

    :cond_8c
    if-nez p1, :cond_90

    move-object p1, v2

    goto :goto_99

    :cond_90
    sget-object p3, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v5}, Lfh/i0$a;->b(Ljava/lang/String;Lfh/i0$b;)Ljava/lang/String;

    move-result-object p1

    :goto_99
    if-nez p1, :cond_9c

    return-object v2

    :cond_9c
    sget-object p3, Log/m$b;->a:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget p3, p3, v3

    if-ne p3, v0, :cond_a7

    goto :goto_b6

    :cond_a7
    new-instance p3, Lfh/a$d;

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_ae

    goto :goto_af

    :cond_ae
    move-object v0, v2

    :goto_af
    invoke-direct {p3, v1, v0, v4}, Lfh/a$d;-><init>(Ljava/lang/String;Log/a0$a;I)V

    invoke-virtual {p2, p1, p3}, Lfh/a;->a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;

    move-result-object p1

    :goto_b6
    if-nez p1, :cond_b9

    return-object v2

    :cond_b9
    sget-object p2, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v5}, Lfh/i0$a;->b(Ljava/lang/String;Lfh/i0$b;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public n()Z
    .registers 3

    iget-object v0, p0, Lvg/x;->q:Ljava/lang/Integer;

    if-nez v0, :cond_5

    goto :goto_e

    :cond_5
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    :goto_e
    const/4 v0, 0x0

    return v0
.end method

.method public o()Z
    .registers 3

    iget-object v0, p0, Lvg/x;->q:Ljava/lang/Integer;

    if-nez v0, :cond_5

    goto :goto_e

    :cond_5
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    :goto_e
    const/4 v0, 0x0

    return v0
.end method

.method public q(Ljh/j;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {v0, v0, p1, v1}, Lug/b;->a(Lng/e;Ljava/lang/Integer;Ljh/j;I)V

    iget-object p1, p1, Ljh/j;->j:Ljava/lang/String;

    return-object p1
.end method

.method public r()Z
    .registers 2

    instance-of v0, p0, Lvg/g;

    return v0
.end method

.method public final s()Z
    .registers 2

    iget-boolean v0, p0, Lvg/x;->f:Z

    return v0
.end method

.method public t()Z
    .registers 2

    invoke-virtual {p0}, Lvg/x;->R()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class vg.w (vg.w)
.class public final synthetic Lvg/w;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lvg/x;

.field public final synthetic b:Lkotlin/jvm/internal/w;

.field public final synthetic c:Lkotlin/jvm/internal/a0;

.field public final synthetic d:Ljava/util/HashMap;

.field public final synthetic e:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lvg/x;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/a0;Ljava/util/HashMap;Ljava/util/ArrayList;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/w;->a:Lvg/x;

    iput-object p2, p0, Lvg/w;->b:Lkotlin/jvm/internal/w;

    iput-object p3, p0, Lvg/w;->c:Lkotlin/jvm/internal/a0;

    iput-object p4, p0, Lvg/w;->d:Ljava/util/HashMap;

    iput-object p5, p0, Lvg/w;->e:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/util/Map;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Lfh/g$b;->e:Lfh/g$b;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_17

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :cond_17
    sget-object v4, Lfh/g;->a:Lcc/n;

    invoke-static {v2, v1}, Lfh/g$a;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lfh/g$b;->t:Lfh/g$b;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "0"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "1"

    const/4 v8, 0x1

    if-nez v5, :cond_90

    sget-object v5, Lfh/g$b;->n:Lfh/g$b;

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_90

    sget-object v10, Lfh/g$b;->p:Lfh/g$b;

    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_90

    sget-object v11, Lfh/g$b;->v:Lfh/g$b;

    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_53

    goto :goto_90

    :cond_53
    sget-object v12, Lfh/g$b;->o:Lfh/g$b;

    invoke-interface {v1, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_92

    sget-object v12, Lfh/g$b;->q:Lfh/g$b;

    invoke-interface {v1, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_92

    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_92

    sget-object v12, Lfh/g$b;->r:Lfh/g$b;

    invoke-interface {v1, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_92

    sget-object v12, Lfh/g$b;->s:Lfh/g$b;

    invoke-interface {v1, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_92

    invoke-interface {v1, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_92

    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_92

    invoke-interface {v1, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_90

    goto :goto_92

    :cond_90
    :goto_90
    const/4 v5, 0x0

    goto :goto_93

    :cond_92
    :goto_92
    const/4 v5, 0x1

    :goto_93
    iget-object v10, v0, Lvg/w;->a:Lvg/x;

    iget-object v11, v0, Lvg/w;->b:Lkotlin/jvm/internal/w;

    if-eqz v5, :cond_d2

    iput-boolean v8, v10, Lvg/x;->f:Z

    iput-boolean v8, v11, Lkotlin/jvm/internal/w;->a:Z

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_c1

    sget-object v4, Lfh/g$b;->v:Lfh/g$b;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_c1

    sget-object v4, Lfh/g$b;->n:Lfh/g$b;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_c0

    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_c0

    goto :goto_c1

    :cond_c0
    const/4 v4, 0x0

    :cond_c1
    :goto_c1
    sget-object v13, Lfh/g$b;->s:Lfh/g$b;

    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v10, v4, v13}, Lvg/x;->U(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_d3

    :cond_d2
    const/4 v4, 0x0

    :goto_d3
    instance-of v13, v10, Lvg/s;

    if-nez v13, :cond_e8

    sget-object v13, Lfh/g$b;->l:Lfh/g$b;

    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-eqz v13, :cond_e8

    invoke-virtual {v13, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_e8

    goto :goto_e9

    :cond_e8
    const/4 v13, 0x0

    :goto_e9
    iget-object v14, v0, Lvg/w;->c:Lkotlin/jvm/internal/a0;

    iget-object v15, v14, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iget-object v12, v0, Lvg/w;->d:Ljava/util/HashMap;

    if-eqz v15, :cond_16c

    sget-object v15, Lfh/g$b;->g:Lfh/g$b;

    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    if-nez v15, :cond_fd

    const-string v15, "Unsorted"

    :cond_fd
    invoke-virtual {v12, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lng/c;

    if-nez v16, :cond_169

    iget-object v14, v14, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v14, Ljava/util/Map;

    invoke-interface {v14, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lgh/e;

    if-eqz v14, :cond_118

    iget-boolean v9, v14, Lgh/e;->d:Z

    if-ne v9, v8, :cond_118

    sget-object v7, Lng/d;->p:Lng/d;

    goto :goto_148

    :cond_118
    if-eqz v14, :cond_11d

    iget-object v9, v14, Lgh/e;->e:Lng/d;

    goto :goto_11e

    :cond_11d
    const/4 v9, 0x0

    :goto_11e
    if-eqz v9, :cond_123

    iget-object v7, v14, Lgh/e;->e:Lng/d;

    goto :goto_148

    :cond_123
    sget-object v9, Lfh/g$b;->i:Lfh/g$b;

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_146

    sget-object v9, Lfh/g$b;->x:Lfh/g$b;

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_138

    goto :goto_146

    :cond_138
    sget-object v7, Lng/d;->f:Lng/d$a;

    if-eqz v14, :cond_140

    iget-object v9, v14, Lgh/e;->b:Ljava/lang/String;

    if-nez v9, :cond_141

    :cond_140
    move-object v9, v15

    :cond_141
    invoke-static {v7, v9}, Lng/d$a;->b(Lng/d$a;Ljava/lang/String;)Lng/d;

    move-result-object v7

    goto :goto_148

    :cond_146
    :goto_146
    sget-object v7, Lng/d;->p:Lng/d;

    :goto_148
    new-instance v9, Lng/c;

    if-eqz v7, :cond_150

    iget-object v7, v7, Lng/d;->a:Log/i;

    if-nez v7, :cond_152

    :cond_150
    sget-object v7, Log/i;->e:Log/i;

    :cond_152
    if-eqz v14, :cond_158

    iget-object v8, v14, Lgh/e;->b:Ljava/lang/String;

    if-nez v8, :cond_159

    :cond_158
    move-object v8, v15

    :cond_159
    invoke-direct {v9, v7, v15, v8}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v14, :cond_161

    iget-object v7, v14, Lgh/e;->c:Ljava/lang/String;

    goto :goto_162

    :cond_161
    const/4 v7, 0x0

    :goto_162
    iput-object v7, v9, Lng/c;->d:Ljava/lang/String;

    invoke-virtual {v12, v15, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v16, v9

    :cond_169
    :goto_169
    move-object/from16 v7, v16

    goto :goto_171

    :cond_16c
    invoke-static {v1, v12}, Log/m;->D(Ljava/util/Map;Ljava/util/Map;)Lng/c;

    move-result-object v16

    goto :goto_169

    :goto_171
    sget-object v8, Lfh/g$b;->m:Lfh/g$b;

    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "://"

    if-nez v8, :cond_183

    :goto_181
    const/4 v8, 0x0

    goto :goto_19d

    :cond_183
    const/16 v12, 0x2f

    invoke-static {v8, v12}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v12

    if-eqz v12, :cond_18c

    goto :goto_181

    :cond_18c
    iget-object v12, v10, Lvg/x;->k:Ljava/lang/String;

    if-eqz v12, :cond_19d

    const/4 v12, 0x0

    invoke-static {v8, v9, v12}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v14

    if-nez v14, :cond_19d

    iget-object v12, v10, Lvg/x;->k:Ljava/lang/String;

    invoke-static {v12, v8}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_19d
    :goto_19d
    new-instance v12, Lng/e;

    invoke-direct {v12}, Lng/e;-><init>()V

    sget-object v14, Lfh/g$b;->j:Lfh/g$b;

    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v12, v15, v3}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v3, v12, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v12, v13}, Lng/e;->x(Ljava/lang/String;)V

    iput-object v7, v12, Lng/e;->f:Lng/c;

    iput-object v2, v12, Lng/e;->g:Ljava/lang/String;

    sget-object v2, Lfh/g$b;->k:Lfh/g$b;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_1c6

    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    :cond_1c6
    iput-object v2, v12, Lng/e;->h:Ljava/lang/String;

    if-eqz v8, :cond_1eb

    invoke-static {v8}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1d1

    goto :goto_1eb

    :cond_1d1
    const/4 v2, 0x0

    invoke-static {v8, v9, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_1d9

    goto :goto_1eb

    :cond_1d9
    const-string v3, "http"

    invoke-static {v8, v3, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1e2

    goto :goto_1eb

    :cond_1e2
    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1e9

    goto :goto_1eb

    :cond_1e9
    iput-object v2, v12, Lng/e;->e:Ljava/lang/String;

    :cond_1eb
    :goto_1eb
    iput-boolean v5, v12, Lng/e;->k:Z

    sget-object v2, Lfh/a;->b:Lfh/a$c;

    sget-object v3, Lfh/g$b;->q:Lfh/g$b;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lfh/a$c;->a(Ljava/lang/String;)Lfh/a;

    move-result-object v2

    sget-object v3, Lfh/g$b;->o:Lfh/g$b;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lfh/a$c;->a(Ljava/lang/String;)Lfh/a;

    move-result-object v3

    sget-object v5, Lfh/g$b;->v:Lfh/g$b;

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v2, :cond_21e

    iget-object v2, v2, Lfh/a;->a:Ljava/util/List;

    const/4 v7, 0x0

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_23c

    :cond_21e
    const/4 v7, 0x0

    if-eqz v3, :cond_22a

    iget-object v2, v3, Lfh/a;->a:Ljava/util/List;

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_23c

    :cond_22a
    if-eqz v5, :cond_23b

    iget-object v2, v10, Lvg/x;->i:Lfh/a;

    if-nez v2, :cond_23b

    sget-object v2, Lfh/a;->k:Lfh/a$k;

    iget-object v2, v2, Lfh/a;->a:Ljava/util/List;

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_23c

    :cond_23b
    const/4 v2, 0x0

    :goto_23c
    const-string v3, "c"

    invoke-virtual {v12, v3, v2}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lfh/g$b;->i:Lfh/g$b;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_25c

    const-string v3, "0000"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_254

    goto :goto_255

    :cond_254
    const/4 v2, 0x0

    :goto_255
    if-eqz v2, :cond_25c

    const-string v3, "p_k"

    invoke-virtual {v12, v3, v2}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25c
    if-nez v4, :cond_25f

    goto :goto_265

    :cond_25f
    invoke-static {v4}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v2

    iput-wide v2, v12, Lng/e;->l:J

    :goto_265
    sget-object v2, Lfh/g$b;->f:Lfh/g$b;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_276

    const/4 v7, 0x0

    invoke-static {v7, v2}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v2

    iput v2, v12, Lng/e;->p:I

    :cond_276
    sget-object v2, Lfh/g$b;->W:Ljc/a;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_27c
    :goto_27c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_29a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfh/g$b;

    iget-object v4, v3, Lfh/g$b;->c:Ljava/lang/String;

    if-eqz v4, :cond_27c

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_27c

    iget-object v3, v3, Lfh/g$b;->c:Ljava/lang/String;

    invoke-virtual {v12, v3, v4}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_27c

    :cond_29a
    sget-object v2, Lfh/g$b;->y:Lfh/g$b;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_2f1

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2ab

    goto :goto_2f1

    :cond_2ab
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b2

    goto :goto_2f1

    :cond_2b2
    const/16 v3, 0x2d

    invoke-static {v2, v3}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-eqz v3, :cond_2cb

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x0

    invoke-static {v7, v2}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v2

    const-string v4, "-"

    invoke-static {v2, v4}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2f2

    :cond_2cb
    const/4 v3, 0x1

    const/4 v7, 0x0

    const/16 v4, 0x2b

    invoke-static {v2, v4}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v4

    if-eqz v4, :cond_2e2

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_2f2

    :cond_2e2
    invoke-static {v2}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2f1

    invoke-static {v7, v2}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_2f2

    :cond_2f1
    :goto_2f1
    const/4 v2, 0x0

    :goto_2f2
    const-string v3, "sh"

    invoke-virtual {v12, v3, v2}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lfh/g$b;->w:Lfh/g$b;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "radio"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30c

    const-string v2, "type"

    invoke-virtual {v12, v2, v3}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_30c
    invoke-virtual {v10, v12, v1}, Lvg/x;->S(Lng/e;Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_322

    iget-boolean v1, v11, Lkotlin/jvm/internal/w;->a:Z

    if-nez v1, :cond_31d

    iget-boolean v1, v12, Lng/e;->k:Z

    if-eqz v1, :cond_31d

    const/4 v3, 0x1

    iput-boolean v3, v11, Lkotlin/jvm/internal/w;->a:Z

    :cond_31d
    iget-object v1, v0, Lvg/w;->e:Ljava/util/ArrayList;

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_322
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method
