###### Class androidx.profileinstaller.c (androidx.profileinstaller.c)
.class public final Landroidx/profileinstaller/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:Landroidx/profileinstaller/c$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/profileinstaller/c$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/profileinstaller/c;->a:Landroidx/profileinstaller/c$a;

    return-void
.end method

.method public static a(Landroid/content/pm/PackageInfo;Ljava/io/File;)V
    .registers 4

    new-instance v0, Ljava/io/File;

    const-string v1, "profileinstaller_profileWrittenFor_lastUpdateTime.dat"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_7
    new-instance p1, Ljava/io/DataOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_11} :catch_24

    :try_start_11
    iget-wide v0, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-virtual {p1, v0, v1}, Ljava/io/DataOutputStream;->writeLong(J)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_1a

    :try_start_16
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_19} :catch_24

    return-void

    :catchall_1a
    move-exception p0

    :try_start_1b
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    goto :goto_23

    :catchall_1f
    move-exception p1

    :try_start_20
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_23
    throw p0
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_24} :catch_24

    :catch_24
    return-void
.end method

.method public static b(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroidx/profileinstaller/c$c;Z)V
    .registers 22

    move-object/from16 v1, p0

    move-object/from16 v5, p2

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v0, Ljava/io/File;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v8, 0x7

    const/4 v9, 0x0

    :try_start_25
    invoke-virtual {v0, v2, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v10
    :try_end_29
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_25 .. :try_end_29} :catch_2c3

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v11

    const/4 v12, 0x0

    if-nez p3, :cond_7a

    new-instance v0, Ljava/io/File;

    const-string v3, "profileinstaller_profileWrittenFor_lastUpdateTime.dat"

    invoke-direct {v0, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_3f

    :goto_3d
    const/4 v0, 0x0

    goto :goto_6f

    :cond_3f
    :try_start_3f
    new-instance v3, Ljava/io/DataInputStream;

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v7}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_49} :catch_62

    :try_start_49
    invoke-virtual {v3}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v14
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_64

    :try_start_4d
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_50} :catch_62

    move-wide/from16 v16, v14

    iget-wide v13, v10, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long v0, v16, v13

    if-nez v0, :cond_5a

    const/4 v0, 0x1

    goto :goto_5b

    :cond_5a
    const/4 v0, 0x0

    :goto_5b
    if-eqz v0, :cond_6f

    const/4 v3, 0x2

    invoke-interface {v5, v3, v12}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    goto :goto_6f

    :catch_62
    nop

    goto :goto_3d

    :catchall_64
    move-exception v0

    move-object v7, v0

    :try_start_66
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    goto :goto_6e

    :catchall_6a
    move-exception v0

    :try_start_6b
    invoke-virtual {v7, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6e
    throw v7
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_6f} :catch_62

    :cond_6f
    :goto_6f
    if-nez v0, :cond_72

    goto :goto_7a

    :cond_72
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    invoke-static {v1, v9}, Landroidx/profileinstaller/d;->c(Landroid/content/Context;Z)V

    goto/16 :goto_2c2

    :cond_7a
    :goto_7a
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    new-instance v7, Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v3, "/data/misc/profiles/cur/0"

    invoke-direct {v0, v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "primary.prof"

    invoke-direct {v7, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Landroidx/profileinstaller/b;

    const-string v0, "dexopt/baseline.prof"

    move-object v3, v4

    move-object/from16 v4, p1

    invoke-direct/range {v2 .. v7}, Landroidx/profileinstaller/b;-><init>(Landroid/content/res/AssetManager;Ljava/util/concurrent/Executor;Landroidx/profileinstaller/c$c;Ljava/lang/String;Ljava/io/File;)V

    iget-object v4, v2, Landroidx/profileinstaller/b;->c:[B

    if-nez v4, :cond_a6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x3

    invoke-virtual {v2, v3, v0}, Landroidx/profileinstaller/b;->b(ILjava/io/Serializable;)V

    :goto_a3
    const/4 v7, 0x1

    goto/16 :goto_2b7

    :cond_a6
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v6

    const/4 v13, 0x4

    if-eqz v6, :cond_b9

    invoke-virtual {v7}, Ljava/io/File;->canWrite()Z

    move-result v6

    if-nez v6, :cond_b7

    invoke-virtual {v2, v13, v12}, Landroidx/profileinstaller/b;->b(ILjava/io/Serializable;)V

    goto :goto_a3

    :cond_b7
    const/4 v6, 0x1

    goto :goto_c6

    :cond_b9
    :try_start_b9
    invoke-virtual {v7}, Ljava/io/File;->createNewFile()Z

    move-result v6

    if-nez v6, :cond_b7

    invoke-virtual {v2, v13, v12}, Landroidx/profileinstaller/b;->b(ILjava/io/Serializable;)V
    :try_end_c2
    .catch Ljava/io/IOException; {:try_start_b9 .. :try_end_c2} :catch_c3

    goto :goto_a3

    :catch_c3
    const/4 v7, 0x1

    goto/16 :goto_2b4

    :goto_c6
    iput-boolean v6, v2, Landroidx/profileinstaller/b;->f:Z

    const/4 v6, 0x6

    :try_start_c9
    invoke-virtual {v2, v3, v0}, Landroidx/profileinstaller/b;->a(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v0
    :try_end_cd
    .catch Ljava/io/FileNotFoundException; {:try_start_c9 .. :try_end_cd} :catch_d4
    .catch Ljava/io/IOException; {:try_start_c9 .. :try_end_cd} :catch_cf

    move-object v7, v0

    goto :goto_d9

    :catch_cf
    move-exception v0

    invoke-interface {v5, v8, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    goto :goto_d8

    :catch_d4
    move-exception v0

    invoke-interface {v5, v6, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    :goto_d8
    move-object v7, v12

    :goto_d9
    const-string v14, "Invalid magic"

    sget-object v15, Lt1/g;->a:[B

    const/16 v6, 0x8

    if-eqz v7, :cond_128

    :try_start_e1
    invoke-static {v7, v13}, Lt1/c;->b(Ljava/io/InputStream;I)[B

    move-result-object v0

    invoke-static {v15, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_105

    invoke-static {v7, v13}, Lt1/c;->b(Ljava/io/InputStream;I)[B

    move-result-object v0

    iget-object v9, v2, Landroidx/profileinstaller/b;->e:Ljava/lang/String;

    invoke-static {v7, v0, v9}, Lt1/g;->g(Ljava/io/FileInputStream;[BLjava/lang/String;)[Lt1/b;

    move-result-object v9
    :try_end_f5
    .catch Ljava/io/IOException; {:try_start_e1 .. :try_end_f5} :catch_103
    .catch Ljava/lang/IllegalStateException; {:try_start_e1 .. :try_end_f5} :catch_101
    .catchall {:try_start_e1 .. :try_end_f5} :catchall_fe

    :try_start_f5
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_f8
    .catch Ljava/io/IOException; {:try_start_f5 .. :try_end_f8} :catch_f9

    goto :goto_11c

    :catch_f9
    move-exception v0

    invoke-interface {v5, v8, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    goto :goto_11c

    :catchall_fe
    move-exception v0

    move-object v1, v0

    goto :goto_11f

    :catch_101
    move-exception v0

    goto :goto_10b

    :catch_103
    move-exception v0

    goto :goto_117

    :cond_105
    :try_start_105
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v14}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_10b
    .catch Ljava/io/IOException; {:try_start_105 .. :try_end_10b} :catch_103
    .catch Ljava/lang/IllegalStateException; {:try_start_105 .. :try_end_10b} :catch_101
    .catchall {:try_start_105 .. :try_end_10b} :catchall_fe

    :goto_10b
    :try_start_10b
    invoke-interface {v5, v6, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V
    :try_end_10e
    .catchall {:try_start_10b .. :try_end_10e} :catchall_fe

    :goto_10e
    :try_start_10e
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_111
    .catch Ljava/io/IOException; {:try_start_10e .. :try_end_111} :catch_112

    goto :goto_11b

    :catch_112
    move-exception v0

    invoke-interface {v5, v8, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    goto :goto_11b

    :goto_117
    :try_start_117
    invoke-interface {v5, v8, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V
    :try_end_11a
    .catchall {:try_start_117 .. :try_end_11a} :catchall_fe

    goto :goto_10e

    :goto_11b
    move-object v9, v12

    :goto_11c
    iput-object v9, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;

    goto :goto_128

    :goto_11f
    :try_start_11f
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_122
    .catch Ljava/io/IOException; {:try_start_11f .. :try_end_122} :catch_123

    goto :goto_127

    :catch_123
    move-exception v0

    invoke-interface {v5, v8, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    :goto_127
    throw v1

    :cond_128
    :goto_128
    iget-object v0, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;

    if-eqz v0, :cond_195

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x18

    if-ge v7, v9, :cond_134

    goto/16 :goto_195

    :cond_134
    const/16 v8, 0x1f

    if-lt v7, v8, :cond_139

    goto :goto_140

    :cond_139
    if-eq v7, v9, :cond_140

    const/16 v8, 0x19

    if-eq v7, v8, :cond_140

    goto :goto_195

    :cond_140
    :goto_140
    :try_start_140
    const-string v7, "dexopt/baseline.profm"

    invoke-virtual {v2, v3, v7}, Landroidx/profileinstaller/b;->a(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v3
    :try_end_146
    .catch Ljava/io/FileNotFoundException; {:try_start_140 .. :try_end_146} :catch_168
    .catch Ljava/io/IOException; {:try_start_140 .. :try_end_146} :catch_165
    .catch Ljava/lang/IllegalStateException; {:try_start_140 .. :try_end_146} :catch_163

    if-eqz v3, :cond_17c

    :try_start_148
    sget-object v7, Lt1/g;->b:[B

    invoke-static {v3, v13}, Lt1/c;->b(Ljava/io/InputStream;I)[B

    move-result-object v8

    invoke-static {v7, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-eqz v7, :cond_16d

    invoke-static {v3, v13}, Lt1/c;->b(Ljava/io/InputStream;I)[B

    move-result-object v7

    invoke-static {v3, v7, v4, v0}, Lt1/g;->d(Ljava/io/FileInputStream;[B[B[Lt1/b;)[Lt1/b;

    move-result-object v0

    iput-object v0, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;
    :try_end_15e
    .catchall {:try_start_148 .. :try_end_15e} :catchall_16a

    :try_start_15e
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_161
    .catch Ljava/io/FileNotFoundException; {:try_start_15e .. :try_end_161} :catch_168
    .catch Ljava/io/IOException; {:try_start_15e .. :try_end_161} :catch_165
    .catch Ljava/lang/IllegalStateException; {:try_start_15e .. :try_end_161} :catch_163

    move-object v0, v2

    goto :goto_192

    :catch_163
    move-exception v0

    goto :goto_182

    :catch_165
    move-exception v0

    const/4 v3, 0x7

    goto :goto_188

    :catch_168
    move-exception v0

    goto :goto_18c

    :catchall_16a
    move-exception v0

    move-object v4, v0

    goto :goto_173

    :cond_16d
    :try_start_16d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v14}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_173
    .catchall {:try_start_16d .. :try_end_173} :catchall_16a

    :goto_173
    :try_start_173
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_176
    .catchall {:try_start_173 .. :try_end_176} :catchall_177

    goto :goto_17b

    :catchall_177
    move-exception v0

    :try_start_178
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_17b
    throw v4

    :cond_17c
    if-eqz v3, :cond_191

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_181
    .catch Ljava/io/FileNotFoundException; {:try_start_178 .. :try_end_181} :catch_168
    .catch Ljava/io/IOException; {:try_start_178 .. :try_end_181} :catch_165
    .catch Ljava/lang/IllegalStateException; {:try_start_178 .. :try_end_181} :catch_163

    goto :goto_191

    :goto_182
    iput-object v12, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;

    invoke-interface {v5, v6, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    goto :goto_191

    :goto_188
    invoke-interface {v5, v3, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    goto :goto_191

    :goto_18c
    const/16 v3, 0x9

    invoke-interface {v5, v3, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    :cond_191
    :goto_191
    move-object v0, v12

    :goto_192
    if-eqz v0, :cond_195

    move-object v2, v0

    :cond_195
    :goto_195
    iget-object v3, v2, Landroidx/profileinstaller/b;->b:Landroidx/profileinstaller/c$c;

    iget-object v0, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;

    iget-object v4, v2, Landroidx/profileinstaller/b;->c:[B

    const-string v5, "This device doesn\'t support aot. Did you call deviceSupportsAotProfile()?"

    if-eqz v0, :cond_1ec

    if-nez v4, :cond_1a2

    goto :goto_1ec

    :cond_1a2
    iget-boolean v7, v2, Landroidx/profileinstaller/b;->f:Z

    if-eqz v7, :cond_1e6

    :try_start_1a6
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1ab
    .catch Ljava/io/IOException; {:try_start_1a6 .. :try_end_1ab} :catch_1c3
    .catch Ljava/lang/IllegalStateException; {:try_start_1a6 .. :try_end_1ab} :catch_1c1

    :try_start_1ab
    invoke-virtual {v7, v15}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v7, v4}, Ljava/io/OutputStream;->write([B)V

    invoke-static {v7, v4, v0}, Lt1/g;->i(Ljava/io/ByteArrayOutputStream;[B[Lt1/b;)Z

    move-result v0

    if-nez v0, :cond_1c9

    const/4 v0, 0x5

    invoke-interface {v3, v0, v12}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    iput-object v12, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;
    :try_end_1bd
    .catchall {:try_start_1ab .. :try_end_1bd} :catchall_1c6

    :try_start_1bd
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1c0
    .catch Ljava/io/IOException; {:try_start_1bd .. :try_end_1c0} :catch_1c3
    .catch Ljava/lang/IllegalStateException; {:try_start_1bd .. :try_end_1c0} :catch_1c1

    goto :goto_1ec

    :catch_1c1
    move-exception v0

    goto :goto_1dc

    :catch_1c3
    move-exception v0

    const/4 v4, 0x7

    goto :goto_1e0

    :catchall_1c6
    move-exception v0

    move-object v4, v0

    goto :goto_1d3

    :cond_1c9
    :try_start_1c9
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, v2, Landroidx/profileinstaller/b;->h:[B
    :try_end_1cf
    .catchall {:try_start_1c9 .. :try_end_1cf} :catchall_1c6

    :try_start_1cf
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1d2
    .catch Ljava/io/IOException; {:try_start_1cf .. :try_end_1d2} :catch_1c3
    .catch Ljava/lang/IllegalStateException; {:try_start_1cf .. :try_end_1d2} :catch_1c1

    goto :goto_1e3

    :goto_1d3
    :try_start_1d3
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1d6
    .catchall {:try_start_1d3 .. :try_end_1d6} :catchall_1d7

    goto :goto_1db

    :catchall_1d7
    move-exception v0

    :try_start_1d8
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1db
    throw v4
    :try_end_1dc
    .catch Ljava/io/IOException; {:try_start_1d8 .. :try_end_1dc} :catch_1c3
    .catch Ljava/lang/IllegalStateException; {:try_start_1d8 .. :try_end_1dc} :catch_1c1

    :goto_1dc
    invoke-interface {v3, v6, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    goto :goto_1e3

    :goto_1e0
    invoke-interface {v3, v4, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    :goto_1e3
    iput-object v12, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;

    goto :goto_1ec

    :cond_1e6
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1ec
    :goto_1ec
    iget-object v0, v2, Landroidx/profileinstaller/b;->h:[B

    if-nez v0, :cond_1f4

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto/16 :goto_2a2

    :cond_1f4
    iget-boolean v3, v2, Landroidx/profileinstaller/b;->f:Z

    if-eqz v3, :cond_2ae

    :try_start_1f8
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_1fd
    .catch Ljava/io/FileNotFoundException; {:try_start_1f8 .. :try_end_1fd} :catch_292
    .catch Ljava/io/IOException; {:try_start_1f8 .. :try_end_1fd} :catch_28f
    .catchall {:try_start_1f8 .. :try_end_1fd} :catchall_23a

    :try_start_1fd
    new-instance v4, Ljava/io/FileOutputStream;

    iget-object v0, v2, Landroidx/profileinstaller/b;->d:Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_204
    .catchall {:try_start_1fd .. :try_end_204} :catchall_283

    :try_start_204
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v5
    :try_end_208
    .catchall {:try_start_204 .. :try_end_208} :catchall_277

    :try_start_208
    invoke-virtual {v5}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v6
    :try_end_20c
    .catchall {:try_start_208 .. :try_end_20c} :catchall_269

    if-eqz v6, :cond_251

    :try_start_20e
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->isValid()Z

    move-result v0

    if-eqz v0, :cond_251

    const/16 v0, 0x200

    new-array v0, v0, [B

    :goto_218
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_223

    const/4 v8, 0x0

    invoke-virtual {v4, v0, v8, v7}, Ljava/io/OutputStream;->write([BII)V
    :try_end_222
    .catchall {:try_start_20e .. :try_end_222} :catchall_253

    goto :goto_218

    :cond_223
    const/4 v7, 0x1

    :try_start_224
    invoke-virtual {v2, v7, v12}, Landroidx/profileinstaller/b;->b(ILjava/io/Serializable;)V
    :try_end_227
    .catchall {:try_start_224 .. :try_end_227} :catchall_24e

    :try_start_227
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->close()V
    :try_end_22a
    .catchall {:try_start_227 .. :try_end_22a} :catchall_24b

    :try_start_22a
    invoke-virtual {v5}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V
    :try_end_22d
    .catchall {:try_start_22a .. :try_end_22d} :catchall_248

    :try_start_22d
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_230
    .catchall {:try_start_22d .. :try_end_230} :catchall_245

    :try_start_230
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_233
    .catch Ljava/io/FileNotFoundException; {:try_start_230 .. :try_end_233} :catch_241
    .catch Ljava/io/IOException; {:try_start_230 .. :try_end_233} :catch_23d
    .catchall {:try_start_230 .. :try_end_233} :catchall_23a

    iput-object v12, v2, Landroidx/profileinstaller/b;->h:[B

    iput-object v12, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;

    const/4 v6, 0x1

    goto/16 :goto_2a2

    :catchall_23a
    move-exception v0

    goto/16 :goto_2a9

    :catch_23d
    move-exception v0

    :goto_23e
    const/4 v3, 0x7

    goto/16 :goto_295

    :catch_241
    move-exception v0

    :goto_242
    const/4 v3, 0x6

    goto/16 :goto_29d

    :catchall_245
    move-exception v0

    :goto_246
    move-object v4, v0

    goto :goto_286

    :catchall_248
    move-exception v0

    :goto_249
    move-object v5, v0

    goto :goto_27a

    :catchall_24b
    move-exception v0

    :goto_24c
    move-object v6, v0

    goto :goto_26c

    :catchall_24e
    move-exception v0

    :goto_24f
    move-object v8, v0

    goto :goto_25e

    :cond_251
    const/4 v7, 0x1

    goto :goto_256

    :catchall_253
    move-exception v0

    const/4 v7, 0x1

    goto :goto_24f

    :goto_256
    :try_start_256
    new-instance v0, Ljava/io/IOException;

    const-string v8, "Unable to acquire a lock on the underlying file channel."

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_25e
    .catchall {:try_start_256 .. :try_end_25e} :catchall_24e

    :goto_25e
    if-eqz v6, :cond_268

    :try_start_260
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->close()V
    :try_end_263
    .catchall {:try_start_260 .. :try_end_263} :catchall_264

    goto :goto_268

    :catchall_264
    move-exception v0

    :try_start_265
    invoke-virtual {v8, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_268
    :goto_268
    throw v8
    :try_end_269
    .catchall {:try_start_265 .. :try_end_269} :catchall_24b

    :catchall_269
    move-exception v0

    const/4 v7, 0x1

    goto :goto_24c

    :goto_26c
    if-eqz v5, :cond_276

    :try_start_26e
    invoke-virtual {v5}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V
    :try_end_271
    .catchall {:try_start_26e .. :try_end_271} :catchall_272

    goto :goto_276

    :catchall_272
    move-exception v0

    :try_start_273
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_276
    :goto_276
    throw v6
    :try_end_277
    .catchall {:try_start_273 .. :try_end_277} :catchall_248

    :catchall_277
    move-exception v0

    const/4 v7, 0x1

    goto :goto_249

    :goto_27a
    :try_start_27a
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_27d
    .catchall {:try_start_27a .. :try_end_27d} :catchall_27e

    goto :goto_282

    :catchall_27e
    move-exception v0

    :try_start_27f
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_282
    throw v5
    :try_end_283
    .catchall {:try_start_27f .. :try_end_283} :catchall_245

    :catchall_283
    move-exception v0

    const/4 v7, 0x1

    goto :goto_246

    :goto_286
    :try_start_286
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_289
    .catchall {:try_start_286 .. :try_end_289} :catchall_28a

    goto :goto_28e

    :catchall_28a
    move-exception v0

    :try_start_28b
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_28e
    throw v4
    :try_end_28f
    .catch Ljava/io/FileNotFoundException; {:try_start_28b .. :try_end_28f} :catch_241
    .catch Ljava/io/IOException; {:try_start_28b .. :try_end_28f} :catch_23d
    .catchall {:try_start_28b .. :try_end_28f} :catchall_23a

    :catch_28f
    move-exception v0

    const/4 v7, 0x1

    goto :goto_23e

    :catch_292
    move-exception v0

    const/4 v7, 0x1

    goto :goto_242

    :goto_295
    :try_start_295
    invoke-virtual {v2, v3, v0}, Landroidx/profileinstaller/b;->b(ILjava/io/Serializable;)V
    :try_end_298
    .catchall {:try_start_295 .. :try_end_298} :catchall_23a

    :goto_298
    iput-object v12, v2, Landroidx/profileinstaller/b;->h:[B

    iput-object v12, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;

    goto :goto_2a1

    :goto_29d
    :try_start_29d
    invoke-virtual {v2, v3, v0}, Landroidx/profileinstaller/b;->b(ILjava/io/Serializable;)V
    :try_end_2a0
    .catchall {:try_start_29d .. :try_end_2a0} :catchall_23a

    goto :goto_298

    :goto_2a1
    const/4 v6, 0x0

    :goto_2a2
    if-eqz v6, :cond_2a7

    invoke-static {v10, v11}, Landroidx/profileinstaller/c;->a(Landroid/content/pm/PackageInfo;Ljava/io/File;)V

    :cond_2a7
    move v8, v6

    goto :goto_2b8

    :goto_2a9
    iput-object v12, v2, Landroidx/profileinstaller/b;->h:[B

    iput-object v12, v2, Landroidx/profileinstaller/b;->g:[Lt1/b;

    throw v0

    :cond_2ae
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_2b4
    invoke-virtual {v2, v13, v12}, Landroidx/profileinstaller/b;->b(ILjava/io/Serializable;)V

    :goto_2b7
    const/4 v8, 0x0

    :goto_2b8
    if-eqz v8, :cond_2be

    if-eqz p3, :cond_2be

    const/4 v9, 0x1

    goto :goto_2bf

    :cond_2be
    const/4 v9, 0x0

    :goto_2bf
    invoke-static {v1, v9}, Landroidx/profileinstaller/d;->c(Landroid/content/Context;Z)V

    :goto_2c2
    return-void

    :catch_2c3
    move-exception v0

    const/4 v3, 0x7

    invoke-interface {v5, v3, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    const/4 v8, 0x0

    invoke-static {v1, v8}, Landroidx/profileinstaller/d;->c(Landroid/content/Context;Z)V

    return-void
.end method

###### Class androidx.profileinstaller.c.a (androidx.profileinstaller.c$a)
.class public final Landroidx/profileinstaller/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/profileinstaller/c$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(ILjava/lang/Object;)V
    .registers 3

    return-void
.end method

###### Class androidx.profileinstaller.c.b (androidx.profileinstaller.c$b)
.class public final Landroidx/profileinstaller/c$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/profileinstaller/c$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(ILjava/lang/Object;)V
    .registers 5

    packed-switch p1, :pswitch_data_36

    :pswitch_3
    const-string v0, ""

    goto :goto_23

    :pswitch_6
    const-string v0, "RESULT_DELETE_SKIP_FILE_SUCCESS"

    goto :goto_23

    :pswitch_9
    const-string v0, "RESULT_INSTALL_SKIP_FILE_SUCCESS"

    goto :goto_23

    :pswitch_c
    const-string v0, "RESULT_PARSE_EXCEPTION"

    goto :goto_23

    :pswitch_f
    const-string v0, "RESULT_IO_EXCEPTION"

    goto :goto_23

    :pswitch_12
    const-string v0, "RESULT_BASELINE_PROFILE_NOT_FOUND"

    goto :goto_23

    :pswitch_15
    const-string v0, "RESULT_DESIRED_FORMAT_UNSUPPORTED"

    goto :goto_23

    :pswitch_18
    const-string v0, "RESULT_NOT_WRITABLE"

    goto :goto_23

    :pswitch_1b
    const-string v0, "RESULT_UNSUPPORTED_ART_VERSION"

    goto :goto_23

    :pswitch_1e
    const-string v0, "RESULT_ALREADY_INSTALLED"

    goto :goto_23

    :pswitch_21
    const-string v0, "RESULT_INSTALL_SUCCESS"

    :goto_23
    const/4 v1, 0x6

    if-eq p1, v1, :cond_2e

    const/4 v1, 0x7

    if-eq p1, v1, :cond_2e

    const/16 v1, 0x8

    if-eq p1, v1, :cond_2e

    return-void

    :cond_2e
    const-string p1, "ProfileInstaller"

    check-cast p2, Ljava/lang/Throwable;

    invoke-static {p1, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :pswitch_data_36
    .packed-switch 0x1
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_3
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

###### Class androidx.profileinstaller.c.InterfaceC0036c (androidx.profileinstaller.c$c)
.class public interface abstract Landroidx/profileinstaller/c$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a(ILjava/lang/Object;)V
.end method
