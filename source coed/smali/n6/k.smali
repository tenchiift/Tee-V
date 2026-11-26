###### Class n6.k (n6.k)
.class public final Ln6/k;
.super Ljava/lang/Object;


# instance fields
.field public final a:J

.field public final b:I

.field public final c:Landroid/net/Uri;


# direct methods
.method public constructor <init>(JILandroid/net/Uri;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ln6/k;->a:J

    iput p3, p0, Ln6/k;->b:I

    iput-object p4, p0, Ln6/k;->c:Landroid/net/Uri;

    return-void
.end method

.method public static a(Landroid/net/Uri;Ljava/lang/String;)Lq9/l0;
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    new-instance v0, Lq9/r$a;

    invoke-direct {v0}, Lq9/r$a;-><init>()V

    sget v1, Ld7/j0;->a:I

    const-string v1, ","

    const/4 v2, -0x1

    move-object/from16 v3, p1

    invoke-virtual {v3, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    const/4 v5, 0x0

    :goto_12
    if-ge v5, v3, :cond_c1

    aget-object v6, v1, v5

    const-string v7, ";"

    invoke-virtual {v6, v7, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    move v15, v5

    const/16 p1, 0x0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, -0x1

    :goto_28
    if-ge v12, v8, :cond_93

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    aget-object v9, v7, v12

    :try_start_31
    const-string v10, "="

    const/4 v2, 0x2

    invoke-virtual {v9, v10, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    aget-object v10, v2, p1

    const/16 v18, 0x1

    aget-object v2, v2, v18

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    move-object/from16 v19, v1

    const v1, 0x1bc5f

    if-eq v11, v1, :cond_75

    const v1, 0x1c56f

    if-eq v11, v1, :cond_66

    const v1, 0x5ad9263b

    if-ne v11, v1, :cond_64

    const-string v1, "rtptime"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    move-object/from16 v1, p0

    goto :goto_83

    :catch_62
    move-exception v0

    goto :goto_8e

    :cond_64
    const/4 v0, 0x0

    goto :goto_89

    :cond_66
    const-string v1, "url"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    move-object/from16 v1, p0

    invoke-static {v1, v2}, Ln6/k;->b(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v13

    goto :goto_83

    :cond_75
    move-object/from16 v1, p0

    const-string v11, "seq"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_64

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    :goto_83
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, v19

    const/4 v2, -0x1

    goto :goto_28

    :goto_89
    invoke-static {v0, v10}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_8e} :catch_62

    :goto_8e
    invoke-static {v0, v9}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_93
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v19, v1

    move-object/from16 v1, p0

    if-eqz v13, :cond_ac

    invoke-virtual {v13}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_ac

    const/4 v2, -0x1

    if-ne v14, v2, :cond_ae

    cmp-long v7, v4, v16

    if-eqz v7, :cond_ac

    goto :goto_ae

    :cond_ac
    const/4 v0, 0x0

    goto :goto_bc

    :cond_ae
    :goto_ae
    new-instance v6, Ln6/k;

    invoke-direct {v6, v4, v5, v14, v13}, Ln6/k;-><init>(JILandroid/net/Uri;)V

    invoke-virtual {v0, v6}, Lq9/r$a;->b(Ljava/lang/Object;)V

    add-int/lit8 v5, v15, 0x1

    move-object/from16 v1, v19

    goto/16 :goto_12

    :goto_bc
    invoke-static {v0, v6}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_c1
    invoke-virtual {v0}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v0

    return-object v0
.end method

.method public static b(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    .registers 5

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "rtsp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ld7/a;->b(Z)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->isAbsolute()Z

    move-result v1

    if-eqz v1, :cond_1b

    return-object v0

    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rtsp://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_43

    return-object v0

    :cond_43
    const-string p0, "/"

    invoke-virtual {v1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-static {v1, p1}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0

    :cond_50
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method
