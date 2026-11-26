###### Class com.huawei.hms.ads.ew (com.huawei.hms.ads.ew)
.class public final Lcom/huawei/hms/ads/ew;
.super Lcom/huawei/hms/ads/ev;


# static fields
.field private static final I:J = 0x400000L

.field private static final V:Ljava/lang/String; = "FileLogNode"


# instance fields
.field private Z:Ljava/io/File;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/ev;-><init>()V

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/fc;
    .registers 2

    new-instance v0, Lcom/huawei/hms/ads/fa;

    new-instance v1, Lcom/huawei/hms/ads/ew;

    invoke-direct {v1}, Lcom/huawei/hms/ads/ew;-><init>()V

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/fa;-><init>(Lcom/huawei/hms/ads/fc;)V

    return-object v0
.end method

.method private static Code(Ljava/io/Closeable;)V
    .registers 2

    if-eqz p0, :cond_d

    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_6

    return-void

    :catch_6
    const-string p0, "FileLogNode"

    const-string v0, "Exception when closing the closeable."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method private Code(Ljava/lang/String;)V
    .registers 3

    if-nez p1, :cond_3

    goto :goto_21

    :cond_3
    iget-object v0, p0, Lcom/huawei/hms/ads/ew;->Z:Ljava/io/File;

    if-eqz v0, :cond_21

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ew;->V(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ew;->I(Ljava/lang/String;)V

    :cond_21
    :goto_21
    return-void
.end method

.method private I(Ljava/lang/String;)V
    .registers 9

    const-string v0, "Exception when writing the log file."

    const-string v1, "FileLogNode"

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v4, p0, Lcom/huawei/hms/ads/ew;->Z:Ljava/io/File;

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_d
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_d} :catch_40
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_d} :catch_3d
    .catchall {:try_start_5 .. :try_end_d} :catchall_39

    :try_start_d
    new-instance v4, Ljava/io/BufferedOutputStream;

    invoke-direct {v4, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_12
    .catch Ljava/io/FileNotFoundException; {:try_start_d .. :try_end_12} :catch_37
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_12} :catch_35
    .catchall {:try_start_d .. :try_end_12} :catchall_32

    :try_start_12
    new-instance v5, Ljava/io/OutputStreamWriter;

    const-string v6, "UTF-8"

    invoke-direct {v5, v4, v6}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_19
    .catch Ljava/io/FileNotFoundException; {:try_start_12 .. :try_end_19} :catch_42
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_19} :catch_42
    .catchall {:try_start_12 .. :try_end_19} :catchall_30

    :try_start_19
    invoke-virtual {v5, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/OutputStreamWriter;->flush()V
    :try_end_1f
    .catch Ljava/io/FileNotFoundException; {:try_start_19 .. :try_end_1f} :catch_2e
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1f} :catch_2c
    .catchall {:try_start_19 .. :try_end_1f} :catchall_29

    invoke-static {v5}, Lcom/huawei/hms/ads/ew;->Code(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/hms/ads/ew;->Code(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/hms/ads/ew;->Code(Ljava/io/Closeable;)V

    return-void

    :catchall_29
    move-exception p1

    move-object v2, v5

    goto :goto_4f

    :catch_2c
    move-object v2, v5

    goto :goto_42

    :catch_2e
    move-object v2, v5

    goto :goto_42

    :catchall_30
    move-exception p1

    goto :goto_4f

    :catchall_32
    move-exception p1

    move-object v4, v2

    goto :goto_4f

    :catch_35
    move-object v4, v2

    goto :goto_42

    :catch_37
    move-object v4, v2

    goto :goto_42

    :catchall_39
    move-exception p1

    move-object v3, v2

    move-object v4, v3

    goto :goto_4f

    :catch_3d
    move-object v3, v2

    move-object v4, v3

    goto :goto_42

    :catch_40
    move-object v3, v2

    move-object v4, v3

    :catch_42
    :goto_42
    :try_start_42
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_30

    invoke-static {v2}, Lcom/huawei/hms/ads/ew;->Code(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/hms/ads/ew;->Code(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/hms/ads/ew;->Code(Ljava/io/Closeable;)V

    return-void

    :goto_4f
    invoke-static {v2}, Lcom/huawei/hms/ads/ew;->Code(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/hms/ads/ew;->Code(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/hms/ads/ew;->Code(Ljava/io/Closeable;)V

    throw p1
.end method

.method private V(Ljava/lang/String;)Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/ew;->Z:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    int-to-long v2, p1

    add-long/2addr v0, v2

    const-wide/32 v2, 0x400000

    const/4 p1, 0x1

    cmp-long v4, v0, v2

    if-lez v4, :cond_52

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/huawei/hms/ads/ew;->Z:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".bak"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    goto :goto_3c

    :cond_3b
    const/4 v1, 0x1

    :goto_3c
    const/4 v2, 0x0

    const-string v3, "FileLogNode"

    if-eqz v1, :cond_4f

    iget-object v1, p0, Lcom/huawei/hms/ads/ew;->Z:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_52

    const-string p1, "Failed to backup the log file."

    :goto_4b
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_4f
    const-string p1, "Cannot rename log file to bak."

    goto :goto_4b

    :cond_52
    return p1
.end method


# virtual methods
.method public Code(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fc;
    .registers 7

    const-string v0, ".log"

    const-string v1, "FileLogNode"

    if-eqz p2, :cond_67

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_67

    :cond_d
    iget-object v2, p0, Lcom/huawei/hms/ads/ew;->Z:Ljava/io/File;

    if-nez v2, :cond_61

    :try_start_11
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_61

    new-instance v2, Ljava/io/File;

    const-string v3, "Log"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_31

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/q;->Code(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_61

    goto :goto_31

    :catchall_2f
    move-exception p1

    goto :goto_4c

    :cond_31
    :goto_31
    new-instance v2, Ljava/io/File;

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/huawei/hms/ads/ew;->Z:Ljava/io/File;

    const/4 p1, 0x1

    invoke-virtual {v2, p1}, Ljava/io/File;->setReadable(Z)Z

    iget-object p2, p0, Lcom/huawei/hms/ads/ew;->Z:Ljava/io/File;

    invoke-virtual {p2, p1}, Ljava/io/File;->setWritable(Z)Z

    iget-object p1, p0, Lcom/huawei/hms/ads/ew;->Z:Ljava/io/File;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_4b} :catch_5e
    .catchall {:try_start_11 .. :try_end_4b} :catchall_2f

    return-object p0

    :goto_4c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "file path error. "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_5a
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_61

    :catch_5e
    const-string p1, "file path error. ioex"

    goto :goto_5a

    :cond_61
    :goto_61
    const-string p1, "the file logger has been created already."

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    :cond_67
    :goto_67
    const-string p1, "Failed to initialize the file logger, parameter error."

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public Code(Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_24

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fe;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fe;->V()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ew;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ev;->Code:Lcom/huawei/hms/ads/fc;

    if-eqz v0, :cond_24

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/fc;->Code(Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V

    :cond_24
    :goto_24
    return-void
.end method
