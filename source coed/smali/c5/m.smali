###### Class c5.m (c5.m)
.class public final Lc5/m;
.super Lc5/d1;


# instance fields
.field public final c:I

.field public final d:Ljava/lang/String;

.field public final e:I

.field public final f:Lcom/google/android/exoplayer2/Format;

.field public final g:I

.field public final h:Lg6/p;

.field public final i:Z


# direct methods
.method public constructor <init>(ILjava/lang/Exception;I)V
    .registers 13

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v8}, Lc5/m;-><init>(ILjava/lang/Throwable;ILjava/lang/String;ILcom/google/android/exoplayer2/Format;IZ)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/Throwable;ILjava/lang/String;ILcom/google/android/exoplayer2/Format;IZ)V
    .registers 22

    move/from16 v8, p7

    if-eqz p1, :cond_63

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eq p1, v1, :cond_16

    if-eq p1, v0, :cond_13

    const-string v0, "Unexpected runtime error"

    :goto_c
    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    goto :goto_6b

    :cond_13
    const-string v0, "Remote error"

    goto :goto_c

    :cond_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, p4

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " error, index="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p5

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", format="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, p6

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", format_supported="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lc5/f;->a:Ljava/util/UUID;

    if-eqz v8, :cond_59

    if-eq v8, v1, :cond_56

    const/4 v1, 0x2

    if-eq v8, v1, :cond_53

    if-eq v8, v0, :cond_50

    const/4 v0, 0x4

    if-ne v8, v0, :cond_4a

    const-string v0, "YES"

    goto :goto_5b

    :cond_4a
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_50
    const-string v0, "NO_EXCEEDS_CAPABILITIES"

    goto :goto_5b

    :cond_53
    const-string v0, "NO_UNSUPPORTED_DRM"

    goto :goto_5b

    :cond_56
    const-string v0, "NO_UNSUPPORTED_TYPE"

    goto :goto_5b

    :cond_59
    const-string v0, "NO"

    :goto_5b
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6b

    :cond_63
    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    const-string v0, "Source error"

    :goto_6b
    const/4 v1, 0x0

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_78

    const-string v1, ": null"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_78
    move-object v1, v0

    const/4 v9, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    move-object v0, p0

    move v4, p1

    move-object v2, p2

    move/from16 v3, p3

    move/from16 v12, p8

    invoke-direct/range {v0 .. v12}, Lc5/m;-><init>(Ljava/lang/String;Ljava/lang/Throwable;IILjava/lang/String;ILcom/google/android/exoplayer2/Format;ILg6/p;JZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;IILjava/lang/String;ILcom/google/android/exoplayer2/Format;ILg6/p;JZ)V
    .registers 20

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide/from16 v4, p10

    move/from16 v6, p12

    invoke-direct/range {v0 .. v5}, Lc5/d1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;IJ)V

    const/4 p1, 0x0

    const/4 p3, 0x1

    if-eqz v6, :cond_14

    if-ne p4, p3, :cond_12

    goto :goto_14

    :cond_12
    const/4 v1, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v1, 0x1

    :goto_15
    invoke-static {v1}, Ld7/a;->b(Z)V

    if-nez p2, :cond_1d

    const/4 p2, 0x3

    if-ne p4, p2, :cond_1e

    :cond_1d
    const/4 p1, 0x1

    :cond_1e
    invoke-static {p1}, Ld7/a;->b(Z)V

    iput p4, p0, Lc5/m;->c:I

    iput-object p5, p0, Lc5/m;->d:Ljava/lang/String;

    iput p6, p0, Lc5/m;->e:I

    iput-object p7, p0, Lc5/m;->f:Lcom/google/android/exoplayer2/Format;

    iput p8, p0, Lc5/m;->g:I

    move-object/from16 p1, p9

    iput-object p1, p0, Lc5/m;->h:Lg6/p;

    iput-boolean v6, p0, Lc5/m;->i:Z

    return-void
.end method


# virtual methods
.method public final a(Lg6/p;)Lc5/m;
    .registers 15

    new-instance v0, Lc5/m;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    sget v2, Ld7/j0;->a:I

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    iget-wide v10, p0, Lc5/d1;->b:J

    iget-boolean v12, p0, Lc5/m;->i:Z

    iget v3, p0, Lc5/d1;->a:I

    iget v4, p0, Lc5/m;->c:I

    iget-object v5, p0, Lc5/m;->d:Ljava/lang/String;

    iget v6, p0, Lc5/m;->e:I

    iget-object v7, p0, Lc5/m;->f:Lcom/google/android/exoplayer2/Format;

    iget v8, p0, Lc5/m;->g:I

    move-object v9, p1

    invoke-direct/range {v0 .. v12}, Lc5/m;-><init>(Ljava/lang/String;Ljava/lang/Throwable;IILjava/lang/String;ILcom/google/android/exoplayer2/Format;ILg6/p;JZ)V

    return-object v0
.end method
