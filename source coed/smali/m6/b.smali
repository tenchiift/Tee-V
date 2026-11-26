###### Class m6.b (m6.b)
.class public final Lm6/b;
.super Ljava/lang/Object;

# interfaces
.implements Lm6/i;
.implements Lc7/x$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lm6/i;",
        "Lc7/x$a<",
        "Lc7/z<",
        "Lm6/f;",
        ">;>;"
    }
.end annotation


# static fields
.field public static final o:La0/a;


# instance fields
.field public final a:Ll6/c;

.field public final b:Lm6/h;

.field public final c:Lc7/w;

.field public final d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/net/Uri;",
            "Lm6/b$b;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lm6/i$a;",
            ">;"
        }
    .end annotation
.end field

.field public f:Lg6/u$a;

.field public g:Lc7/x;

.field public h:Landroid/os/Handler;

.field public i:Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;

.field public j:Lm6/d;

.field public k:Landroid/net/Uri;

.field public l:Lm6/e;

.field public m:Z

.field public n:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, La0/a;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, La0/a;-><init>(I)V

    sput-object v0, Lm6/b;->o:La0/a;

    return-void
.end method

.method public constructor <init>(Ll6/c;Lc7/s;Lm6/h;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm6/b;->a:Ll6/c;

    iput-object p3, p0, Lm6/b;->b:Lm6/h;

    iput-object p2, p0, Lm6/b;->c:Lc7/w;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lm6/b;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lm6/b;->d:Ljava/util/HashMap;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lm6/b;->n:J

    return-void
.end method


# virtual methods
.method public final a(Ll6/j;)V
    .registers 3

    iget-object v0, p0, Lm6/b;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b(Landroid/net/Uri;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lm6/b;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm6/b$b;

    iget-object v0, p1, Lm6/b$b;->b:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->a()V

    iget-object p1, p1, Lm6/b$b;->j:Ljava/io/IOException;

    if-nez p1, :cond_12

    return-void

    :cond_12
    throw p1
.end method

.method public final c()J
    .registers 3

    iget-wide v0, p0, Lm6/b;->n:J

    return-wide v0
.end method

.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 12

    check-cast p1, Lc7/z;

    new-instance p2, Lg6/k;

    iget-wide p3, p1, Lc7/z;->a:J

    iget-object p3, p1, Lc7/z;->d:Lc7/b0;

    iget-object p4, p3, Lc7/b0;->c:Landroid/net/Uri;

    iget-object p3, p3, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {p2, p3}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget p1, p1, Lc7/z;->c:I

    iget-object p3, p0, Lm6/b;->c:Lc7/w;

    move-object p4, p3

    check-cast p4, Lc7/s;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p4, p6, Lc5/c1;

    const/4 p5, 0x1

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    if-nez p4, :cond_3b

    instance-of p4, p6, Ljava/io/FileNotFoundException;

    if-nez p4, :cond_3b

    instance-of p4, p6, Lc7/u$a;

    if-nez p4, :cond_3b

    instance-of p4, p6, Lc7/x$g;

    if-eqz p4, :cond_30

    goto :goto_3b

    :cond_30
    sub-int/2addr p7, p5

    mul-int/lit16 p7, p7, 0x3e8

    const/16 p4, 0x1388

    invoke-static {p7, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    int-to-long v2, p4

    goto :goto_3c

    :cond_3b
    :goto_3b
    move-wide v2, v0

    :goto_3c
    const/4 p4, 0x0

    cmp-long p7, v2, v0

    if-nez p7, :cond_42

    goto :goto_43

    :cond_42
    const/4 p5, 0x0

    :goto_43
    iget-object p7, p0, Lm6/b;->f:Lg6/u$a;

    invoke-virtual {p7, p2, p1, p6, p5}, Lg6/u$a;->j(Lg6/k;ILjava/io/IOException;Z)V

    if-eqz p5, :cond_4d

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_4d
    if-eqz p5, :cond_52

    sget-object p1, Lc7/x;->f:Lc7/x$b;

    return-object p1

    :cond_52
    new-instance p1, Lc7/x$b;

    invoke-direct {p1, p4, v2, v3}, Lc7/x$b;-><init>(IJ)V

    return-object p1
.end method

.method public final e()Lm6/d;
    .registers 2

    iget-object v0, p0, Lm6/b;->j:Lm6/d;

    return-object v0
.end method

.method public final f(Landroid/net/Uri;)V
    .registers 3

    iget-object v0, p0, Lm6/b;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm6/b$b;

    iget-object v0, p1, Lm6/b$b;->a:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Lm6/b$b;->c(Landroid/net/Uri;)V

    return-void
.end method

.method public final g(ZLandroid/net/Uri;)Lm6/e;
    .registers 7

    iget-object v0, p0, Lm6/b;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm6/b$b;

    iget-object v1, v1, Lm6/b$b;->d:Lm6/e;

    if-eqz v1, :cond_5b

    if-eqz p1, :cond_5b

    iget-object p1, p0, Lm6/b;->k:Landroid/net/Uri;

    invoke-virtual {p2, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5b

    iget-object p1, p0, Lm6/b;->j:Lm6/d;

    iget-object p1, p1, Lm6/d;->e:Ljava/util/List;

    const/4 v2, 0x0

    :goto_1b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_5b

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lm6/d$b;

    iget-object v3, v3, Lm6/d$b;->a:Landroid/net/Uri;

    invoke-virtual {p2, v3}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_58

    iget-object p1, p0, Lm6/b;->l:Lm6/e;

    if-eqz p1, :cond_38

    iget-boolean p1, p1, Lm6/e;->o:Z

    if-eqz p1, :cond_38

    goto :goto_5b

    :cond_38
    iput-object p2, p0, Lm6/b;->k:Landroid/net/Uri;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm6/b$b;

    iget-object v0, p1, Lm6/b$b;->d:Lm6/e;

    if-eqz v0, :cond_50

    iget-boolean v2, v0, Lm6/e;->o:Z

    if-eqz v2, :cond_50

    iput-object v0, p0, Lm6/b;->l:Lm6/e;

    iget-object p1, p0, Lm6/b;->i:Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;

    invoke-virtual {p1, v0}, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->w(Lm6/e;)V

    return-object v1

    :cond_50
    invoke-virtual {p0, p2}, Lm6/b;->l(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Lm6/b$b;->c(Landroid/net/Uri;)V

    return-object v1

    :cond_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_5b
    :goto_5b
    return-object v1
.end method

.method public final h(Landroid/net/Uri;)Z
    .registers 9

    iget-object v0, p0, Lm6/b;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm6/b$b;

    iget-object v0, p1, Lm6/b$b;->d:Lm6/e;

    if-nez v0, :cond_d

    goto :goto_35

    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p1, Lm6/b$b;->d:Lm6/e;

    iget-wide v2, v2, Lm6/e;->u:J

    invoke-static {v2, v3}, Lc5/f;->c(J)J

    move-result-wide v2

    const-wide/16 v4, 0x7530

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iget-object v4, p1, Lm6/b$b;->d:Lm6/e;

    iget-boolean v5, v4, Lm6/e;->o:Z

    const/4 v6, 0x1

    if-nez v5, :cond_37

    iget v4, v4, Lm6/e;->d:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_37

    if-eq v4, v6, :cond_37

    iget-wide v4, p1, Lm6/b$b;->e:J

    add-long/2addr v4, v2

    cmp-long p1, v4, v0

    if-lez p1, :cond_35

    goto :goto_37

    :cond_35
    :goto_35
    const/4 p1, 0x0

    return p1

    :cond_37
    :goto_37
    return v6
.end method

.method public final i(Ll6/j;)V
    .registers 3

    iget-object v0, p0, Lm6/b;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final j()Z
    .registers 2

    iget-boolean v0, p0, Lm6/b;->m:Z

    return v0
.end method

.method public final k(Landroid/net/Uri;J)Z
    .registers 5

    iget-object v0, p0, Lm6/b;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm6/b$b;

    if-eqz p1, :cond_11

    invoke-static {p1, p2, p3}, Lm6/b$b;->a(Lm6/b$b;J)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1

    :cond_11
    const/4 p1, 0x0

    return p1
.end method

.method public final l(Landroid/net/Uri;)Landroid/net/Uri;
    .registers 5

    iget-object v0, p0, Lm6/b;->l:Lm6/e;

    if-eqz v0, :cond_37

    iget-object v1, v0, Lm6/e;->v:Lm6/e$e;

    iget-boolean v1, v1, Lm6/e$e;->e:Z

    if-eqz v1, :cond_37

    iget-object v0, v0, Lm6/e;->t:Lq9/t;

    check-cast v0, Lq9/m0;

    invoke-virtual {v0, p1}, Lq9/m0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lm6/e$b;

    if-eqz v0, :cond_37

    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p1

    iget-wide v1, v0, Lm6/e$b;->a:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "_HLS_msn"

    invoke-virtual {p1, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    iget v0, v0, Lm6/e$b;->b:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_33

    const-string v1, "_HLS_part"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_33
    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    :cond_37
    return-object p1
.end method

.method public final m(Lc7/x$d;JJZ)V
    .registers 18

    check-cast p1, Lc7/z;

    new-instance v1, Lg6/k;

    iget-wide p2, p1, Lc7/z;->a:J

    iget-object p1, p1, Lc7/z;->d:Lc7/b0;

    iget-object p2, p1, Lc7/b0;->c:Landroid/net/Uri;

    iget-object p1, p1, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v1, p1}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object p1, p0, Lm6/b;->c:Lc7/w;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lm6/b;->f:Lg6/u$a;

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v2, 0x4

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v10}, Lg6/u$a;->d(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Lc7/z;

    iget-object v2, v1, Lc7/z;->f:Ljava/lang/Object;

    check-cast v2, Lm6/f;

    instance-of v3, v2, Lm6/e;

    if-eqz v3, :cond_4c

    iget-object v4, v2, Lm6/f;->a:Ljava/lang/String;

    sget-object v5, Lm6/d;->n:Lm6/d;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    new-instance v4, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v4}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v5, "0"

    iput-object v5, v4, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v5, "application/x-mpegURL"

    iput-object v5, v4, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    new-instance v8, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v8, v4}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    new-instance v6, Lm6/d$b;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lm6/d$b;-><init>(Landroid/net/Uri;Lcom/google/android/exoplayer2/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    new-instance v7, Lm6/d;

    sget-object v9, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/16 v17, 0x0

    sget-object v18, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    const-string v8, ""

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object v11, v9

    move-object v12, v9

    move-object v13, v9

    move-object v14, v9

    move-object/from16 v19, v9

    invoke-direct/range {v7 .. v19}, Lm6/d;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/google/android/exoplayer2/Format;Ljava/util/List;ZLjava/util/Map;Ljava/util/List;)V

    goto :goto_4f

    :cond_4c
    move-object v7, v2

    check-cast v7, Lm6/d;

    :goto_4f
    iput-object v7, v0, Lm6/b;->j:Lm6/d;

    iget-object v4, v7, Lm6/d;->e:Ljava/util/List;

    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm6/d$b;

    iget-object v4, v4, Lm6/d$b;->a:Landroid/net/Uri;

    iput-object v4, v0, Lm6/b;->k:Landroid/net/Uri;

    iget-object v4, v0, Lm6/b;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v6, Lm6/b$a;

    invoke-direct {v6, v0}, Lm6/b$a;-><init>(Lm6/b;)V

    invoke-virtual {v4, v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v7, Lm6/d;->d:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    :goto_6e
    if-ge v5, v6, :cond_83

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/Uri;

    new-instance v8, Lm6/b$b;

    invoke-direct {v8, v0, v7}, Lm6/b$b;-><init>(Lm6/b;Landroid/net/Uri;)V

    iget-object v9, v0, Lm6/b;->d:Ljava/util/HashMap;

    invoke-virtual {v9, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_6e

    :cond_83
    new-instance v4, Lg6/k;

    iget-object v1, v1, Lc7/z;->d:Lc7/b0;

    iget-object v5, v1, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v1, v1, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v4, v1}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v1, v0, Lm6/b;->d:Ljava/util/HashMap;

    iget-object v5, v0, Lm6/b;->k:Landroid/net/Uri;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm6/b$b;

    if-eqz v3, :cond_a0

    check-cast v2, Lm6/e;

    invoke-virtual {v1, v2}, Lm6/b$b;->e(Lm6/e;)V

    goto :goto_a5

    :cond_a0
    iget-object v2, v1, Lm6/b$b;->a:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Lm6/b$b;->c(Landroid/net/Uri;)V

    :goto_a5
    iget-object v1, v0, Lm6/b;->c:Lc7/w;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Lm6/b;->f:Lg6/u$a;

    const/4 v2, 0x4

    invoke-virtual {v1, v4, v2}, Lg6/u$a;->f(Lg6/k;I)V

    return-void
.end method

###### Class m6.b.a (m6.b$a)
.class public final Lm6/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lm6/i$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lm6/b;


# direct methods
.method public constructor <init>(Lm6/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm6/b$a;->a:Lm6/b;

    return-void
.end method


# virtual methods
.method public final b(Landroid/net/Uri;Lc7/w$c;Z)Z
    .registers 14

    iget-object p3, p0, Lm6/b$a;->a:Lm6/b;

    iget-object v0, p3, Lm6/b;->d:Ljava/util/HashMap;

    iget-object v1, p3, Lm6/b;->l:Lm6/e;

    const/4 v2, 0x0

    if-nez v1, :cond_60

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v1, p3, Lm6/b;->j:Lm6/d;

    sget v5, Ld7/j0;->a:I

    iget-object v1, v1, Lm6/d;->e:Ljava/util/List;

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_15
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_36

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lm6/d$b;

    iget-object v7, v7, Lm6/d$b;->a:Landroid/net/Uri;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lm6/b$b;

    if-eqz v7, :cond_33

    iget-wide v7, v7, Lm6/b$b;->h:J

    cmp-long v9, v3, v7

    if-gez v9, :cond_33

    add-int/lit8 v6, v6, 0x1

    :cond_33
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_36
    new-instance v1, Lc7/w$a;

    iget-object v3, p3, Lm6/b;->j:Lm6/d;

    iget-object v3, v3, Lm6/d;->e:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    invoke-direct {v1, v4, v2, v3, v6}, Lc7/w$a;-><init>(IIII)V

    iget-object p3, p3, Lm6/b;->c:Lc7/w;

    check-cast p3, Lc7/s;

    invoke-virtual {p3, v1, p2}, Lc7/s;->a(Lc7/w$a;Lc7/w$c;)Lc7/w$b;

    move-result-object p2

    if-eqz p2, :cond_60

    iget p3, p2, Lc7/w$b;->a:I

    const/4 v1, 0x2

    if-ne p3, v1, :cond_60

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm6/b$b;

    if-eqz p1, :cond_60

    iget-wide p2, p2, Lc7/w$b;->b:J

    invoke-static {p1, p2, p3}, Lm6/b$b;->a(Lm6/b$b;J)Z

    :cond_60
    return v2
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Lm6/b$a;->a:Lm6/b;

    iget-object v0, v0, Lm6/b;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

###### Class m6.b.C0276b (m6.b$b)
.class public final Lm6/b$b;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/x$a<",
        "Lc7/z<",
        "Lm6/f;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final a:Landroid/net/Uri;

.field public final b:Lc7/x;

.field public final c:Lc7/i;

.field public d:Lm6/e;

.field public e:J

.field public f:J

.field public g:J

.field public h:J

.field public i:Z

.field public j:Ljava/io/IOException;

.field public final synthetic k:Lm6/b;


# direct methods
.method public constructor <init>(Lm6/b;Landroid/net/Uri;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm6/b$b;->k:Lm6/b;

    iput-object p2, p0, Lm6/b$b;->a:Landroid/net/Uri;

    new-instance p2, Lc7/x;

    const-string v0, "DefaultHlsPlaylistTracker:MediaPlaylist"

    invoke-direct {p2, v0}, Lc7/x;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lm6/b$b;->b:Lc7/x;

    iget-object p1, p1, Lm6/b;->a:Ll6/c;

    iget-object p1, p1, Ll6/c;->a:Lc7/i$a;

    invoke-interface {p1}, Lc7/i$a;->a()Lc7/i;

    move-result-object p1

    iput-object p1, p0, Lm6/b$b;->c:Lc7/i;

    return-void
.end method

.method public static a(Lm6/b$b;J)Z
    .registers 11

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    iput-wide v0, p0, Lm6/b$b;->h:J

    iget-object p1, p0, Lm6/b$b;->a:Landroid/net/Uri;

    iget-object p0, p0, Lm6/b$b;->k:Lm6/b;

    iget-object p2, p0, Lm6/b;->k:Landroid/net/Uri;

    invoke-virtual {p1, p2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_4d

    iget-object p1, p0, Lm6/b;->j:Lm6/d;

    iget-object p1, p1, Lm6/d;->e:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const/4 v3, 0x0

    :goto_21
    if-ge v3, v0, :cond_4b

    iget-object v4, p0, Lm6/b;->d:Ljava/util/HashMap;

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lm6/d$b;

    iget-object v5, v5, Lm6/d$b;->a:Landroid/net/Uri;

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm6/b$b;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v5, v4, Lm6/b$b;->h:J

    cmp-long v7, v1, v5

    if-lez v7, :cond_48

    iget-object p1, v4, Lm6/b$b;->a:Landroid/net/Uri;

    iput-object p1, p0, Lm6/b;->k:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lm6/b;->l(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v4, p0}, Lm6/b$b;->c(Landroid/net/Uri;)V

    return p2

    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    :cond_4b
    const/4 p0, 0x1

    return p0

    :cond_4d
    return p2
.end method


# virtual methods
.method public final b(Landroid/net/Uri;)V
    .registers 16

    iget-object v0, p0, Lm6/b$b;->k:Lm6/b;

    iget-object v1, v0, Lm6/b;->b:Lm6/h;

    iget-object v2, v0, Lm6/b;->j:Lm6/d;

    iget-object v3, p0, Lm6/b$b;->d:Lm6/e;

    invoke-interface {v1, v2, v3}, Lm6/h;->a(Lm6/d;Lm6/e;)Lc7/z$a;

    move-result-object v1

    new-instance v2, Lc7/z;

    iget-object v3, p0, Lm6/b$b;->c:Lc7/i;

    const/4 v4, 0x4

    invoke-direct {v2, v3, p1, v4, v1}, Lc7/z;-><init>(Lc7/i;Landroid/net/Uri;ILc7/z$a;)V

    iget-object p1, v0, Lm6/b;->c:Lc7/w;

    check-cast p1, Lc7/s;

    iget v5, v2, Lc7/z;->c:I

    invoke-virtual {p1, v5}, Lc7/s;->b(I)I

    move-result p1

    iget-object v1, p0, Lm6/b$b;->b:Lc7/x;

    invoke-virtual {v1, v2, p0, p1}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    iget-object v3, v0, Lm6/b;->f:Lg6/u$a;

    new-instance v4, Lg6/k;

    iget-object p1, v2, Lc7/z;->b:Lc7/l;

    invoke-direct {v4, p1}, Lg6/k;-><init>(Lc7/l;)V

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v13}, Lg6/u$a;->l(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void
.end method

.method public final c(Landroid/net/Uri;)V
    .registers 9

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lm6/b$b;->h:J

    iget-boolean v0, p0, Lm6/b$b;->i:Z

    if-nez v0, :cond_36

    iget-object v0, p0, Lm6/b$b;->b:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result v1

    if-nez v1, :cond_36

    invoke-virtual {v0}, Lc7/x;->c()Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_36

    :cond_17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lm6/b$b;->g:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_33

    const/4 v4, 0x1

    iput-boolean v4, p0, Lm6/b$b;->i:Z

    iget-object v4, p0, Lm6/b$b;->k:Lm6/b;

    iget-object v4, v4, Lm6/b;->h:Landroid/os/Handler;

    new-instance v5, Lcom/applovin/impl/ga;

    const/4 v6, 0x3

    invoke-direct {v5, v6, p0, p1}, Lcom/applovin/impl/ga;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    sub-long/2addr v2, v0

    invoke-virtual {v4, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_33
    invoke-virtual {p0, p1}, Lm6/b$b;->b(Landroid/net/Uri;)V

    :cond_36
    :goto_36
    return-void
.end method

.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 14

    check-cast p1, Lc7/z;

    new-instance p2, Lg6/k;

    iget-wide p3, p1, Lc7/z;->a:J

    iget p3, p1, Lc7/z;->c:I

    iget-object p1, p1, Lc7/z;->d:Lc7/b0;

    iget-object p4, p1, Lc7/b0;->c:Landroid/net/Uri;

    iget-object p1, p1, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {p2, p1}, Lg6/k;-><init>(Ljava/util/Map;)V

    const-string p1, "_HLS_msn"

    invoke-virtual {p4, p1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p4, 0x0

    const/4 p5, 0x1

    if-eqz p1, :cond_1d

    const/4 p1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    instance-of v0, p6, Lm6/g$a;

    sget-object v1, Lc7/x;->e:Lc7/x$b;

    iget-object v2, p0, Lm6/b$b;->a:Landroid/net/Uri;

    iget-object v3, p0, Lm6/b$b;->k:Lm6/b;

    if-nez p1, :cond_2a

    if-eqz v0, :cond_42

    :cond_2a
    instance-of p1, p6, Lc7/u$c;

    if-eqz p1, :cond_34

    move-object p1, p6

    check-cast p1, Lc7/u$c;

    iget p1, p1, Lc7/u$c;->b:I

    goto :goto_37

    :cond_34
    const p1, 0x7fffffff

    :goto_37
    if-nez v0, :cond_90

    const/16 v0, 0x190

    if-eq p1, v0, :cond_90

    const/16 v0, 0x1f7

    if-ne p1, v0, :cond_42

    goto :goto_90

    :cond_42
    new-instance p1, Lc7/w$c;

    invoke-direct {p1, p7, p6}, Lc7/w$c;-><init>(ILjava/io/IOException;)V

    iget-object p7, v3, Lm6/b;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p7}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p7

    const/4 v0, 0x0

    :goto_4e
    invoke-interface {p7}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_61

    invoke-interface {p7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm6/i$a;

    invoke-interface {v4, v2, p1, p4}, Lm6/i$a;->b(Landroid/net/Uri;Lc7/w$c;Z)Z

    move-result v4

    xor-int/2addr v4, p5

    or-int/2addr v0, v4

    goto :goto_4e

    :cond_61
    iget-object p5, v3, Lm6/b;->c:Lc7/w;

    if-eqz v0, :cond_7f

    move-object p7, p5

    check-cast p7, Lc7/s;

    invoke-virtual {p7, p1}, Lc7/s;->c(Lc7/w$c;)J

    move-result-wide v0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, v0, v4

    if-eqz p1, :cond_7c

    new-instance p1, Lc7/x$b;

    invoke-direct {p1, p4, v0, v1}, Lc7/x$b;-><init>(IJ)V

    :goto_7a
    move-object v1, p1

    goto :goto_7f

    :cond_7c
    sget-object p1, Lc7/x;->f:Lc7/x$b;

    goto :goto_7a

    :cond_7f
    :goto_7f
    invoke-virtual {v1}, Lc7/x$b;->a()Z

    move-result p1

    xor-int/lit8 p4, p1, 0x1

    iget-object p7, v3, Lm6/b;->f:Lg6/u$a;

    invoke-virtual {p7, p2, p3, p6, p4}, Lg6/u$a;->j(Lg6/k;ILjava/io/IOException;Z)V

    if-nez p1, :cond_8f

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_8f
    return-object v1

    :cond_90
    :goto_90
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, p0, Lm6/b$b;->g:J

    invoke-virtual {p0, v2}, Lm6/b$b;->c(Landroid/net/Uri;)V

    iget-object p1, v3, Lm6/b;->f:Lg6/u$a;

    sget p4, Ld7/j0;->a:I

    invoke-virtual {p1, p2, p3, p6, p5}, Lg6/u$a;->j(Lg6/k;ILjava/io/IOException;Z)V

    return-object v1
.end method

.method public final e(Lm6/e;)V
    .registers 72

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lm6/b$b;->d:Lm6/e;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v0, Lm6/b$b;->e:J

    iget-object v5, v0, Lm6/b$b;->k:Lm6/b;

    iget-object v6, v5, Lm6/b;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v2, :cond_4b

    iget-wide v9, v1, Lm6/e;->k:J

    iget-wide v11, v2, Lm6/e;->k:J

    cmp-long v13, v9, v11

    if-lez v13, :cond_1b

    goto :goto_30

    :cond_1b
    if-gez v13, :cond_1f

    :cond_1d
    const/4 v9, 0x0

    goto :goto_4f

    :cond_1f
    iget-object v9, v1, Lm6/e;->r:Lq9/r;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    iget-object v10, v2, Lm6/e;->r:Lq9/r;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v9, v10

    if-eqz v9, :cond_32

    if-lez v9, :cond_1d

    :cond_30
    :goto_30
    const/4 v9, 0x1

    goto :goto_4f

    :cond_32
    iget-object v9, v1, Lm6/e;->s:Lq9/r;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    iget-object v10, v2, Lm6/e;->s:Lq9/r;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-gt v9, v10, :cond_30

    if-ne v9, v10, :cond_1d

    iget-boolean v9, v1, Lm6/e;->o:Z

    if-eqz v9, :cond_1d

    iget-boolean v9, v2, Lm6/e;->o:Z

    if-nez v9, :cond_1d

    goto :goto_30

    :cond_4b
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_30

    :goto_4f
    iget-object v10, v1, Lm6/e;->r:Lq9/r;

    iget-wide v11, v1, Lm6/e;->k:J

    const-wide/16 v36, 0x0

    if-nez v9, :cond_cc

    iget-boolean v9, v1, Lm6/e;->o:Z

    if-eqz v9, :cond_c5

    iget-boolean v9, v2, Lm6/e;->o:Z

    if-eqz v9, :cond_68

    move-object v10, v2

    move-object/from16 v65, v6

    move-wide v8, v11

    const/4 v6, 0x0

    const/16 v64, 0x1

    goto/16 :goto_1ab

    :cond_68
    new-instance v38, Lm6/e;

    iget v9, v2, Lm6/e;->d:I

    iget-object v10, v2, Lm6/f;->a:Ljava/lang/String;

    iget-object v14, v2, Lm6/f;->b:Ljava/util/List;

    move-object/from16 v41, v14

    iget-wide v13, v2, Lm6/e;->e:J

    iget-boolean v15, v2, Lm6/e;->g:Z

    const/16 v64, 0x1

    iget-wide v7, v2, Lm6/e;->h:J

    move-object/from16 v65, v6

    iget-boolean v6, v2, Lm6/e;->i:Z

    move/from16 v47, v6

    iget v6, v2, Lm6/e;->j:I

    move/from16 v48, v6

    move-wide/from16 v45, v7

    iget-wide v6, v2, Lm6/e;->k:J

    iget v8, v2, Lm6/e;->l:I

    move-wide/from16 v49, v6

    iget-wide v6, v2, Lm6/e;->m:J

    move-wide/from16 v52, v6

    iget-wide v6, v2, Lm6/e;->n:J

    move-wide/from16 v54, v6

    iget-boolean v6, v2, Lm6/f;->c:Z

    iget-boolean v7, v2, Lm6/e;->p:Z

    move/from16 v56, v6

    iget-object v6, v2, Lm6/e;->q:Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-object/from16 v59, v6

    iget-object v6, v2, Lm6/e;->r:Lq9/r;

    move-object/from16 v60, v6

    iget-object v6, v2, Lm6/e;->s:Lq9/r;

    move-object/from16 v61, v6

    iget-object v6, v2, Lm6/e;->v:Lm6/e$e;

    move-object/from16 v62, v6

    iget-object v6, v2, Lm6/e;->t:Lq9/t;

    const/16 v57, 0x1

    move-object/from16 v63, v6

    move/from16 v58, v7

    move/from16 v51, v8

    move/from16 v39, v9

    move-object/from16 v40, v10

    move-wide/from16 v42, v13

    move/from16 v44, v15

    invoke-direct/range {v38 .. v63}, Lm6/e;-><init>(ILjava/lang/String;Ljava/util/List;JZJZIJIJJZZZLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/util/List;Ljava/util/List;Lm6/e$e;Ljava/util/Map;)V

    move-wide v8, v11

    move-object/from16 v10, v38

    :goto_c2
    const/4 v6, 0x0

    goto/16 :goto_1ab

    :cond_c5
    move-object/from16 v65, v6

    const/16 v64, 0x1

    move-object v10, v2

    move-wide v8, v11

    goto :goto_c2

    :cond_cc
    move-object/from16 v65, v6

    const/16 v64, 0x1

    iget-boolean v6, v1, Lm6/e;->p:Z

    if-eqz v6, :cond_d9

    iget-wide v6, v1, Lm6/e;->h:J

    :goto_d6
    move-wide/from16 v17, v6

    goto :goto_115

    :cond_d9
    iget-object v6, v5, Lm6/b;->l:Lm6/e;

    if-eqz v6, :cond_e0

    iget-wide v6, v6, Lm6/e;->h:J

    goto :goto_e2

    :cond_e0
    move-wide/from16 v6, v36

    :goto_e2
    if-nez v2, :cond_e5

    goto :goto_d6

    :cond_e5
    iget-wide v8, v2, Lm6/e;->h:J

    iget-wide v13, v2, Lm6/e;->k:J

    iget-object v15, v2, Lm6/e;->r:Lq9/r;

    move-wide/from16 v17, v6

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v6

    move-wide/from16 v19, v8

    sub-long v7, v11, v13

    long-to-int v8, v7

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v7

    if-ge v8, v7, :cond_103

    invoke-interface {v15, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lm6/e$c;

    goto :goto_104

    :cond_103
    const/4 v7, 0x0

    :goto_104
    if-eqz v7, :cond_10b

    iget-wide v6, v7, Lm6/e$d;->e:J

    :goto_108
    add-long v6, v19, v6

    goto :goto_d6

    :cond_10b
    int-to-long v6, v6

    sub-long v8, v11, v13

    cmp-long v13, v6, v8

    if-nez v13, :cond_115

    iget-wide v6, v2, Lm6/e;->u:J

    goto :goto_108

    :cond_115
    :goto_115
    iget-boolean v6, v1, Lm6/e;->i:Z

    if-eqz v6, :cond_121

    iget v6, v1, Lm6/e;->j:I

    move/from16 v20, v6

    move-object/from16 v32, v10

    const/4 v7, 0x0

    goto :goto_157

    :cond_121
    iget-object v6, v5, Lm6/b;->l:Lm6/e;

    if-eqz v6, :cond_128

    iget v6, v6, Lm6/e;->j:I

    goto :goto_129

    :cond_128
    const/4 v6, 0x0

    :goto_129
    if-nez v2, :cond_12d

    :cond_12b
    const/4 v7, 0x0

    goto :goto_153

    :cond_12d
    iget-wide v7, v2, Lm6/e;->k:J

    sub-long v7, v11, v7

    long-to-int v8, v7

    iget-object v7, v2, Lm6/e;->r:Lq9/r;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_141

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lm6/e$c;

    goto :goto_142

    :cond_141
    const/4 v7, 0x0

    :goto_142
    if-eqz v7, :cond_12b

    iget v6, v2, Lm6/e;->j:I

    iget v7, v7, Lm6/e$d;->d:I

    add-int/2addr v6, v7

    const/4 v7, 0x0

    invoke-interface {v10, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lm6/e$c;

    iget v8, v8, Lm6/e$d;->d:I

    sub-int/2addr v6, v8

    :goto_153
    move/from16 v20, v6

    move-object/from16 v32, v10

    :goto_157
    new-instance v10, Lm6/e;

    move-wide v8, v11

    iget v11, v1, Lm6/e;->d:I

    iget-object v12, v1, Lm6/f;->a:Ljava/lang/String;

    iget-object v13, v1, Lm6/f;->b:Ljava/util/List;

    iget-wide v14, v1, Lm6/e;->e:J

    iget-boolean v6, v1, Lm6/e;->g:Z

    move-wide/from16 v21, v8

    iget-wide v7, v1, Lm6/e;->k:J

    iget v9, v1, Lm6/e;->l:I

    move/from16 v19, v6

    move-wide/from16 v23, v7

    iget-wide v6, v1, Lm6/e;->m:J

    move-wide/from16 v25, v6

    iget-wide v6, v1, Lm6/e;->n:J

    iget-boolean v8, v1, Lm6/f;->c:Z

    move-wide/from16 v27, v6

    iget-boolean v6, v1, Lm6/e;->o:Z

    iget-boolean v7, v1, Lm6/e;->p:Z

    move/from16 v29, v6

    iget-object v6, v1, Lm6/e;->q:Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-object/from16 v31, v6

    iget-object v6, v1, Lm6/e;->s:Lq9/r;

    move-object/from16 v33, v6

    iget-object v6, v1, Lm6/e;->v:Lm6/e$e;

    move-object/from16 v34, v6

    iget-object v6, v1, Lm6/e;->t:Lq9/t;

    move/from16 v16, v19

    const/16 v30, 0x0

    const/16 v19, 0x1

    move-object/from16 v35, v6

    move-object/from16 v6, v30

    move/from16 v30, v7

    move-wide/from16 v66, v27

    move/from16 v28, v8

    move-wide/from16 v68, v23

    move/from16 v23, v9

    move-wide/from16 v8, v21

    move-wide/from16 v21, v68

    move-wide/from16 v24, v25

    move-wide/from16 v26, v66

    invoke-direct/range {v10 .. v35}, Lm6/e;-><init>(ILjava/lang/String;Ljava/util/List;JZJZIJIJJZZZLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/util/List;Ljava/util/List;Lm6/e$e;Ljava/util/Map;)V

    :goto_1ab
    iput-object v10, v0, Lm6/b$b;->d:Lm6/e;

    iget-object v7, v0, Lm6/b$b;->a:Landroid/net/Uri;

    if-eq v10, v2, :cond_1e6

    iput-object v6, v0, Lm6/b$b;->j:Ljava/io/IOException;

    iput-wide v3, v0, Lm6/b$b;->f:J

    iget-object v1, v5, Lm6/b;->k:Landroid/net/Uri;

    invoke-virtual {v7, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d2

    iget-object v1, v5, Lm6/b;->l:Lm6/e;

    if-nez v1, :cond_1cb

    iget-boolean v1, v10, Lm6/e;->o:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, v5, Lm6/b;->m:Z

    iget-wide v8, v10, Lm6/e;->h:J

    iput-wide v8, v5, Lm6/b;->n:J

    :cond_1cb
    iput-object v10, v5, Lm6/b;->l:Lm6/e;

    iget-object v1, v5, Lm6/b;->i:Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;

    invoke-virtual {v1, v10}, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->w(Lm6/e;)V

    :cond_1d2
    invoke-virtual/range {v65 .. v65}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1d6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_23c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lm6/i$a;

    invoke-interface {v6}, Lm6/i$a;->d()V

    goto :goto_1d6

    :cond_1e6
    iget-boolean v10, v10, Lm6/e;->o:Z

    if-nez v10, :cond_23c

    iget-object v1, v1, Lm6/e;->r:Lq9/r;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-long v10, v1

    add-long/2addr v8, v10

    iget-object v1, v0, Lm6/b$b;->d:Lm6/e;

    iget-wide v10, v1, Lm6/e;->k:J

    cmp-long v12, v8, v10

    if-gez v12, :cond_201

    new-instance v13, Lm6/i$b;

    invoke-direct {v13}, Ljava/io/IOException;-><init>()V

    const/4 v8, 0x1

    goto :goto_21e

    :cond_201
    iget-wide v8, v0, Lm6/b$b;->f:J

    sub-long v8, v3, v8

    long-to-double v8, v8

    iget-wide v10, v1, Lm6/e;->m:J

    invoke-static {v10, v11}, Lc5/f;->c(J)J

    move-result-wide v10

    long-to-double v10, v10

    const-wide/high16 v12, 0x400c000000000000L    # 3.5

    mul-double v10, v10, v12

    cmpl-double v1, v8, v10

    if-lez v1, :cond_21c

    new-instance v13, Lm6/i$c;

    invoke-direct {v13}, Ljava/io/IOException;-><init>()V

    :goto_21a
    const/4 v8, 0x0

    goto :goto_21e

    :cond_21c
    move-object v13, v6

    goto :goto_21a

    :goto_21e
    if-eqz v13, :cond_23c

    iput-object v13, v0, Lm6/b$b;->j:Ljava/io/IOException;

    new-instance v1, Lc7/w$c;

    const/4 v6, 0x1

    invoke-direct {v1, v6, v13}, Lc7/w$c;-><init>(ILjava/io/IOException;)V

    invoke-virtual/range {v65 .. v65}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_22c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_23c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lm6/i$a;

    invoke-interface {v9, v7, v1, v8}, Lm6/i$a;->b(Landroid/net/Uri;Lc7/w$c;Z)Z

    goto :goto_22c

    :cond_23c
    iget-object v1, v0, Lm6/b$b;->d:Lm6/e;

    iget-object v6, v1, Lm6/e;->v:Lm6/e$e;

    iget-wide v8, v1, Lm6/e;->m:J

    iget-boolean v6, v6, Lm6/e$e;->e:Z

    if-nez v6, :cond_24f

    if-eq v1, v2, :cond_24b

    :goto_248
    move-wide/from16 v36, v8

    goto :goto_24f

    :cond_24b
    const-wide/16 v1, 0x2

    div-long/2addr v8, v1

    goto :goto_248

    :cond_24f
    :goto_24f
    invoke-static/range {v36 .. v37}, Lc5/f;->c(J)J

    move-result-wide v1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lm6/b$b;->g:J

    iget-object v1, v0, Lm6/b$b;->d:Lm6/e;

    iget-wide v1, v1, Lm6/e;->n:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v1, v3

    if-nez v6, :cond_26b

    iget-object v1, v5, Lm6/b;->k:Landroid/net/Uri;

    invoke-virtual {v7, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e5

    :cond_26b
    iget-object v1, v0, Lm6/b$b;->d:Lm6/e;

    iget-boolean v2, v1, Lm6/e;->o:Z

    if-nez v2, :cond_2e5

    iget-object v1, v1, Lm6/e;->v:Lm6/e$e;

    iget-wide v5, v1, Lm6/e$e;->a:J

    cmp-long v2, v5, v3

    if-nez v2, :cond_27e

    iget-boolean v1, v1, Lm6/e$e;->e:Z

    if-nez v1, :cond_27e

    goto :goto_2e2

    :cond_27e
    invoke-virtual {v7}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    iget-object v2, v0, Lm6/b$b;->d:Lm6/e;

    iget-object v5, v2, Lm6/e;->v:Lm6/e$e;

    iget-boolean v5, v5, Lm6/e$e;->e:Z

    if-eqz v5, :cond_2c6

    iget-wide v5, v2, Lm6/e;->k:J

    iget-object v2, v2, Lm6/e;->r:Lq9/r;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    int-to-long v7, v2

    add-long/2addr v5, v7

    const-string v2, "_HLS_msn"

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    iget-object v2, v0, Lm6/b$b;->d:Lm6/e;

    iget-wide v5, v2, Lm6/e;->n:J

    cmp-long v7, v5, v3

    if-eqz v7, :cond_2c6

    iget-object v2, v2, Lm6/e;->s:Lq9/r;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2bd

    invoke-static {v2}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm6/e$a;

    iget-boolean v2, v2, Lm6/e$a;->m:Z

    if-eqz v2, :cond_2bd

    add-int/lit8 v5, v5, -0x1

    :cond_2bd
    const-string v2, "_HLS_part"

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_2c6
    iget-object v2, v0, Lm6/b$b;->d:Lm6/e;

    iget-object v2, v2, Lm6/e;->v:Lm6/e$e;

    iget-wide v5, v2, Lm6/e$e;->a:J

    cmp-long v7, v5, v3

    if-eqz v7, :cond_2de

    iget-boolean v2, v2, Lm6/e$e;->b:Z

    if-eqz v2, :cond_2d7

    const-string v2, "v2"

    goto :goto_2d9

    :cond_2d7
    const-string v2, "YES"

    :goto_2d9
    const-string v3, "_HLS_skip"

    invoke-virtual {v1, v3, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_2de
    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v7

    :goto_2e2
    invoke-virtual {v0, v7}, Lm6/b$b;->c(Landroid/net/Uri;)V

    :cond_2e5
    return-void
.end method

.method public final m(Lc7/x$d;JJZ)V
    .registers 18

    check-cast p1, Lc7/z;

    new-instance v1, Lg6/k;

    iget-wide p2, p1, Lc7/z;->a:J

    iget-object p1, p1, Lc7/z;->d:Lc7/b0;

    iget-object p2, p1, Lc7/b0;->c:Landroid/net/Uri;

    iget-object p1, p1, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v1, p1}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object p1, p0, Lm6/b$b;->k:Lm6/b;

    iget-object p2, p1, Lm6/b;->c:Lc7/w;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lm6/b;->f:Lg6/u$a;

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v2, 0x4

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v10}, Lg6/u$a;->d(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 6

    check-cast p1, Lc7/z;

    iget-object p2, p1, Lc7/z;->f:Ljava/lang/Object;

    check-cast p2, Lm6/f;

    new-instance p3, Lg6/k;

    iget-object p1, p1, Lc7/z;->d:Lc7/b0;

    iget-object p4, p1, Lc7/b0;->c:Landroid/net/Uri;

    iget-object p1, p1, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {p3, p1}, Lg6/k;-><init>(Ljava/util/Map;)V

    instance-of p1, p2, Lm6/e;

    const/4 p4, 0x4

    if-eqz p1, :cond_23

    check-cast p2, Lm6/e;

    invoke-virtual {p0, p2}, Lm6/b$b;->e(Lm6/e;)V

    iget-object p1, p0, Lm6/b$b;->k:Lm6/b;

    iget-object p1, p1, Lm6/b;->f:Lg6/u$a;

    invoke-virtual {p1, p3, p4}, Lg6/u$a;->f(Lg6/k;I)V

    goto :goto_34

    :cond_23
    const-string p1, "Loaded playlist has unexpected type."

    const/4 p2, 0x0

    invoke-static {p2, p1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    iput-object p1, p0, Lm6/b$b;->j:Ljava/io/IOException;

    iget-object p2, p0, Lm6/b$b;->k:Lm6/b;

    iget-object p2, p2, Lm6/b;->f:Lg6/u$a;

    const/4 p5, 0x1

    invoke-virtual {p2, p3, p4, p1, p5}, Lg6/u$a;->j(Lg6/k;ILjava/io/IOException;Z)V

    :goto_34
    iget-object p1, p0, Lm6/b$b;->k:Lm6/b;

    iget-object p1, p1, Lm6/b;->c:Lc7/w;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method
