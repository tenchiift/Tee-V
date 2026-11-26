###### Class l6.n (l6.n)
.class public final Ll6/n;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# static fields
.field public static final g:Ljava/util/regex/Pattern;

.field public static final h:Ljava/util/regex/Pattern;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ld7/g0;

.field public final c:Ld7/x;

.field public d:Ll5/j;

.field public e:[B

.field public f:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "LOCAL:([^,]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ll6/n;->g:Ljava/util/regex/Pattern;

    const-string v0, "MPEGTS:(-?\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ll6/n;->h:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ld7/g0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll6/n;->a:Ljava/lang/String;

    iput-object p2, p0, Ll6/n;->b:Ld7/g0;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Ll6/n;->c:Ld7/x;

    const/16 p1, 0x400

    new-array p1, p1, [B

    iput-object p1, p0, Ll6/n;->e:[B

    return-void
.end method


# virtual methods
.method public final a(J)Ll5/w;
    .registers 6
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    iget-object v0, p0, Ll6/n;->d:Ll5/j;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-interface {v0, v1, v2}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    new-instance v1, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v1}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v2, "text/vtt"

    iput-object v2, v1, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget-object v2, p0, Ll6/n;->a:Ljava/lang/String;

    iput-object v2, v1, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    iput-wide p1, v1, Lcom/google/android/exoplayer2/Format$b;->o:J

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v1}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v0, p1}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iget-object p1, p0, Ll6/n;->d:Ll5/j;

    invoke-interface {p1}, Ll5/j;->e()V

    return-object v0
.end method

.method public final b(JJ)V
    .registers 5

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public final e(Ll5/j;)V
    .registers 5

    iput-object p1, p0, Ll6/n;->d:Ll5/j;

    new-instance v0, Ll5/u$b;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2}, Ll5/u$b;-><init>(J)V

    invoke-interface {p1, v0}, Ll5/j;->a(Ll5/u;)V

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Ll6/n;->e:[B

    check-cast p1, Ll5/e;

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-virtual {p1, v0, v1, v2, v1}, Ll5/e;->b([BIIZ)Z

    iget-object v0, p0, Ll6/n;->e:[B

    iget-object v3, p0, Ll6/n;->c:Ld7/x;

    invoke-virtual {v3, v2, v0}, Ld7/x;->y(I[B)V

    sget-object v0, La7/i;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v3}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x1

    const-string v5, "WEBVTT"

    if-eqz v0, :cond_22

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    return v4

    :cond_22
    iget-object v0, p0, Ll6/n;->e:[B

    const/4 v6, 0x3

    invoke-virtual {p1, v0, v2, v6, v1}, Ll5/e;->b([BIIZ)Z

    iget-object p1, p0, Ll6/n;->e:[B

    const/16 v0, 0x9

    invoke-virtual {v3, v0, p1}, Ld7/x;->y(I[B)V

    invoke-virtual {v3}, Ld7/x;->e()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3c

    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3c

    return v4

    :cond_3c
    return v1
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Ll6/n;->d:Ll5/j;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface/range {p1 .. p1}, Ll5/i;->getLength()J

    move-result-wide v1

    long-to-int v2, v1

    iget v1, v0, Ll6/n;->f:I

    iget-object v3, v0, Ll6/n;->e:[B

    array-length v4, v3

    const/4 v5, -0x1

    if-ne v1, v4, :cond_23

    if-eq v2, v5, :cond_18

    move v1, v2

    goto :goto_19

    :cond_18
    array-length v1, v3

    :goto_19
    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    invoke-static {v3, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    iput-object v1, v0, Ll6/n;->e:[B

    :cond_23
    iget-object v1, v0, Ll6/n;->e:[B

    iget v3, v0, Ll6/n;->f:I

    array-length v4, v1

    sub-int/2addr v4, v3

    move-object/from16 v6, p1

    invoke-interface {v6, v1, v3, v4}, Lc7/g;->read([BII)I

    move-result v1

    if-eq v1, v5, :cond_3c

    iget v3, v0, Ll6/n;->f:I

    add-int/2addr v3, v1

    iput v3, v0, Ll6/n;->f:I

    if-eq v2, v5, :cond_3a

    if-eq v3, v2, :cond_3c

    :cond_3a
    const/4 v1, 0x0

    return v1

    :cond_3c
    new-instance v1, Ld7/x;

    iget-object v2, v0, Ll6/n;->e:[B

    invoke-direct {v1, v2}, Ld7/x;-><init>([B)V

    invoke-static {v1}, La7/i;->c(Ld7/x;)V

    invoke-virtual {v1}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x0

    move-wide v6, v3

    move-wide v8, v6

    :goto_4e
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    const-wide/32 v11, 0x15f90

    const-wide/32 v13, 0xf4240

    const/4 v15, 0x1

    const/16 p2, -0x1

    const/4 v5, 0x0

    if-nez v10, :cond_b5

    const-string v10, "X-TIMESTAMP-MAP"

    invoke-virtual {v2, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_af

    sget-object v6, Ll6/n;->g:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_a4

    sget-object v7, Ll6/n;->h:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_99

    invoke-virtual {v6, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, La7/i;->b(Ljava/lang/String;)J

    move-result-wide v8

    invoke-virtual {v7, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    mul-long v5, v5, v13

    div-long v6, v5, v11

    goto :goto_af

    :cond_99
    const-string v1, "X-TIMESTAMP-MAP doesn\'t contain media timestamp: "

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_a4
    const-string v1, "X-TIMESTAMP-MAP doesn\'t contain local timestamp: "

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_af
    :goto_af
    invoke-virtual {v1}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v2

    const/4 v5, -0x1

    goto :goto_4e

    :cond_b5
    invoke-virtual {v1}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e1

    sget-object v10, La7/i;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_d4

    :goto_c7
    invoke-virtual {v1}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b5

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b5

    goto :goto_c7

    :cond_d4
    sget-object v10, La7/g;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_b5

    move-object v5, v2

    :cond_e1
    if-nez v5, :cond_e7

    invoke-virtual {v0, v3, v4}, Ll6/n;->a(J)Ll5/w;

    return p2

    :cond_e7
    invoke-virtual {v5, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, La7/i;->b(Ljava/lang/String;)J

    move-result-wide v1

    add-long/2addr v6, v1

    sub-long/2addr v6, v8

    mul-long v6, v6, v11

    div-long/2addr v6, v13

    const-wide v3, 0x200000000L

    rem-long/2addr v6, v3

    iget-object v3, v0, Ll6/n;->b:Ld7/g0;

    invoke-virtual {v3, v6, v7}, Ld7/g0;->b(J)J

    move-result-wide v9

    sub-long v1, v9, v1

    invoke-virtual {v0, v1, v2}, Ll6/n;->a(J)Ll5/w;

    move-result-object v8

    iget-object v1, v0, Ll6/n;->e:[B

    iget v2, v0, Ll6/n;->f:I

    iget-object v3, v0, Ll6/n;->c:Ld7/x;

    invoke-virtual {v3, v2, v1}, Ld7/x;->y(I[B)V

    iget v1, v0, Ll6/n;->f:I

    invoke-interface {v8, v1, v3}, Ll5/w;->a(ILd7/x;)V

    iget v12, v0, Ll6/n;->f:I

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v11, 0x1

    invoke-interface/range {v8 .. v14}, Ll5/w;->d(JIIILl5/w$a;)V

    return p2
.end method

.method public final release()V
    .registers 1

    return-void
.end method
