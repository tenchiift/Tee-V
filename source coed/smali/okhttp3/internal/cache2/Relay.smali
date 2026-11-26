###### Class okhttp3.internal.cache2.Relay (okhttp3.internal.cache2.Relay)
.class public final Lokhttp3/internal/cache2/Relay;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lokhttp3/internal/cache2/Relay$Companion;

.field private static final FILE_HEADER_SIZE:J = 0x20L

.field public static final PREFIX_CLEAN:Lvd/h;

.field public static final PREFIX_DIRTY:Lvd/h;

.field private static final SOURCE_FILE:I = 0x2

.field private static final SOURCE_UPSTREAM:I = 0x1


# instance fields
.field private final buffer:Lvd/e;

.field private final bufferMaxSize:J

.field private complete:Z

.field private file:Ljava/io/RandomAccessFile;

.field private final metadata:Lvd/h;

.field private sourceCount:I

.field private upstream:Lvd/i0;

.field private final upstreamBuffer:Lvd/e;

.field private upstreamPos:J

.field private upstreamReader:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lokhttp3/internal/cache2/Relay$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lokhttp3/internal/cache2/Relay$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lokhttp3/internal/cache2/Relay;->Companion:Lokhttp3/internal/cache2/Relay$Companion;

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "OkHttp cache v1\n"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lokhttp3/internal/cache2/Relay;->PREFIX_CLEAN:Lvd/h;

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "OkHttp DIRTY :(\n"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lokhttp3/internal/cache2/Relay;->PREFIX_DIRTY:Lvd/h;

    return-void
.end method

.method private constructor <init>(Ljava/io/RandomAccessFile;Lvd/i0;JLvd/h;J)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lokhttp3/internal/cache2/Relay;->file:Ljava/io/RandomAccessFile;

    iput-object p2, p0, Lokhttp3/internal/cache2/Relay;->upstream:Lvd/i0;

    iput-wide p3, p0, Lokhttp3/internal/cache2/Relay;->upstreamPos:J

    iput-object p5, p0, Lokhttp3/internal/cache2/Relay;->metadata:Lvd/h;

    iput-wide p6, p0, Lokhttp3/internal/cache2/Relay;->bufferMaxSize:J

    new-instance p1, Lvd/e;

    invoke-direct {p1}, Lvd/e;-><init>()V

    iput-object p1, p0, Lokhttp3/internal/cache2/Relay;->upstreamBuffer:Lvd/e;

    iget-object p1, p0, Lokhttp3/internal/cache2/Relay;->upstream:Lvd/i0;

    if-nez p1, :cond_1a

    const/4 p1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x0

    :goto_1b
    iput-boolean p1, p0, Lokhttp3/internal/cache2/Relay;->complete:Z

    new-instance p1, Lvd/e;

    invoke-direct {p1}, Lvd/e;-><init>()V

    iput-object p1, p0, Lokhttp3/internal/cache2/Relay;->buffer:Lvd/e;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/io/RandomAccessFile;Lvd/i0;JLvd/h;JLkotlin/jvm/internal/g;)V
    .registers 9

    invoke-direct/range {p0 .. p7}, Lokhttp3/internal/cache2/Relay;-><init>(Ljava/io/RandomAccessFile;Lvd/i0;JLvd/h;J)V

    return-void
.end method

.method public static final synthetic access$writeHeader(Lokhttp3/internal/cache2/Relay;Lvd/h;JJ)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lokhttp3/internal/cache2/Relay;->writeHeader(Lvd/h;JJ)V

    return-void
.end method

