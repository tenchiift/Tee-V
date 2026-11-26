###### Class c7.a0 (c7.a0)
.class public final Lc7/a0;
.super Lc7/e;


# instance fields
.field public final e:Landroid/content/res/Resources;

.field public final f:Ljava/lang/String;

.field public g:Landroid/net/Uri;

.field public h:Landroid/content/res/AssetFileDescriptor;

.field public i:Ljava/io/FileInputStream;

.field public j:J

.field public k:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lc7/e;-><init>(Z)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Lc7/a0;->e:Landroid/content/res/Resources;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lc7/a0;->f:Ljava/lang/String;

    return-void
.end method

.method public static buildRawResourceUri(I)Landroid/net/Uri;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rawresource:///"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final close()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/a0$a;
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lc7/a0;->g:Landroid/net/Uri;

    const/16 v1, 0x7d0

    const/4 v2, 0x0

    :try_start_6
    iget-object v3, p0, Lc7/a0;->i:Ljava/io/FileInputStream;

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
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
    iput-object v0, p0, Lc7/a0;->i:Ljava/io/FileInputStream;

    :try_start_14
    iget-object v3, p0, Lc7/a0;->h:Landroid/content/res/AssetFileDescriptor;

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
    iput-object v0, p0, Lc7/a0;->h:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v0, p0, Lc7/a0;->k:Z

    if-eqz v0, :cond_2b

    iput-boolean v2, p0, Lc7/a0;->k:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_2b
    return-void

    :goto_2c
    :try_start_2c
    new-instance v4, Lc7/a0$a;

    invoke-direct {v4, v0, v3, v1}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v4
    :try_end_32
    .catchall {:try_start_2c .. :try_end_32} :catchall_1c

    :goto_32
    iput-object v0, p0, Lc7/a0;->h:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v0, p0, Lc7/a0;->k:Z

    if-eqz v0, :cond_3d

    iput-boolean v2, p0, Lc7/a0;->k:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_3d
    throw v1

    :goto_3e
    :try_start_3e
    new-instance v4, Lc7/a0$a;

    invoke-direct {v4, v0, v3, v1}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v4
    :try_end_44
    .catchall {:try_start_3e .. :try_end_44} :catchall_e

    :goto_44
    iput-object v0, p0, Lc7/a0;->i:Ljava/io/FileInputStream;

    :try_start_46
    iget-object v4, p0, Lc7/a0;->h:Landroid/content/res/AssetFileDescriptor;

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
    iput-object v0, p0, Lc7/a0;->h:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v0, p0, Lc7/a0;->k:Z

    if-eqz v0, :cond_5d

    iput-boolean v2, p0, Lc7/a0;->k:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_5d
    throw v3

    :goto_5e
    :try_start_5e
    new-instance v4, Lc7/a0$a;

    invoke-direct {v4, v0, v3, v1}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v4
    :try_end_64
    .catchall {:try_start_5e .. :try_end_64} :catchall_4e

    :goto_64
    iput-object v0, p0, Lc7/a0;->h:Landroid/content/res/AssetFileDescriptor;

    iget-boolean v0, p0, Lc7/a0;->k:Z

    if-eqz v0, :cond_6f

    iput-boolean v2, p0, Lc7/a0;->k:Z

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_6f
    throw v1
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lc7/a0;->g:Landroid/net/Uri;

    return-object v0
.end method

