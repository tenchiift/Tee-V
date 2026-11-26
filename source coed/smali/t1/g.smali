###### Class t1.g (t1.g)
.class public final Lt1/g;
.super Ljava/lang/Object;


# static fields
.field public static final a:[B

.field public static final b:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x4

    new-array v1, v0, [B

    fill-array-data v1, :array_10

    sput-object v1, Lt1/g;->a:[B

    new-array v0, v0, [B

    fill-array-data v0, :array_16

    sput-object v0, Lt1/g;->b:[B

    return-void

    :array_10
    .array-data 1
        0x70t
        0x72t
        0x6ft
        0x0t
    .end array-data

    :array_16
    .array-data 1
        0x70t
        0x72t
        0x6dt
        0x0t
    .end array-data
.end method

.method public static a([Lt1/b;[B)[B
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    if-ge v2, v0, :cond_30

    aget-object v4, p0, v2

    iget-object v5, v4, Lt1/b;->a:Ljava/lang/String;

    iget-object v6, v4, Lt1/b;->b:Ljava/lang/String;

    invoke-static {p1, v5, v6}, Lt1/g;->b([BLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    array-length v5, v5

    add-int/lit8 v5, v5, 0x10

    iget v6, v4, Lt1/b;->e:I

    mul-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v5

    iget v5, v4, Lt1/b;->f:I

    add-int/2addr v6, v5

    iget v4, v4, Lt1/b;->g:I

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x7

    and-int/lit8 v4, v4, -0x8

    div-int/lit8 v4, v4, 0x8

    add-int/2addr v4, v6

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_30
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    sget-object v2, Lt1/h;->c:[B

    invoke-static {p1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_53

    array-length v2, p0

    :goto_3e
    if-ge v1, v2, :cond_72

    aget-object v4, p0, v1

    iget-object v5, v4, Lt1/b;->a:Ljava/lang/String;

    iget-object v6, v4, Lt1/b;->b:Ljava/lang/String;

    invoke-static {p1, v5, v6}, Lt1/g;->b([BLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v4, v5}, Lt1/g;->k(Ljava/io/ByteArrayOutputStream;Lt1/b;Ljava/lang/String;)V

    invoke-static {v0, v4}, Lt1/g;->j(Ljava/io/ByteArrayOutputStream;Lt1/b;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3e

    :cond_53
    array-length v2, p0

    const/4 v4, 0x0

    :goto_55
    if-ge v4, v2, :cond_67

    aget-object v5, p0, v4

    iget-object v6, v5, Lt1/b;->a:Ljava/lang/String;

    iget-object v7, v5, Lt1/b;->b:Ljava/lang/String;

    invoke-static {p1, v6, v7}, Lt1/g;->b([BLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v5, v6}, Lt1/g;->k(Ljava/io/ByteArrayOutputStream;Lt1/b;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_55

    :cond_67
    array-length p1, p0

    :goto_68
    if-ge v1, p1, :cond_72

    aget-object v2, p0, v1

    invoke-static {v0, v2}, Lt1/g;->j(Ljava/io/ByteArrayOutputStream;Lt1/b;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_68

    :cond_72
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p0

    if-ne p0, v3, :cond_7d

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :cond_7d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "The bytes saved do not match expectation. actual="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " expected="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static b([BLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    sget-object v0, Lt1/h;->e:[B

    invoke-static {p0, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    sget-object v2, Lt1/h;->d:[B

    const-string v3, "!"

    const-string v4, ":"

    if-eqz v1, :cond_f

    goto :goto_15

    :cond_f
    invoke-static {p0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_17

    :goto_15
    move-object v1, v4

    goto :goto_18

    :cond_17
    move-object v1, v3

    :goto_18
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-gtz v5, :cond_34

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    invoke-virtual {p2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_29
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_80

    invoke-virtual {p2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_34
    const-string v5, "classes.dex"

    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    return-object p1

    :cond_3d
    invoke-virtual {p2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6a

    invoke-virtual {p2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4a

    goto :goto_6a

    :cond_4a
    const-string v1, ".apk"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_53

    goto :goto_80

    :cond_53
    invoke-static {p1}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_5e

    goto :goto_64

    :cond_5e
    invoke-static {p0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_65

    :goto_64
    move-object v3, v4

    :cond_65
    invoke-static {p1, v3, p2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6a
    :goto_6a
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_75

    invoke-virtual {p2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_75
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_80

    invoke-virtual {p2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_80
    :goto_80
    return-object p2
.end method

.method public static c(Ljava/io/ByteArrayInputStream;I)[I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-array v0, p1, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    if-ge v1, p1, :cond_12

    const/4 v3, 0x2

    invoke-static {p0, v3}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v3

    long-to-int v4, v3

    add-int/2addr v2, v4

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_12
    return-object v0
.end method

.method public static d(Ljava/io/FileInputStream;[B[B[Lt1/b;)[Lt1/b;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lt1/h;->f:[B

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    const-string v2, "Unsupported meta version"

    const-string v3, "Content found after the end of file"

    const/4 v4, 0x4

    if-eqz v1, :cond_60

    sget-object v1, Lt1/h;->a:[B

    invoke-static {v1, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-nez p2, :cond_58

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_52

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide p1

    long-to-int p2, p1

    invoke-static {p0, v4}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v0

    invoke-static {p0, v4}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v4

    long-to-int p1, v4

    long-to-int v1, v0

    invoke-static {p0, p1, v1}, Lt1/c;->c(Ljava/io/FileInputStream;II)[B

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    if-gtz p0, :cond_4c

    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-direct {p0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    :try_start_3a
    invoke-static {p0, p2, p3}, Lt1/g;->e(Ljava/io/ByteArrayInputStream;I[Lt1/b;)[Lt1/b;

    move-result-object p1
    :try_end_3e
    .catchall {:try_start_3a .. :try_end_3e} :catchall_42

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object p1

    :catchall_42
    move-exception p1

    :try_start_43
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_47

    goto :goto_4b

    :catchall_47
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4b
    throw p1

    :cond_4c
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_52
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_58
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Requires new Baseline Profile Metadata. Please rebuild the APK with Android Gradle Plugin 7.2 Canary 7 or higher"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_60
    sget-object v0, Lt1/h;->g:[B

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_9f

    const/4 p1, 0x2

    invoke-static {p0, p1}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v0

    long-to-int p1, v0

    invoke-static {p0, v4}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v0

    invoke-static {p0, v4}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v4

    long-to-int v2, v4

    long-to-int v1, v0

    invoke-static {p0, v2, v1}, Lt1/c;->c(Ljava/io/FileInputStream;II)[B

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    if-gtz p0, :cond_99

    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-direct {p0, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    :try_start_87
    invoke-static {p0, p2, p1, p3}, Lt1/g;->f(Ljava/io/ByteArrayInputStream;[BI[Lt1/b;)[Lt1/b;

    move-result-object p1
    :try_end_8b
    .catchall {:try_start_87 .. :try_end_8b} :catchall_8f

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object p1

    :catchall_8f
    move-exception p1

    :try_start_90
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    goto :goto_98

    :catchall_94
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_98
    throw p1

    :cond_99
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9f
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static e(Ljava/io/ByteArrayInputStream;I[Lt1/b;)[Lt1/b;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    new-array p0, v1, [Lt1/b;

    return-object p0

    :cond_a
    array-length v0, p2

    if-ne p1, v0, :cond_55

    new-array v0, p1, [Ljava/lang/String;

    new-array v2, p1, [I

    const/4 v3, 0x0

    :goto_12
    if-ge v3, p1, :cond_31

    const/4 v4, 0x2

    invoke-static {p0, v4}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v5

    long-to-int v6, v5

    invoke-static {p0, v4}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v4

    long-to-int v5, v4

    aput v5, v2, v3

    new-instance v4, Ljava/lang/String;

    invoke-static {p0, v6}, Lt1/c;->b(Ljava/io/InputStream;I)[B

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    aput-object v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_31
    :goto_31
    if-ge v1, p1, :cond_54

    aget-object v3, p2, v1

    iget-object v4, v3, Lt1/b;->b:Ljava/lang/String;

    aget-object v5, v0, v1

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4c

    aget v4, v2, v1

    iput v4, v3, Lt1/b;->e:I

    invoke-static {p0, v4}, Lt1/g;->c(Ljava/io/ByteArrayInputStream;I)[I

    move-result-object v4

    iput-object v4, v3, Lt1/b;->h:[I

    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    :cond_4c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Order of dexfiles in metadata did not match baseline"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_54
    return-object p2

    :cond_55
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Mismatched number of dex files found in metadata"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static f(Ljava/io/ByteArrayInputStream;[BI[Lt1/b;)[Lt1/b;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    new-array p0, v1, [Lt1/b;

    return-object p0

    :cond_a
    array-length v0, p3

    if-ne p2, v0, :cond_83

    const/4 v0, 0x0

    :goto_e
    if-ge v0, p2, :cond_82

    const/4 v2, 0x2

    invoke-static {p0, v2}, Lt1/c;->d(Ljava/io/InputStream;I)J

    invoke-static {p0, v2}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v3

    long-to-int v4, v3

    new-instance v3, Ljava/lang/String;

    invoke-static {p0, v4}, Lt1/c;->b(Ljava/io/InputStream;I)[B

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v4, 0x4

    invoke-static {p0, v4}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v4

    invoke-static {p0, v2}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v6

    long-to-int v2, v6

    array-length v6, p3

    const/4 v7, 0x0

    if-gtz v6, :cond_33

    goto :goto_5f

    :cond_33
    const-string v6, "!"

    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-gez v6, :cond_41

    const-string v6, ":"

    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    :cond_41
    if-lez v6, :cond_4a

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_4b

    :cond_4a
    move-object v6, v3

    :goto_4b
    const/4 v8, 0x0

    :goto_4c
    array-length v9, p3

    if-ge v8, v9, :cond_5f

    aget-object v9, p3, v8

    iget-object v9, v9, Lt1/b;->b:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5c

    aget-object v7, p3, v8

    goto :goto_5f

    :cond_5c
    add-int/lit8 v8, v8, 0x1

    goto :goto_4c

    :cond_5f
    :goto_5f
    if-eqz v7, :cond_76

    iput-wide v4, v7, Lt1/b;->d:J

    invoke-static {p0, v2}, Lt1/g;->c(Ljava/io/ByteArrayInputStream;I)[I

    move-result-object v3

    sget-object v4, Lt1/h;->e:[B

    invoke-static {p1, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_73

    iput v2, v7, Lt1/b;->e:I

    iput-object v3, v7, Lt1/b;->h:[I

    :cond_73
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_76
    const-string p0, "Missing profile key: "

    invoke-virtual {p0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_82
    return-object p3

    :cond_83
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Mismatched number of dex files found in metadata"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static g(Ljava/io/FileInputStream;[BLjava/lang/String;)[Lt1/b;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lt1/h;->b:[B

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_42

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v0

    long-to-int p1, v0

    const/4 v0, 0x4

    invoke-static {p0, v0}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v1

    invoke-static {p0, v0}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v3

    long-to-int v0, v3

    long-to-int v2, v1

    invoke-static {p0, v0, v2}, Lt1/c;->c(Ljava/io/FileInputStream;II)[B

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    if-gtz p0, :cond_3a

    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-direct {p0, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    :try_start_28
    invoke-static {p0, p2, p1}, Lt1/g;->h(Ljava/io/ByteArrayInputStream;Ljava/lang/String;I)[Lt1/b;

    move-result-object p1
    :try_end_2c
    .catchall {:try_start_28 .. :try_end_2c} :catchall_30

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object p1

    :catchall_30
    move-exception p1

    :try_start_31
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_39

    :catchall_35
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_39
    throw p1

    :cond_3a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Content found after the end of file"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_42
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Unsupported version"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static h(Ljava/io/ByteArrayInputStream;Ljava/lang/String;I)[Lt1/b;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_e

    new-array v0, v3, [Lt1/b;

    return-object v0

    :cond_e
    new-array v2, v1, [Lt1/b;

    const/4 v4, 0x0

    :goto_11
    const/4 v5, 0x2

    if-ge v4, v1, :cond_51

    invoke-static {v0, v5}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v6

    long-to-int v7, v6

    invoke-static {v0, v5}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v5

    long-to-int v13, v5

    const/4 v5, 0x4

    invoke-static {v0, v5}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v8

    invoke-static {v0, v5}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v11

    invoke-static {v0, v5}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v5

    new-instance v10, Lt1/b;

    move-object v14, v10

    new-instance v10, Ljava/lang/String;

    invoke-static {v0, v7}, Lt1/c;->b(Ljava/io/InputStream;I)[B

    move-result-object v7

    sget-object v15, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v7, v15}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    long-to-int v7, v8

    long-to-int v15, v5

    new-array v5, v13, [I

    new-instance v17, Ljava/util/TreeMap;

    invoke-direct/range {v17 .. v17}, Ljava/util/TreeMap;-><init>()V

    move-object/from16 v9, p1

    move-object/from16 v16, v5

    move-object v8, v14

    move v14, v7

    invoke-direct/range {v8 .. v17}, Lt1/b;-><init>(Ljava/lang/String;Ljava/lang/String;JIII[ILjava/util/TreeMap;)V

    move-object v14, v8

    aput-object v14, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_51
    const/4 v4, 0x0

    :goto_52
    if-ge v4, v1, :cond_11d

    aget-object v6, v2, v4

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v7

    iget v8, v6, Lt1/b;->f:I

    iget v9, v6, Lt1/b;->g:I

    iget-object v10, v6, Lt1/b;->i:Ljava/util/TreeMap;

    sub-int/2addr v7, v8

    const/4 v8, 0x0

    :cond_62
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v11

    const/4 v12, 0x7

    if-le v11, v7, :cond_b5

    invoke-static {v0, v5}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v13

    long-to-int v11, v13

    add-int/2addr v8, v11

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v13, 0x1

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v10, v11, v14}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0, v5}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v14

    long-to-int v11, v14

    :goto_80
    if-lez v11, :cond_62

    invoke-static {v0, v5}, Lt1/c;->d(Ljava/io/InputStream;I)J

    invoke-static {v0, v13}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v14

    long-to-int v15, v14

    const/4 v14, 0x6

    if-ne v15, v14, :cond_91

    :cond_8d
    :goto_8d
    move/from16 v16, v4

    const/4 v14, 0x0

    goto :goto_af

    :cond_91
    if-ne v15, v12, :cond_94

    goto :goto_8d

    :cond_94
    :goto_94
    if-lez v15, :cond_8d

    invoke-static {v0, v13}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move/from16 v16, v4

    const/4 v14, 0x0

    invoke-static {v0, v13}, Lt1/c;->d(Ljava/io/InputStream;I)J

    move-result-wide v3

    long-to-int v4, v3

    :goto_a1
    if-lez v4, :cond_a9

    invoke-static {v0, v5}, Lt1/c;->d(Ljava/io/InputStream;I)J

    add-int/lit8 v4, v4, -0x1

    goto :goto_a1

    :cond_a9
    add-int/lit8 v15, v15, -0x1

    move/from16 v4, v16

    const/4 v3, 0x0

    goto :goto_94

    :goto_af
    add-int/lit8 v11, v11, -0x1

    move/from16 v4, v16

    const/4 v3, 0x0

    goto :goto_80

    :cond_b5
    move/from16 v16, v4

    const/4 v14, 0x0

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v3

    if-ne v3, v7, :cond_115

    iget v3, v6, Lt1/b;->e:I

    invoke-static {v0, v3}, Lt1/g;->c(Ljava/io/ByteArrayInputStream;I)[I

    move-result-object v3

    iput-object v3, v6, Lt1/b;->h:[I

    mul-int/lit8 v3, v9, 0x2

    add-int/2addr v3, v12

    and-int/lit8 v3, v3, -0x8

    div-int/lit8 v3, v3, 0x8

    invoke-static {v0, v3}, Lt1/c;->b(Ljava/io/InputStream;I)[B

    move-result-object v3

    invoke-static {v3}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object v3

    const/4 v4, 0x0

    :goto_d6
    if-ge v4, v9, :cond_110

    invoke-virtual {v3, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v6

    if-eqz v6, :cond_e0

    const/4 v6, 0x2

    goto :goto_e1

    :cond_e0
    const/4 v6, 0x0

    :goto_e1
    add-int v7, v4, v9

    invoke-virtual {v3, v7}, Ljava/util/BitSet;->get(I)Z

    move-result v7

    if-eqz v7, :cond_eb

    or-int/lit8 v6, v6, 0x4

    :cond_eb
    if-eqz v6, :cond_10d

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-nez v7, :cond_fd

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :cond_fd
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    or-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v10, v8, v6}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10d
    add-int/lit8 v4, v4, 0x1

    goto :goto_d6

    :cond_110
    add-int/lit8 v4, v16, 0x1

    const/4 v3, 0x0

    goto/16 :goto_52

    :cond_115
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Read too much data during profile line parse"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11d
    return-object v2
.end method

.method public static i(Ljava/io/ByteArrayOutputStream;[B[Lt1/b;)Z
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    sget-object v3, Lt1/h;->a:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_266

    new-instance v1, Ljava/util/ArrayList;

    const/4 v4, 0x3

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v4}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v9, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v9}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :try_start_21
    array-length v10, v2

    invoke-static {v9, v10}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x2

    :goto_28
    array-length v13, v2

    if-ge v11, v13, :cond_61

    aget-object v13, v2, v11

    iget-wide v14, v13, Lt1/b;->c:J

    invoke-static {v9, v14, v15, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    iget-wide v14, v13, Lt1/b;->d:J

    invoke-static {v9, v14, v15, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    iget v14, v13, Lt1/b;->g:I

    int-to-long v14, v14

    invoke-static {v9, v14, v15, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    iget-object v14, v13, Lt1/b;->a:Ljava/lang/String;

    iget-object v13, v13, Lt1/b;->b:Ljava/lang/String;

    invoke-static {v3, v14, v13}, Lt1/g;->b([BLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    add-int/lit8 v12, v12, 0xe

    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v13, v14}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v15

    array-length v15, v15

    invoke-static {v9, v15}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    add-int/2addr v12, v15

    invoke-virtual {v13, v14}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/io/OutputStream;->write([B)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_28

    :goto_5c
    move-object v1, v0

    goto/16 :goto_25d

    :catchall_5f
    move-exception v0

    goto :goto_5c

    :cond_61
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    array-length v11, v3
    :try_end_66
    .catchall {:try_start_21 .. :try_end_66} :catchall_5f

    const-string v13, ", does not match actual size "

    const-string v14, "Expected size "

    if-ne v12, v11, :cond_241

    :try_start_6c
    new-instance v11, Lt1/i;

    invoke-direct {v11, v7, v6, v3}, Lt1/i;-><init>(IZ[B)V
    :try_end_71
    .catchall {:try_start_6c .. :try_end_71} :catchall_5f

    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v9, 0x0

    const/4 v11, 0x0

    :goto_7e
    :try_start_7e
    array-length v12, v2

    if-ge v9, v12, :cond_b3

    aget-object v12, v2, v9

    invoke-static {v3, v9}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 v11, v11, 0x4

    iget v15, v12, Lt1/b;->e:I

    invoke-static {v3, v15}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    iget v15, v12, Lt1/b;->e:I

    mul-int/lit8 v15, v15, 0x2

    add-int/2addr v11, v15

    iget-object v12, v12, Lt1/b;->h:[I

    array-length v15, v12

    const/16 p1, 0x2

    const/4 v10, 0x0

    const/16 v16, 0x0

    :goto_9a
    if-ge v10, v15, :cond_a9

    aget v17, v12, v10

    sub-int v6, v17, v16

    invoke-static {v3, v6}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 v10, v10, 0x1

    move/from16 v16, v17

    const/4 v6, 0x0

    goto :goto_9a

    :cond_a9
    add-int/lit8 v9, v9, 0x1

    const/4 v6, 0x0

    const/4 v10, 0x2

    goto :goto_7e

    :goto_ae
    move-object v1, v0

    goto/16 :goto_238

    :catchall_b1
    move-exception v0

    goto :goto_ae

    :cond_b3
    const/16 p1, 0x2

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    array-length v9, v6

    if-ne v11, v9, :cond_21c

    new-instance v9, Lt1/i;

    invoke-direct {v9, v4, v7, v6}, Lt1/i;-><init>(IZ[B)V
    :try_end_c1
    .catchall {:try_start_7e .. :try_end_c1} :catchall_b1

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_ce
    :try_start_ce
    array-length v9, v2

    if-ge v4, v9, :cond_14e

    aget-object v9, v2, v4

    iget-object v10, v9, Lt1/b;->i:Ljava/util/TreeMap;

    invoke-virtual {v10}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v11, 0x0

    :goto_de
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_f6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    or-int/2addr v11, v12

    goto :goto_de

    :cond_f6
    new-instance v10, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_fb
    .catchall {:try_start_ce .. :try_end_fb} :catchall_134

    :try_start_fb
    invoke-static {v10, v11, v9}, Lt1/g;->l(Ljava/io/ByteArrayOutputStream;ILt1/b;)V

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v12
    :try_end_102
    .catchall {:try_start_fb .. :try_end_102} :catchall_143

    :try_start_102
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V

    new-instance v10, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_10a
    .catchall {:try_start_102 .. :try_end_10a} :catchall_134

    :try_start_10a
    invoke-static {v10, v9}, Lt1/g;->m(Ljava/io/ByteArrayOutputStream;Lt1/b;)V

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v9
    :try_end_111
    .catchall {:try_start_10a .. :try_end_111} :catchall_138

    :try_start_111
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V

    invoke-static {v3, v4}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    array-length v10, v12

    add-int/lit8 v10, v10, 0x2

    array-length v15, v9

    add-int/2addr v10, v15

    add-int/lit8 v6, v6, 0x6

    move-object/from16 v16, v8

    int-to-long v7, v10

    invoke-static {v3, v7, v8, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-static {v3, v11}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    invoke-virtual {v3, v12}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3, v9}, Ljava/io/OutputStream;->write([B)V
    :try_end_12d
    .catchall {:try_start_111 .. :try_end_12d} :catchall_134

    add-int/2addr v6, v10

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v8, v16

    const/4 v7, 0x1

    goto :goto_ce

    :catchall_134
    move-exception v0

    move-object v1, v0

    goto/16 :goto_213

    :catchall_138
    move-exception v0

    move-object v1, v0

    :try_start_13a
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_13d
    .catchall {:try_start_13a .. :try_end_13d} :catchall_13e

    goto :goto_142

    :catchall_13e
    move-exception v0

    :try_start_13f
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_142
    throw v1
    :try_end_143
    .catchall {:try_start_13f .. :try_end_143} :catchall_134

    :catchall_143
    move-exception v0

    move-object v1, v0

    :try_start_145
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_148
    .catchall {:try_start_145 .. :try_end_148} :catchall_149

    goto :goto_14d

    :catchall_149
    move-exception v0

    :try_start_14a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_14d
    throw v1

    :cond_14e
    move-object/from16 v16, v8

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    array-length v4, v2

    if-ne v6, v4, :cond_1f7

    new-instance v4, Lt1/i;

    const/4 v15, 0x1

    invoke-direct {v4, v5, v15, v2}, Lt1/i;-><init>(IZ[B)V
    :try_end_15d
    .catchall {:try_start_14a .. :try_end_15d} :catchall_134

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    int-to-long v2, v5

    add-long/2addr v2, v2

    const-wide/16 v6, 0x4

    add-long/2addr v2, v6

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    mul-int/lit8 v4, v4, 0x10

    int-to-long v6, v4

    add-long/2addr v2, v6

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    int-to-long v6, v4

    invoke-static {v0, v6, v7, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    const/4 v4, 0x0

    :goto_179
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_1df

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lt1/i;

    iget v7, v6, Lt1/i;->a:I

    iget-object v8, v6, Lt1/i;->b:[B

    const/4 v9, 0x1

    if-eq v7, v9, :cond_1a6

    const/4 v9, 0x2

    if-eq v7, v9, :cond_1a3

    const/4 v9, 0x3

    if-eq v7, v9, :cond_1a0

    const/4 v9, 0x4

    if-eq v7, v9, :cond_19d

    const/4 v9, 0x5

    if-ne v7, v9, :cond_19b

    const-wide/16 v9, 0x4

    goto :goto_1a8

    :cond_19b
    const/4 v0, 0x0

    throw v0

    :cond_19d
    const-wide/16 v9, 0x3

    goto :goto_1a8

    :cond_1a0
    const-wide/16 v9, 0x2

    goto :goto_1a8

    :cond_1a3
    const-wide/16 v9, 0x1

    goto :goto_1a8

    :cond_1a6
    const-wide/16 v9, 0x0

    :goto_1a8
    invoke-static {v0, v9, v10, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-static {v0, v2, v3, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    iget-boolean v6, v6, Lt1/i;->c:Z

    if-eqz v6, :cond_1c9

    array-length v6, v8

    int-to-long v6, v6

    invoke-static {v8}, Lt1/c;->a([B)[B

    move-result-object v8

    move-object/from16 v9, v16

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    array-length v10, v8

    int-to-long v10, v10

    invoke-static {v0, v10, v11, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-static {v0, v6, v7, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    array-length v6, v8

    :goto_1c6
    int-to-long v6, v6

    add-long/2addr v2, v6

    goto :goto_1da

    :cond_1c9
    move-object/from16 v9, v16

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    array-length v6, v8

    int-to-long v6, v6

    invoke-static {v0, v6, v7, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    const-wide/16 v6, 0x0

    invoke-static {v0, v6, v7, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    array-length v6, v8

    goto :goto_1c6

    :goto_1da
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v16, v9

    goto :goto_179

    :cond_1df
    move-object/from16 v9, v16

    const/4 v6, 0x0

    :goto_1e2
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v6, v1, :cond_1f4

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1e2

    :cond_1f4
    const/4 v15, 0x1

    goto/16 :goto_391

    :cond_1f7
    :try_start_1f7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_213
    .catchall {:try_start_1f7 .. :try_end_213} :catchall_134

    :goto_213
    :try_start_213
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_216
    .catchall {:try_start_213 .. :try_end_216} :catchall_217

    goto :goto_21b

    :catchall_217
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_21b
    throw v1

    :cond_21c
    :try_start_21c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, v6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_238
    .catchall {:try_start_21c .. :try_end_238} :catchall_b1

    :goto_238
    :try_start_238
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_23b
    .catchall {:try_start_238 .. :try_end_23b} :catchall_23c

    goto :goto_240

    :catchall_23c
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_240
    throw v1

    :cond_241
    :try_start_241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_25d
    .catchall {:try_start_241 .. :try_end_25d} :catchall_5f

    :goto_25d
    :try_start_25d
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_260
    .catchall {:try_start_25d .. :try_end_260} :catchall_261

    goto :goto_265

    :catchall_261
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_265
    throw v1

    :cond_266
    sget-object v3, Lt1/h;->b:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_28a

    invoke-static {v2, v3}, Lt1/g;->a([Lt1/b;[B)[B

    move-result-object v1

    array-length v2, v2

    int-to-long v2, v2

    const/4 v15, 0x1

    invoke-static {v0, v2, v3, v15}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    array-length v2, v1

    int-to-long v2, v2

    invoke-static {v0, v2, v3, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-static {v1}, Lt1/c;->a([B)[B

    move-result-object v1

    array-length v2, v1

    int-to-long v2, v2

    invoke-static {v0, v2, v3, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    return v15

    :cond_28a
    const/4 v15, 0x1

    sget-object v3, Lt1/h;->d:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_301

    array-length v1, v2

    int-to-long v6, v1

    invoke-static {v0, v6, v7, v15}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    array-length v1, v2

    const/4 v4, 0x0

    :goto_29a
    if-ge v4, v1, :cond_1f4

    aget-object v6, v2, v4

    iget-object v7, v6, Lt1/b;->i:Ljava/util/TreeMap;

    invoke-virtual {v7}, Ljava/util/TreeMap;->size()I

    move-result v7

    mul-int/lit8 v7, v7, 0x4

    iget-object v8, v6, Lt1/b;->a:Ljava/lang/String;

    iget-object v9, v6, Lt1/b;->b:Ljava/lang/String;

    invoke-static {v3, v8, v9}, Lt1/g;->b([BLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    array-length v10, v10

    invoke-static {v0, v10}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    iget-object v10, v6, Lt1/b;->h:[I

    array-length v10, v10

    invoke-static {v0, v10}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    int-to-long v10, v7

    invoke-static {v0, v10, v11, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    iget-wide v10, v6, Lt1/b;->c:J

    invoke-static {v0, v10, v11, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/io/OutputStream;->write([B)V

    iget-object v7, v6, Lt1/b;->i:Ljava/util/TreeMap;

    invoke-virtual {v7}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2d8
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2f0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v0, v8}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v8, 0x0

    invoke-static {v0, v8}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    goto :goto_2d8

    :cond_2f0
    iget-object v6, v6, Lt1/b;->h:[I

    array-length v7, v6

    const/4 v8, 0x0

    :goto_2f4
    if-ge v8, v7, :cond_2fe

    aget v9, v6, v8

    invoke-static {v0, v9}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2f4

    :cond_2fe
    add-int/lit8 v4, v4, 0x1

    goto :goto_29a

    :cond_301
    sget-object v3, Lt1/h;->c:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_325

    invoke-static {v2, v3}, Lt1/g;->a([Lt1/b;[B)[B

    move-result-object v1

    array-length v2, v2

    int-to-long v2, v2

    const/4 v15, 0x1

    invoke-static {v0, v2, v3, v15}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    array-length v2, v1

    int-to-long v2, v2

    invoke-static {v0, v2, v3, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-static {v1}, Lt1/c;->a([B)[B

    move-result-object v1

    array-length v2, v1

    int-to-long v2, v2

    invoke-static {v0, v2, v3, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    return v15

    :cond_325
    sget-object v3, Lt1/h;->e:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_392

    array-length v1, v2

    invoke-static {v0, v1}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    array-length v1, v2

    const/4 v8, 0x0

    :goto_333
    if-ge v8, v1, :cond_1f4

    aget-object v4, v2, v8

    iget-object v6, v4, Lt1/b;->a:Ljava/lang/String;

    iget-object v7, v4, Lt1/b;->i:Ljava/util/TreeMap;

    iget-object v9, v4, Lt1/b;->b:Ljava/lang/String;

    invoke-static {v3, v6, v9}, Lt1/g;->b([BLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    array-length v10, v10

    invoke-static {v0, v10}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    invoke-virtual {v7}, Ljava/util/TreeMap;->size()I

    move-result v10

    invoke-static {v0, v10}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    iget-object v10, v4, Lt1/b;->h:[I

    array-length v10, v10

    invoke-static {v0, v10}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    iget-wide v10, v4, Lt1/b;->c:J

    invoke-static {v0, v10, v11, v5}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-virtual {v6, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v7}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_36c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_380

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v0, v7}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    goto :goto_36c

    :cond_380
    iget-object v4, v4, Lt1/b;->h:[I

    array-length v6, v4

    const/4 v7, 0x0

    :goto_384
    if-ge v7, v6, :cond_38e

    aget v9, v4, v7

    invoke-static {v0, v9}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_384

    :cond_38e
    add-int/lit8 v8, v8, 0x1

    goto :goto_333

    :goto_391
    return v15

    :cond_392
    const/16 v18, 0x0

    return v18
.end method

.method public static j(Ljava/io/ByteArrayOutputStream;Lt1/b;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0, p1}, Lt1/g;->m(Ljava/io/ByteArrayOutputStream;Lt1/b;)V

    iget v0, p1, Lt1/b;->g:I

    iget-object v1, p1, Lt1/b;->h:[I

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    if-ge v3, v2, :cond_17

    aget v5, v1, v3

    sub-int v4, v5, v4

    invoke-static {p0, v4}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 v3, v3, 0x1

    move v4, v5

    goto :goto_a

    :cond_17
    mul-int/lit8 v1, v0, 0x2

    add-int/lit8 v1, v1, 0x7

    and-int/lit8 v1, v1, -0x8

    div-int/lit8 v1, v1, 0x8

    new-array v1, v1, [B

    iget-object p1, p1, Lt1/b;->i:Ljava/util/TreeMap;

    invoke-virtual {p1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2b
    :goto_2b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    and-int/lit8 v4, v2, 0x2

    const/4 v5, 0x1

    if-eqz v4, :cond_5c

    div-int/lit8 v4, v3, 0x8

    aget-byte v6, v1, v4

    rem-int/lit8 v7, v3, 0x8

    shl-int v7, v5, v7

    or-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v1, v4

    :cond_5c
    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_2b

    add-int/2addr v3, v0

    div-int/lit8 v2, v3, 0x8

    aget-byte v4, v1, v2

    rem-int/lit8 v3, v3, 0x8

    shl-int v3, v5, v3

    or-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    goto :goto_2b

    :cond_6e
    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public static k(Ljava/io/ByteArrayOutputStream;Lt1/b;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    array-length v1, v1

    invoke-static {p0, v1}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    iget v1, p1, Lt1/b;->e:I

    invoke-static {p0, v1}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    iget v1, p1, Lt1/b;->f:I

    int-to-long v1, v1

    const/4 v3, 0x4

    invoke-static {p0, v1, v2, v3}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    iget-wide v1, p1, Lt1/b;->c:J

    invoke-static {p0, v1, v2, v3}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    iget p1, p1, Lt1/b;->g:I

    int-to-long v1, p1

    invoke-static {p0, v1, v2, v3}, Lt1/c;->e(Ljava/io/ByteArrayOutputStream;JI)V

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public static l(Ljava/io/ByteArrayOutputStream;ILt1/b;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p2, Lt1/b;->g:I

    and-int/lit8 v1, p1, -0x2

    invoke-static {v1}, Ljava/lang/Integer;->bitCount(I)I

    move-result v1

    mul-int v1, v1, v0

    add-int/lit8 v1, v1, 0x7

    and-int/lit8 v1, v1, -0x8

    div-int/lit8 v1, v1, 0x8

    new-array v1, v1, [B

    iget-object p2, p2, Lt1/b;->i:Ljava/util/TreeMap;

    invoke-virtual {p2}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_62

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    :goto_3f
    const/4 v7, 0x4

    if-gt v6, v7, :cond_1c

    if-ne v6, v4, :cond_47

    :goto_44
    shl-int/lit8 v6, v6, 0x1

    goto :goto_3f

    :cond_47
    and-int v7, v6, p1

    if-nez v7, :cond_4c

    goto :goto_44

    :cond_4c
    and-int v7, v6, v2

    if-ne v7, v6, :cond_5f

    mul-int v7, v5, v0

    add-int/2addr v7, v3

    div-int/lit8 v8, v7, 0x8

    aget-byte v9, v1, v8

    rem-int/lit8 v7, v7, 0x8

    shl-int v7, v4, v7

    or-int/2addr v7, v9

    int-to-byte v7, v7

    aput-byte v7, v1, v8

    :cond_5f
    add-int/lit8 v5, v5, 0x1

    goto :goto_44

    :cond_62
    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public static m(Ljava/io/ByteArrayOutputStream;Lt1/b;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p1, p1, Lt1/b;->i:Ljava/util/TreeMap;

    invoke-virtual {p1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_31

    goto :goto_c

    :cond_31
    sub-int v1, v3, v1

    invoke-static {p0, v1}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    invoke-static {p0, v0}, Lt1/c;->f(Ljava/io/ByteArrayOutputStream;I)V

    move v1, v3

    goto :goto_c

    :cond_3b
    return-void
.end method