.method private final writeHeader(Lvd/h;JJ)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v3, Lvd/e;

    invoke-direct {v3}, Lvd/e;-><init>()V

    invoke-virtual {v3, p1}, Lvd/e;->q(Lvd/h;)V

    invoke-virtual {v3, p2, p3}, Lvd/e;->w(J)V

    invoke-virtual {v3, p4, p5}, Lvd/e;->w(J)V

    iget-wide p1, v3, Lvd/e;->b:J

    const-wide/16 p3, 0x20

    cmp-long p5, p1, p3

    if-nez p5, :cond_29

    new-instance v0, Lokhttp3/internal/cache2/FileOperator;

    iget-object p1, p0, Lokhttp3/internal/cache2/Relay;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    invoke-direct {v0, p1}, Lokhttp3/internal/cache2/FileOperator;-><init>(Ljava/nio/channels/FileChannel;)V

    const-wide/16 v1, 0x0

    const-wide/16 v4, 0x20

    invoke-virtual/range {v0 .. v5}, Lokhttp3/internal/cache2/FileOperator;->write(JLvd/e;J)V

    return-void

    :cond_29
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Failed requirement."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final writeMetadata(J)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v3, Lvd/e;

    invoke-direct {v3}, Lvd/e;-><init>()V

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->metadata:Lvd/h;

    invoke-virtual {v3, v0}, Lvd/e;->q(Lvd/h;)V

    new-instance v0, Lokhttp3/internal/cache2/FileOperator;

    iget-object v1, p0, Lokhttp3/internal/cache2/Relay;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    invoke-direct {v0, v1}, Lokhttp3/internal/cache2/FileOperator;-><init>(Ljava/nio/channels/FileChannel;)V

    const-wide/16 v1, 0x20

    add-long/2addr v1, p1

    iget-object p1, p0, Lokhttp3/internal/cache2/Relay;->metadata:Lvd/h;

    invoke-virtual {p1}, Lvd/h;->p()I

    move-result p1

    int-to-long v4, p1

    invoke-virtual/range {v0 .. v5}, Lokhttp3/internal/cache2/FileOperator;->write(JLvd/e;J)V

    return-void
.end method


# virtual methods
.method public final commit(J)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lokhttp3/internal/cache2/Relay;->writeMetadata(J)V

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->force(Z)V

    sget-object v3, Lokhttp3/internal/cache2/Relay;->PREFIX_CLEAN:Lvd/h;

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->metadata:Lvd/h;

    invoke-virtual {v0}, Lvd/h;->p()I

    move-result v0

    int-to-long v6, v0

    move-object v2, p0

    move-wide v4, p1

    invoke-direct/range {v2 .. v7}, Lokhttp3/internal/cache2/Relay;->writeHeader(Lvd/h;JJ)V

    iget-object p1, v2, Lokhttp3/internal/cache2/Relay;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/channels/FileChannel;->force(Z)V

    monitor-enter p0

    const/4 p1, 0x1

    :try_start_26
    iput-boolean p1, v2, Lokhttp3/internal/cache2/Relay;->complete:Z

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_36

    monitor-exit p0

    iget-object p1, v2, Lokhttp3/internal/cache2/Relay;->upstream:Lvd/i0;

    if-eqz p1, :cond_32

    invoke-static {p1}, Lokhttp3/internal/Util;->closeQuietly(Ljava/io/Closeable;)V

    :cond_32
    const/4 p1, 0x0

    iput-object p1, v2, Lokhttp3/internal/cache2/Relay;->upstream:Lvd/i0;

    return-void

    :catchall_36
    move-exception v0

    move-object p1, v0

    monitor-exit p0

    throw p1
.end method

.method public final getBuffer()Lvd/e;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->buffer:Lvd/e;

    return-object v0
.end method

.method public final getBufferMaxSize()J
    .registers 3

    iget-wide v0, p0, Lokhttp3/internal/cache2/Relay;->bufferMaxSize:J

    return-wide v0
.end method

.method public final getComplete()Z
    .registers 2

    iget-boolean v0, p0, Lokhttp3/internal/cache2/Relay;->complete:Z

    return v0
.end method

.method public final getFile()Ljava/io/RandomAccessFile;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->file:Ljava/io/RandomAccessFile;

    return-object v0
.end method

.method public final getSourceCount()I
    .registers 2

    iget v0, p0, Lokhttp3/internal/cache2/Relay;->sourceCount:I

    return v0
.end method

.method public final getUpstream()Lvd/i0;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->upstream:Lvd/i0;

    return-object v0
.end method