.method public final m(Lc7/l;)J
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/a0$a;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v0, Lc7/l;->a:Landroid/net/Uri;

    iget-wide v3, v0, Lc7/l;->f:J

    iget-wide v5, v0, Lc7/l;->e:J

    iput-object v2, v1, Lc7/a0;->g:Landroid/net/Uri;

    const-string v7, "rawresource"

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    const/16 v8, 0x3ec

    const/16 v9, 0x7d5

    iget-object v10, v1, Lc7/a0;->e:Landroid/content/res/Resources;

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-nez v7, :cond_9a

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v7

    const-string v13, "android.resource"

    invoke-static {v13, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_46

    invoke-virtual {v2}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ne v7, v11, :cond_46

    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v14, "\\d+"

    invoke-virtual {v7, v14}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_46

    goto :goto_9a

    :cond_46
    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v7

    invoke-static {v13, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_92

    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_63

    invoke-virtual {v7, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    :cond_63
    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v8

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_75

    const-string v8, ""

    goto :goto_7b

    :cond_75
    const-string v14, ":"

    invoke-static {v8, v14}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_7b
    invoke-static {v13, v8, v7}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "raw"

    iget-object v13, v1, Lc7/a0;->f:Ljava/lang/String;

    invoke-virtual {v10, v7, v8, v13}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-eqz v7, :cond_8a

    goto :goto_a5

    :cond_8a
    new-instance v0, Lc7/a0$a;

    const-string v2, "Resource not found."

    invoke-direct {v0, v2, v12, v9}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v0

    :cond_92
    new-instance v0, Lc7/a0$a;

    const-string v2, "URI must either use scheme rawresource or android.resource"

    invoke-direct {v0, v2, v12, v8}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v0

    :cond_9a
    :goto_9a
    :try_start_9a
    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7
    :try_end_a5
    .catch Ljava/lang/NumberFormatException; {:try_start_9a .. :try_end_a5} :catch_16b

    :goto_a5
    invoke-virtual/range {p0 .. p1}, Lc7/e;->s(Lc7/l;)V

    :try_start_a8
    invoke-virtual {v10, v7}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object v7
    :try_end_ac
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_a8 .. :try_end_ac} :catch_164

    iput-object v7, v1, Lc7/a0;->h:Landroid/content/res/AssetFileDescriptor;

    if-eqz v7, :cond_14e

    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v9

    new-instance v2, Ljava/io/FileInputStream;

    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v13

    invoke-direct {v2, v13}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v2, v1, Lc7/a0;->i:Ljava/io/FileInputStream;

    const/16 v13, 0x7d8

    const-wide/16 v14, -0x1

    cmp-long v16, v9, v14

    if-eqz v16, :cond_d8

    cmp-long v17, v5, v9

    if-gtz v17, :cond_cc

    goto :goto_d8

    :cond_cc
    :try_start_cc
    new-instance v0, Lc7/a0$a;

    invoke-direct {v0, v12, v12, v13}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v0

    :catch_d2
    move-exception v0

    goto/16 :goto_145

    :catch_d5
    move-exception v0

    goto/16 :goto_14d

    :cond_d8
    :goto_d8
    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v17

    move-wide/from16 v19, v9

    add-long v8, v17, v5

    invoke-virtual {v2, v8, v9}, Ljava/io/FileInputStream;->skip(J)J

    move-result-wide v8

    sub-long v8, v8, v17

    cmp-long v10, v8, v5

    if-nez v10, :cond_13f

    const-wide/16 v5, 0x0

    if-nez v16, :cond_114

    invoke-virtual {v2}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v8

    cmp-long v10, v8, v5

    if-nez v10, :cond_fd

    iput-wide v14, v1, Lc7/a0;->j:J

    goto :goto_11c

    :cond_fd
    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v8

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v16

    sub-long v8, v8, v16

    iput-wide v8, v1, Lc7/a0;->j:J

    cmp-long v2, v8, v5

    if-ltz v2, :cond_10e

    goto :goto_11c

    :cond_10e
    new-instance v0, Lc7/a0$a;

    invoke-direct {v0, v12, v12, v13}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v0

    :cond_114
    sub-long v8, v19, v8

    iput-wide v8, v1, Lc7/a0;->j:J
    :try_end_118
    .catch Lc7/a0$a; {:try_start_cc .. :try_end_118} :catch_d5
    .catch Ljava/io/IOException; {:try_start_cc .. :try_end_118} :catch_d2

    cmp-long v2, v8, v5

    if-ltz v2, :cond_139

    :goto_11c
    cmp-long v2, v3, v14

    if-eqz v2, :cond_12e

    iget-wide v5, v1, Lc7/a0;->j:J

    cmp-long v7, v5, v14

    if-nez v7, :cond_128

    move-wide v5, v3

    goto :goto_12c

    :cond_128
    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    :goto_12c
    iput-wide v5, v1, Lc7/a0;->j:J

    :cond_12e
    iput-boolean v11, v1, Lc7/a0;->k:Z

    invoke-virtual/range {p0 .. p1}, Lc7/e;->t(Lc7/l;)V

    if-eqz v2, :cond_136

    return-wide v3

    :cond_136
    iget-wide v2, v1, Lc7/a0;->j:J

    return-wide v2

    :cond_139
    :try_start_139
    new-instance v0, Lc7/j;

    invoke-direct {v0, v13}, Lc7/j;-><init>(I)V

    throw v0

    :cond_13f
    new-instance v0, Lc7/a0$a;

    invoke-direct {v0, v12, v12, v13}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v0
    :try_end_145
    .catch Lc7/a0$a; {:try_start_139 .. :try_end_145} :catch_d5
    .catch Ljava/io/IOException; {:try_start_139 .. :try_end_145} :catch_d2

    :goto_145
    new-instance v2, Lc7/a0$a;

    const/16 v7, 0x7d0

    invoke-direct {v2, v12, v0, v7}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v2

    :goto_14d
    throw v0

    :cond_14e
    const/16 v7, 0x7d0

    new-instance v0, Lc7/a0$a;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Resource is compressed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v12, v7}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v0

    :catch_164
    move-exception v0

    new-instance v2, Lc7/a0$a;

    invoke-direct {v2, v12, v0, v9}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v2

    :catch_16b
    new-instance v0, Lc7/a0$a;

    const-string v2, "Resource identifier must be an integer."

    invoke-direct {v0, v2, v12, v8}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw v0
.end method

.method public final read([BII)I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc7/a0$a;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    iget-wide v0, p0, Lc7/a0;->j:J

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_e

    goto :goto_2d

    :cond_e
    const/16 v2, 0x7d0

    const-wide/16 v5, -0x1

    cmp-long v3, v0, v5

    if-nez v3, :cond_17

    goto :goto_1d

    :cond_17
    int-to-long v7, p3

    :try_start_18
    invoke-static {v0, v1, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p3, v0

    :goto_1d
    iget-object v0, p0, Lc7/a0;->i:Ljava/io/FileInputStream;

    sget v1, Ld7/j0;->a:I

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_25} :catch_49

    if-ne p1, v4, :cond_3b

    iget-wide p1, p0, Lc7/a0;->j:J

    cmp-long p3, p1, v5

    if-nez p3, :cond_2e

    :goto_2d
    return v4

    :cond_2e
    new-instance p1, Lc7/a0$a;

    new-instance p2, Ljava/io/EOFException;

    invoke-direct {p2}, Ljava/io/EOFException;-><init>()V

    const-string p3, "End of stream reached having not read sufficient data."

    invoke-direct {p1, p3, p2, v2}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw p1

    :cond_3b
    iget-wide p2, p0, Lc7/a0;->j:J

    cmp-long v0, p2, v5

    if-eqz v0, :cond_45

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lc7/a0;->j:J

    :cond_45
    invoke-virtual {p0, p1}, Lc7/e;->q(I)V

    return p1

    :catch_49
    move-exception p1

    new-instance p2, Lc7/a0$a;

    const/4 p3, 0x0

    invoke-direct {p2, p3, p1, v2}, Lc7/j;-><init>(Ljava/lang/String;Ljava/lang/Exception;I)V

    throw p2
.end method

###### Class c7.a0.a (c7.a0$a)
.class public final Lc7/a0$a;
.super Lc7/j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation
