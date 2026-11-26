###### Class com.huawei.openalliance.ad.ppskit.utils.dv (com.huawei.openalliance.ad.ppskit.utils.dv)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/dv;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "ZipUtil"

.field private static final b:I = 0x1f400000

.field private static final c:I = 0x64

.field private static final d:I = 0x1000

.field private static final e:Ljava/lang/String; = "../"

.field private static final f:Ljava/lang/String; = "..\\"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "close zipFile IOException "

    const-string v1, "ZipUtil"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    const-string v4, "UTF-8"

    if-lt v2, v3, :cond_4c

    const/4 v2, 0x0

    :try_start_d
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_12} :catch_37
    .catchall {:try_start_d .. :try_end_12} :catchall_35

    :try_start_12
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    :goto_16
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1a} :catch_2b
    .catchall {:try_start_12 .. :try_end_1a} :catchall_20

    if-eqz v2, :cond_2d

    :try_start_1c
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1f} :catch_23
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_16

    :catchall_20
    move-exception p0

    move-object v2, v3

    goto :goto_42

    :catch_23
    :try_start_23
    const-string p0, "zipFile format exception"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "GBK"
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_2a} :catch_2b
    .catchall {:try_start_23 .. :try_end_2a} :catchall_20

    goto :goto_2d

    :catch_2b
    move-object v2, v3

    goto :goto_37

    :cond_2d
    :goto_2d
    :try_start_2d
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_30} :catch_31

    goto :goto_4c

    :catch_31
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4c

    :catchall_35
    move-exception p0

    goto :goto_42

    :catch_37
    :goto_37
    :try_start_37
    const-string p0, "zipFile create exception"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3c
    .catchall {:try_start_37 .. :try_end_3c} :catchall_35

    if-eqz v2, :cond_4c

    :try_start_3e
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_41} :catch_31

    goto :goto_4c

    :goto_42
    if-eqz v2, :cond_4b

    :try_start_44
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_48

    goto :goto_4b

    :catch_48
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4b
    :goto_4b
    throw p0

    :cond_4c
    :goto_4c
    return-object v4
.end method

.method private static a(Ljava/io/File;)V
    .registers 5

    if-nez p0, :cond_3

    goto :goto_30

    :cond_3
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->b(Ljava/io/File;)V

    return-void

    :cond_d
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2d

    array-length v1, v0

    if-nez v1, :cond_1d

    goto :goto_2d

    :cond_1d
    array-length v1, v0

    const/4 v2, 0x0

    :goto_1f
    if-ge v2, v1, :cond_29

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_29
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->b(Ljava/io/File;)V

    return-void

    :cond_2d
    :goto_2d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->b(Ljava/io/File;)V

    :cond_30
    :goto_30
    return-void
.end method

.method private static a(Ljava/io/FileInputStream;Ljava/io/BufferedOutputStream;Ljava/util/zip/ZipInputStream;Ljava/io/FileOutputStream;)V
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-void
.end method

.method private static a(Ljava/lang/String;II)Z
    .registers 15

    const-string v0, "close zipFile IOException "

    const-string v1, "ZipUtil"

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_6
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x18

    if-lt v5, v6, :cond_21

    new-instance v5, Ljava/util/zip/ZipFile;

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/i;->a(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/util/zip/ZipFile;

    move-result-object p0

    move-object v2, p0

    goto :goto_27

    :catchall_1c
    move-exception p0

    goto/16 :goto_8b

    :catch_1f
    move-exception p0

    goto :goto_6b

    :cond_21
    new-instance v4, Ljava/util/zip/ZipFile;

    invoke-direct {v4, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    move-object v2, v4

    :goto_27
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    :cond_2e
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_62

    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v9

    add-long/2addr v4, v9

    add-int/2addr v6, v8

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->b(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5c

    if-ge v6, p2, :cond_5c

    int-to-long v8, p1

    cmp-long v10, v4, v8

    if-gtz v10, :cond_5c

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v7

    const-wide/16 v9, -0x1

    cmp-long v11, v7, v9

    if-nez v11, :cond_2e

    :cond_5c
    const-string p0, "File name is invalid or too many files or too big"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_61} :catch_1f
    .catchall {:try_start_6 .. :try_end_61} :catchall_1c

    goto :goto_63

    :cond_62
    const/4 v3, 0x1

    :goto_63
    :try_start_63
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_66} :catch_67

    goto :goto_8a

    :catch_67
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8a

    :goto_6b
    :try_start_6b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "not a valid zip file, IOException : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_87
    .catchall {:try_start_6b .. :try_end_87} :catchall_1c

    if-eqz v2, :cond_8a

    goto :goto_63

    :cond_8a
    :goto_8a
    return v3

    :goto_8b
    if-eqz v2, :cond_94

    :try_start_8d
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_8d .. :try_end_90} :catch_91

    goto :goto_94

    :catch_91
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_94
    :goto_94
    throw p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;II)Z
    .registers 7

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "ZipUtil"

    if-nez v0, :cond_38

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_38

    :cond_10
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_32

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1d

    goto :goto_32

    :cond_1d
    invoke-static {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/lang/String;II)Z

    move-result p0

    if-eqz p0, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    const-string p0, "zip file contains valid chars or too many files"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/jb;

    const-string p1, "unsecure zipfile!"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_32
    :goto_32
    const-string p0, "target directory is not valid"

    :goto_34
    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_38
    :goto_38
    const-string p0, "zip file is not valid"

    goto :goto_34
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;IIZ)Z
    .registers 19

    const-string v1, "ZipUtil"

    invoke-static/range {p0 .. p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/lang/String;Ljava/lang/String;II)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_a

    return v3

    :cond_a
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-le v4, v5, :cond_2a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v4, v2

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_2b

    :cond_2a
    move-object v0, p1

    :goto_2b
    const/16 v2, 0x1000

    new-array v4, v2, [B

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    :try_start_35
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_3a} :catch_12e
    .catchall {:try_start_35 .. :try_end_3a} :catchall_128

    :try_start_3a
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x18

    if-lt v8, v9, :cond_67

    new-instance v8, Ljava/util/zip/ZipInputStream;

    new-instance v8, Ljava/io/BufferedInputStream;

    invoke-direct {v8, v7}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p0

    invoke-static {v8, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/c;->a(Ljava/io/BufferedInputStream;Ljava/nio/charset/Charset;)Ljava/util/zip/ZipInputStream;

    move-result-object p0

    :goto_53
    move-object v8, v6

    move-object v6, p0

    move-object p0, v8

    goto :goto_72

    :catchall_57
    move-exception v0

    move-object p0, v0

    move-object v2, v6

    move-object v8, v2

    move-object v9, v8

    :goto_5c
    move-object v6, v7

    goto/16 :goto_15b

    :catch_5f
    move-exception v0

    move-object p0, v0

    move-object v2, v6

    move-object v8, v2

    move-object v9, v8

    :goto_64
    move-object v6, v7

    goto/16 :goto_133

    :cond_67
    new-instance p0, Ljava/util/zip/ZipInputStream;

    new-instance v8, Ljava/io/BufferedInputStream;

    invoke-direct {v8, v7}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v8}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_71
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_71} :catch_5f
    .catchall {:try_start_3a .. :try_end_71} :catchall_57

    goto :goto_53

    :goto_72
    :try_start_72
    invoke-virtual {v6}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v9

    if-eqz v9, :cond_11c

    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->b(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_9a

    const-string v0, "File name is invalid"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    goto/16 :goto_11d

    :catchall_8a
    move-exception v0

    move-object v2, v6

    move-object v6, v7

    move-object v9, v8

    move-object v8, p0

    :goto_8f
    move-object p0, v0

    goto/16 :goto_15b

    :catch_92
    move-exception v0

    move-object v2, v6

    move-object v6, v7

    move-object v9, v8

    move-object v8, p0

    move-object p0, v0

    goto/16 :goto_133

    :cond_9a
    new-instance v11, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v13, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v11, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz p4, :cond_be

    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_be

    invoke-static {v11}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/io/File;)V

    :cond_be
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_cd

    invoke-static {v11}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->c(Ljava/io/File;)V

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v12, p2

    goto :goto_111

    :cond_cd
    invoke-virtual {v11}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    if-eqz v9, :cond_dc

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v10

    if-nez v10, :cond_dc

    invoke-static {v9}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->c(Ljava/io/File;)V

    :cond_dc
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_e1
    .catch Ljava/io/IOException; {:try_start_72 .. :try_end_e1} :catch_92
    .catchall {:try_start_72 .. :try_end_e1} :catchall_8a

    :try_start_e1
    new-instance v8, Ljava/io/BufferedOutputStream;

    invoke-direct {v8, v9}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_e6
    .catch Ljava/io/IOException; {:try_start_e1 .. :try_end_e6} :catch_119
    .catchall {:try_start_e1 .. :try_end_e6} :catchall_116

    const/4 p0, 0x0

    :goto_e7
    add-int/lit16 v10, p0, 0x1000

    move/from16 v12, p2

    if-gt v10, v12, :cond_103

    :try_start_ed
    invoke-virtual {v6, v4, v3, v2}, Ljava/util/zip/ZipInputStream;->read([BII)I

    move-result v10

    const/4 v13, -0x1

    if-eq v10, v13, :cond_103

    invoke-virtual {v8, v4, v3, v10}, Ljava/io/BufferedOutputStream;->write([BII)V

    add-int/2addr p0, v10

    goto :goto_e7

    :catchall_f9
    move-exception v0

    :goto_fa
    move-object p0, v0

    move-object v2, v6

    goto/16 :goto_5c

    :catch_fe
    move-exception v0

    :goto_ff
    move-object p0, v0

    move-object v2, v6

    goto/16 :goto_64

    :cond_103
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->flush()V

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v9}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V
    :try_end_10f
    .catch Ljava/io/IOException; {:try_start_ed .. :try_end_10f} :catch_fe
    .catchall {:try_start_ed .. :try_end_10f} :catchall_f9

    move-object p0, v8

    move-object v8, v9

    :goto_111
    :try_start_111
    invoke-virtual {v6}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    goto/16 :goto_72

    :catchall_116
    move-exception v0

    move-object v8, p0

    goto :goto_fa

    :catch_119
    move-exception v0

    move-object v8, p0

    goto :goto_ff

    :cond_11c
    const/4 v0, 0x1

    :goto_11d
    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v7}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V
    :try_end_123
    .catch Ljava/io/IOException; {:try_start_111 .. :try_end_123} :catch_92
    .catchall {:try_start_111 .. :try_end_123} :catchall_8a

    invoke-static {v7, p0, v6, v8}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/io/FileInputStream;Ljava/io/BufferedOutputStream;Ljava/util/zip/ZipInputStream;Ljava/io/FileOutputStream;)V

    move v3, v0

    goto :goto_152

    :catchall_128
    move-exception v0

    move-object p0, v0

    move-object v2, v6

    move-object v8, v2

    move-object v9, v8

    goto :goto_15b

    :catch_12e
    move-exception v0

    move-object p0, v0

    move-object v2, v6

    move-object v8, v2

    move-object v9, v8

    :goto_133
    :try_start_133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unzip IOException : "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_14f
    .catchall {:try_start_133 .. :try_end_14f} :catchall_158

    invoke-static {v6, v8, v2, v9}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/io/FileInputStream;Ljava/io/BufferedOutputStream;Ljava/util/zip/ZipInputStream;Ljava/io/FileOutputStream;)V

    :goto_152
    if-nez v3, :cond_157

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/util/List;)Z

    :cond_157
    return v3

    :catchall_158
    move-exception v0

    goto/16 :goto_8f

    :goto_15b
    invoke-static {v6, v8, v2, v9}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/io/FileInputStream;Ljava/io/BufferedOutputStream;Ljava/util/zip/ZipInputStream;Ljava/io/FileOutputStream;)V

    throw p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    const/high16 v0, 0x1f400000

    const/16 v1, 0x64

    invoke-static {p0, p1, v0, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/lang/String;Ljava/lang/String;IIZ)Z

    move-result p0

    return p0
.end method

.method private static a(Ljava/util/List;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)Z"
        }
    .end annotation

    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/io/File;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_16

    goto :goto_4

    :cond_14
    const/4 p0, 0x1

    return p0

    :catch_16
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "unzip fail delete file failed"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "ZipUtil"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static b(Ljava/io/File;)V
    .registers 2

    if-nez p0, :cond_3

    goto :goto_10

    :cond_3
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_10

    const-string p0, "ZipUtil"

    const-string v0, "delete file error"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_10
    return-void
.end method

.method private static b(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "../"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "..\\"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, ".."

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "./"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, ".\\.\\"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "%00"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_33

    :cond_31
    const/4 p0, 0x0

    return p0

    :cond_33
    :goto_33
    const/4 p0, 0x1

    return p0
.end method

.method private static c(Ljava/io/File;)V
    .registers 2

    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_16

    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-nez p0, :cond_16

    const-string p0, "ZipUtil"

    const-string v0, "mkdirs error , files exists or IOException."

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_16
    :goto_16
    return-void
.end method