.method public final getUpstreamBuffer()Lvd/e;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->upstreamBuffer:Lvd/e;

    return-object v0
.end method

.method public final getUpstreamPos()J
    .registers 3

    iget-wide v0, p0, Lokhttp3/internal/cache2/Relay;->upstreamPos:J

    return-wide v0
.end method

.method public final getUpstreamReader()Ljava/lang/Thread;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->upstreamReader:Ljava/lang/Thread;

    return-object v0
.end method

.method public final isClosed()Z
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->file:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final metadata()Lvd/h;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->metadata:Lvd/h;

    return-object v0
.end method

.method public final newSource()Lvd/i0;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lokhttp3/internal/cache2/Relay;->file:Ljava/io/RandomAccessFile;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_15

    if-nez v0, :cond_8

    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    :cond_8
    :try_start_8
    iget v0, p0, Lokhttp3/internal/cache2/Relay;->sourceCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lokhttp3/internal/cache2/Relay;->sourceCount:I
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_15

    monitor-exit p0

    new-instance v0, Lokhttp3/internal/cache2/Relay$RelaySource;

    invoke-direct {v0, p0}, Lokhttp3/internal/cache2/Relay$RelaySource;-><init>(Lokhttp3/internal/cache2/Relay;)V

    return-object v0

    :catchall_15
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final setComplete(Z)V
    .registers 2

    iput-boolean p1, p0, Lokhttp3/internal/cache2/Relay;->complete:Z

    return-void
.end method

.method public final setFile(Ljava/io/RandomAccessFile;)V
    .registers 2

    iput-object p1, p0, Lokhttp3/internal/cache2/Relay;->file:Ljava/io/RandomAccessFile;

    return-void
.end method

.method public final setSourceCount(I)V
    .registers 2

    iput p1, p0, Lokhttp3/internal/cache2/Relay;->sourceCount:I

    return-void
.end method

.method public final setUpstream(Lvd/i0;)V
    .registers 2

    iput-object p1, p0, Lokhttp3/internal/cache2/Relay;->upstream:Lvd/i0;

    return-void
.end method

.method public final setUpstreamPos(J)V
    .registers 3

    iput-wide p1, p0, Lokhttp3/internal/cache2/Relay;->upstreamPos:J

    return-void
.end method

.method public final setUpstreamReader(Ljava/lang/Thread;)V
    .registers 2

    iput-object p1, p0, Lokhttp3/internal/cache2/Relay;->upstreamReader:Ljava/lang/Thread;

    return-void
.end method

