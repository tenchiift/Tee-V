###### Class ae.a (ae.a)
.class public final Lae/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/HashMap;

.field public static final b:Ljava/util/HashMap;

.field public static final c:[Ljava/net/Inet4Address;

.field public static final d:[Ljava/net/Inet6Address;


# direct methods
.method static constructor <clinit>()V
    .registers 26

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lae/a;->a:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lae/a;->b:Ljava/util/HashMap;

    const/16 v0, 0x61

    const/16 v1, 0xc6

    const/16 v2, 0x29

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-static {v0, v1, v2, v3, v4}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v2

    const/16 v5, 0x4f

    const/16 v6, 0xc9

    const/16 v7, 0x62

    const/16 v8, 0xc0

    const/16 v9, 0xe4

    invoke-static {v7, v8, v9, v5, v6}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v5

    const/16 v6, 0x63

    const/16 v9, 0x21

    const/16 v10, 0xc

    invoke-static {v6, v8, v9, v4, v10}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v11

    const/16 v12, 0x64

    const/16 v13, 0xc7

    const/4 v14, 0x7

    const/16 v15, 0x5b

    const/16 v6, 0xd

    invoke-static {v12, v13, v14, v15, v6}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v15

    const/16 v12, 0x65

    const/16 v7, 0xcb

    const/16 v6, 0xe6

    const/16 v9, 0xa

    invoke-static {v12, v8, v7, v6, v9}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v6

    const/16 v7, 0xf1

    const/16 v12, 0x66

    const/16 v21, 0xa

    const/4 v9, 0x5

    invoke-static {v12, v8, v9, v9, v7}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v7

    const/16 v22, 0x5

    const/16 v9, 0x67

    const/16 v12, 0x70

    const/16 v10, 0x24

    invoke-static {v9, v8, v12, v10, v4}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v9

    const/16 v12, 0x68

    const/16 v23, 0x4

    const/16 v4, 0xbe

    const/16 v13, 0x35

    invoke-static {v12, v1, v0, v4, v13}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v1

    const/16 v4, 0x94

    const/16 v13, 0x11

    const/16 v12, 0x69

    invoke-static {v12, v8, v10, v4, v13}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v4

    const/16 v10, 0x80

    const/16 v13, 0x1e

    const/16 v12, 0x6a

    const/16 v0, 0x3a

    invoke-static {v12, v8, v0, v10, v13}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v0

    const/16 v8, 0xe

    const/16 v10, 0x81

    const/16 v13, 0x6b

    const/16 v12, 0xc1

    invoke-static {v13, v12, v3, v8, v10}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v8

    const/16 v10, 0x2a

    const/16 v12, 0x6c

    const/16 v13, 0x53

    const/16 v3, 0xc7

    const/16 v25, 0x0

    invoke-static {v12, v3, v14, v13, v10}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v3

    const/16 v10, 0xca

    const/16 v24, 0x7

    const/16 v14, 0x1b

    const/16 v12, 0x6d

    move-object/from16 v20, v0

    const/16 v0, 0xc

    const/16 v13, 0x21

    invoke-static {v12, v10, v0, v14, v13}, Lae/a;->a(CIIII)Ljava/net/Inet4Address;

    move-result-object v10

    const/16 v0, 0xd

    new-array v13, v0, [Ljava/net/Inet4Address;

    aput-object v2, v13, v25

    const/4 v0, 0x1

    aput-object v5, v13, v0

    const/4 v2, 0x2

    aput-object v11, v13, v2

    const/4 v5, 0x3

    aput-object v15, v13, v5

    aput-object v6, v13, v23

    aput-object v7, v13, v22

    const/4 v6, 0x6

    aput-object v9, v13, v6

    aput-object v1, v13, v24

    const/16 v1, 0x8

    aput-object v4, v13, v1

    const/16 v4, 0x9

    aput-object v20, v13, v4

    aput-object v8, v13, v21

    const/16 v7, 0xb

    aput-object v3, v13, v7

    const/16 v3, 0xc

    aput-object v10, v13, v3

    sput-object v13, Lae/a;->c:[Ljava/net/Inet4Address;

    const/16 v8, 0x503

    const v9, 0xba3e

    const/16 v10, 0x30

    const/16 v11, 0x61

    invoke-static {v11, v8, v9, v2, v10}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v9

    const/16 v11, 0x84

    const/16 v13, 0x500

    const/4 v14, 0x0

    const/16 v15, 0x62

    invoke-static {v15, v13, v11, v14, v7}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v7

    const/16 v11, 0x63

    invoke-static {v11, v13, v2, v14, v3}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v3

    const/16 v11, 0x2d

    const/16 v1, 0xd

    const/16 v15, 0x64

    const/16 v16, 0x8

    invoke-static {v15, v13, v11, v14, v1}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v1

    const/16 v11, 0x2f

    const/16 v15, 0xf

    const/16 v4, 0x66

    const/16 v17, 0x9

    invoke-static {v4, v13, v11, v14, v15}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v4

    const/16 v11, 0x68

    const/16 v15, 0x53

    invoke-static {v11, v13, v0, v14, v15}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v11

    const/16 v18, 0x1

    const/16 v0, 0x7fe

    const/16 v6, 0x69

    const/16 v19, 0x6

    invoke-static {v6, v0, v14, v14, v15}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v0

    const/16 v6, 0xc27

    const/16 v15, 0x6a

    invoke-static {v15, v8, v6, v2, v10}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v6

    const/16 v8, 0x42

    const/16 v10, 0x6c

    invoke-static {v10, v13, v5, v14, v8}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v8

    const/16 v10, 0xdc3

    const/16 v13, 0x35

    invoke-static {v12, v10, v14, v14, v13}, Lae/a;->b(CIIII)Ljava/net/Inet6Address;

    move-result-object v10

    const/16 v12, 0xa

    new-array v12, v12, [Ljava/net/Inet6Address;

    aput-object v9, v12, v14

    aput-object v7, v12, v18

    aput-object v3, v12, v2

    aput-object v1, v12, v5

    aput-object v4, v12, v23

    aput-object v11, v12, v22

    aput-object v0, v12, v19

    aput-object v6, v12, v24

    aput-object v8, v12, v16

    aput-object v10, v12, v17

    sput-object v12, Lae/a;->d:[Ljava/net/Inet6Address;

    return-void
.end method

.method public static a(CIIII)Ljava/net/Inet4Address;
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ".root-servers.net"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    int-to-byte p1, p1

    int-to-byte p2, p2

    int-to-byte p3, p3

    int-to-byte p4, p4

    const/4 v1, 0x4

    :try_start_16
    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte p1, v1, v2

    const/4 p1, 0x1

    aput-byte p2, v1, p1

    const/4 p1, 0x2

    aput-byte p3, v1, p1

    const/4 p1, 0x3

    aput-byte p4, v1, p1

    invoke-static {v0, v1}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object p1

    check-cast p1, Ljava/net/Inet4Address;

    sget-object p2, Lae/a;->a:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    invoke-virtual {p2, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_33
    .catch Ljava/net/UnknownHostException; {:try_start_16 .. :try_end_33} :catch_34

    return-object p1

    :catch_34
    move-exception p0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static b(CIIII)Ljava/net/Inet6Address;
    .registers 16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ".root-servers.net"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x20

    int-to-byte v1, v1

    const/16 v2, 0x2001

    int-to-byte v2, v2

    shr-int/lit8 v3, p1, 0x8

    int-to-byte v3, v3

    int-to-byte p1, p1

    shr-int/lit8 v4, p2, 0x8

    int-to-byte v4, v4

    int-to-byte p2, p2

    const/4 v5, 0x0

    int-to-byte v6, v5

    int-to-byte v7, v5

    int-to-byte v8, v5

    int-to-byte p3, p3

    int-to-byte v9, v5

    int-to-byte p4, p4

    const/16 v10, 0x10

    :try_start_28
    new-array v10, v10, [B

    aput-byte v1, v10, v5

    const/4 v1, 0x1

    aput-byte v2, v10, v1

    const/4 v1, 0x2

    aput-byte v3, v10, v1

    const/4 v1, 0x3

    aput-byte p1, v10, v1

    const/4 p1, 0x4

    aput-byte v4, v10, p1

    const/4 p1, 0x5

    aput-byte p2, v10, p1

    const/4 p1, 0x6

    aput-byte v6, v10, p1

    const/4 p1, 0x7

    aput-byte v7, v10, p1

    const/16 p1, 0x8

    aput-byte v6, v10, p1

    const/16 p1, 0x9

    aput-byte v7, v10, p1

    const/16 p1, 0xa

    aput-byte v6, v10, p1

    const/16 p1, 0xb

    aput-byte v7, v10, p1

    const/16 p1, 0xc

    aput-byte v8, v10, p1

    const/16 p1, 0xd

    aput-byte p3, v10, p1

    const/16 p1, 0xe

    aput-byte v9, v10, p1

    const/16 p1, 0xf

    aput-byte p4, v10, p1

    invoke-static {v0, v10}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object p1

    check-cast p1, Ljava/net/Inet6Address;

    sget-object p2, Lae/a;->b:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    invoke-virtual {p2, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_70
    .catch Ljava/net/UnknownHostException; {:try_start_28 .. :try_end_70} :catch_71

    return-object p1

    :catch_71
    move-exception p0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
