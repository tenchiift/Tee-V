###### Class yc.b (yc.b)
.class public final Lyc/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# static fields
.field public static final b:J

.field public static final c:J

.field public static final synthetic d:I


# instance fields
.field public final a:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget v0, Lyc/c;->a:I

    const-wide v0, 0x3fffffffffffffffL    # 1.9999999999999998

    invoke-static {v0, v1}, Landroidx/appcompat/widget/i;->j(J)J

    move-result-wide v0

    sput-wide v0, Lyc/b;->b:J

    const-wide v0, -0x3fffffffffffffffL    # -2.0000000000000004

    invoke-static {v0, v1}, Landroidx/appcompat/widget/i;->j(J)J

    move-result-wide v0

    sput-wide v0, Lyc/b;->c:J

    return-void
.end method

.method public synthetic constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lyc/b;->a:J

    return-void
.end method

.method public static final a(JJ)J
    .registers 14

    const v0, 0xf4240

    int-to-long v0, v0

    div-long v2, p2, v0

    add-long v4, p0, v2

    const-wide p0, -0x431bde82d7aL

    cmp-long v6, p0, v4

    if-gtz v6, :cond_26

    const-wide p0, 0x431bde82d7bL

    cmp-long v6, v4, p0

    if-gez v6, :cond_26

    mul-long v2, v2, v0

    sub-long/2addr p2, v2

    mul-long v4, v4, v0

    add-long/2addr v4, p2

    const/4 p0, 0x1

    shl-long p0, v4, p0

    sget p2, Lyc/c;->a:I

    return-wide p0

    :cond_26
    const-wide v6, -0x3fffffffffffffffL    # -2.0000000000000004

    const-wide v8, 0x3fffffffffffffffL    # 1.9999999999999998

    invoke-static/range {v4 .. v9}, Luc/j;->r(JJJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Landroidx/appcompat/widget/i;->j(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final b(Ljava/lang/StringBuilder;IIILjava/lang/String;)V
    .registers 8

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_3c

    const/16 p1, 0x2e

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Lxc/n;->O(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 p3, -0x1

    add-int/2addr p2, p3

    if-ltz p2, :cond_2b

    :goto_1a
    add-int/lit8 v0, p2, -0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x30

    if-eq v1, v2, :cond_26

    move p3, p2

    goto :goto_2b

    :cond_26
    if-gez v0, :cond_29

    goto :goto_2b

    :cond_29
    move p2, v0

    goto :goto_1a

    :cond_2b
    :goto_2b
    add-int/lit8 p2, p3, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x3

    if-ge p2, v1, :cond_35

    invoke-virtual {p0, p1, v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_3c

    :cond_35
    add-int/2addr p3, v1

    div-int/2addr p3, v1

    mul-int/lit8 p3, p3, 0x3

    invoke-virtual {p0, p1, v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    :cond_3c
    :goto_3c
    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static c(JJ)I
    .registers 10

    xor-long v0, p0, p2

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-ltz v5, :cond_1c

    long-to-int v1, v0

    and-int/lit8 v0, v1, 0x1

    if-nez v0, :cond_f

    goto :goto_1c

    :cond_f
    long-to-int v0, p0

    and-int/2addr v0, v2

    long-to-int p3, p2

    and-int/lit8 p2, p3, 0x1

    sub-int/2addr v0, p2

    cmp-long p2, p0, v3

    if-gez p2, :cond_1b

    neg-int p0, v0

    return p0

    :cond_1b
    return v0

    :cond_1c
    :goto_1c
    cmp-long v0, p0, p2

    if-gez v0, :cond_22

    const/4 p0, -0x1

    return p0

    :cond_22
    if-nez v0, :cond_26

    const/4 p0, 0x0

    return p0

    :cond_26
    return v2
.end method

.method public static final d(J)Z
    .registers 5

    sget-wide v0, Lyc/b;->b:J

    cmp-long v2, p0, v0

    if-eqz v2, :cond_f

    sget-wide v0, Lyc/b;->c:J

    cmp-long v2, p0, v0

    if-nez v2, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public static final e(JJ)J
    .registers 12

    invoke-static {p0, p1}, Lyc/b;->d(J)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-static {p2, p3}, Lyc/b;->d(J)Z

    move-result v0

    if-eqz v0, :cond_1c

    xor-long/2addr p2, p0

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_14

    goto :goto_1c

    :cond_14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Summing infinite durations of different signs yields an undefined result."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1c
    :goto_1c
    return-wide p0

    :cond_1d
    invoke-static {p2, p3}, Lyc/b;->d(J)Z

    move-result v0

    if-eqz v0, :cond_24

    return-wide p2

    :cond_24
    long-to-int v0, p0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    long-to-int v2, p2

    and-int/2addr v2, v1

    if-ne v0, v2, :cond_7f

    shr-long/2addr p0, v1

    shr-long/2addr p2, v1

    add-long v2, p0, p2

    const p0, 0xf4240

    if-nez v0, :cond_52

    const-wide p1, -0x3ffffffffffa14bfL    # -2.0000000001722644

    cmp-long p3, p1, v2

    if-gtz p3, :cond_4b

    const-wide p1, 0x3ffffffffffa14c0L    # 1.999999999913868

    cmp-long p3, v2, p1

    if-gez p3, :cond_4b

    shl-long p0, v2, v1

    sget p2, Lyc/c;->a:I

    return-wide p0

    :cond_4b
    int-to-long p0, p0

    div-long/2addr v2, p0

    invoke-static {v2, v3}, Landroidx/appcompat/widget/i;->j(J)J

    move-result-wide p0

    return-wide p0

    :cond_52
    const-wide p1, -0x431bde82d7aL

    cmp-long p3, p1, v2

    if-gtz p3, :cond_6c

    const-wide p1, 0x431bde82d7bL

    cmp-long p3, v2, p1

    if-gez p3, :cond_6c

    int-to-long p0, p0

    mul-long v2, v2, p0

    shl-long p0, v2, v1

    sget p2, Lyc/c;->a:I

    return-wide p0

    :cond_6c
    const-wide v4, -0x3fffffffffffffffL    # -2.0000000000000004

    const-wide v6, 0x3fffffffffffffffL    # 1.9999999999999998

    invoke-static/range {v2 .. v7}, Luc/j;->r(JJJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Landroidx/appcompat/widget/i;->j(J)J

    move-result-wide p0

    return-wide p0

    :cond_7f
    if-ne v0, v1, :cond_88

    shr-long/2addr p0, v1

    shr-long/2addr p2, v1

    invoke-static {p0, p1, p2, p3}, Lyc/b;->a(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_88
    shr-long/2addr p2, v1

    shr-long/2addr p0, v1

    invoke-static {p2, p3, p0, p1}, Lyc/b;->a(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final f(JLyc/d;)D
    .registers 12

    sget-wide v0, Lyc/b;->b:J

    cmp-long v2, p0, v0

    if-nez v2, :cond_9

    const-wide/high16 p0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    return-wide p0

    :cond_9
    sget-wide v0, Lyc/b;->c:J

    cmp-long v2, p0, v0

    if-nez v2, :cond_12

    const-wide/high16 p0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    return-wide p0

    :cond_12
    const/4 v0, 0x1

    shr-long v1, p0, v0

    long-to-double v1, v1

    long-to-int p1, p0

    and-int/lit8 p0, p1, 0x1

    if-nez p0, :cond_1e

    sget-object p0, Lyc/d;->b:Lyc/d;

    goto :goto_20

    :cond_1e
    sget-object p0, Lyc/d;->c:Lyc/d;

    :goto_20
    iget-object p1, p2, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    iget-object v0, p0, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1

    invoke-virtual {p1, v3, v4, v0}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long p1, v5, v7

    if-lez p1, :cond_34

    long-to-double p0, v5

    mul-double v1, v1, p0

    return-wide v1

    :cond_34
    iget-object p0, p0, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    iget-object p1, p2, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v3, v4, p1}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p0

    long-to-double p0, p0

    div-double/2addr v1, p0

    return-wide v1
.end method

.method public static final g(JLyc/d;)J
    .registers 6

    sget-wide v0, Lyc/b;->b:J

    cmp-long v2, p0, v0

    if-nez v2, :cond_c

    const-wide p0, 0x7fffffffffffffffL

    return-wide p0

    :cond_c
    sget-wide v0, Lyc/b;->c:J

    cmp-long v2, p0, v0

    if-nez v2, :cond_15

    const-wide/high16 p0, -0x8000000000000000L

    return-wide p0

    :cond_15
    const/4 v0, 0x1

    shr-long v1, p0, v0

    long-to-int p1, p0

    and-int/lit8 p0, p1, 0x1

    if-nez p0, :cond_20

    sget-object p0, Lyc/d;->b:Lyc/d;

    goto :goto_22

    :cond_20
    sget-object p0, Lyc/d;->c:Lyc/d;

    :goto_22
    iget-object p1, p2, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    iget-object p0, p0, Lyc/d;->a:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v1, v2, p0}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final h(J)J
    .registers 5

    const/4 v0, 0x1

    shr-long v1, p0, v0

    neg-long v1, v1

    long-to-int p1, p0

    and-int/lit8 p0, p1, 0x1

    shl-long v0, v1, v0

    int-to-long p0, p0

    add-long/2addr v0, p0

    sget p0, Lyc/c;->a:I

    return-wide v0
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 6

    check-cast p1, Lyc/b;

    iget-wide v0, p1, Lyc/b;->a:J

    iget-wide v2, p0, Lyc/b;->a:J

    invoke-static {v2, v3, v0, v1}, Lyc/b;->c(JJ)I

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    instance-of v0, p1, Lyc/b;

    if-nez v0, :cond_5

    goto :goto_f

    :cond_5
    check-cast p1, Lyc/b;

    iget-wide v0, p1, Lyc/b;->a:J

    iget-wide v2, p0, Lyc/b;->a:J

    cmp-long p1, v2, v0

    if-eqz p1, :cond_11

    :goto_f
    const/4 p1, 0x0

    return p1

    :cond_11
    const/4 p1, 0x1

    return p1
.end method

.method public final hashCode()I
    .registers 6

    const/16 v0, 0x20

    iget-wide v1, p0, Lyc/b;->a:J

    ushr-long v3, v1, v0

    xor-long/2addr v1, v3

    long-to-int v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 19

    move-object/from16 v0, p0

    iget-wide v1, v0, Lyc/b;->a:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_e

    const-string v1, "0s"

    goto/16 :goto_146

    :cond_e
    sget-wide v6, Lyc/b;->b:J

    cmp-long v8, v1, v6

    if-nez v8, :cond_18

    const-string v1, "Infinity"

    goto/16 :goto_146

    :cond_18
    sget-wide v6, Lyc/b;->c:J

    cmp-long v8, v1, v6

    if-nez v8, :cond_22

    const-string v1, "-Infinity"

    goto/16 :goto_146

    :cond_22
    const/4 v7, 0x1

    if-gez v5, :cond_27

    const/4 v8, 0x1

    goto :goto_28

    :cond_27
    const/4 v8, 0x0

    :goto_28
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v8, :cond_34

    const/16 v10, 0x2d

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_34
    if-gez v5, :cond_3a

    invoke-static {v1, v2}, Lyc/b;->h(J)J

    move-result-wide v1

    :cond_3a
    sget-object v5, Lyc/d;->g:Lyc/d;

    invoke-static {v1, v2, v5}, Lyc/b;->g(JLyc/d;)J

    move-result-wide v10

    invoke-static {v1, v2}, Lyc/b;->d(J)Z

    move-result v5

    if-eqz v5, :cond_48

    const/4 v5, 0x0

    goto :goto_53

    :cond_48
    sget-object v5, Lyc/d;->f:Lyc/d;

    invoke-static {v1, v2, v5}, Lyc/b;->g(JLyc/d;)J

    move-result-wide v12

    const/16 v5, 0x18

    int-to-long v14, v5

    rem-long/2addr v12, v14

    long-to-int v5, v12

    :goto_53
    invoke-static {v1, v2}, Lyc/b;->d(J)Z

    move-result v12

    const/16 v13, 0x3c

    if-eqz v12, :cond_5f

    move-wide/from16 v16, v3

    const/4 v3, 0x0

    goto :goto_6a

    :cond_5f
    sget-object v12, Lyc/d;->e:Lyc/d;

    invoke-static {v1, v2, v12}, Lyc/b;->g(JLyc/d;)J

    move-result-wide v14

    move-wide/from16 v16, v3

    int-to-long v3, v13

    rem-long/2addr v14, v3

    long-to-int v3, v14

    :goto_6a
    invoke-static {v1, v2}, Lyc/b;->d(J)Z

    move-result v4

    if-eqz v4, :cond_72

    const/4 v4, 0x0

    goto :goto_7b

    :cond_72
    sget-object v4, Lyc/d;->d:Lyc/d;

    invoke-static {v1, v2, v4}, Lyc/b;->g(JLyc/d;)J

    move-result-wide v14

    int-to-long v12, v13

    rem-long/2addr v14, v12

    long-to-int v4, v14

    :goto_7b
    invoke-static {v1, v2}, Lyc/b;->d(J)Z

    move-result v12

    const v13, 0xf4240

    const/16 v14, 0x3e8

    if-eqz v12, :cond_89

    const/4 v2, 0x0

    const/4 v15, 0x1

    goto :goto_9e

    :cond_89
    long-to-int v12, v1

    and-int/2addr v12, v7

    if-ne v12, v7, :cond_96

    shr-long/2addr v1, v7

    const/4 v15, 0x1

    int-to-long v6, v14

    rem-long/2addr v1, v6

    int-to-long v6, v13

    mul-long v1, v1, v6

    :goto_94
    long-to-int v2, v1

    goto :goto_9e

    :cond_96
    const/4 v15, 0x1

    shr-long/2addr v1, v15

    const v6, 0x3b9aca00

    int-to-long v6, v6

    rem-long/2addr v1, v6

    goto :goto_94

    :goto_9e
    cmp-long v1, v10, v16

    if-eqz v1, :cond_a4

    const/4 v1, 0x1

    goto :goto_a5

    :cond_a4
    const/4 v1, 0x0

    :goto_a5
    if-eqz v5, :cond_a9

    const/4 v6, 0x1

    goto :goto_aa

    :cond_a9
    const/4 v6, 0x0

    :goto_aa
    if-eqz v3, :cond_ae

    const/4 v7, 0x1

    goto :goto_af

    :cond_ae
    const/4 v7, 0x0

    :goto_af
    if-nez v4, :cond_b7

    if-eqz v2, :cond_b4

    goto :goto_b7

    :cond_b4
    const/16 v16, 0x0

    goto :goto_b9

    :cond_b7
    :goto_b7
    const/16 v16, 0x1

    :goto_b9
    if-eqz v1, :cond_c5

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v10, 0x64

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v12, 0x1

    goto :goto_c6

    :cond_c5
    const/4 v12, 0x0

    :goto_c6
    const/16 v10, 0x20

    if-nez v6, :cond_d0

    if-eqz v1, :cond_e0

    if-nez v7, :cond_d0

    if-eqz v16, :cond_e0

    :cond_d0
    add-int/lit8 v11, v12, 0x1

    if-lez v12, :cond_d7

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_d7
    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v5, 0x68

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v12, v11

    :cond_e0
    if-nez v7, :cond_e8

    if-eqz v16, :cond_f8

    if-nez v6, :cond_e8

    if-eqz v1, :cond_f8

    :cond_e8
    add-int/lit8 v5, v12, 0x1

    if-lez v12, :cond_ef

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_ef
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0x6d

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v12, v5

    :cond_f8
    if-eqz v16, :cond_133

    add-int/lit8 v3, v12, 0x1

    if-lez v12, :cond_101

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_101
    if-nez v4, :cond_12b

    if-nez v1, :cond_12b

    if-nez v6, :cond_12b

    if-eqz v7, :cond_10a

    goto :goto_12b

    :cond_10a
    if-lt v2, v13, :cond_116

    div-int v1, v2, v13

    rem-int/2addr v2, v13

    const/4 v4, 0x6

    const-string v5, "ms"

    invoke-static {v9, v1, v2, v4, v5}, Lyc/b;->b(Ljava/lang/StringBuilder;IIILjava/lang/String;)V

    goto :goto_132

    :cond_116
    if-lt v2, v14, :cond_122

    div-int/lit16 v1, v2, 0x3e8

    rem-int/2addr v2, v14

    const/4 v4, 0x3

    const-string v5, "us"

    invoke-static {v9, v1, v2, v4, v5}, Lyc/b;->b(Ljava/lang/StringBuilder;IIILjava/lang/String;)V

    goto :goto_132

    :cond_122
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "ns"

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_132

    :cond_12b
    :goto_12b
    const/16 v1, 0x9

    const-string v5, "s"

    invoke-static {v9, v4, v2, v1, v5}, Lyc/b;->b(Ljava/lang/StringBuilder;IIILjava/lang/String;)V

    :goto_132
    move v12, v3

    :cond_133
    if-eqz v8, :cond_142

    if-le v12, v15, :cond_142

    const/16 v1, 0x28

    invoke-virtual {v9, v15, v1}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_142
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_146
    return-object v1
.end method
