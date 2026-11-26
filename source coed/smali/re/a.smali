###### Class re.a (re.a)
.class public final Lre/a;
.super Lre/c;


# instance fields
.field public final c:Ljava/util/zip/CRC32;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v0, p0, Lre/a;->c:Ljava/util/zip/CRC32;

    const/4 v0, 0x4

    iput v0, p0, Lre/c;->a:I

    const-string v0, "CRC32"

    iput-object v0, p0, Lre/c;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()[B
    .registers 5

    const/4 v0, 0x4

    new-array v0, v0, [B

    iget-object v1, p0, Lre/a;->c:Ljava/util/zip/CRC32;

    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    long-to-int v3, v2

    const/4 v2, 0x0

    invoke-static {v2, v0, v3}, Lcd/q0;->j(I[BI)V

    invoke-virtual {v1}, Ljava/util/zip/CRC32;->reset()V

    return-object v0
.end method

.method public final c([BII)V
    .registers 5

    iget-object v0, p0, Lre/a;->c:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    return-void
.end method
