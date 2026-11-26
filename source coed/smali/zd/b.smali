###### Class zd.b (zd.b)
.class public final Lzd/b;
.super Lk7/c;


# instance fields
.field public a:J

.field public b:J

.field public c:J

.field public final d:Lzd/a;


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lzd/b;->a:J

    iput-wide v0, p0, Lzd/b;->b:J

    iput-wide v0, p0, Lzd/b;->c:J

    new-instance v0, Lzd/a;

    const/16 v1, 0x282

    const/16 v2, 0xb

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lzd/b;->d:Lzd/a;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 10

    iget-object v0, p0, Lzd/b;->d:Lzd/a;

    invoke-virtual {v0}, Ljava/util/AbstractMap;->size()I

    move-result v0

    iget-wide v1, p0, Lzd/b;->c:J

    iget-wide v3, p0, Lzd/b;->a:J

    iget-wide v5, p0, Lzd/b;->b:J

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "LRUCache{usage="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/512, hits="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", misses="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", expires="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-static {v7, v5, v6, v0}, La0/g;->d(Ljava/lang/StringBuilder;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
