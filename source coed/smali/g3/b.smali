###### Class g3.b (g3.b)
.class public final Lg3/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lokhttp3/Request;

.field public final b:Lg3/a;


# direct methods
.method public constructor <init>(Lokhttp3/Request;Lg3/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg3/b;->a:Lokhttp3/Request;

    iput-object p2, p0, Lg3/b;->b:Lg3/a;

    return-void
.end method

###### Class g3.b.a (g3.b$a)
.class public final Lg3/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Lokhttp3/Headers;Lokhttp3/Headers;)Lokhttp3/Headers;
    .registers 12

    new-instance v0, Lokhttp3/Headers$Builder;

    invoke-direct {v0}, Lokhttp3/Headers$Builder;-><init>()V

    invoke-virtual {p0}, Lokhttp3/Headers;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    const-string v4, "Content-Type"

    const-string v5, "Content-Encoding"

    const-string v6, "Content-Length"

    if-ge v3, v1, :cond_51

    invoke-virtual {p0, v3}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v3}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "Warning"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2c

    const-string v9, "1"

    invoke-static {v8, v9, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_2c

    goto :goto_4e

    :cond_2c
    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4b

    invoke-virtual {v5, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4b

    invoke-virtual {v4, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3f

    goto :goto_4b

    :cond_3f
    invoke-static {v7}, Lg3/b$a;->b(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4b

    invoke-virtual {p1, v7}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_4e

    :cond_4b
    :goto_4b
    invoke-virtual {v0, v7, v8}, Lokhttp3/Headers$Builder;->addUnsafeNonAscii(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    :cond_4e
    :goto_4e
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_51
    invoke-virtual {p1}, Lokhttp3/Headers;->size()I

    move-result p0

    :goto_55
    if-ge v2, p0, :cond_7e

    invoke-virtual {p1, v2}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7b

    invoke-virtual {v5, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7b

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6e

    goto :goto_7b

    :cond_6e
    invoke-static {v1}, Lg3/b$a;->b(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7b

    invoke-virtual {p1, v2}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lokhttp3/Headers$Builder;->addUnsafeNonAscii(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    :cond_7b
    :goto_7b
    add-int/lit8 v2, v2, 0x1

    goto :goto_55

    :cond_7e
    invoke-virtual {v0}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "Connection"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "Keep-Alive"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "Proxy-Authenticate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "Proxy-Authorization"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "TE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "Trailers"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "Transfer-Encoding"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "Upgrade"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_42

    const/4 p0, 0x1

    return p0

    :cond_42
    const/4 p0, 0x0

    return p0
.end method

###### Class g3.b.C0231b (g3.b$b)
.class public final Lg3/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Lokhttp3/Request;

.field public final b:Lg3/a;

.field public final c:Ljava/util/Date;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/util/Date;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/util/Date;

.field public final h:J

.field public final i:J

.field public final j:Ljava/lang/String;

.field public final k:I


# direct methods
.method public constructor <init>(Lokhttp3/Request;Lg3/a;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg3/b$b;->a:Lokhttp3/Request;

    iput-object p2, p0, Lg3/b$b;->b:Lg3/a;

    const/4 p1, -0x1

    iput p1, p0, Lg3/b$b;->k:I

    if-eqz p2, :cond_9e

    iget-wide v0, p2, Lg3/a;->c:J

    iput-wide v0, p0, Lg3/b$b;->h:J

    iget-wide v0, p2, Lg3/a;->d:J

    iput-wide v0, p0, Lg3/b$b;->i:J

    iget-object p2, p2, Lg3/a;->f:Lokhttp3/Headers;

    invoke-virtual {p2}, Lokhttp3/Headers;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v0, :cond_9e

    invoke-virtual {p2, v2}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Date"

    invoke-static {v3, v4}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_37

    invoke-virtual {p2, v4}, Lokhttp3/Headers;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    iput-object v3, p0, Lg3/b$b;->c:Ljava/util/Date;

    invoke-virtual {p2, v2}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lg3/b$b;->d:Ljava/lang/String;

    goto :goto_9a

    :cond_37
    const-string v4, "Expires"

    invoke-static {v3, v4}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_46

    invoke-virtual {p2, v4}, Lokhttp3/Headers;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    iput-object v3, p0, Lg3/b$b;->g:Ljava/util/Date;

    goto :goto_9a

    :cond_46
    const-string v4, "Last-Modified"

    invoke-static {v3, v4}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5b

    invoke-virtual {p2, v4}, Lokhttp3/Headers;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    iput-object v3, p0, Lg3/b$b;->e:Ljava/util/Date;

    invoke-virtual {p2, v2}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lg3/b$b;->f:Ljava/lang/String;

    goto :goto_9a

    :cond_5b
    const-string v4, "ETag"

    invoke-static {v3, v4}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6a

    invoke-virtual {p2, v2}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lg3/b$b;->j:Ljava/lang/String;

    goto :goto_9a

    :cond_6a
    const-string v4, "Age"

    invoke-static {v3, v4}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9a

    invoke-virtual {p2, v2}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-static {v3}, Lxc/k;->o(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_97

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/32 v5, 0x7fffffff

    cmp-long v7, v3, v5

    if-lez v7, :cond_8d

    const v3, 0x7fffffff

    goto :goto_98

    :cond_8d
    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-gez v7, :cond_95

    const/4 v3, 0x0

    goto :goto_98

    :cond_95
    long-to-int v3, v3

    goto :goto_98

    :cond_97
    const/4 v3, -0x1

    :goto_98
    iput v3, p0, Lg3/b$b;->k:I

    :cond_9a
    :goto_9a
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1c

    :cond_9e
    return-void
.end method


# virtual methods
.method public final a()Lg3/b;
    .registers 23

    move-object/from16 v0, p0

    iget-object v1, v0, Lg3/b$b;->a:Lokhttp3/Request;

    const/4 v2, 0x0

    iget-object v3, v0, Lg3/b$b;->b:Lg3/a;

    if-nez v3, :cond_f

    new-instance v3, Lg3/b;

    invoke-direct {v3, v1, v2}, Lg3/b;-><init>(Lokhttp3/Request;Lg3/a;)V

    return-object v3

    :cond_f
    iget-object v4, v3, Lg3/a;->a:Ljava/lang/Object;

    invoke-virtual {v1}, Lokhttp3/Request;->isHttps()Z

    move-result v5

    if-eqz v5, :cond_21

    iget-boolean v5, v3, Lg3/a;->e:Z

    if-nez v5, :cond_21

    new-instance v3, Lg3/b;

    invoke-direct {v3, v1, v2}, Lg3/b;-><init>(Lokhttp3/Request;Lg3/a;)V

    return-object v3

    :cond_21
    invoke-interface {v4}, Lcc/e;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lokhttp3/CacheControl;

    invoke-virtual {v1}, Lokhttp3/Request;->cacheControl()Lokhttp3/CacheControl;

    move-result-object v6

    invoke-virtual {v6}, Lokhttp3/CacheControl;->noStore()Z

    move-result v6

    if-nez v6, :cond_187

    invoke-interface {v4}, Lcc/e;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lokhttp3/CacheControl;

    invoke-virtual {v6}, Lokhttp3/CacheControl;->noStore()Z

    move-result v6

    if-nez v6, :cond_187

    iget-object v6, v3, Lg3/a;->f:Lokhttp3/Headers;

    const-string v7, "Vary"

    invoke-virtual {v6, v7}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "*"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_187

    invoke-virtual {v1}, Lokhttp3/Request;->cacheControl()Lokhttp3/CacheControl;

    move-result-object v6

    invoke-virtual {v6}, Lokhttp3/CacheControl;->noCache()Z

    move-result v7

    if-nez v7, :cond_180

    const-string v7, "If-Modified-Since"

    invoke-virtual {v1, v7}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_180

    const-string v8, "If-None-Match"

    invoke-virtual {v1, v8}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_69

    goto/16 :goto_180

    :cond_69
    iget-wide v9, v0, Lg3/b$b;->i:J

    iget-object v11, v0, Lg3/b$b;->c:Ljava/util/Date;

    const-wide/16 v12, 0x0

    if-eqz v11, :cond_7e

    invoke-virtual {v11}, Ljava/util/Date;->getTime()J

    move-result-wide v14

    sub-long v14, v9, v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    move-wide/from16 v16, v12

    goto :goto_81

    :cond_7e
    move-wide v14, v12

    move-wide/from16 v16, v14

    :goto_81
    const/4 v12, -0x1

    iget v13, v0, Lg3/b$b;->k:I

    if-eq v13, v12, :cond_91

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v12, v13

    invoke-virtual {v2, v12, v13}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v12

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    :cond_91
    iget-wide v12, v0, Lg3/b$b;->h:J

    sub-long v18, v9, v12

    sget-object v2, Lm3/s;->a:Lm3/s$a;

    invoke-virtual {v2}, Lm3/s$a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v20

    sub-long v20, v20, v9

    add-long v14, v14, v18

    add-long v14, v14, v20

    invoke-interface {v4}, Lcc/e;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lokhttp3/CacheControl;

    invoke-virtual {v2}, Lokhttp3/CacheControl;->maxAgeSeconds()I

    move-result v4

    move-object/from16 v18, v2

    iget-object v2, v0, Lg3/b$b;->e:Ljava/util/Date;

    move-object/from16 v19, v2

    const/4 v2, -0x1

    if-eq v4, v2, :cond_c6

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual/range {v18 .. v18}, Lokhttp3/CacheControl;->maxAgeSeconds()I

    move-result v4

    int-to-long v9, v4

    invoke-virtual {v2, v9, v10}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9

    goto :goto_fe

    :cond_c6
    iget-object v2, v0, Lg3/b$b;->g:Ljava/util/Date;

    if-eqz v2, :cond_de

    if-eqz v11, :cond_d0

    invoke-virtual {v11}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    :cond_d0
    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v12

    sub-long v9, v12, v9

    cmp-long v2, v9, v16

    if-lez v2, :cond_db

    goto :goto_fe

    :cond_db
    move-wide/from16 v9, v16

    goto :goto_fe

    :cond_de
    if-eqz v19, :cond_db

    invoke-virtual {v1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/HttpUrl;->query()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_db

    if-eqz v11, :cond_f0

    invoke-virtual {v11}, Ljava/util/Date;->getTime()J

    move-result-wide v12

    :cond_f0
    invoke-virtual/range {v19 .. v19}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    sub-long/2addr v12, v9

    cmp-long v2, v12, v16

    if-lez v2, :cond_db

    const/16 v2, 0xa

    int-to-long v9, v2

    div-long v9, v12, v9

    :goto_fe
    invoke-virtual {v6}, Lokhttp3/CacheControl;->maxAgeSeconds()I

    move-result v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_114

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6}, Lokhttp3/CacheControl;->maxAgeSeconds()I

    move-result v12

    int-to-long v12, v12

    invoke-virtual {v2, v12, v13}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v12

    invoke-static {v9, v10, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    :cond_114
    invoke-virtual {v6}, Lokhttp3/CacheControl;->minFreshSeconds()I

    move-result v2

    if-eq v2, v4, :cond_126

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6}, Lokhttp3/CacheControl;->minFreshSeconds()I

    move-result v12

    int-to-long v12, v12

    invoke-virtual {v2, v12, v13}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v12

    goto :goto_128

    :cond_126
    move-wide/from16 v12, v16

    :goto_128
    invoke-virtual {v5}, Lokhttp3/CacheControl;->mustRevalidate()Z

    move-result v2

    if-nez v2, :cond_143

    invoke-virtual {v6}, Lokhttp3/CacheControl;->maxStaleSeconds()I

    move-result v2

    if-eq v2, v4, :cond_143

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6}, Lokhttp3/CacheControl;->maxStaleSeconds()I

    move-result v4

    move-object v6, v5

    int-to-long v4, v4

    invoke-virtual {v2, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v4

    move-wide/from16 v16, v4

    goto :goto_144

    :cond_143
    move-object v6, v5

    :goto_144
    invoke-virtual {v6}, Lokhttp3/CacheControl;->noCache()Z

    move-result v2

    if-nez v2, :cond_158

    add-long/2addr v14, v12

    add-long v9, v9, v16

    cmp-long v2, v14, v9

    if-gez v2, :cond_158

    new-instance v1, Lg3/b;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v3}, Lg3/b;-><init>(Lokhttp3/Request;Lg3/a;)V

    return-object v1

    :cond_158
    iget-object v2, v0, Lg3/b$b;->j:Ljava/lang/String;

    if-eqz v2, :cond_15e

    move-object v7, v8

    goto :goto_167

    :cond_15e
    if-eqz v19, :cond_163

    iget-object v2, v0, Lg3/b$b;->f:Ljava/lang/String;

    goto :goto_167

    :cond_163
    if-eqz v11, :cond_179

    iget-object v2, v0, Lg3/b$b;->d:Ljava/lang/String;

    :goto_167
    invoke-virtual {v1}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v1

    invoke-virtual {v1, v7, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    new-instance v2, Lg3/b;

    invoke-direct {v2, v1, v3}, Lg3/b;-><init>(Lokhttp3/Request;Lg3/a;)V

    return-object v2

    :cond_179
    new-instance v2, Lg3/b;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Lg3/b;-><init>(Lokhttp3/Request;Lg3/a;)V

    return-object v2

    :cond_180
    :goto_180
    move-object v3, v2

    new-instance v2, Lg3/b;

    invoke-direct {v2, v1, v3}, Lg3/b;-><init>(Lokhttp3/Request;Lg3/a;)V

    return-object v2

    :cond_187
    move-object v3, v2

    new-instance v2, Lg3/b;

    invoke-direct {v2, v1, v3}, Lg3/b;-><init>(Lokhttp3/Request;Lg3/a;)V

    return-object v2
.end method
