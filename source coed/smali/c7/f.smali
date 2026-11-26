###### Class c7.f (c7.f)
.class public final Lc7/f;
.super Lc7/e;


# instance fields
.field public final e:Landroid/content/ContentResolver;

.field public f:Landroid/net/Uri;

.field public g:Landroid/content/res/AssetFileDescriptor;

.field public h:Ljava/io/FileInputStream;

.field public i:J

.field public j:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lc7/e;-><init>(Z)V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lc7/f;->e:Landroid/content/ContentResolver;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/f$a;
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lc7/f;->f:Landroid/net/Uri;

    const/16 v1, 0x7d0

    const/4 v2, 0x0

    :try_start_6
    iget-object v3, p0, Lc7/f;->h:Ljava/io/FileInputStream;

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_d} :catch_10
    .catchall {:try_start_6 .. :try_end_d} :catchall_e

    goto :goto_12

    :catchall_e
    move-exception v3

    goto :goto_44

    :catch_10
    move-exception v3

    goto :goto_3e

    :cond_12
    :goto_12
    iput-object v0, p0, Lc7/f;->h:Ljava/io/FileInputStream;

    :try_start_14
    iget-object v3, p0, Lc7/f;->g:Landroid/content/res/AssetFileDescriptor;

    if-eqz v3, :cond_20

    invoke-virtual {v3}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1b} :catch_1e
    .catchall {:try_start_14 .. :try_end_1b} :catchall_1c

    goto :goto_20

    :catchall_1c
    move-exception v1

    goto :goto_32

    :catch_1e
    move-exception v3

    goto :goto_2c

    :cond_20
    :goto_20
    iput-object v0, p0, Lc7/f;->g:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v0, p0, Lc7/f;->j:Z

    if-eqz v0, :cond_2b

    iput-boolean v2, p0, Lc7/f;->j:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_2b
    return-void

    :goto_2c
    :try_start_2c
    new-instance v4, Lc7/f$a;

    invoke-direct {v4, v3, v1}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v4
    :try_end_32
    .catchall {:try_start_2c .. :try_end_32} :catchall_1c

    :goto_32
    iput-object v0, p0, Lc7/f;->g:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v0, p0, Lc7/f;->j:Z

    if-eqz v0, :cond_3d

    iput-boolean v2, p0, Lc7/f;->j:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_3d
    throw v1

    :goto_3e
    :try_start_3e
    new-instance v4, Lc7/f$a;

    invoke-direct {v4, v3, v1}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v4
    :try_end_44
    .catchall {:try_start_3e .. :try_end_44} :catchall_e

    :goto_44
    iput-object v0, p0, Lc7/f;->h:Ljava/io/FileInputStream;

    :try_start_46
    iget-object v4, p0, Lc7/f;->g:Landroid/content/res/AssetFileDescriptor;

    if-eqz v4, :cond_52

    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_4d} :catch_50
    .catchall {:try_start_46 .. :try_end_4d} :catchall_4e

    goto :goto_52

    :catchall_4e
    move-exception v1

    goto :goto_64

    :catch_50
    move-exception v3

    goto :goto_5e

    :cond_52
    :goto_52
    iput-object v0, p0, Lc7/f;->g:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v0, p0, Lc7/f;->j:Z

    if-eqz v0, :cond_5d

    iput-boolean v2, p0, Lc7/f;->j:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_5d
    throw v3

    :goto_5e
    :try_start_5e
    new-instance v4, Lc7/f$a;

    invoke-direct {v4, v3, v1}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v4
    :try_end_64
    .catchall {:try_start_5e .. :try_end_64} :catchall_4e

    :goto_64
    iput-object v0, p0, Lc7/f;->g:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v0, p0, Lc7/f;->j:Z

    if-eqz v0, :cond_6f

    iput-boolean v2, p0, Lc7/f;->j:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_6f
    throw v1
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lc7/f;->f:Landroid/net/Uri;

    return-object v0
.end method

