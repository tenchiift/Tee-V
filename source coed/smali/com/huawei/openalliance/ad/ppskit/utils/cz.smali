###### Class com.huawei.openalliance.ad.ppskit.utils.cz (com.huawei.openalliance.ad.ppskit.utils.cz)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/cz;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "cz"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/io/Serializable;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_6} :catch_36
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_6} :catch_33
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_6} :catch_30
    .catchall {:try_start_1 .. :try_end_6} :catchall_2b

    :try_start_6
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/utils/cx;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cx;-><init>(Ljava/io/InputStream;)V
    :try_end_b
    .catch Ljava/io/FileNotFoundException; {:try_start_6 .. :try_end_b} :catch_29
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6 .. :try_end_b} :catch_27
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_b} :catch_25
    .catchall {:try_start_6 .. :try_end_b} :catchall_20

    :try_start_b
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/io/Serializable;

    if-eqz v3, :cond_19

    check-cast v2, Ljava/io/Serializable;
    :try_end_15
    .catch Ljava/io/FileNotFoundException; {:try_start_b .. :try_end_15} :catch_4c
    .catch Ljava/lang/ClassNotFoundException; {:try_start_b .. :try_end_15} :catch_47
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_15} :catch_39
    .catchall {:try_start_b .. :try_end_15} :catchall_17

    move-object v0, v2

    goto :goto_19

    :catchall_17
    move-exception v0

    goto :goto_52

    :cond_19
    :goto_19
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v0

    :catchall_20
    move-exception p0

    move-object v4, v0

    move-object v0, p0

    move-object p0, v4

    goto :goto_52

    :catch_25
    move-object p0, v0

    goto :goto_39

    :catch_27
    move-object p0, v0

    goto :goto_47

    :catch_29
    move-object p0, v0

    goto :goto_4c

    :catchall_2b
    move-exception p0

    move-object v1, v0

    move-object v0, p0

    move-object p0, v1

    goto :goto_52

    :catch_30
    move-object p0, v0

    move-object v1, p0

    goto :goto_39

    :catch_33
    move-object p0, v0

    move-object v1, p0

    goto :goto_47

    :catch_36
    move-object p0, v0

    move-object v1, p0

    goto :goto_4c

    :catch_39
    :goto_39
    :try_start_39
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a:Ljava/lang/String;

    const-string v3, "read file IOException"

    :goto_3d
    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_40
    .catchall {:try_start_39 .. :try_end_40} :catchall_17

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_51

    :catch_47
    :goto_47
    :try_start_47
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a:Ljava/lang/String;

    const-string v3, "read file ClassNotFoundException"

    goto :goto_3d

    :catch_4c
    :goto_4c
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a:Ljava/lang/String;

    const-string v3, "read file FileNotFoundException"
    :try_end_50
    .catchall {:try_start_47 .. :try_end_50} :catchall_17

    goto :goto_3d

    :goto_51
    return-object v0

    :goto_52
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw v0
.end method

.method public static a(Ljava/io/Serializable;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    const/4 v0, 0x0

    :try_start_6
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_b} :catch_2b
    .catchall {:try_start_6 .. :try_end_b} :catchall_28

    :try_start_b
    new-instance v2, Ljava/io/ObjectOutputStream;

    invoke-direct {v2, v1}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_10} :catch_26
    .catchall {:try_start_b .. :try_end_10} :catchall_24

    :try_start_10
    invoke-virtual {v2, p0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/io/ObjectOutputStream;->flush()V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_1a} :catch_2d
    .catchall {:try_start_10 .. :try_end_1a} :catchall_21

    :goto_1a
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_35

    :catchall_21
    move-exception p0

    move-object v0, v2

    goto :goto_3a

    :catchall_24
    move-exception p0

    goto :goto_3a

    :catch_26
    move-object v2, v0

    goto :goto_2d

    :catchall_28
    move-exception p0

    move-object v1, v0

    goto :goto_3a

    :catch_2b
    move-object v1, v0

    move-object v2, v1

    :catch_2d
    :goto_2d
    :try_start_2d
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a:Ljava/lang/String;

    const-string v3, "fail to get sequence"

    invoke-static {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_2d .. :try_end_34} :catchall_21

    goto :goto_1a

    :goto_35
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_3a
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static a(Ljava/io/Serializable;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_29

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_29

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a:Ljava/lang/String;

    const-string v2, "writeObject, mkdir failed"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_29

    :catchall_22
    move-exception p0

    move-object p1, v0

    goto :goto_63

    :catch_25
    move-object p1, v0

    goto :goto_4c

    :catch_27
    move-object p1, v0

    goto :goto_5c

    :cond_29
    :goto_29
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_2e
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_2e} :catch_27
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_2e} :catch_25
    .catchall {:try_start_1 .. :try_end_2e} :catchall_22

    :try_start_2e
    new-instance p1, Ljava/io/ObjectOutputStream;

    invoke-direct {p1, v1}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_33
    .catch Ljava/io/FileNotFoundException; {:try_start_2e .. :try_end_33} :catch_4a
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_33} :catch_48
    .catchall {:try_start_2e .. :try_end_33} :catchall_45

    :try_start_33
    invoke-virtual {p1, p0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_36
    .catch Ljava/io/FileNotFoundException; {:try_start_33 .. :try_end_36} :catch_43
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_36} :catch_41
    .catchall {:try_start_33 .. :try_end_36} :catchall_3e

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    const/4 p0, 0x1

    return p0

    :catchall_3e
    move-exception p0

    :goto_3f
    move-object v0, v1

    goto :goto_63

    :catch_41
    :goto_41
    move-object v0, v1

    goto :goto_4c

    :catch_43
    :goto_43
    move-object v0, v1

    goto :goto_5c

    :catchall_45
    move-exception p0

    move-object p1, v0

    goto :goto_3f

    :catch_48
    move-object p1, v0

    goto :goto_41

    :catch_4a
    move-object p1, v0

    goto :goto_43

    :goto_4c
    :try_start_4c
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a:Ljava/lang/String;

    const-string v1, "write file IOException"

    :goto_50
    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_53
    .catchall {:try_start_4c .. :try_end_53} :catchall_5a

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_61

    :catchall_5a
    move-exception p0

    goto :goto_63

    :goto_5c
    :try_start_5c
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/cz;->a:Ljava/lang/String;

    const-string v1, "write file FileNotFoundException"
    :try_end_60
    .catchall {:try_start_5c .. :try_end_60} :catchall_5a

    goto :goto_50

    :goto_61
    const/4 p0, 0x0

    return p0

    :goto_63
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method
