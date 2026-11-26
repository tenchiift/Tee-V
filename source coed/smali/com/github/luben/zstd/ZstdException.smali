###### Class com.github.luben.zstd.ZstdException (com.github.luben.zstd.ZstdException)
.class public Lcom/github/luben/zstd/ZstdException;
.super Ljava/lang/RuntimeException;


# instance fields
.field private code:J


# direct methods
.method public constructor <init>(J)V
    .registers 5

    invoke-static {p1, p2}, Lcom/github/luben/zstd/Zstd;->getErrorCode(J)J

    move-result-wide v0

    invoke-static {p1, p2}, Lcom/github/luben/zstd/Zstd;->getErrorName(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lcom/github/luben/zstd/ZstdException;-><init>(JLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;)V
    .registers 4

    invoke-direct {p0, p3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    iput-wide p1, p0, Lcom/github/luben/zstd/ZstdException;->code:J

    return-void
.end method


# virtual methods
.method public getErrorCode()J
    .registers 3

    iget-wide v0, p0, Lcom/github/luben/zstd/ZstdException;->code:J

    return-wide v0
.end method
