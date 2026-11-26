###### Class com.applovin.shadow.okhttp3.internal.HostnamesKt (com.applovin.shadow.okhttp3.internal.HostnamesKt)
.class public final Lcom/applovin/shadow/okhttp3/internal/HostnamesKt;
.super Ljava/lang/Object;


# direct methods
.method private static final containsInvalidHostnameAsciiCodes(Ljava/lang/String;)Z
    .registers 7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_2d

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x1f

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v4

    if-lez v4, :cond_2b

    const/16 v4, 0x7f

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v4

    if-ltz v4, :cond_1d

    goto :goto_2b

    :cond_1d
    const-string v4, " #%/:?@[\\]"

    const/4 v5, 0x6

    invoke-static {v4, v3, v1, v5}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_28

    goto :goto_2b

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    return p0

    :cond_2d
    return v1
.end method

.method private static final decodeIpv4Suffix(Ljava/lang/String;II[BI)Z
    .registers 12

    move v0, p4

    :goto_1
    const/4 v1, 0x0

    if-ge p1, p2, :cond_4c

    array-length v2, p3

    if-ne v0, v2, :cond_8

    return v1

    :cond_8
    if-eq v0, p4, :cond_15

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2e

    if-eq v2, v3, :cond_13

    return v1

    :cond_13
    add-int/lit8 p1, p1, 0x1

    :cond_15
    move v2, p1

    const/4 v3, 0x0

    :goto_17
    if-ge v2, p2, :cond_3f

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x30

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v6

    if-ltz v6, :cond_3f

    const/16 v6, 0x39

    invoke-static {v4, v6}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v6

    if-lez v6, :cond_2e

    goto :goto_3f

    :cond_2e
    if-nez v3, :cond_33

    if-eq p1, v2, :cond_33

    return v1

    :cond_33
    mul-int/lit8 v3, v3, 0xa

    add-int/2addr v3, v4

    sub-int/2addr v3, v5

    const/16 v4, 0xff

    if-le v3, v4, :cond_3c

    return v1

    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_3f
    :goto_3f
    sub-int p1, v2, p1

    if-nez p1, :cond_44

    return v1

    :cond_44
    add-int/lit8 p1, v0, 0x1

    int-to-byte v1, v3

    aput-byte v1, p3, v0

    move v0, p1

    move p1, v2

    goto :goto_1

    :cond_4c
    add-int/lit8 p4, p4, 0x4

    if-ne v0, p4, :cond_52

    const/4 p0, 0x1

    return p0

    :cond_52
    return v1
.end method

.method private static final decodeIpv6(Ljava/lang/String;II)Ljava/net/InetAddress;
    .registers 13

    const/16 v0, 0x10

    new-array v1, v0, [B

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x1

    :goto_9
    if-ge p1, p2, :cond_76

    if-ne v4, v0, :cond_f

    goto/16 :goto_7a

    :cond_f
    add-int/lit8 v7, p1, 0x2

    if-gt v7, p2, :cond_27

    const-string v8, "::"

    invoke-static {p0, p1, v8, v2}, Lxc/l;->v(Ljava/lang/String;ILjava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_27

    if-eq v5, v3, :cond_1f

    goto/16 :goto_7a

    :cond_1f
    add-int/lit8 v4, v4, 0x2

    move v5, v4

    if-ne v7, p2, :cond_25

    goto :goto_76

    :cond_25
    move v6, v7

    goto :goto_49

    :cond_27
    if-eqz v4, :cond_33

    const-string v7, ":"

    invoke-static {p0, p1, v7, v2}, Lxc/l;->v(Ljava/lang/String;ILjava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_35

    add-int/lit8 p1, p1, 0x1

    :cond_33
    move v6, p1

    goto :goto_49

    :cond_35
    const-string v7, "."

    invoke-static {p0, p1, v7, v2}, Lxc/l;->v(Ljava/lang/String;ILjava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_7a

    add-int/lit8 p1, v4, -0x2

    invoke-static {p0, v6, p2, v1, p1}, Lcom/applovin/shadow/okhttp3/internal/HostnamesKt;->decodeIpv4Suffix(Ljava/lang/String;II[BI)Z

    move-result p0

    if-nez p0, :cond_46

    goto :goto_7a

    :cond_46
    add-int/lit8 v4, v4, 0x2

    goto :goto_76

    :goto_49
    move p1, v6

    const/4 v7, 0x0

    :goto_4b
    if-ge p1, p2, :cond_5d

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Lcom/applovin/shadow/okhttp3/internal/Util;->parseHexDigit(C)I

    move-result v8

    if-eq v8, v3, :cond_5d

    shl-int/lit8 v7, v7, 0x4

    add-int/2addr v7, v8

    add-int/lit8 p1, p1, 0x1

    goto :goto_4b

    :cond_5d
    sub-int v8, p1, v6

    if-eqz v8, :cond_7a

    const/4 v9, 0x4

    if-le v8, v9, :cond_65

    goto :goto_7a

    :cond_65
    add-int/lit8 v8, v4, 0x1

    ushr-int/lit8 v9, v7, 0x8

    and-int/lit16 v9, v9, 0xff

    int-to-byte v9, v9

    aput-byte v9, v1, v4

    add-int/lit8 v4, v4, 0x2

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v1, v8

    goto :goto_9

    :cond_76
    :goto_76
    if-eq v4, v0, :cond_88

    if-ne v5, v3, :cond_7c

    :cond_7a
    :goto_7a
    const/4 p0, 0x0

    return-object p0

    :cond_7c
    sub-int p0, v4, v5

    rsub-int/lit8 p1, p0, 0x10

    invoke-static {v1, v5, v1, p1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr v0, v4

    add-int/2addr v0, v5

    invoke-static {v1, v5, v0, v2}, Ljava/util/Arrays;->fill([BIIB)V

    :cond_88
    invoke-static {v1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p0

    return-object p0
.end method

.method private static final inet6AddressToAscii([B)Ljava/lang/String;
    .registers 9

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    array-length v4, p0

    const/16 v5, 0x10

    if-ge v2, v4, :cond_25

    move v4, v2

    :goto_a
    if-ge v4, v5, :cond_19

    aget-byte v6, p0, v4

    if-nez v6, :cond_19

    add-int/lit8 v6, v4, 0x1

    aget-byte v6, p0, v6

    if-nez v6, :cond_19

    add-int/lit8 v4, v4, 0x2

    goto :goto_a

    :cond_19
    sub-int v5, v4, v2

    if-le v5, v3, :cond_22

    const/4 v6, 0x4

    if-lt v5, v6, :cond_22

    move v0, v2

    move v3, v5

    :cond_22
    add-int/lit8 v2, v4, 0x2

    goto :goto_4

    :cond_25
    new-instance v2, Lcom/applovin/shadow/okio/Buffer;

    invoke-direct {v2}, Lcom/applovin/shadow/okio/Buffer;-><init>()V

    :cond_2a
    :goto_2a
    array-length v4, p0

    if-ge v1, v4, :cond_5a

    const/16 v4, 0x3a

    if-ne v1, v0, :cond_3b

    invoke-virtual {v2, v4}, Lcom/applovin/shadow/okio/Buffer;->writeByte(I)Lcom/applovin/shadow/okio/Buffer;

    add-int/2addr v1, v3

    if-ne v1, v5, :cond_2a

    invoke-virtual {v2, v4}, Lcom/applovin/shadow/okio/Buffer;->writeByte(I)Lcom/applovin/shadow/okio/Buffer;

    goto :goto_2a

    :cond_3b
    if-lez v1, :cond_40

    invoke-virtual {v2, v4}, Lcom/applovin/shadow/okio/Buffer;->writeByte(I)Lcom/applovin/shadow/okio/Buffer;

    :cond_40
    aget-byte v4, p0, v1

    const/16 v6, 0xff

    invoke-static {v4, v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v4

    shl-int/lit8 v4, v4, 0x8

    add-int/lit8 v7, v1, 0x1

    aget-byte v7, p0, v7

    invoke-static {v7, v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->and(BI)I

    move-result v6

    or-int/2addr v4, v6

    int-to-long v6, v4

    invoke-virtual {v2, v6, v7}, Lcom/applovin/shadow/okio/Buffer;->writeHexadecimalUnsignedLong(J)Lcom/applovin/shadow/okio/Buffer;

    add-int/lit8 v1, v1, 0x2

    goto :goto_2a

    :cond_5a
    invoke-virtual {v2}, Lcom/applovin/shadow/okio/Buffer;->readUtf8()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final toCanonicalHost(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, ":"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_54

    const-string v0, "["

    invoke-static {p0, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "]"

    invoke-static {p0, v0, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {p0, v1, v0}, Lcom/applovin/shadow/okhttp3/internal/HostnamesKt;->decodeIpv6(Ljava/lang/String;II)Ljava/net/InetAddress;

    move-result-object v0

    goto :goto_2c

    :cond_24
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p0, v1, v0}, Lcom/applovin/shadow/okhttp3/internal/HostnamesKt;->decodeIpv6(Ljava/lang/String;II)Ljava/net/InetAddress;

    move-result-object v0

    :goto_2c
    if-nez v0, :cond_2f

    goto :goto_6d

    :cond_2f
    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v1

    array-length v2, v1

    const/16 v3, 0x10

    if-ne v2, v3, :cond_3d

    invoke-static {v1}, Lcom/applovin/shadow/okhttp3/internal/HostnamesKt;->inet6AddressToAscii([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3d
    array-length v1, v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_46

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_46
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Invalid IPv6 address: \'"

    const/16 v2, 0x27

    invoke-static {v2, v1, p0}, La3/c;->d(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_54
    :try_start_54
    invoke-static {p0}, Ljava/net/IDN;->toASCII(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_65

    goto :goto_6d

    :cond_65
    invoke-static {p0}, Lcom/applovin/shadow/okhttp3/internal/HostnamesKt;->containsInvalidHostnameAsciiCodes(Ljava/lang/String;)Z

    move-result v0
    :try_end_69
    .catch Ljava/lang/IllegalArgumentException; {:try_start_54 .. :try_end_69} :catch_6d

    if-eqz v0, :cond_6c

    goto :goto_6d

    :cond_6c
    return-object p0

    :catch_6d
    :goto_6d
    const/4 p0, 0x0

    return-object p0
.end method
