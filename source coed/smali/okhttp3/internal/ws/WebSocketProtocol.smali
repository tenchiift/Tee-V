###### Class okhttp3.internal.ws.WebSocketProtocol (okhttp3.internal.ws.WebSocketProtocol)
.class public final Lokhttp3/internal/ws/WebSocketProtocol;
.super Ljava/lang/Object;


# static fields
.field public static final ACCEPT_MAGIC:Ljava/lang/String; = "258EAFA5-E914-47DA-95CA-C5AB0DC85B11"

.field public static final B0_FLAG_FIN:I = 0x80

.field public static final B0_FLAG_RSV1:I = 0x40

.field public static final B0_FLAG_RSV2:I = 0x20

.field public static final B0_FLAG_RSV3:I = 0x10

.field public static final B0_MASK_OPCODE:I = 0xf

.field public static final B1_FLAG_MASK:I = 0x80

.field public static final B1_MASK_LENGTH:I = 0x7f

.field public static final CLOSE_CLIENT_GOING_AWAY:I = 0x3e9

.field public static final CLOSE_MESSAGE_MAX:J = 0x7bL

.field public static final CLOSE_NO_STATUS_CODE:I = 0x3ed

.field public static final INSTANCE:Lokhttp3/internal/ws/WebSocketProtocol;

.field public static final OPCODE_BINARY:I = 0x2

.field public static final OPCODE_CONTINUATION:I = 0x0

.field public static final OPCODE_CONTROL_CLOSE:I = 0x8

.field public static final OPCODE_CONTROL_PING:I = 0x9

.field public static final OPCODE_CONTROL_PONG:I = 0xa

.field public static final OPCODE_FLAG_CONTROL:I = 0x8

.field public static final OPCODE_TEXT:I = 0x1

.field public static final PAYLOAD_BYTE_MAX:J = 0x7dL

.field public static final PAYLOAD_LONG:I = 0x7f

.field public static final PAYLOAD_SHORT:I = 0x7e

.field public static final PAYLOAD_SHORT_MAX:J = 0xffffL


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lokhttp3/internal/ws/WebSocketProtocol;

    invoke-direct {v0}, Lokhttp3/internal/ws/WebSocketProtocol;-><init>()V

    sput-object v0, Lokhttp3/internal/ws/WebSocketProtocol;->INSTANCE:Lokhttp3/internal/ws/WebSocketProtocol;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final acceptHeader(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "258EAFA5-E914-47DA-95CA-C5AB0DC85B11"

    invoke-static {p1, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Ljava/security/MessageDigest;->update([BII)V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    new-instance v0, Lvd/h;

    invoke-direct {v0, p1}, Lvd/h;-><init>([B)V

    invoke-virtual {v0}, Lvd/h;->k()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final closeCodeExceptionMessage(I)Ljava/lang/String;
    .registers 4

    const/16 v0, 0x3e8

    if-lt p1, v0, :cond_25

    const/16 v0, 0x1388

    if-lt p1, v0, :cond_9

    goto :goto_25

    :cond_9
    const/16 v0, 0x3ec

    if-gt v0, p1, :cond_12

    const/16 v0, 0x3ef

    if-ge p1, v0, :cond_12

    goto :goto_1a

    :cond_12
    const/16 v0, 0x3f7

    if-gt v0, p1, :cond_23

    const/16 v0, 0xbb8

    if-ge p1, v0, :cond_23

    :goto_1a
    const-string v0, "Code "

    const-string v1, " is reserved and may not be used."

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_23
    const/4 p1, 0x0

    return-object p1

    :cond_25
    :goto_25
    const-string v0, "Code must be in range [1000,5000): "

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final toggleMask(Lvd/e$a;[B)V
    .registers 10

    array-length v0, p2

    const/4 v1, 0x0

    :cond_2
    iget-object v2, p1, Lvd/e$a;->e:[B

    iget v3, p1, Lvd/e$a;->f:I

    iget v4, p1, Lvd/e$a;->g:I

    if-eqz v2, :cond_1a

    :goto_a
    if-ge v3, v4, :cond_1a

    rem-int/2addr v1, v0

    aget-byte v5, v2, v3

    aget-byte v6, p2, v1

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v2, v3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_1a
    iget-wide v2, p1, Lvd/e$a;->d:J

    iget-object v4, p1, Lvd/e$a;->a:Lvd/e;

    iget-wide v4, v4, Lvd/e;->b:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_3d

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-nez v6, :cond_31

    const-wide/16 v2, 0x0

    :goto_2c
    invoke-virtual {p1, v2, v3}, Lvd/e$a;->b(J)I

    move-result v2

    goto :goto_39

    :cond_31
    iget v4, p1, Lvd/e$a;->g:I

    iget v5, p1, Lvd/e$a;->f:I

    sub-int/2addr v4, v5

    int-to-long v4, v4

    add-long/2addr v2, v4

    goto :goto_2c

    :goto_39
    const/4 v3, -0x1

    if-ne v2, v3, :cond_2

    return-void

    :cond_3d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "no more bytes"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final validateCloseCode(I)V
    .registers 3

    invoke-virtual {p0, p1}, Lokhttp3/internal/ws/WebSocketProtocol;->closeCodeExceptionMessage(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
