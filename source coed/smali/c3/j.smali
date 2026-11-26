###### Class c3.j (c3.j)
.class public final Lc3/j;
.super Ljava/lang/Object;

# interfaces
.implements Lc3/h;


# static fields
.field public static final f:Lokhttp3/CacheControl;

.field public static final g:Lokhttp3/CacheControl;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lh3/l;

.field public final c:Ljava/lang/Object;

.field public final d:Lcc/n;

.field public final e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lokhttp3/CacheControl$Builder;

    invoke-direct {v0}, Lokhttp3/CacheControl$Builder;-><init>()V

    invoke-virtual {v0}, Lokhttp3/CacheControl$Builder;->noCache()Lokhttp3/CacheControl$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/CacheControl$Builder;->noStore()Lokhttp3/CacheControl$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/CacheControl$Builder;->build()Lokhttp3/CacheControl;

    move-result-object v0

    sput-object v0, Lc3/j;->f:Lokhttp3/CacheControl;

    new-instance v0, Lokhttp3/CacheControl$Builder;

    invoke-direct {v0}, Lokhttp3/CacheControl$Builder;-><init>()V

    invoke-virtual {v0}, Lokhttp3/CacheControl$Builder;->noCache()Lokhttp3/CacheControl$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/CacheControl$Builder;->onlyIfCached()Lokhttp3/CacheControl$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/CacheControl$Builder;->build()Lokhttp3/CacheControl;

    move-result-object v0

    sput-object v0, Lc3/j;->g:Lokhttp3/CacheControl;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lh3/l;Lcc/e;Lcc/n;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc3/j;->a:Ljava/lang/String;

    iput-object p2, p0, Lc3/j;->b:Lh3/l;

    iput-object p3, p0, Lc3/j;->c:Ljava/lang/Object;

    iput-object p4, p0, Lc3/j;->d:Lcc/n;

    iput-boolean p5, p0, Lc3/j;->e:Z

    return-void
.end method

