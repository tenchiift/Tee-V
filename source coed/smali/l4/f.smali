###### Class l4.f (l4.f)
.class public final Ll4/f;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 25

    const-string v0, "isom"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v1

    const-string v0, "iso2"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v2

    const-string v0, "iso3"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v3

    const-string v0, "iso4"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v4

    const-string v0, "iso5"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v5

    const-string v0, "iso6"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v6

    const-string v0, "avc1"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v7

    const-string v0, "hvc1"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v8

    const-string v0, "hev1"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v9

    const-string v0, "mp41"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v10

    const-string v0, "mp42"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v11

    const-string v0, "3g2a"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v12

    const-string v0, "3g2b"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v13

    const-string v0, "3gr6"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v14

    const-string v0, "3gs6"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v15

    const-string v0, "3ge6"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v16

    const-string v0, "3gg6"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v17

    const-string v0, "M4V "

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v18

    const-string v0, "M4A "

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v19

    const-string v0, "f4v "

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v20

    const-string v0, "kddi"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v21

    const-string v0, "M4VP"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v22

    const-string v0, "qt  "

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v23

    const-string v0, "MSNV"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v24

    filled-new-array/range {v1 .. v24}, [I

    move-result-object v0

    sput-object v0, Ll4/f;->a:[I

    return-void
.end method

.method public static a(Li4/b;Z)Z
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-wide v1, v0, Li4/b;->b:J

    const-wide/16 v3, -0x1

    const-wide/16 v5, 0x1000

    cmp-long v7, v1, v3

    if-eqz v7, :cond_10

    cmp-long v3, v1, v5

    if-lez v3, :cond_11

    :cond_10
    move-wide v1, v5

    :cond_11
    long-to-int v2, v1

    new-instance v1, Lb5/m;

    const/16 v3, 0x40

    invoke-direct {v1, v3}, Lb5/m;-><init>(I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1c
    const/4 v6, 0x1

    if-ge v4, v2, :cond_bf

    iget-object v7, v1, Lb5/m;->a:[B

    const/16 v8, 0x8

    invoke-virtual {v0, v7, v3, v8, v3}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v1, v3}, Lb5/m;->w(I)V

    invoke-virtual {v1}, Lb5/m;->o()J

    move-result-wide v9

    invoke-virtual {v1}, Lb5/m;->e()I

    move-result v7

    const-wide/16 v11, 0x1

    cmp-long v13, v9, v11

    if-nez v13, :cond_43

    iget-object v9, v1, Lb5/m;->a:[B

    invoke-virtual {v0, v9, v8, v8, v3}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v1}, Lb5/m;->r()J

    move-result-wide v9

    const/16 v11, 0x10

    goto :goto_45

    :cond_43
    const/16 v11, 0x8

    :goto_45
    int-to-long v12, v11

    cmp-long v14, v9, v12

    if-gez v14, :cond_4d

    :cond_4a
    :goto_4a
    const/4 v11, 0x0

    goto/16 :goto_c7

    :cond_4d
    add-int/2addr v4, v11

    sget v11, Ll4/a;->C:I

    if-ne v7, v11, :cond_53

    goto :goto_1c

    :cond_53
    sget v11, Ll4/a;->L:I

    if-eq v7, v11, :cond_bd

    sget v11, Ll4/a;->N:I

    if-ne v7, v11, :cond_5d

    goto/16 :goto_bd

    :cond_5d
    int-to-long v14, v4

    add-long/2addr v14, v9

    sub-long/2addr v14, v12

    move/from16 v16, v4

    int-to-long v3, v2

    cmp-long v17, v14, v3

    if-ltz v17, :cond_68

    goto :goto_bf

    :cond_68
    sub-long/2addr v9, v12

    long-to-int v3, v9

    add-int v4, v16, v3

    sget v9, Ll4/a;->b:I

    if-ne v7, v9, :cond_b4

    if-ge v3, v8, :cond_73

    goto :goto_4a

    :cond_73
    invoke-virtual {v1}, Lb5/m;->b()I

    move-result v7

    if-ge v7, v3, :cond_7e

    new-array v7, v3, [B

    invoke-virtual {v1, v3, v7}, Lb5/m;->u(I[B)V

    :cond_7e
    iget-object v7, v1, Lb5/m;->a:[B

    const/4 v11, 0x0

    invoke-virtual {v0, v7, v11, v3, v11}, Li4/b;->b([BIIZ)Z

    div-int/lit8 v3, v3, 0x4

    const/4 v7, 0x0

    :goto_87
    if-ge v7, v3, :cond_b1

    if-ne v7, v6, :cond_90

    const/4 v8, 0x4

    invoke-virtual {v1, v8}, Lb5/m;->x(I)V

    goto :goto_ae

    :cond_90
    invoke-virtual {v1}, Lb5/m;->e()I

    move-result v8

    ushr-int/lit8 v9, v8, 0x8

    const-string v10, "3gp"

    invoke-static {v10}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v10

    if-ne v9, v10, :cond_9f

    goto :goto_a9

    :cond_9f
    sget-object v9, Ll4/f;->a:[I

    array-length v10, v9

    const/4 v12, 0x0

    :goto_a3
    if-ge v12, v10, :cond_ae

    aget v13, v9, v12

    if-ne v13, v8, :cond_ab

    :goto_a9
    const/4 v5, 0x1

    goto :goto_b1

    :cond_ab
    add-int/lit8 v12, v12, 0x1

    goto :goto_a3

    :cond_ae
    :goto_ae
    add-int/lit8 v7, v7, 0x1

    goto :goto_87

    :cond_b1
    :goto_b1
    if-nez v5, :cond_ba

    goto :goto_4a

    :cond_b4
    if-eqz v3, :cond_ba

    const/4 v11, 0x0

    invoke-virtual {v0, v3, v11}, Li4/b;->a(IZ)Z

    :cond_ba
    const/4 v3, 0x0

    goto/16 :goto_1c

    :cond_bd
    :goto_bd
    const/4 v0, 0x1

    goto :goto_c0

    :cond_bf
    :goto_bf
    const/4 v0, 0x0

    :goto_c0
    if-eqz v5, :cond_4a

    move/from16 v1, p1

    if-ne v1, v0, :cond_4a

    return v6

    :goto_c7
    return v11
.end method
