###### Class com.google.android.exoplayer2.source.rtsp.g (com.google.android.exoplayer2.source.rtsp.g)
.class public final Lcom/google/android/exoplayer2/source/rtsp/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final g:Ljava/nio/charset/Charset;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/rtsp/d$b;

.field public final b:Lc7/x;

.field public final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/google/android/exoplayer2/source/rtsp/g$a;",
            ">;"
        }
    .end annotation
.end field

.field public d:Lcom/google/android/exoplayer2/source/rtsp/g$e;

.field public e:Ljava/net/Socket;

.field public volatile f:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lp9/c;->c:Ljava/nio/charset/Charset;

    sput-object v0, Lcom/google/android/exoplayer2/source/rtsp/g;->g:Ljava/nio/charset/Charset;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/d$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->a:Lcom/google/android/exoplayer2/source/rtsp/d$b;

    new-instance p1, Lc7/x;

    const-string v0, "ExoPlayer:RtspMessageChannel:ReceiverLoader"

    invoke-direct {p1, v0}, Lc7/x;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->b:Lc7/x;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    invoke-static {p1}, Lj$/util/DesugarCollections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->c:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final a(Ljava/net/Socket;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->e:Ljava/net/Socket;

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/g$e;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/google/android/exoplayer2/source/rtsp/g$e;-><init>(Lcom/google/android/exoplayer2/source/rtsp/g;Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->d:Lcom/google/android/exoplayer2/source/rtsp/g$e;

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/g$d;

    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/google/android/exoplayer2/source/rtsp/g$d;-><init>(Lcom/google/android/exoplayer2/source/rtsp/g;Ljava/io/InputStream;)V

    new-instance p1, Lcom/google/android/exoplayer2/source/rtsp/g$b;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->b:Lc7/x;

    invoke-virtual {v2, v0, p1, v1}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    return-void
.end method

.method public final close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->f:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    :try_start_6
    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->d:Lcom/google/android/exoplayer2/source/rtsp/g$e;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/source/rtsp/g$e;->close()V

    goto :goto_10

    :catchall_e
    move-exception v1

    goto :goto_20

    :cond_10
    :goto_10
    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->b:Lc7/x;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lc7/x;->e(Lc7/x$e;)V

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->e:Ljava/net/Socket;

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_e

    :cond_1d
    iput-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->f:Z

    return-void

    :goto_20
    iput-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g;->f:Z

    throw v1
.end method

###### Class com.google.android.exoplayer2.source.rtsp.g.a (com.google.android.exoplayer2.source.rtsp.g$a)
.class public interface abstract Lcom/google/android/exoplayer2/source/rtsp/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract g([B)V
.end method

###### Class com.google.android.exoplayer2.source.rtsp.g.b (com.google.android.exoplayer2.source.rtsp.g$b)
.class public final Lcom/google/android/exoplayer2/source/rtsp/g$b;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/x$a<",
        "Lcom/google/android/exoplayer2/source/rtsp/g$d;",
        ">;"
    }
.end annotation


# virtual methods
.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 8

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/g$d;

    sget-object p1, Lc7/x;->e:Lc7/x$b;

    return-object p1
.end method

.method public final bridge synthetic m(Lc7/x$d;JJZ)V
    .registers 7

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/g$d;

    return-void
.end method

.method public final bridge synthetic p(Lc7/x$d;JJ)V
    .registers 6

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/g$d;

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.g.c (com.google.android.exoplayer2.source.rtsp.g$c)
.class public final Lcom/google/android/exoplayer2/source/rtsp/g$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:I

.field public c:J


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->a:Ljava/util/ArrayList;

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b:I

    return-void
.end method

.method public static b(BLjava/io/DataInputStream;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte p0, v1, v2

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result p0

    const/4 v3, 0x1

    aput-byte p0, v1, v3

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    :goto_15
    aget-byte p0, v1, v2

    const/16 v4, 0xd

    if-ne p0, v4, :cond_27

    aget-byte p0, v1, v3

    const/16 v4, 0xa

    if-eq p0, v4, :cond_22

    goto :goto_27

    :cond_22
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :cond_27
    :goto_27
    aget-byte p0, v1, v3

    aput-byte p0, v1, v2

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result p0

    aput-byte p0, v1, v3

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_15
.end method


# virtual methods
.method public final a([B)Lq9/r;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lq9/r<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-lt v0, v3, :cond_18

    array-length v0, p1

    sub-int/2addr v0, v3

    aget-byte v0, p1, v0

    const/16 v4, 0xd

    if-ne v0, v4, :cond_18

    array-length v0, p1

    sub-int/2addr v0, v2

    aget-byte v0, p1, v0

    const/16 v4, 0xa

    if-ne v0, v4, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    invoke-static {v0}, Ld7/a;->b(Z)V

    new-instance v0, Ljava/lang/String;

    array-length v4, p1

    sub-int/2addr v4, v3

    sget-object v5, Lcom/google/android/exoplayer2/source/rtsp/g;->g:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->a:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b:I

    if-eq v1, v2, :cond_7c

    if-ne v1, v3, :cond_76

    :try_start_30
    sget-object v1, Lcom/google/android/exoplayer2/source/rtsp/h;->c:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    const-wide/16 v4, -0x1

    if-eqz v3, :cond_4c

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_49
    .catch Ljava/lang/NumberFormatException; {:try_start_30 .. :try_end_49} :catch_4a

    goto :goto_4d

    :catch_4a
    move-exception p1

    goto :goto_71

    :cond_4c
    move-wide v6, v4

    :goto_4d
    cmp-long v1, v6, v4

    if-eqz v1, :cond_53

    iput-wide v6, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->c:J

    :cond_53
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_96

    iget-wide v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->c:J

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_65

    const/4 p1, 0x3

    iput p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b:I

    goto :goto_96

    :cond_65
    invoke-static {p1}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v0

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    iput v2, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b:I

    iput-wide v3, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->c:J

    return-object v0

    :goto_71
    invoke-static {p1, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_76
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_7c
    sget-object p1, Lcom/google/android/exoplayer2/source/rtsp/h;->a:Ljava/util/regex/Pattern;

    invoke-virtual {p1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-nez p1, :cond_94

    sget-object p1, Lcom/google/android/exoplayer2/source/rtsp/h;->b:Ljava/util/regex/Pattern;

    invoke-virtual {p1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-eqz p1, :cond_96

    :cond_94
    iput v3, p0, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b:I

    :cond_96
    :goto_96
    const/4 p1, 0x0

    return-object p1
.end method

###### Class com.google.android.exoplayer2.source.rtsp.g.d (com.google.android.exoplayer2.source.rtsp.g$d)
.class public final Lcom/google/android/exoplayer2/source/rtsp/g$d;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public final a:Ljava/io/DataInputStream;

.field public final b:Lcom/google/android/exoplayer2/source/rtsp/g$c;

.field public volatile c:Z

.field public final synthetic d:Lcom/google/android/exoplayer2/source/rtsp/g;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/g;Ljava/io/InputStream;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->d:Lcom/google/android/exoplayer2/source/rtsp/g;

    new-instance p1, Ljava/io/DataInputStream;

    invoke-direct {p1, p2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->a:Ljava/io/DataInputStream;

    new-instance p1, Lcom/google/android/exoplayer2/source/rtsp/g$c;

    invoke-direct {p1}, Lcom/google/android/exoplayer2/source/rtsp/g$c;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->b:Lcom/google/android/exoplayer2/source/rtsp/g$c;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->c:Z

    if-nez v0, :cond_e2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    const/16 v1, 0x24

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3c

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->a:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v1

    new-array v3, v1, [B

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->a:Ljava/io/DataInputStream;

    invoke-virtual {v4, v3, v2, v1}, Ljava/io/DataInputStream;->readFully([BII)V

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->d:Lcom/google/android/exoplayer2/source/rtsp/g;

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/rtsp/g;->c:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/source/rtsp/g$a;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->d:Lcom/google/android/exoplayer2/source/rtsp/g;

    iget-boolean v1, v1, Lcom/google/android/exoplayer2/source/rtsp/g;->f:Z

    if-nez v1, :cond_0

    invoke-interface {v0, v3}, Lcom/google/android/exoplayer2/source/rtsp/g$a;->g([B)V

    goto :goto_0

    :cond_3c
    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->d:Lcom/google/android/exoplayer2/source/rtsp/g;

    iget-boolean v1, v1, Lcom/google/android/exoplayer2/source/rtsp/g;->f:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->d:Lcom/google/android/exoplayer2/source/rtsp/g;

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/rtsp/g;->a:Lcom/google/android/exoplayer2/source/rtsp/d$b;

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->b:Lcom/google/android/exoplayer2/source/rtsp/g$c;

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->a:Ljava/io/DataInputStream;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v4}, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b(BLjava/io/DataInputStream;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/google/android/exoplayer2/source/rtsp/g$c;->a([B)Lq9/r;

    move-result-object v0

    :goto_55
    if-nez v0, :cond_d5

    iget v0, v3, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b:I

    const/4 v5, 0x3

    if-ne v0, v5, :cond_c8

    iget-wide v6, v3, Lcom/google/android/exoplayer2/source/rtsp/g$c;->c:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_c0

    invoke-static {v6, v7}, Ls9/a;->a(J)I

    move-result v0

    const/4 v6, -0x1

    const/4 v7, 0x1

    if-eq v0, v6, :cond_6e

    const/4 v6, 0x1

    goto :goto_6f

    :cond_6e
    const/4 v6, 0x0

    :goto_6f
    invoke-static {v6}, Ld7/a;->d(Z)V

    new-array v6, v0, [B

    invoke-virtual {v4, v6, v2, v0}, Ljava/io/DataInputStream;->readFully([BII)V

    iget-object v10, v3, Lcom/google/android/exoplayer2/source/rtsp/g$c;->a:Ljava/util/ArrayList;

    iget v11, v3, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b:I

    if-ne v11, v5, :cond_7f

    const/4 v5, 0x1

    goto :goto_80

    :cond_7f
    const/4 v5, 0x0

    :goto_80
    invoke-static {v5}, Ld7/a;->d(Z)V

    if-lez v0, :cond_b8

    add-int/lit8 v5, v0, -0x1

    aget-byte v11, v6, v5

    const/16 v12, 0xa

    if-ne v11, v12, :cond_b8

    if-le v0, v7, :cond_9f

    add-int/lit8 v0, v0, -0x2

    aget-byte v11, v6, v0

    const/16 v12, 0xd

    if-ne v11, v12, :cond_9f

    new-instance v5, Ljava/lang/String;

    sget-object v11, Lcom/google/android/exoplayer2/source/rtsp/g;->g:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v2, v0, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    goto :goto_a7

    :cond_9f
    new-instance v0, Ljava/lang/String;

    sget-object v11, Lcom/google/android/exoplayer2/source/rtsp/g;->g:Ljava/nio/charset/Charset;

    invoke-direct {v0, v6, v2, v5, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    move-object v5, v0

    :goto_a7
    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v10}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v0

    iget-object v5, v3, Lcom/google/android/exoplayer2/source/rtsp/g$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    iput v7, v3, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b:I

    iput-wide v8, v3, Lcom/google/android/exoplayer2/source/rtsp/g$c;->c:J

    goto :goto_55

    :cond_b8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Message body is empty or does not end with a LF."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Expects a greater than zero Content-Length."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c8
    invoke-virtual {v4}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    invoke-static {v0, v4}, Lcom/google/android/exoplayer2/source/rtsp/g$c;->b(BLjava/io/DataInputStream;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/google/android/exoplayer2/source/rtsp/g$c;->a([B)Lq9/r;

    move-result-object v0

    goto :goto_55

    :cond_d5
    iget-object v2, v1, Lcom/google/android/exoplayer2/source/rtsp/d$b;->a:Landroid/os/Handler;

    new-instance v3, Landroidx/mediarouter/media/t;

    const/4 v4, 0x5

    invoke-direct {v3, v4, v1, v0}, Landroidx/mediarouter/media/t;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_0

    :cond_e2
    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g$d;->c:Z

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.g.e (com.google.android.exoplayer2.source.rtsp.g$e)
.class public final Lcom/google/android/exoplayer2/source/rtsp/g$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation


# instance fields
.field public final a:Ljava/io/OutputStream;

.field public final b:Landroid/os/HandlerThread;

.field public final c:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/g;Ljava/io/OutputStream;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/g$e;->a:Ljava/io/OutputStream;

    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "ExoPlayer:RtspMessageChannel:Sender"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/g$e;->b:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/g$e;->c:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 4

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/g$e;->b:Landroid/os/HandlerThread;

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/applovin/impl/ia;

    const/4 v2, 0x6

    invoke-direct {v1, v0, v2}, Lcom/applovin/impl/ia;-><init>(Ljava/lang/Object;I)V

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/g$e;->c:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :try_start_10
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_13} :catch_14

    return-void

    :catch_14
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method