###### Class okhttp3.internal.cache2.Relay.Companion (okhttp3.internal.cache2.Relay$Companion)
.class public final Lokhttp3/internal/cache2/Relay$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lokhttp3/internal/cache2/Relay$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final edit(Ljava/io/File;Lvd/i0;Lvd/h;J)Lokhttp3/internal/cache2/Relay;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    invoke-direct {v1, p1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Lokhttp3/internal/cache2/Relay;

    const-wide/16 v3, 0x0

    const/4 v8, 0x0

    move-object v2, p2

    move-object v5, p3

    move-wide v6, p4

    invoke-direct/range {v0 .. v8}, Lokhttp3/internal/cache2/Relay;-><init>(Ljava/io/RandomAccessFile;Lvd/i0;JLvd/h;JLkotlin/jvm/internal/g;)V

    const-wide/16 p1, 0x0

    invoke-virtual {v1, p1, p2}, Ljava/io/RandomAccessFile;->setLength(J)V

    sget-object v3, Lokhttp3/internal/cache2/Relay;->PREFIX_DIRTY:Lvd/h;

    const-wide/16 v4, -0x1

    const-wide/16 v6, -0x1

    move-object v2, v0

    invoke-static/range {v2 .. v7}, Lokhttp3/internal/cache2/Relay;->access$writeHeader(Lokhttp3/internal/cache2/Relay;Lvd/h;JJ)V

    return-object v0
.end method

.method public final read(Ljava/io/File;)Lokhttp3/internal/cache2/Relay;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    invoke-direct {v1, p1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Lokhttp3/internal/cache2/FileOperator;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    invoke-direct {v2, p1}, Lokhttp3/internal/cache2/FileOperator;-><init>(Ljava/nio/channels/FileChannel;)V

    new-instance v5, Lvd/e;

    invoke-direct {v5}, Lvd/e;-><init>()V

    const-wide/16 v3, 0x0

    const-wide/16 v6, 0x20

    invoke-virtual/range {v2 .. v7}, Lokhttp3/internal/cache2/FileOperator;->read(JLvd/e;J)V

    sget-object p1, Lokhttp3/internal/cache2/Relay;->PREFIX_CLEAN:Lvd/h;

    invoke-virtual {p1}, Lvd/h;->p()I

    move-result v0

    int-to-long v3, v0

    invoke-virtual {v5, v3, v4}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object v0

    invoke-virtual {v0, p1}, Lvd/h;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_51

    invoke-virtual {v5}, Lvd/e;->readLong()J

    move-result-wide v8

    invoke-virtual {v5}, Lvd/e;->readLong()J

    move-result-wide v6

    new-instance v5, Lvd/e;

    invoke-direct {v5}, Lvd/e;-><init>()V

    const-wide/16 v3, 0x20

    add-long/2addr v3, v8

    invoke-virtual/range {v2 .. v7}, Lokhttp3/internal/cache2/FileOperator;->read(JLvd/e;J)V

    iget-wide v2, v5, Lvd/e;->b:J

    invoke-virtual {v5, v2, v3}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object v5

    new-instance v0, Lokhttp3/internal/cache2/Relay;

    const-wide/16 v6, 0x0

    move-wide v3, v8

    const/4 v8, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v8}, Lokhttp3/internal/cache2/Relay;-><init>(Ljava/io/RandomAccessFile;Lvd/i0;JLvd/h;JLkotlin/jvm/internal/g;)V

    return-object v0

    :cond_51
    new-instance p1, Ljava/io/IOException;

    const-string v0, "unreadable cache file"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class okhttp3.internal.cache2.Relay.RelaySource (okhttp3.internal.cache2.Relay$RelaySource)
.class public final Lokhttp3/internal/cache2/Relay$RelaySource;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/i0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "RelaySource"
.end annotation


# instance fields
.field private fileOperator:Lokhttp3/internal/cache2/FileOperator;

.field private sourcePos:J

.field final synthetic this$0:Lokhttp3/internal/cache2/Relay;

.field private final timeout:Lvd/j0;


# direct methods
.method public constructor <init>(Lokhttp3/internal/cache2/Relay;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lvd/j0;

    invoke-direct {v0}, Lvd/j0;-><init>()V

    iput-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->timeout:Lvd/j0;

    new-instance v0, Lokhttp3/internal/cache2/FileOperator;

    invoke-virtual {p1}, Lokhttp3/internal/cache2/Relay;->getFile()Ljava/io/RandomAccessFile;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    invoke-direct {v0, p1}, Lokhttp3/internal/cache2/FileOperator;-><init>(Ljava/nio/channels/FileChannel;)V

    iput-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    if-nez v0, :cond_5

    goto :goto_2d

    :cond_5
    const/4 v0, 0x0

    iput-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    iget-object v1, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v1

    :try_start_b
    invoke-virtual {v1}, Lokhttp3/internal/cache2/Relay;->getSourceCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lokhttp3/internal/cache2/Relay;->setSourceCount(I)V

    invoke-virtual {v1}, Lokhttp3/internal/cache2/Relay;->getSourceCount()I

    move-result v2

    if-nez v2, :cond_25

    invoke-virtual {v1}, Lokhttp3/internal/cache2/Relay;->getFile()Ljava/io/RandomAccessFile;

    move-result-object v2

    invoke-virtual {v1, v0}, Lokhttp3/internal/cache2/Relay;->setFile(Ljava/io/RandomAccessFile;)V

    move-object v0, v2

    goto :goto_25

    :catchall_23
    move-exception v0

    goto :goto_2e

    :cond_25
    :goto_25
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_27
    .catchall {:try_start_b .. :try_end_27} :catchall_23

    monitor-exit v1

    if-eqz v0, :cond_2d

    invoke-static {v0}, Lokhttp3/internal/Util;->closeQuietly(Ljava/io/Closeable;)V

    :cond_2d
    :goto_2d
    return-void

    :goto_2e
    monitor-exit v1

    throw v0
.end method

.method public read(Lvd/e;J)J
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v2, p2

    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    if-eqz v0, :cond_154

    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v4

    :goto_b
    :try_start_b
    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v5

    iget-wide v7, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    const/4 v0, 0x2

    const-wide/16 v9, -0x1

    cmp-long v11, v7, v5

    if-nez v11, :cond_38

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getComplete()Z

    move-result v5
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_2c

    if-eqz v5, :cond_20

    monitor-exit v4

    return-wide v9

    :cond_20
    :try_start_20
    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamReader()Ljava/lang/Thread;

    move-result-object v5

    if-eqz v5, :cond_2f

    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->timeout:Lvd/j0;

    invoke-virtual {v0, v4}, Lvd/j0;->waitUntilNotified(Ljava/lang/Object;)V

    goto :goto_b

    :catchall_2c
    move-exception v0

    goto/16 :goto_152

    :cond_2f
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v4, v5}, Lokhttp3/internal/cache2/Relay;->setUpstreamReader(Ljava/lang/Thread;)V

    const/4 v5, 0x1

    goto :goto_4a

    :cond_38
    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v5

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lvd/e;

    move-result-object v7

    iget-wide v7, v7, Lvd/e;->b:J

    sub-long/2addr v5, v7

    iget-wide v7, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J
    :try_end_45
    .catchall {:try_start_20 .. :try_end_45} :catchall_2c

    cmp-long v11, v7, v5

    if-gez v11, :cond_133

    const/4 v5, 0x2

    :goto_4a
    monitor-exit v4

    const-wide/16 v6, 0x20

    if-ne v5, v0, :cond_6d

    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v0}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v4

    iget-wide v8, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    sub-long/2addr v4, v8

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    iget-object v8, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    iget-wide v2, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    add-long v9, v2, v6

    move-object/from16 v11, p1

    invoke-virtual/range {v8 .. v13}, Lokhttp3/internal/cache2/FileOperator;->read(JLvd/e;J)V

    iget-wide v2, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    add-long/2addr v2, v12

    iput-wide v2, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    return-wide v12

    :cond_6d
    const/4 v4, 0x0

    :try_start_6e
    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v0}, Lokhttp3/internal/cache2/Relay;->getUpstream()Lvd/i0;

    move-result-object v0

    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v5}, Lokhttp3/internal/cache2/Relay;->getUpstreamBuffer()Lvd/e;

    move-result-object v5

    iget-object v8, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v8}, Lokhttp3/internal/cache2/Relay;->getBufferMaxSize()J

    move-result-wide v11

    invoke-interface {v0, v5, v11, v12}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v11

    cmp-long v0, v11, v9

    if-nez v0, :cond_a4

    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v0}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lokhttp3/internal/cache2/Relay;->commit(J)V
    :try_end_91
    .catchall {:try_start_6e .. :try_end_91} :catchall_a1

    iget-object v2, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v2

    :try_start_94
    invoke-virtual {v2, v4}, Lokhttp3/internal/cache2/Relay;->setUpstreamReader(Ljava/lang/Thread;)V

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_9c
    .catchall {:try_start_94 .. :try_end_9c} :catchall_9e

    monitor-exit v2

    return-wide v9

    :catchall_9e
    move-exception v0

    monitor-exit v2

    throw v0

    :catchall_a1
    move-exception v0

    goto/16 :goto_123

    :cond_a4
    :try_start_a4
    invoke-static {v11, v12, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v18

    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v0}, Lokhttp3/internal/cache2/Relay;->getUpstreamBuffer()Lvd/e;

    move-result-object v14

    const-wide/16 v15, 0x0

    move-object/from16 v17, p1

    invoke-virtual/range {v14 .. v19}, Lvd/e;->h(JLvd/e;J)V

    move-wide/from16 v2, v18

    iget-wide v8, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    add-long/2addr v8, v2

    iput-wide v8, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    iget-object v13, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v0}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v8

    add-long v14, v8, v6

    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v0}, Lokhttp3/internal/cache2/Relay;->getUpstreamBuffer()Lvd/e;

    move-result-object v0

    invoke-virtual {v0}, Lvd/e;->b()Lvd/e;

    move-result-object v16

    move-wide/from16 v17, v11

    invoke-virtual/range {v13 .. v18}, Lokhttp3/internal/cache2/FileOperator;->write(JLvd/e;J)V

    move-wide/from16 v5, v17

    iget-object v7, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v7
    :try_end_da
    .catchall {:try_start_a4 .. :try_end_da} :catchall_a1

    :try_start_da
    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lvd/e;

    move-result-object v0

    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getUpstreamBuffer()Lvd/e;

    move-result-object v8

    invoke-virtual {v0, v8, v5, v6}, Lvd/e;->write(Lvd/e;J)V

    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lvd/e;

    move-result-object v0

    iget-wide v8, v0, Lvd/e;->b:J

    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getBufferMaxSize()J

    move-result-wide v10

    cmp-long v0, v8, v10

    if-lez v0, :cond_108

    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lvd/e;

    move-result-object v0

    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lvd/e;

    move-result-object v8

    iget-wide v8, v8, Lvd/e;->b:J

    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getBufferMaxSize()J

    move-result-wide v10

    sub-long/2addr v8, v10

    invoke-virtual {v0, v8, v9}, Lvd/e;->skip(J)V

    goto :goto_108

    :catchall_106
    move-exception v0

    goto :goto_121

    :cond_108
    :goto_108
    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v8

    add-long/2addr v8, v5

    invoke-virtual {v7, v8, v9}, Lokhttp3/internal/cache2/Relay;->setUpstreamPos(J)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_112
    .catchall {:try_start_da .. :try_end_112} :catchall_106

    :try_start_112
    monitor-exit v7
    :try_end_113
    .catchall {:try_start_112 .. :try_end_113} :catchall_a1

    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v5

    :try_start_116
    invoke-virtual {v5, v4}, Lokhttp3/internal/cache2/Relay;->setUpstreamReader(Ljava/lang/Thread;)V

    invoke-virtual {v5}, Ljava/lang/Object;->notifyAll()V
    :try_end_11c
    .catchall {:try_start_116 .. :try_end_11c} :catchall_11e

    monitor-exit v5

    return-wide v2

    :catchall_11e
    move-exception v0

    monitor-exit v5

    throw v0

    :goto_121
    :try_start_121
    monitor-exit v7

    throw v0
    :try_end_123
    .catchall {:try_start_121 .. :try_end_123} :catchall_a1

    :goto_123
    iget-object v2, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v2

    :try_start_126
    invoke-virtual {v2, v4}, Lokhttp3/internal/cache2/Relay;->setUpstreamReader(Ljava/lang/Thread;)V

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    sget-object v3, Lcc/r;->a:Lcc/r;
    :try_end_12e
    .catchall {:try_start_126 .. :try_end_12e} :catchall_130

    monitor-exit v2

    throw v0

    :catchall_130
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_133
    :try_start_133
    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v7

    iget-wide v9, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    sub-long/2addr v7, v9

    invoke-static {v2, v3, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    move-wide v2, v5

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lvd/e;

    move-result-object v5

    iget-wide v6, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    sub-long/2addr v6, v2

    move-object/from16 v8, p1

    invoke-virtual/range {v5 .. v10}, Lvd/e;->h(JLvd/e;J)V

    iget-wide v2, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    add-long/2addr v2, v9

    iput-wide v2, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J
    :try_end_150
    .catchall {:try_start_133 .. :try_end_150} :catchall_2c

    monitor-exit v4

    return-wide v9

    :goto_152
    monitor-exit v4

    throw v0

    :cond_154
    const-string v0, "Check failed."

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->timeout:Lvd/j0;

    return-object v0
.end method