.method public final m(Lc7/l;)J
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/f$a;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "Could not open file descriptor for: "

    :try_start_6
    iget-object v4, v0, Lc7/l;->a:Landroid/net/Uri;

    iget-wide v5, v0, Lc7/l;->f:J

    iget-wide v7, v0, Lc7/l;->e:J

    iput-object v4, v1, Lc7/f;->f:Landroid/net/Uri;

    invoke-virtual/range {p0 .. p1}, Lc7/e;->s(Lc7/l;)V

    iget-object v9, v1, Lc7/f;->e:Landroid/content/ContentResolver;

    const-string v10, "r"

    invoke-virtual {v9, v4, v10}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v9

    iput-object v9, v1, Lc7/f;->g:Landroid/content/res/AssetFileDescriptor;

    if-eqz v9, :cond_b4

    invoke-virtual {v9}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v10

    new-instance v2, Ljava/io/FileInputStream;

    invoke-virtual {v9}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v2, v1, Lc7/f;->h:Ljava/io/FileInputStream;

    const/16 v4, 0x7d8

    const/4 v12, 0x0

    const-wide/16 v13, -0x1

    cmp-long v15, v10, v13

    if-eqz v15, :cond_48

    cmp-long v16, v7, v10

    if-gtz v16, :cond_3a

    goto :goto_48

    :cond_3a
    new-instance v0, Lc7/f$a;

    invoke-direct {v0, v12, v4}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v0

    :catch_40
    move-exception v0

    const/16 v2, 0x7d0

    goto/16 :goto_ce

    :catch_45
    move-exception v0

    goto/16 :goto_da

    :cond_48
    :goto_48
    invoke-virtual {v9}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v16

    add-long v3, v16, v7

    invoke-virtual {v2, v3, v4}, Ljava/io/FileInputStream;->skip(J)J

    move-result-wide v3

    sub-long v3, v3, v16

    cmp-long v16, v3, v7

    if-nez v16, :cond_ac

    const-wide/16 v7, 0x0

    if-nez v15, :cond_7f

    invoke-virtual {v2}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v3

    cmp-long v10, v3, v7

    if-nez v10, :cond_6b

    iput-wide v13, v1, Lc7/f;->i:J

    goto :goto_86

    :cond_6b
    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v10

    sub-long/2addr v3, v10

    iput-wide v3, v1, Lc7/f;->i:J

    cmp-long v2, v3, v7

    if-ltz v2, :cond_77

    goto :goto_86

    :cond_77
    new-instance v0, Lc7/f$a;

    const/16 v9, 0x7d8

    invoke-direct {v0, v12, v9}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v0

    :cond_7f
    sub-long/2addr v10, v3

    iput-wide v10, v1, Lc7/f;->i:J
    :try_end_82
    .catch Lc7/f$a; {:try_start_6 .. :try_end_82} :catch_45
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_82} :catch_40

    cmp-long v2, v10, v7

    if-ltz v2, :cond_a4

    :goto_86
    cmp-long v2, v5, v13

    if-eqz v2, :cond_98

    iget-wide v3, v1, Lc7/f;->i:J

    cmp-long v7, v3, v13

    if-nez v7, :cond_92

    move-wide v3, v5

    goto :goto_96

    :cond_92
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    :goto_96
    iput-wide v3, v1, Lc7/f;->i:J

    :cond_98
    const/4 v3, 0x1

    iput-boolean v3, v1, Lc7/f;->j:Z

    invoke-virtual/range {p0 .. p1}, Lc7/e;->t(Lc7/l;)V

    if-eqz v2, :cond_a1

    return-wide v5

    :cond_a1
    iget-wide v2, v1, Lc7/f;->i:J

    return-wide v2

    :cond_a4
    :try_start_a4
    new-instance v0, Lc7/f$a;

    const/16 v9, 0x7d8

    invoke-direct {v0, v12, v9}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v0

    :cond_ac
    new-instance v0, Lc7/f$a;

    const/16 v9, 0x7d8

    invoke-direct {v0, v12, v9}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v0

    :cond_b4
    new-instance v0, Lc7/f$a;

    new-instance v3, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_c7
    .catch Lc7/f$a; {:try_start_a4 .. :try_end_c7} :catch_45
    .catch Ljava/io/IOException; {:try_start_a4 .. :try_end_c7} :catch_40

    const/16 v2, 0x7d0

    :try_start_c9
    invoke-direct {v0, v3, v2}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v0
    :try_end_cd
    .catch Lc7/f$a; {:try_start_c9 .. :try_end_cd} :catch_45
    .catch Ljava/io/IOException; {:try_start_c9 .. :try_end_cd} :catch_cd

    :catch_cd
    move-exception v0

    :goto_ce
    new-instance v3, Lc7/f$a;

    instance-of v4, v0, Ljava/io/FileNotFoundException;

    if-eqz v4, :cond_d6

    const/16 v2, 0x7d5

    :cond_d6
    invoke-direct {v3, v0, v2}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw v3

    :goto_da
    throw v0
.end method

.method public final read([BII)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/f$a;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    iget-wide v0, p0, Lc7/f;->i:J

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_e

    goto :goto_25

    :cond_e
    const-wide/16 v2, -0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_15

    goto :goto_1b

    :cond_15
    int-to-long v5, p3

    :try_start_16
    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    :goto_1b
    iget-object v0, p0, Lc7/f;->h:Ljava/io/FileInputStream;

    sget v1, Ld7/j0;->a:I

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/FileInputStream;->read([BII)I

    move-result p1
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_23} :catch_34

    if-ne p1, v4, :cond_26

    :goto_25
    return v4

    :cond_26
    iget-wide p2, p0, Lc7/f;->i:J

    cmp-long v0, p2, v2

    if-eqz v0, :cond_30

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lc7/f;->i:J

    :cond_30
    invoke-virtual {p0, p1}, Lc7/e;->q(I)V

    return p1

    :catch_34
    move-exception p1

    new-instance p2, Lc7/f$a;

    const/16 p3, 0x7d0

    invoke-direct {p2, p1, p3}, Lc7/j;-><init>(Ljava/lang/Exception;I)V

    throw p2
.end method

###### Class c7.f.a (c7.f$a)
.class public final Lc7/f$a;
.super Lc7/j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation
