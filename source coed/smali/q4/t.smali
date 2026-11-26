###### Class q4.t (q4.t)
.class public final Lq4/t;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;


# static fields
.field public static final g:Ljava/util/regex/Pattern;

.field public static final h:Ljava/util/regex/Pattern;


# instance fields
.field public final b:Ln4/m;

.field public final c:Lb5/m;

.field public d:Li4/f;

.field public e:[B

.field public f:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "LOCAL:([^,]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/t;->g:Ljava/util/regex/Pattern;

    const-string v0, "MPEGTS:(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/t;->h:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ln4/m;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/t;->b:Ln4/m;

    new-instance p1, Lb5/m;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/t;->c:Lb5/m;

    const/16 p1, 0x400

    new-array p1, p1, [B

    iput-object p1, p0, Lq4/t;->e:[B

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 2

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public final e(Li4/b;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public final f(Li4/f;)V
    .registers 3

    iput-object p1, p0, Lq4/t;->d:Li4/f;

    sget-object v0, Li4/l;->a:Li4/l$a;

    invoke-interface {p1, v0}, Li4/f;->d(Li4/l;)V

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-wide v2, v1, Li4/b;->b:J

    long-to-int v3, v2

    iget v2, v0, Lq4/t;->f:I

    iget-object v4, v0, Lq4/t;->e:[B

    array-length v5, v4

    const/4 v6, -0x1

    if-ne v2, v5, :cond_1e

    if-eq v3, v6, :cond_13

    move v2, v3

    goto :goto_14

    :cond_13
    array-length v2, v4

    :goto_14
    mul-int/lit8 v2, v2, 0x3

    div-int/lit8 v2, v2, 0x2

    invoke-static {v4, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    iput-object v2, v0, Lq4/t;->e:[B

    :cond_1e
    iget-object v2, v0, Lq4/t;->e:[B

    iget v4, v0, Lq4/t;->f:I

    array-length v5, v2

    sub-int/2addr v5, v4

    invoke-virtual {v1, v2, v4, v5}, Li4/b;->c([BII)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, v6, :cond_35

    iget v4, v0, Lq4/t;->f:I

    add-int/2addr v4, v1

    iput v4, v0, Lq4/t;->f:I

    if-eq v3, v6, :cond_34

    if-eq v4, v3, :cond_35

    :cond_34
    return v2

    :cond_35
    new-instance v1, Lb5/m;

    iget-object v3, v0, Lq4/t;->e:[B

    invoke-direct {v1, v3}, Lb5/m;-><init>([B)V

    invoke-static {v1}, Lz4/e;->c(Lb5/m;)V

    const-wide/16 v10, 0x0

    move-wide v3, v10

    move-wide v7, v3

    :goto_43
    invoke-virtual {v1}, Lb5/m;->f()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    const-wide/32 v12, 0x15f90

    const-wide/32 v14, 0xf4240

    const/16 p2, -0x1

    const/4 v6, 0x1

    if-nez v9, :cond_a3

    const-string v9, "X-TIMESTAMP-MAP"

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_89

    sget-object v3, Lq4/t;->g:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_97

    sget-object v4, Lq4/t;->h:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_8b

    invoke-virtual {v3, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lz4/e;->b(Ljava/lang/String;)J

    move-result-wide v7

    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    mul-long v3, v3, v14

    div-long/2addr v3, v12

    :cond_89
    const/4 v6, -0x1

    goto :goto_43

    :cond_8b
    new-instance v1, Lc4/b0;

    const-string v2, "X-TIMESTAMP-MAP doesn\'t contain media timestamp: "

    invoke-virtual {v2, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_97
    new-instance v1, Lc4/b0;

    const-string v2, "X-TIMESTAMP-MAP doesn\'t contain local timestamp: "

    invoke-virtual {v2, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_a3
    invoke-static {v1}, Lz4/c;->b(Lb5/m;)Ljava/util/regex/Matcher;

    move-result-object v1

    if-nez v1, :cond_c5

    iget-object v1, v0, Lq4/t;->d:Li4/f;

    invoke-interface {v1, v2}, Li4/f;->k(I)Li4/m;

    move-result-object v1

    const-wide/16 v8, -0x1

    const-string v14, "en"

    const/4 v7, -0x1

    const-string v12, "id"

    const-string v13, "text/vtt"

    invoke-static/range {v7 .. v14}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    invoke-interface {v1, v2}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iget-object v1, v0, Lq4/t;->d:Li4/f;

    invoke-interface {v1}, Li4/f;->e()V

    return p2

    :cond_c5
    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lz4/e;->b(Ljava/lang/String;)J

    move-result-wide v5

    add-long/2addr v3, v5

    sub-long/2addr v3, v7

    mul-long v3, v3, v12

    div-long/2addr v3, v14

    iget-object v1, v0, Lq4/t;->b:Ln4/m;

    invoke-virtual {v1, v3, v4}, Ln4/m;->a(J)J

    move-result-wide v8

    sub-long v13, v8, v5

    iget-object v1, v0, Lq4/t;->d:Li4/f;

    invoke-interface {v1, v2}, Li4/f;->k(I)Li4/m;

    move-result-object v7

    const-wide/16 v11, -0x1

    const-string v17, "en"

    const/4 v10, -0x1

    const-string v15, "id"

    const-string v16, "text/vtt"

    invoke-static/range {v10 .. v17}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v1

    invoke-interface {v7, v1}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iget-object v1, v0, Lq4/t;->d:Li4/f;

    invoke-interface {v1}, Li4/f;->e()V

    iget-object v1, v0, Lq4/t;->e:[B

    iget v2, v0, Lq4/t;->f:I

    iget-object v3, v0, Lq4/t;->c:Lb5/m;

    invoke-virtual {v3, v2, v1}, Lb5/m;->u(I[B)V

    iget v1, v0, Lq4/t;->f:I

    invoke-interface {v7, v1, v3}, Li4/m;->i(ILb5/m;)V

    iget v11, v0, Lq4/t;->f:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v10, 0x1

    invoke-interface/range {v7 .. v13}, Li4/m;->g(JIII[B)V

    return p2
.end method
