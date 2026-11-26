###### Class kd.g (kd.g)
.class public final Lkd/g;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    const-string v0, "GMT"

    invoke-static {v0}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "E, dd MMM yyyy HH:mm:ss z"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "EEEE, dd-MMM-yy HH:mm:ss z"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "E MMM d HH:mm:ss yyyy"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    return-void
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;)Ljava/net/URL;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p2, :cond_d

    const-string v1, "http://"

    invoke-static {p2, v1, v0}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-ne v1, v0, :cond_d

    goto/16 :goto_82

    :cond_d
    const/16 v1, 0x3f

    invoke-static {p1, v1}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1

    const-string v1, "/"

    const/4 v2, 0x0

    invoke-static {p2, v1, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    const/4 v4, 0x7

    const/16 v5, 0x2f

    if-eqz v3, :cond_49

    const/4 v0, 0x4

    invoke-static {p1, v5, v4, v0}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v0

    if-gez v0, :cond_2b

    invoke-static {p1, p2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_82

    :cond_2b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_41

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_82

    :cond_41
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "null cannot be cast to non-null type java.lang.String"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_49
    invoke-static {p1, v1, v2}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_82

    :cond_54
    const/4 v1, 0x6

    invoke-static {p1, v5, v2, v1}, Lxc/n;->L(Ljava/lang/CharSequence;CII)I

    move-result v1

    if-le v1, v4, :cond_70

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr v1, v0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_82

    :cond_70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_82
    invoke-static {p0, p2}, Lkd/g;->b(ILjava/lang/String;)Ljava/net/URL;

    move-result-object p0

    return-object p0
.end method

.method public static b(ILjava/lang/String;)Ljava/net/URL;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    :try_start_d
    invoke-static {p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    instance-of v2, v2, Ljava/net/Inet6Address;
    :try_end_13
    .catch Ljava/net/UnknownHostException; {:try_start_d .. :try_end_13} :catch_14

    goto :goto_16

    :catch_14
    nop

    const/4 v2, 0x0

    :goto_16
    if-nez v2, :cond_19

    goto :goto_5c

    :cond_19
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5d

    if-eq v3, v4, :cond_28

    goto :goto_5c

    :cond_28
    const-string v3, "%"

    const/4 v5, 0x6

    invoke-static {p1, v3, v1, v1, v5}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v3

    const/16 v5, 0x25

    if-gez v3, :cond_48

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v3, p0, v4}, Landroidx/appcompat/widget/y;->f(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object p0

    :goto_46
    move-object p1, p0

    goto :goto_5c

    :cond_48
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v2, p0, v4}, Landroidx/appcompat/widget/y;->f(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object p0

    goto :goto_46

    :goto_5c
    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result p0

    invoke-virtual {v0}, Ljava/net/URL;->getDefaultPort()I

    move-result v1

    const-string v2, "://"

    if-eq v1, p0, :cond_9a

    if-gtz p0, :cond_6b

    goto :goto_9a

    :cond_6b
    new-instance p0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3a

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    goto :goto_bc

    :cond_9a
    :goto_9a
    new-instance p0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    :goto_bc
    return-object p0
.end method

###### Class kd.g.a (kd.g$a)
.class public final enum Lkd/g$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lkd/g$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum c:Lkd/g$a;

.field public static final enum d:Lkd/g$a;

.field public static final enum e:Lkd/g$a;

.field public static final synthetic f:[Lkd/g$a;


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 67

    new-instance v0, Lkd/g$a;

    const-string v1, "Invalid"

    const/4 v2, 0x0

    const-string v3, "HTTP_INVALID"

    invoke-direct {v0, v2, v3, v2, v1}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lkd/g$a;->c:Lkd/g$a;

    new-instance v1, Lkd/g$a;

    const/16 v3, 0x64

    const-string v4, "Continue"

    const/4 v5, 0x1

    const-string v6, "HTTP_CONTINUE"

    invoke-direct {v1, v5, v6, v3, v4}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v3, Lkd/g$a;

    const/16 v4, 0x65

    const-string v6, "Switching Protocols"

    const/4 v7, 0x2

    const-string v8, "HTTP_SWITCH_PROTOCOL"

    invoke-direct {v3, v7, v8, v4, v6}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v4, Lkd/g$a;

    const/16 v6, 0xc8

    const-string v8, "OK"

    const/4 v9, 0x3

    const-string v10, "HTTP_OK"

    invoke-direct {v4, v9, v10, v6, v8}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lkd/g$a;->d:Lkd/g$a;

    new-instance v6, Lkd/g$a;

    const/16 v8, 0xc9

    const-string v10, "Created"

    const/4 v11, 0x4

    const-string v12, "HTTP_CREATED"

    invoke-direct {v6, v11, v12, v8, v10}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v8, Lkd/g$a;

    const/16 v10, 0xca

    const-string v12, "Accepted"

    const/4 v13, 0x5

    const-string v14, "HTTP_ACCEPTED"

    invoke-direct {v8, v13, v14, v10, v12}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v10, Lkd/g$a;

    const/16 v12, 0xcb

    const-string v14, "Non-Authoritative Information"

    const/4 v15, 0x6

    const/16 v16, 0x0

    const-string v2, "HTTP_NOT_AUTHORITATIVE"

    invoke-direct {v10, v15, v2, v12, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v2, Lkd/g$a;

    const/16 v12, 0xcc

    const-string v14, "No Content"

    const/16 v17, 0x1

    const/4 v5, 0x7

    const/16 v18, 0x2

    const-string v7, "HTTP_NO_CONTENT"

    invoke-direct {v2, v5, v7, v12, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v7, Lkd/g$a;

    const/16 v12, 0xcd

    const-string v14, "Reset Content"

    const/16 v19, 0x7

    const/16 v5, 0x8

    const/16 v20, 0x3

    const-string v9, "HTTP_RESET"

    invoke-direct {v7, v5, v9, v12, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v9, Lkd/g$a;

    const/16 v12, 0xce

    const-string v14, "Partial Content"

    const/16 v21, 0x8

    const/16 v5, 0x9

    const/16 v22, 0x4

    const-string v11, "HTTP_PARTIAL"

    invoke-direct {v9, v5, v11, v12, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v11, Lkd/g$a;

    const/16 v12, 0x12c

    const-string v14, "Multiple Choices"

    const/16 v23, 0x9

    const/16 v5, 0xa

    const/16 v24, 0x5

    const-string v13, "HTTP_MULT_CHOICE"

    invoke-direct {v11, v5, v13, v12, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v12, Lkd/g$a;

    const/16 v13, 0x12d

    const-string v14, "Moved Permanently"

    const/16 v25, 0xa

    const/16 v5, 0xb

    const/16 v26, 0x6

    const-string v15, "HTTP_MOVED_PERM"

    invoke-direct {v12, v5, v15, v13, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v13, Lkd/g$a;

    const/16 v14, 0x12e

    const-string v15, "Found"

    const/16 v27, 0xb

    const/16 v5, 0xc

    move-object/from16 v28, v0

    const-string v0, "HTTP_FOUND"

    invoke-direct {v13, v5, v0, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v14, 0x12f

    const-string v15, "See Other"

    const/16 v29, 0xc

    const/16 v5, 0xd

    move-object/from16 v30, v1

    const-string v1, "HTTP_SEE_OTHER"

    invoke-direct {v0, v5, v1, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v14, 0x130

    const-string v15, "Not Modified"

    const/16 v31, 0xd

    const/16 v5, 0xe

    move-object/from16 v32, v0

    const-string v0, "HTTP_NOT_MODIFIED"

    invoke-direct {v1, v5, v0, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v14, 0x131

    const-string v15, "Use Proxy"

    const/16 v33, 0xe

    const/16 v5, 0xf

    move-object/from16 v34, v1

    const-string v1, "HTTP_USE_PROXY"

    invoke-direct {v0, v5, v1, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v14, 0x133

    const-string v15, "Temporary Redirect"

    const/16 v35, 0xf

    const/16 v5, 0x10

    move-object/from16 v36, v0

    const-string v0, "HTTP_TEMP_REDIRECT"

    invoke-direct {v1, v5, v0, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v14, 0x190

    const-string v15, "Bad Request"

    const/16 v37, 0x10

    const/16 v5, 0x11

    move-object/from16 v38, v1

    const-string v1, "HTTP_BAD_REQUEST"

    invoke-direct {v0, v5, v1, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v14, 0x191

    const-string v15, "Unauthorized"

    const/16 v39, 0x11

    const/16 v5, 0x12

    move-object/from16 v40, v0

    const-string v0, "HTTP_UNAUTHORIZED"

    invoke-direct {v1, v5, v0, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v14, 0x192

    const-string v15, "Payment Required"

    const/16 v41, 0x12

    const/16 v5, 0x13

    move-object/from16 v42, v1

    const-string v1, "HTTP_PAYMENT_REQUIRED"

    invoke-direct {v0, v5, v1, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v14, 0x193

    const-string v15, "Forbidden"

    const/16 v43, 0x13

    const/16 v5, 0x14

    move-object/from16 v44, v0

    const-string v0, "HTTP_FORBIDDEN"

    invoke-direct {v1, v5, v0, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v14, 0x194

    const-string v15, "Not Found"

    const/16 v45, 0x14

    const/16 v5, 0x15

    move-object/from16 v46, v1

    const-string v1, "HTTP_NOT_FOUND"

    invoke-direct {v0, v5, v1, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v14, 0x195

    const-string v15, "Method Not Allowed"

    const/16 v47, 0x15

    const/16 v5, 0x16

    move-object/from16 v48, v0

    const-string v0, "HTTP_BAD_METHOD"

    invoke-direct {v1, v5, v0, v14, v15}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v5, 0x196

    const-string v14, "Not Acceptable"

    const/16 v15, 0x17

    move-object/from16 v49, v1

    const-string v1, "HTTP_NOT_ACCEPTABLE"

    invoke-direct {v0, v15, v1, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v5, 0x197

    const-string v14, "Proxy Authentication Required"

    const/16 v15, 0x18

    move-object/from16 v50, v0

    const-string v0, "HTTP_PROXY_AUTH"

    invoke-direct {v1, v15, v0, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v5, 0x198

    const-string v14, "Request Time-out"

    const/16 v15, 0x19

    move-object/from16 v51, v1

    const-string v1, "HTTP_REQUEST_TIMEOUT"

    invoke-direct {v0, v15, v1, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v5, 0x199

    const-string v14, "Conflict"

    const/16 v15, 0x1a

    move-object/from16 v52, v0

    const-string v0, "HTTP_CONFLICT"

    invoke-direct {v1, v15, v0, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v5, 0x19a

    const-string v14, "Gone"

    const/16 v15, 0x1b

    move-object/from16 v53, v1

    const-string v1, "HTTP_GONE"

    invoke-direct {v0, v15, v1, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v5, 0x19b

    const-string v14, "Length Required"

    const/16 v15, 0x1c

    move-object/from16 v54, v0

    const-string v0, "HTTP_LENGTH_REQUIRED"

    invoke-direct {v1, v15, v0, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v5, 0x19c

    const-string v14, "Precondition Failed"

    const/16 v15, 0x1d

    move-object/from16 v55, v1

    const-string v1, "HTTP_PRECON_FAILED"

    invoke-direct {v0, v15, v1, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v5, 0x19d

    const-string v14, "Request Entity Too Large"

    const/16 v15, 0x1e

    move-object/from16 v56, v0

    const-string v0, "HTTP_ENTITY_TOO_LARGE"

    invoke-direct {v1, v15, v0, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v5, 0x19e

    const-string v14, "Request-URI Too Large"

    const/16 v15, 0x1f

    move-object/from16 v57, v1

    const-string v1, "HTTP_URI_TOO_LONG"

    invoke-direct {v0, v15, v1, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v5, 0x19f

    const-string v14, "Unsupported Media Type"

    const/16 v15, 0x20

    move-object/from16 v58, v0

    const-string v0, "HTTP_UNSUPPORTED_TYPE"

    invoke-direct {v1, v15, v0, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v5, 0x1a0

    const-string v14, "Requested range not satisfiable"

    const/16 v15, 0x21

    move-object/from16 v59, v1

    const-string v1, "HTTP_RANGE_NOT_SATISFIABLE"

    invoke-direct {v0, v15, v1, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v5, 0x1a1

    const-string v14, "Expectation Failed"

    const/16 v15, 0x22

    move-object/from16 v60, v0

    const-string v0, "HTTP_EXPECTATION_FAILED"

    invoke-direct {v1, v15, v0, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v5, 0x1f4

    const-string v14, "Internal Server Error"

    const/16 v15, 0x23

    move-object/from16 v61, v1

    const-string v1, "HTTP_INTERNAL_ERROR"

    invoke-direct {v0, v15, v1, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lkd/g$a;->e:Lkd/g$a;

    new-instance v1, Lkd/g$a;

    const/16 v5, 0x1f5

    const-string v14, "Not Implemented"

    const/16 v15, 0x24

    move-object/from16 v62, v0

    const-string v0, "HTTP_NOT_IMPLEMENTED"

    invoke-direct {v1, v15, v0, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v5, 0x1f6

    const-string v14, "Bad Gateway"

    const/16 v15, 0x25

    move-object/from16 v63, v1

    const-string v1, "HTTP_BAD_GATEWAY"

    invoke-direct {v0, v15, v1, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v5, 0x1f7

    const-string v14, "Service Unavailable"

    const/16 v15, 0x26

    move-object/from16 v64, v0

    const-string v0, "HTTP_UNAVAILABLE"

    invoke-direct {v1, v15, v0, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v0, Lkd/g$a;

    const/16 v5, 0x1f8

    const-string v14, "Gateway Time-out"

    const/16 v15, 0x27

    move-object/from16 v65, v1

    const-string v1, "HTTP_GATEWAY_TIMEOUT"

    invoke-direct {v0, v15, v1, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lkd/g$a;

    const/16 v5, 0x1f9

    const-string v14, "HTTP Version not supported"

    const/16 v15, 0x28

    move-object/from16 v66, v0

    const-string v0, "HTTP_VERSION"

    invoke-direct {v1, v15, v0, v5, v14}, Lkd/g$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    const/16 v0, 0x29

    new-array v0, v0, [Lkd/g$a;

    aput-object v28, v0, v16

    aput-object v30, v0, v17

    aput-object v3, v0, v18

    aput-object v4, v0, v20

    aput-object v6, v0, v22

    aput-object v8, v0, v24

    aput-object v10, v0, v26

    aput-object v2, v0, v19

    aput-object v7, v0, v21

    aput-object v9, v0, v23

    aput-object v11, v0, v25

    aput-object v12, v0, v27

    aput-object v13, v0, v29

    aput-object v32, v0, v31

    aput-object v34, v0, v33

    aput-object v36, v0, v35

    aput-object v38, v0, v37

    aput-object v40, v0, v39

    aput-object v42, v0, v41

    aput-object v44, v0, v43

    aput-object v46, v0, v45

    aput-object v48, v0, v47

    const/16 v2, 0x16

    aput-object v49, v0, v2

    const/16 v2, 0x17

    aput-object v50, v0, v2

    const/16 v2, 0x18

    aput-object v51, v0, v2

    const/16 v2, 0x19

    aput-object v52, v0, v2

    const/16 v2, 0x1a

    aput-object v53, v0, v2

    const/16 v2, 0x1b

    aput-object v54, v0, v2

    const/16 v2, 0x1c

    aput-object v55, v0, v2

    const/16 v2, 0x1d

    aput-object v56, v0, v2

    const/16 v2, 0x1e

    aput-object v57, v0, v2

    const/16 v2, 0x1f

    aput-object v58, v0, v2

    const/16 v2, 0x20

    aput-object v59, v0, v2

    const/16 v2, 0x21

    aput-object v60, v0, v2

    const/16 v2, 0x22

    aput-object v61, v0, v2

    const/16 v2, 0x23

    aput-object v62, v0, v2

    const/16 v2, 0x24

    aput-object v63, v0, v2

    const/16 v2, 0x25

    aput-object v64, v0, v2

    const/16 v2, 0x26

    aput-object v65, v0, v2

    const/16 v2, 0x27

    aput-object v66, v0, v2

    const/16 v2, 0x28

    aput-object v1, v0, v2

    sput-object v0, Lkd/g$a;->f:[Lkd/g$a;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;ILjava/lang/String;)V
    .registers 5

    invoke-direct {p0, p2, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lkd/g$a;->a:I

    iput-object p4, p0, Lkd/g$a;->b:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkd/g$a;
    .registers 2

    const-class v0, Lkd/g$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lkd/g$a;

    return-object p0
.end method

.method public static values()[Lkd/g$a;
    .registers 1

    sget-object v0, Lkd/g$a;->f:[Lkd/g$a;

    invoke-virtual {v0}, [Lkd/g$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lkd/g$a;

    return-object v0
.end method
