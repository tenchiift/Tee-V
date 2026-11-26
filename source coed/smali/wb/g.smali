###### Class wb.g (wb.g)
.class public final Lwb/g;
.super Lwb/b;


# instance fields
.field public b:J


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Lwb/b;-><init>()V

    iput p1, p0, Lwb/b;->a:I

    iput-wide p2, p0, Lwb/g;->b:J

    return-void
.end method


# virtual methods
.method public final a()B
    .registers 2

    const/4 v0, 0x4

    return v0
.end method

.method public final b()Z
    .registers 6

    iget-wide v0, p0, Lwb/g;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final c()F
    .registers 3

    iget-wide v0, p0, Lwb/g;->b:J

    long-to-float v0, v0

    return v0
.end method

.method public final d()I
    .registers 3

    iget-wide v0, p0, Lwb/g;->b:J

    long-to-int v1, v0

    return v1
.end method

.method public final e()J
    .registers 3

    iget-wide v0, p0, Lwb/g;->b:J

    return-wide v0
.end method

.method public final f()Ljava/lang/String;
    .registers 3

    iget-wide v0, p0, Lwb/g;->b:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
