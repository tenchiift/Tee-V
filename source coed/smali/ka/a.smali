###### Class ka.a (ka.a)
.class public final Lka/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Landroid/net/Uri;

.field public static final b:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "content://com.huawei.hwid"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lka/a;->a:Landroid/net/Uri;

    const-string v0, "B92825C2BD5D6D6D1E7F39EECD17843B7D9016F611136B75441BC6F4D3F00F05"

    const-string v1, "E49D5C2C0E11B3B1B96CA56C6DE2A14EC7DAB5CCC3B5F300D03E5B4DBA44F539"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lka/a;->b:[Ljava/lang/String;

    return-void
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const-string v2, "aegis"

    if-lt v0, v1, :cond_1f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-static {v0, p0, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-static {v0, p0, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b([B)Ljava/lang/String;
    .registers 7

    if-eqz p0, :cond_2e

    array-length v0, p0

    if-nez v0, :cond_6

    goto :goto_2e

    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_29

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_23

    const/16 v4, 0x30

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_23
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2e
    :goto_2e
    const-string p0, ""

    return-object p0
.end method

.method public static c(Ljava/io/ByteArrayInputStream;Landroid/content/Context;)V
    .registers 8

    invoke-static {p1}, Lka/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const-string v1, "BksUtil"

    if-nez v0, :cond_3b

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_3b

    :cond_18
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2f

    const-string v0, "SecurityComp10105308: "

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "The directory  has already exists"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3b

    :cond_2f
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_36

    goto :goto_3b

    :cond_36
    const-string v0, "create directory  failed"

    invoke-static {v1, v0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3b
    :goto_3b
    new-instance v0, Ljava/io/File;

    const-string v2, "hmsrootcas.bks"

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_4b

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_4b
    const/4 p1, 0x0

    :try_start_4c
    const-string v2, "write output stream "

    invoke-static {v1, v2}, Lcc/f;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_56} :catch_6e
    .catchall {:try_start_4c .. :try_end_56} :catchall_77

    const/16 p1, 0x800

    :try_start_58
    new-array v0, p1, [B

    :goto_5a
    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3, p1}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_69

    invoke-virtual {v2, v0, v3, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_65} :catch_6d
    .catchall {:try_start_58 .. :try_end_65} :catchall_66

    goto :goto_5a

    :catchall_66
    move-exception p0

    move-object p1, v2

    goto :goto_78

    :cond_69
    invoke-static {v2}, Lk7/c;->g(Ljava/io/Closeable;)V

    return-void

    :catch_6d
    move-object p1, v2

    :catch_6e
    :try_start_6e
    const-string p0, " IOException"

    invoke-static {v1, p0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_73
    .catchall {:try_start_6e .. :try_end_73} :catchall_77

    invoke-static {p1}, Lk7/c;->g(Ljava/io/Closeable;)V

    return-void

    :catchall_77
    move-exception p0

    :goto_78
    invoke-static {p1}, Lk7/c;->g(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static d(Landroid/content/Context;Ljava/lang/String;)[B
    .registers 5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "BksUtil"

    const/4 v2, 0x0

    if-eqz v0, :cond_11

    const-string p0, "packageName is null or context is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-array p0, v2, [B

    return-object p0

    :cond_11
    :try_start_11
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-eqz p0, :cond_57

    const/16 v0, 0x40

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_57

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    aget-object p0, p0, v2

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0
    :try_end_27
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_11 .. :try_end_27} :catch_2a
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_27} :catch_28

    return-object p0

    :catch_28
    move-exception p0

    goto :goto_2c

    :catch_2a
    move-exception p0

    goto :goto_42

    :goto_2c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "get pm exception : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_57

    :goto_42
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "PackageManager.NameNotFoundException : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_57
    :goto_57
    new-array p0, v2, [B

    return-object p0
.end method

.method public static e([B)Ljava/lang/String;
    .registers 3

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    :try_start_5
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lka/a;->b([B)Ljava/lang/String;

    move-result-object p0
    :try_end_16
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_16} :catch_17

    return-object p0

    :catch_17
    const-string p0, "BksUtil"

    const-string v1, "inputstraem exception"

    invoke-static {p0, v1}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static f(Ljava/lang/String;)Z
    .registers 11

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hms version code is : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "BksUtil"

    invoke-static {v2, v0}, Lcc/f;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const-string v3, "4.0.2.300"

    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, p0

    array-length v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v6, 0x0

    :goto_2e
    const/4 v7, 0x1

    if-ge v6, v5, :cond_69

    if-ge v6, v3, :cond_3c

    :try_start_33
    aget-object v8, p0, v6

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    goto :goto_3d

    :catch_3a
    move-exception p0

    goto :goto_46

    :cond_3c
    const/4 v8, 0x0

    :goto_3d
    if-ge v6, v4, :cond_5f

    aget-object v9, v0, v6

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_45} :catch_3a

    goto :goto_60

    :goto_46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, " exception : "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-lt v6, v4, :cond_5e

    const/4 v1, 0x1

    :cond_5e
    return v1

    :cond_5f
    const/4 v9, 0x0

    :goto_60
    if-ge v8, v9, :cond_63

    return v1

    :cond_63
    if-le v8, v9, :cond_66

    return v7

    :cond_66
    add-int/lit8 v6, v6, 0x1

    goto :goto_2e

    :cond_69
    return v7
.end method

.method public static g([B)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    if-eqz p0, :cond_2f

    array-length v1, p0

    if-nez v1, :cond_8

    goto :goto_2f

    :cond_8
    :try_start_8
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    invoke-static {p0}, Lka/a;->b([B)Ljava/lang/String;

    move-result-object p0
    :try_end_16
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_8 .. :try_end_16} :catch_17

    return-object p0

    :catch_17
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NoSuchAlgorithmException"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "BksUtil"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    :goto_2f
    return-object v0
.end method

.method public static h(Landroid/content/Context;)Z
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lka/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v1, "hmsrootcas.bks"

    invoke-static {v0, p0, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method public static declared-synchronized i(Landroid/content/Context;)Ljava/io/FileInputStream;
    .registers 10

    const-string v0, "hms version code is too low : "

    const-class v1, Lka/a;

    monitor-enter v1

    :try_start_5
    const-string v2, "BksUtil"

    const-string v3, "get bks from tss begin"

    invoke-static {v2, v3}, Lcc/f;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_18

    sget-object v2, Ld7/j;->d:Landroid/content/Context;

    if-nez v2, :cond_18

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Ld7/j;->d:Landroid/content/Context;

    :cond_18
    sget-object p0, Ld7/j;->d:Landroid/content/Context;

    const/4 v2, 0x0

    if-nez p0, :cond_29

    const-string p0, "BksUtil"

    const-string v0, "context is null"

    invoke-static {p0, v0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_26

    monitor-exit v1

    return-object v2

    :catchall_26
    move-exception p0

    goto/16 :goto_13a

    :cond_29
    :try_start_29
    const-string v3, "com.huawei.hwid"

    invoke-static {v3}, Lka/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lka/a;->f(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5a

    const-string v3, "com.huawei.hms"

    invoke-static {v3}, Lka/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lka/a;->f(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5a

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "com.huawei.hwid"

    invoke-static {v0}, Lka/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "BksUtil"

    invoke-static {v0, p0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_58
    .catchall {:try_start_29 .. :try_end_58} :catchall_26

    monitor-exit v1

    return-object v2

    :cond_5a
    :try_start_5a
    const-string v0, "com.huawei.hwid"

    invoke-static {p0, v0}, Lka/a;->d(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    sget-object v3, Lka/a;->b:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_65
    if-ge v6, v4, :cond_77

    aget-object v7, v3, v6

    invoke-static {v0}, Lka/a;->g([B)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_74

    goto :goto_92

    :cond_74
    add-int/lit8 v6, v6, 0x1

    goto :goto_65

    :cond_77
    const-string v0, "com.huawei.hms"

    invoke-static {p0, v0}, Lka/a;->d(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lka/a;->g([B)Ljava/lang/String;

    move-result-object v0

    const-string v3, "E49D5C2C0E11B3B1B96CA56C6DE2A14EC7DAB5CCC3B5F300D03E5B4DBA44F539"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_92

    const-string p0, "BksUtil"

    const-string v0, "hms sign error"

    invoke-static {p0, v0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_90
    .catchall {:try_start_5a .. :try_end_90} :catchall_26

    monitor-exit v1

    return-object v2

    :cond_92
    :goto_92
    :try_start_92
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_97
    .catchall {:try_start_92 .. :try_end_97} :catchall_26

    :try_start_97
    sget-object v3, Lka/a;->a:Landroid/net/Uri;

    const-string v4, "files/hmsrootcas.bks"

    invoke-static {v3, v4}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_a7} :catch_118
    .catchall {:try_start_97 .. :try_end_a7} :catchall_115

    const/16 v4, 0x400

    :try_start_a9
    new-array v4, v4, [B

    :goto_ab
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-le v6, v7, :cond_b6

    invoke-virtual {v0, v4, v5, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_ab

    :cond_b6
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_c2} :catch_119
    .catchall {:try_start_a9 .. :try_end_c2} :catchall_12f

    :try_start_c2
    const-string v2, "bks_hash"

    const-string v5, ""

    invoke-static {p0}, Lka/d;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6, v2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    invoke-static {v5}, Lka/a;->e([B)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lka/a;->h(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_ee

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e3

    goto :goto_ee

    :cond_e3
    const-string v2, "BksUtil"

    const-string v5, "bks not update"

    invoke-static {v2, v5}, Lcc/f;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_109

    :catchall_eb
    move-exception p0

    move-object v2, v4

    goto :goto_130

    :cond_ee
    :goto_ee
    const-string v2, "BksUtil"

    const-string v6, "update bks and sp"

    invoke-static {v2, v6}, Lcc/f;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v4, p0}, Lka/a;->c(Ljava/io/ByteArrayInputStream;Landroid/content/Context;)V

    const-string v2, "bks_hash"

    invoke-static {p0}, Lka/d;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_109
    .catch Ljava/lang/Exception; {:try_start_c2 .. :try_end_109} :catch_113
    .catchall {:try_start_c2 .. :try_end_109} :catchall_eb

    :goto_109
    :try_start_109
    invoke-static {v3}, Lk7/c;->g(Ljava/io/Closeable;)V

    invoke-static {v0}, Lk7/c;->g(Ljava/io/Closeable;)V

    invoke-static {v4}, Lk7/c;->g(Ljava/io/Closeable;)V
    :try_end_112
    .catchall {:try_start_109 .. :try_end_112} :catchall_26

    goto :goto_129

    :catch_113
    move-object v2, v4

    goto :goto_119

    :catchall_115
    move-exception p0

    move-object v3, v2

    goto :goto_130

    :catch_118
    move-object v3, v2

    :catch_119
    :goto_119
    :try_start_119
    const-string v4, "BksUtil"

    const-string v5, "Get bks from HMS_VERSION_CODE exception : No content provider"

    invoke-static {v4, v5}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_120
    .catchall {:try_start_119 .. :try_end_120} :catchall_12f

    :try_start_120
    invoke-static {v3}, Lk7/c;->g(Ljava/io/Closeable;)V

    invoke-static {v0}, Lk7/c;->g(Ljava/io/Closeable;)V

    invoke-static {v2}, Lk7/c;->g(Ljava/io/Closeable;)V

    :goto_129
    invoke-static {p0}, Lka/a;->j(Landroid/content/Context;)Ljava/io/FileInputStream;

    move-result-object p0
    :try_end_12d
    .catchall {:try_start_120 .. :try_end_12d} :catchall_26

    monitor-exit v1

    return-object p0

    :catchall_12f
    move-exception p0

    :goto_130
    :try_start_130
    invoke-static {v3}, Lk7/c;->g(Ljava/io/Closeable;)V

    invoke-static {v0}, Lk7/c;->g(Ljava/io/Closeable;)V

    invoke-static {v2}, Lk7/c;->g(Ljava/io/Closeable;)V

    throw p0

    :goto_13a
    monitor-exit v1
    :try_end_13b
    .catchall {:try_start_130 .. :try_end_13b} :catchall_26

    throw p0
.end method

.method public static j(Landroid/content/Context;)Ljava/io/FileInputStream;
    .registers 4

    invoke-static {p0}, Lka/a;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_32

    const-string v0, "getFilesBksIS "

    const-string v1, "BksUtil"

    invoke-static {v1, v0}, Lcc/f;->c(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_d
    new-instance v0, Ljava/io/FileInputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lka/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "hmsrootcas.bks"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_2c
    .catch Ljava/io/FileNotFoundException; {:try_start_d .. :try_end_2c} :catch_2d

    return-object v0

    :catch_2d
    const-string p0, "FileNotFoundExceptio: "

    invoke-static {v1, p0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_32
    const/4 p0, 0x0

    return-object p0
.end method