.method public static d(Ljava/lang/String;Lokhttp3/MediaType;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lokhttp3/MediaType;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_9

    :cond_8
    move-object p1, v0

    :goto_9
    if-eqz p1, :cond_14

    const-string v1, "text/plain"

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1f

    :cond_14
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-static {v1, p0}, Lm3/j;->b(Landroid/webkit/MimeTypeMap;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1f

    return-object p0

    :cond_1f
    if-eqz p1, :cond_28

    const/16 p0, 0x3b

    invoke-static {p1, p0}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_28
    return-object v0
.end method


# virtual methods
.method public final a(Lgc/d;)Ljava/lang/Object;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lc3/g;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    instance-of v2, v0, Lc3/j$b;

    if-eqz v2, :cond_17

    move-object v2, v0

    check-cast v2, Lc3/j$b;

    iget v3, v2, Lc3/j$b;->f:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_17

    sub-int/2addr v3, v4

    iput v3, v2, Lc3/j$b;->f:I

    goto :goto_1e

    :cond_17
    new-instance v2, Lc3/j$b;

    check-cast v0, Lic/c;

    invoke-direct {v2, v1, v0}, Lc3/j$b;-><init>(Lc3/j;Lic/c;)V

    :goto_1e
    iget-object v0, v2, Lc3/j$b;->d:Ljava/lang/Object;

    iget v3, v2, Lc3/j$b;->f:I

    const-string v4, "response body == null"

    const/4 v5, 0x2

    const/4 v6, 0x1

    sget-object v7, Lz2/d;->d:Lz2/d;

    sget-object v8, Lz2/d;->c:Lz2/d;

    const/4 v9, 0x0

    sget-object v10, Lhc/a;->a:Lhc/a;

    if-eqz v3, :cond_5b

    if-eq v3, v6, :cond_4b

    if-ne v3, v5, :cond_43

    iget-object v3, v2, Lc3/j$b;->c:Ljava/lang/Object;

    check-cast v3, Lokhttp3/Response;

    iget-object v5, v2, Lc3/j$b;->b:La3/a$b;

    iget-object v2, v2, Lc3/j$b;->a:Lc3/j;

    :try_start_3b
    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3e} :catch_40

    goto/16 :goto_1b1

    :catch_40
    move-exception v0

    goto/16 :goto_1f7

    :cond_43
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4b
    iget-object v3, v2, Lc3/j$b;->c:Ljava/lang/Object;

    check-cast v3, Lg3/b;

    iget-object v11, v2, Lc3/j$b;->b:La3/a$b;

    iget-object v12, v2, Lc3/j$b;->a:Lc3/j;

    :try_start_53
    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_56} :catch_58

    goto/16 :goto_124

    :catch_58
    move-exception v0

    goto/16 :goto_204

    :cond_5b
    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object v0, v1, Lc3/j;->b:Lh3/l;

    iget v3, v0, Lh3/l;->n:I

    invoke-static {v3}, Landroidx/appcompat/view/menu/r;->b(I)Z

    move-result v3

    iget-object v11, v1, Lc3/j;->a:Ljava/lang/String;

    if-eqz v3, :cond_7f

    iget-object v3, v1, Lc3/j;->d:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La3/a;

    if-eqz v3, :cond_7f

    iget-object v0, v0, Lh3/l;->i:Ljava/lang/String;

    if-nez v0, :cond_79

    move-object v0, v11

    :cond_79
    invoke-interface {v3, v0}, La3/a;->b(Ljava/lang/String;)La3/g$b;

    move-result-object v0

    move-object v3, v0

    goto :goto_80

    :cond_7f
    move-object v3, v9

    :goto_80
    if-eqz v3, :cond_ff

    :try_start_82
    invoke-virtual {v1}, Lc3/j;->c()Lvd/l;

    move-result-object v0

    invoke-virtual {v3}, La3/g$b;->n()Lvd/z;

    move-result-object v12

    invoke-virtual {v0, v12}, Lvd/l;->g(Lvd/z;)Lvd/k;

    move-result-object v0

    iget-object v0, v0, Lvd/k;->d:Ljava/lang/Long;

    if-nez v0, :cond_93

    goto :goto_af

    :cond_93
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    const-wide/16 v14, 0x0

    cmp-long v0, v12, v14

    if-nez v0, :cond_af

    new-instance v0, Lc3/m;

    invoke-virtual {v1, v3}, Lc3/j;->g(La3/a$b;)Lz2/l;

    move-result-object v2

    invoke-static {v11, v9}, Lc3/j;->d(Ljava/lang/String;Lokhttp3/MediaType;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v4, v8}, Lc3/m;-><init>(Lz2/r;Ljava/lang/String;Lz2/d;)V

    return-object v0

    :catch_ab
    move-exception v0

    move-object v11, v3

    goto/16 :goto_204

    :cond_af
    :goto_af
    iget-boolean v0, v1, Lc3/j;->e:Z

    if-eqz v0, :cond_e2

    new-instance v0, Lg3/b$b;

    invoke-virtual {v1}, Lc3/j;->e()Lokhttp3/Request;

    move-result-object v12

    invoke-virtual {v1, v3}, Lc3/j;->f(La3/a$b;)Lg3/a;

    move-result-object v13

    invoke-direct {v0, v12, v13}, Lg3/b$b;-><init>(Lokhttp3/Request;Lg3/a;)V

    invoke-virtual {v0}, Lg3/b$b;->a()Lg3/b;

    move-result-object v0

    iget-object v12, v0, Lg3/b;->b:Lg3/a;

    iget-object v13, v0, Lg3/b;->a:Lokhttp3/Request;

    if-nez v13, :cond_10c

    if-eqz v12, :cond_10c

    new-instance v0, Lc3/m;

    invoke-virtual {v1, v3}, Lc3/j;->g(La3/a$b;)Lz2/l;

    move-result-object v2

    iget-object v4, v12, Lg3/a;->b:Ljava/lang/Object;

    invoke-interface {v4}, Lcc/e;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lokhttp3/MediaType;

    invoke-static {v11, v4}, Lc3/j;->d(Ljava/lang/String;Lokhttp3/MediaType;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v4, v8}, Lc3/m;-><init>(Lz2/r;Ljava/lang/String;Lz2/d;)V

    return-object v0

    :cond_e2
    new-instance v0, Lc3/m;

    invoke-virtual {v1, v3}, Lc3/j;->g(La3/a$b;)Lz2/l;

    move-result-object v2

    invoke-virtual {v1, v3}, Lc3/j;->f(La3/a$b;)Lg3/a;

    move-result-object v4

    if-eqz v4, :cond_f7

    iget-object v4, v4, Lg3/a;->b:Ljava/lang/Object;

    invoke-interface {v4}, Lcc/e;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Lokhttp3/MediaType;

    :cond_f7
    invoke-static {v11, v9}, Lc3/j;->d(Ljava/lang/String;Lokhttp3/MediaType;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v4, v8}, Lc3/m;-><init>(Lz2/r;Ljava/lang/String;Lz2/d;)V

    return-object v0

    :cond_ff
    new-instance v0, Lg3/b$b;

    invoke-virtual {v1}, Lc3/j;->e()Lokhttp3/Request;

    move-result-object v11

    invoke-direct {v0, v11, v9}, Lg3/b$b;-><init>(Lokhttp3/Request;Lg3/a;)V

    invoke-virtual {v0}, Lg3/b$b;->a()Lg3/b;

    move-result-object v0

    :cond_10c
    iget-object v11, v0, Lg3/b;->a:Lokhttp3/Request;

    iput-object v1, v2, Lc3/j$b;->a:Lc3/j;

    iput-object v3, v2, Lc3/j$b;->b:La3/a$b;

    iput-object v0, v2, Lc3/j$b;->c:Ljava/lang/Object;

    iput v6, v2, Lc3/j$b;->f:I

    invoke-virtual {v1, v11, v2}, Lc3/j;->b(Lokhttp3/Request;Lic/c;)Ljava/lang/Object;

    move-result-object v11
    :try_end_11a
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_11a} :catch_ab

    if-ne v11, v10, :cond_11f

    move-object v2, v10

    goto/16 :goto_1ad

    :cond_11f
    move-object v12, v3

    move-object v3, v0

    move-object v0, v11

    move-object v11, v12

    move-object v12, v1

    :goto_124
    :try_start_124
    move-object v13, v0

    check-cast v13, Lokhttp3/Response;

    sget-object v0, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-virtual {v13}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0
    :try_end_12d
    .catch Ljava/lang/Exception; {:try_start_124 .. :try_end_12d} :catch_58

    if-eqz v0, :cond_1fe

    :try_start_12f
    iget-object v14, v3, Lg3/b;->a:Lokhttp3/Request;

    iget-object v3, v3, Lg3/b;->b:Lg3/a;

    invoke-virtual {v12, v11, v14, v13, v3}, Lc3/j;->h(La3/a$b;Lokhttp3/Request;Lokhttp3/Response;Lg3/a;)La3/a$b;

    move-result-object v3
    :try_end_137
    .catch Ljava/lang/Exception; {:try_start_12f .. :try_end_137} :catch_1f3

    iget-object v11, v12, Lc3/j;->a:Ljava/lang/String;

    if-eqz v3, :cond_15f

    :try_start_13b
    new-instance v0, Lc3/m;

    invoke-virtual {v12, v3}, Lc3/j;->g(La3/a$b;)Lz2/l;

    move-result-object v2

    invoke-virtual {v12, v3}, Lc3/j;->f(La3/a$b;)Lg3/a;

    move-result-object v4

    if-eqz v4, :cond_155

    iget-object v4, v4, Lg3/a;->b:Ljava/lang/Object;

    invoke-interface {v4}, Lcc/e;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Lokhttp3/MediaType;

    goto :goto_155

    :goto_151
    move-object v5, v3

    :goto_152
    move-object v3, v13

    goto/16 :goto_1f7

    :cond_155
    :goto_155
    invoke-static {v11, v9}, Lc3/j;->d(Ljava/lang/String;Lokhttp3/MediaType;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v4, v7}, Lc3/m;-><init>(Lz2/r;Ljava/lang/String;Lz2/d;)V

    return-object v0

    :catch_15d
    move-exception v0

    goto :goto_151

    :cond_15f
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->source()Lvd/g;

    move-result-object v14

    move-object/from16 p1, v10

    const-wide/16 v9, 0x1

    invoke-interface {v14, v9, v10}, Lvd/g;->request(J)Z

    move-result v9

    if-eqz v9, :cond_196

    new-instance v2, Lc3/m;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->source()Lvd/g;

    move-result-object v4

    iget-object v5, v12, Lc3/j;->b:Lh3/l;

    iget-object v5, v5, Lh3/l;->a:Landroid/content/Context;

    new-instance v9, Lz2/t;

    new-instance v10, Lrh/v;

    invoke-direct {v10, v5, v6}, Lrh/v;-><init>(Landroid/content/Context;I)V

    const/4 v15, 0x0

    invoke-direct {v9, v4, v10, v15}, Lz2/t;-><init>(Lvd/g;Lpc/a;Lz2/r$a;)V

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v0

    invoke-static {v11, v0}, Lc3/j;->d(Ljava/lang/String;Lokhttp3/MediaType;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13}, Lokhttp3/Response;->networkResponse()Lokhttp3/Response;

    move-result-object v4

    if-eqz v4, :cond_191

    goto :goto_192

    :cond_191
    move-object v7, v8

    :goto_192
    invoke-direct {v2, v9, v0, v7}, Lc3/m;-><init>(Lz2/r;Ljava/lang/String;Lz2/d;)V

    return-object v2

    :cond_196
    invoke-static {v13}, Lm3/j;->a(Ljava/io/Closeable;)V

    invoke-virtual {v12}, Lc3/j;->e()Lokhttp3/Request;

    move-result-object v0

    iput-object v12, v2, Lc3/j$b;->a:Lc3/j;

    iput-object v3, v2, Lc3/j$b;->b:La3/a$b;

    iput-object v13, v2, Lc3/j$b;->c:Ljava/lang/Object;

    iput v5, v2, Lc3/j$b;->f:I

    invoke-virtual {v12, v0, v2}, Lc3/j;->b(Lokhttp3/Request;Lic/c;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1a9
    .catch Ljava/lang/Exception; {:try_start_13b .. :try_end_1a9} :catch_15d

    move-object/from16 v2, p1

    if-ne v0, v2, :cond_1ae

    :goto_1ad
    return-object v2

    :cond_1ae
    move-object v5, v3

    move-object v2, v12

    move-object v3, v13

    :goto_1b1
    :try_start_1b1
    move-object v9, v0

    check-cast v9, Lokhttp3/Response;
    :try_end_1b4
    .catch Ljava/lang/Exception; {:try_start_1b1 .. :try_end_1b4} :catch_40

    :try_start_1b4
    sget-object v0, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-virtual {v9}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_1ed

    new-instance v3, Lc3/m;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->source()Lvd/g;

    move-result-object v4

    iget-object v10, v2, Lc3/j;->b:Lh3/l;

    iget-object v10, v10, Lh3/l;->a:Landroid/content/Context;

    new-instance v11, Lz2/t;

    new-instance v12, Lrh/v;

    invoke-direct {v12, v10, v6}, Lrh/v;-><init>(Landroid/content/Context;I)V

    const/4 v15, 0x0

    invoke-direct {v11, v4, v12, v15}, Lz2/t;-><init>(Lvd/g;Lpc/a;Lz2/r$a;)V

    iget-object v2, v2, Lc3/j;->a:Ljava/lang/String;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v0

    invoke-static {v2, v0}, Lc3/j;->d(Ljava/lang/String;Lokhttp3/MediaType;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Lokhttp3/Response;->networkResponse()Lokhttp3/Response;

    move-result-object v2

    if-eqz v2, :cond_1e5

    goto :goto_1e6

    :cond_1e5
    move-object v7, v8

    :goto_1e6
    invoke-direct {v3, v11, v0, v7}, Lc3/m;-><init>(Lz2/r;Ljava/lang/String;Lz2/d;)V

    return-object v3

    :catch_1ea
    move-exception v0

    move-object v3, v9

    goto :goto_1f7

    :cond_1ed
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1f3
    .catch Ljava/lang/Exception; {:try_start_1b4 .. :try_end_1f3} :catch_1ea

    :catch_1f3
    move-exception v0

    move-object v5, v11

    goto/16 :goto_152

    :goto_1f7
    :try_start_1f7
    invoke-static {v3}, Lm3/j;->a(Ljava/io/Closeable;)V

    throw v0
    :try_end_1fb
    .catch Ljava/lang/Exception; {:try_start_1f7 .. :try_end_1fb} :catch_1fb

    :catch_1fb
    move-exception v0

    move-object v11, v5

    goto :goto_204

    :cond_1fe
    :try_start_1fe
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_204
    .catch Ljava/lang/Exception; {:try_start_1fe .. :try_end_204} :catch_58

    :goto_204
    if-eqz v11, :cond_209

    invoke-static {v11}, Lm3/j;->a(Ljava/io/Closeable;)V

    :cond_209
    throw v0
.end method

.method public final b(Lokhttp3/Request;Lic/c;)Ljava/lang/Object;
    .registers 7

    instance-of v0, p2, Lc3/k;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lc3/k;

    iget v1, v0, Lc3/k;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lc3/k;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lc3/k;

    invoke-direct {v0, p0, p2}, Lc3/k;-><init>(Lc3/j;Lic/c;)V

    :goto_18
    iget-object p2, v0, Lc3/k;->a:Ljava/lang/Object;

    iget v1, v0, Lc3/k;->c:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2d

    if-ne v1, v2, :cond_25

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_8d

    :cond_25
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    sget-object p2, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {p2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    iget-object v1, p0, Lc3/j;->c:Ljava/lang/Object;

    if-eqz p2, :cond_61

    iget-object p2, p0, Lc3/j;->b:Lh3/l;

    iget p2, p2, Lh3/l;->o:I

    invoke-static {p2}, Landroidx/appcompat/view/menu/r;->b(I)Z

    move-result p2

    if-nez p2, :cond_5b

    invoke-interface {v1}, Lcc/e;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/Call$Factory;

    invoke-interface {p2, p1}, Lokhttp3/Call$Factory;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    goto :goto_90

    :cond_5b
    new-instance p1, Landroid/os/NetworkOnMainThreadException;

    invoke-direct {p1}, Landroid/os/NetworkOnMainThreadException;-><init>()V

    throw p1

    :cond_61
    invoke-interface {v1}, Lcc/e;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lokhttp3/Call$Factory;

    invoke-interface {p2, p1}, Lokhttp3/Call$Factory;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    iput v2, v0, Lc3/k;->c:I

    new-instance p2, Lzc/i;

    invoke-static {v0}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object v0

    invoke-direct {p2, v2, v0}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {p2}, Lzc/i;->s()V

    new-instance v0, Lm3/k;

    invoke-direct {v0, p1, p2}, Lm3/k;-><init>(Lokhttp3/Call;Lzc/i;)V

    invoke-interface {p1, v0}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    invoke-virtual {p2, v0}, Lzc/i;->u(Lpc/l;)V

    invoke-virtual {p2}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p2

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p2, p1, :cond_8d

    return-object p1

    :cond_8d
    :goto_8d
    move-object p1, p2

    check-cast p1, Lokhttp3/Response;

    :goto_90
    invoke-virtual {p1}, Lokhttp3/Response;->isSuccessful()Z

    move-result p2

    if-nez p2, :cond_cb

    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result p2

    const/16 v0, 0x130

    if-eq p2, v0, :cond_cb

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    if-eqz p2, :cond_a7

    invoke-static {p2}, Lm3/j;->a(Ljava/io/Closeable;)V

    :cond_a7
    new-instance p2, Lg3/c;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HTTP "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_cb
    return-object p1
.end method

.method public final c()Lvd/l;
    .registers 2

    iget-object v0, p0, Lc3/j;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La3/a;

    invoke-interface {v0}, La3/a;->getFileSystem()Lvd/l;

    move-result-object v0

    return-object v0
.end method

.method public final e()Lokhttp3/Request;
    .registers 6

    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    iget-object v1, p0, Lc3/j;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    iget-object v1, p0, Lc3/j;->b:Lh3/l;

    iget-object v2, v1, Lh3/l;->j:Lokhttp3/Headers;

    invoke-virtual {v0, v2}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    move-result-object v0

    iget-object v2, v1, Lh3/l;->k:Lh3/q;

    iget-object v2, v2, Lh3/q;->a:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Class;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Lokhttp3/Request$Builder;->tag(Ljava/lang/Class;Ljava/lang/Object;)Lokhttp3/Request$Builder;

    goto :goto_1f

    :cond_39
    iget v2, v1, Lh3/l;->n:I

    invoke-static {v2}, Landroidx/appcompat/view/menu/r;->b(I)Z

    move-result v3

    iget v1, v1, Lh3/l;->o:I

    invoke-static {v1}, Landroidx/appcompat/view/menu/r;->b(I)Z

    move-result v1

    if-nez v1, :cond_4f

    if-eqz v3, :cond_4f

    sget-object v1, Lokhttp3/CacheControl;->FORCE_CACHE:Lokhttp3/CacheControl;

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;

    goto :goto_6e

    :cond_4f
    if-eqz v1, :cond_65

    if-nez v3, :cond_65

    invoke-static {v2}, Landroidx/appcompat/view/menu/r;->c(I)Z

    move-result v1

    if-eqz v1, :cond_5f

    sget-object v1, Lokhttp3/CacheControl;->FORCE_NETWORK:Lokhttp3/CacheControl;

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;

    goto :goto_6e

    :cond_5f
    sget-object v1, Lc3/j;->f:Lokhttp3/CacheControl;

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;

    goto :goto_6e

    :cond_65
    if-nez v1, :cond_6e

    if-nez v3, :cond_6e

    sget-object v1, Lc3/j;->g:Lokhttp3/CacheControl;

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;

    :cond_6e
    :goto_6e
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    return-object v0
.end method

.method public final f(La3/a$b;)Lg3/a;
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Lc3/j;->c()Lvd/l;

    move-result-object v1

    invoke-interface {p1}, La3/a$b;->n()Lvd/z;

    move-result-object p1

    invoke-virtual {v1, p1}, Lvd/l;->k(Lvd/z;)Lvd/i0;

    move-result-object p1

    new-instance v1, Lvd/c0;

    invoke-direct {v1, p1}, Lvd/c0;-><init>(Lvd/i0;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_12} :catch_2d

    :try_start_12
    new-instance p1, Lg3/a;

    invoke-direct {p1, v1}, Lg3/a;-><init>(Lvd/c0;)V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_1e

    :try_start_17
    invoke-virtual {v1}, Lvd/c0;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1c

    move-object v1, v0

    goto :goto_29

    :catchall_1c
    move-exception v1

    goto :goto_29

    :catchall_1e
    move-exception p1

    :try_start_1f
    invoke-virtual {v1}, Lvd/c0;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    goto :goto_27

    :catchall_23
    move-exception v1

    :try_start_24
    invoke-static {p1, v1}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_27
    move-object v1, p1

    move-object p1, v0

    :goto_29
    if-nez v1, :cond_2c

    return-object p1

    :cond_2c
    throw v1
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2d} :catch_2d

    :catch_2d
    return-object v0
.end method

.method public final g(La3/a$b;)Lz2/l;
    .registers 6

    invoke-interface {p1}, La3/a$b;->getData()Lvd/z;

    move-result-object v0

    invoke-virtual {p0}, Lc3/j;->c()Lvd/l;

    move-result-object v1

    iget-object v2, p0, Lc3/j;->b:Lh3/l;

    iget-object v2, v2, Lh3/l;->i:Ljava/lang/String;

    if-nez v2, :cond_10

    iget-object v2, p0, Lc3/j;->a:Ljava/lang/String;

    :cond_10
    new-instance v3, Lz2/l;

    invoke-direct {v3, v0, v1, v2, p1}, Lz2/l;-><init>(Lvd/z;Lvd/l;Ljava/lang/String;Ljava/io/Closeable;)V

    return-object v3
.end method

.method public final h(La3/a$b;Lokhttp3/Request;Lokhttp3/Response;Lg3/a;)La3/a$b;
    .registers 8

    iget-object v0, p0, Lc3/j;->b:Lh3/l;

    iget v1, v0, Lh3/l;->n:I

    invoke-static {v1}, Landroidx/appcompat/view/menu/r;->c(I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_11f

    iget-boolean v1, p0, Lc3/j;->e:Z

    if-eqz v1, :cond_35

    invoke-virtual {p2}, Lokhttp3/Request;->cacheControl()Lokhttp3/CacheControl;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/CacheControl;->noStore()Z

    move-result p2

    if-nez p2, :cond_11f

    invoke-virtual {p3}, Lokhttp3/Response;->cacheControl()Lokhttp3/CacheControl;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/CacheControl;->noStore()Z

    move-result p2

    if-nez p2, :cond_11f

    invoke-virtual {p3}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object p2

    const-string v1, "Vary"

    invoke-virtual {p2, v1}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "*"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_11f

    :cond_35
    if-eqz p1, :cond_3c

    invoke-interface {p1}, La3/a$b;->H()La3/g$a;

    move-result-object p1

    goto :goto_52

    :cond_3c
    iget-object p1, p0, Lc3/j;->d:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, La3/a;

    if-eqz p1, :cond_51

    iget-object p2, v0, Lh3/l;->i:Ljava/lang/String;

    if-nez p2, :cond_4c

    iget-object p2, p0, Lc3/j;->a:Ljava/lang/String;

    :cond_4c
    invoke-interface {p1, p2}, La3/a;->a(Ljava/lang/String;)La3/g$a;

    move-result-object p1

    goto :goto_52

    :cond_51
    move-object p1, v2

    :goto_52
    if-nez p1, :cond_56

    goto/16 :goto_124

    :cond_56
    :try_start_56
    invoke-virtual {p3}, Lokhttp3/Response;->code()I

    move-result p2

    const/16 v0, 0x130

    if-ne p2, v0, :cond_aa

    if-eqz p4, :cond_aa

    invoke-virtual {p3}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object p2

    iget-object p4, p4, Lg3/a;->f:Lokhttp3/Headers;

    invoke-virtual {p3}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v0

    invoke-static {p4, v0}, Lg3/b$a;->a(Lokhttp3/Headers;Lokhttp3/Headers;)Lokhttp3/Headers;

    move-result-object p4

    invoke-virtual {p2, p4}, Lokhttp3/Response$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Response$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object p2

    invoke-virtual {p0}, Lc3/j;->c()Lvd/l;

    move-result-object p4

    invoke-virtual {p1}, La3/g$a;->b()Lvd/z;

    move-result-object v0

    invoke-virtual {p4, v0}, Lvd/l;->j(Lvd/z;)Lvd/g0;

    move-result-object p4

    new-instance v0, Lvd/b0;

    invoke-direct {v0, p4}, Lvd/b0;-><init>(Lvd/g0;)V
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_87} :catch_a8
    .catchall {:try_start_56 .. :try_end_87} :catchall_a5

    :try_start_87
    new-instance p4, Lg3/a;

    invoke-direct {p4, p2}, Lg3/a;-><init>(Lokhttp3/Response;)V

    invoke-virtual {p4, v0}, Lg3/a;->a(Lvd/b0;)V

    sget-object p2, Lcc/r;->a:Lcc/r;
    :try_end_91
    .catchall {:try_start_87 .. :try_end_91} :catchall_97

    :try_start_91
    invoke-virtual {v0}, Lvd/b0;->close()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_95

    goto :goto_a1

    :catchall_95
    move-exception v2

    goto :goto_a1

    :catchall_97
    move-exception p2

    move-object v2, p2

    :try_start_99
    invoke-virtual {v0}, Lvd/b0;->close()V
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_9d

    goto :goto_a1

    :catchall_9d
    move-exception p2

    :try_start_9e
    invoke-static {v2, p2}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_a1
    if-nez v2, :cond_a4

    goto :goto_108

    :cond_a4
    throw v2

    :catchall_a5
    move-exception p1

    goto/16 :goto_11b

    :catch_a8
    move-exception p2

    goto :goto_112

    :cond_aa
    invoke-virtual {p0}, Lc3/j;->c()Lvd/l;

    move-result-object p2

    invoke-virtual {p1}, La3/g$a;->b()Lvd/z;

    move-result-object p4

    invoke-virtual {p2, p4}, Lvd/l;->j(Lvd/z;)Lvd/g0;

    move-result-object p2

    new-instance p4, Lvd/b0;

    invoke-direct {p4, p2}, Lvd/b0;-><init>(Lvd/g0;)V
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_9e .. :try_end_bb} :catch_a8
    .catchall {:try_start_9e .. :try_end_bb} :catchall_a5

    :try_start_bb
    new-instance p2, Lg3/a;

    invoke-direct {p2, p3}, Lg3/a;-><init>(Lokhttp3/Response;)V

    invoke-virtual {p2, p4}, Lg3/a;->a(Lvd/b0;)V

    sget-object p2, Lcc/r;->a:Lcc/r;
    :try_end_c5
    .catchall {:try_start_bb .. :try_end_c5} :catchall_cc

    :try_start_c5
    invoke-virtual {p4}, Lvd/b0;->close()V
    :try_end_c8
    .catchall {:try_start_c5 .. :try_end_c8} :catchall_ca

    move-object p2, v2

    goto :goto_d5

    :catchall_ca
    move-exception p2

    goto :goto_d5

    :catchall_cc
    move-exception p2

    :try_start_cd
    invoke-virtual {p4}, Lvd/b0;->close()V
    :try_end_d0
    .catchall {:try_start_cd .. :try_end_d0} :catchall_d1

    goto :goto_d5

    :catchall_d1
    move-exception p4

    :try_start_d2
    invoke-static {p2, p4}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_d5
    if-nez p2, :cond_111

    invoke-virtual {p0}, Lc3/j;->c()Lvd/l;

    move-result-object p2

    iget-object p4, p1, La3/g$a;->a:La3/d$a;

    const/4 v0, 0x1

    invoke-virtual {p4, v0}, La3/d$a;->b(I)Lvd/z;

    move-result-object p4

    invoke-virtual {p2, p4}, Lvd/l;->j(Lvd/z;)Lvd/g0;

    move-result-object p2

    new-instance p4, Lvd/b0;

    invoke-direct {p4, p2}, Lvd/b0;-><init>(Lvd/g0;)V
    :try_end_eb
    .catch Ljava/lang/Exception; {:try_start_d2 .. :try_end_eb} :catch_a8
    .catchall {:try_start_d2 .. :try_end_eb} :catchall_a5

    :try_start_eb
    invoke-virtual {p3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->source()Lvd/g;

    move-result-object p2

    invoke-interface {p2, p4}, Lvd/g;->C(Lvd/b0;)J
    :try_end_f6
    .catchall {:try_start_eb .. :try_end_f6} :catchall_fc

    :try_start_f6
    invoke-virtual {p4}, Lvd/b0;->close()V
    :try_end_f9
    .catchall {:try_start_f6 .. :try_end_f9} :catchall_fa

    goto :goto_106

    :catchall_fa
    move-exception v2

    goto :goto_106

    :catchall_fc
    move-exception p2

    move-object v2, p2

    :try_start_fe
    invoke-virtual {p4}, Lvd/b0;->close()V
    :try_end_101
    .catchall {:try_start_fe .. :try_end_101} :catchall_102

    goto :goto_106

    :catchall_102
    move-exception p2

    :try_start_103
    invoke-static {v2, p2}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_106
    if-nez v2, :cond_110

    :goto_108
    invoke-virtual {p1}, La3/g$a;->a()La3/g$b;

    move-result-object p1
    :try_end_10c
    .catch Ljava/lang/Exception; {:try_start_103 .. :try_end_10c} :catch_a8
    .catchall {:try_start_103 .. :try_end_10c} :catchall_a5

    invoke-static {p3}, Lm3/j;->a(Ljava/io/Closeable;)V

    return-object p1

    :cond_110
    :try_start_110
    throw v2

    :cond_111
    throw p2
    :try_end_112
    .catch Ljava/lang/Exception; {:try_start_110 .. :try_end_112} :catch_a8
    .catchall {:try_start_110 .. :try_end_112} :catchall_a5

    :goto_112
    :try_start_112
    sget-object p4, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;
    :try_end_114
    .catchall {:try_start_112 .. :try_end_114} :catchall_a5

    :try_start_114
    iget-object p1, p1, La3/g$a;->a:La3/d$a;

    const/4 p4, 0x0

    invoke-virtual {p1, p4}, La3/d$a;->a(Z)V
    :try_end_11a
    .catch Ljava/lang/Exception; {:try_start_114 .. :try_end_11a} :catch_11a
    .catchall {:try_start_114 .. :try_end_11a} :catchall_a5

    :catch_11a
    :try_start_11a
    throw p2
    :try_end_11b
    .catchall {:try_start_11a .. :try_end_11b} :catchall_a5

    :goto_11b
    invoke-static {p3}, Lm3/j;->a(Ljava/io/Closeable;)V

    throw p1

    :cond_11f
    if-eqz p1, :cond_124

    invoke-static {p1}, Lm3/j;->a(Ljava/io/Closeable;)V

    :cond_124
    :goto_124
    return-object v2
.end method

###### Class c3.j.a (c3.j$a)
.class public final Lc3/j$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc3/h$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc3/h$a<",
        "Landroid/net/Uri;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Lcc/n;

.field public final c:Z


# direct methods
.method public constructor <init>(Lcc/e;Lcc/n;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc3/j$a;->a:Ljava/lang/Object;

    iput-object p2, p0, Lc3/j$a;->b:Lcc/n;

    iput-boolean p3, p0, Lc3/j$a;->c:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Lc3/h;
    .registers 9

    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 p1, 0x0

    return-object p1

    :cond_1d
    :goto_1d
    new-instance v0, Lc3/j;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lc3/j$a;->b:Lcc/n;

    iget-boolean v5, p0, Lc3/j$a;->c:Z

    iget-object v3, p0, Lc3/j$a;->a:Ljava/lang/Object;

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lc3/j;-><init>(Ljava/lang/String;Lh3/l;Lcc/e;Lcc/n;Z)V

    return-object v0
.end method

###### Class c3.j.b (c3.j$b)
.class public final Lc3/j$b;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "coil.fetch.HttpUriFetcher"
    f = "HttpUriFetcher.kt"
    l = {
        0x4d,
        0x6a
    }
    m = "fetch"
.end annotation


# instance fields
.field public a:Lc3/j;

.field public b:La3/a$b;

.field public c:Ljava/lang/Object;

.field public synthetic d:Ljava/lang/Object;

.field public final synthetic e:Lc3/j;

.field public f:I


# direct methods
.method public constructor <init>(Lc3/j;Lic/c;)V
    .registers 3

    iput-object p1, p0, Lc3/j$b;->e:Lc3/j;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lc3/j$b;->d:Ljava/lang/Object;

    iget p1, p0, Lc3/j$b;->f:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lc3/j$b;->f:I

    iget-object p1, p0, Lc3/j$b;->e:Lc3/j;

    invoke-virtual {p1, p0}, Lc3/j;->a(Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
