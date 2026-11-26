###### Class j6.e (j6.e)
.class public final Lj6/e;
.super Ljava/lang/Object;

# interfaces
.implements Lj6/c;


# instance fields
.field public final a:Ll5/c;

.field public final b:J


# direct methods
.method public constructor <init>(Ll5/c;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj6/e;->a:Ll5/c;

    iput-wide p2, p0, Lj6/e;->b:J

    return-void
.end method


# virtual methods
.method public final a(J)J
    .registers 5

    iget-object v0, p0, Lj6/e;->a:Ll5/c;

    iget-object v0, v0, Ll5/c;->e:[J

    long-to-int p2, p1

    aget-wide p1, v0, p2

    iget-wide v0, p0, Lj6/e;->b:J

    sub-long/2addr p1, v0

    return-wide p1
.end method

.method public final b(JJ)J
    .registers 5

    iget-wide p3, p0, Lj6/e;->b:J

    add-long/2addr p1, p3

    iget-object p3, p0, Lj6/e;->a:Ll5/c;

    iget-object p3, p3, Ll5/c;->e:[J

    const/4 p4, 0x1

    invoke-static {p3, p1, p2, p4}, Ld7/j0;->f([JJZ)I

    move-result p1

    int-to-long p1, p1

    return-wide p1
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final e(JJ)J
    .registers 5

    iget-object p3, p0, Lj6/e;->a:Ll5/c;

    iget-object p3, p3, Ll5/c;->d:[J

    long-to-int p2, p1

    aget-wide p1, p3, p2

    return-wide p1
.end method

.method public final f(JJ)J
    .registers 5

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public final i(JJ)J
    .registers 5

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    return-wide p1
.end method

.method public final j(J)Lk6/i;
    .registers 9

    new-instance v0, Lk6/i;

    iget-object v1, p0, Lj6/e;->a:Ll5/c;

    iget-object v2, v1, Ll5/c;->c:[J

    long-to-int p2, p1

    aget-wide v3, v2, p2

    iget-object p1, v1, Ll5/c;->b:[I

    aget p1, p1, p2

    int-to-long p1, p1

    const/4 v1, 0x0

    move-wide v2, v3

    move-wide v4, p1

    invoke-direct/range {v0 .. v5}, Lk6/i;-><init>(Ljava/lang/String;JJ)V

    return-object v0
.end method

.method public final k(J)J
    .registers 3

    iget-object p1, p0, Lj6/e;->a:Ll5/c;

    iget p1, p1, Ll5/c;->a:I

    int-to-long p1, p1

    return-wide p1
.end method

.method public final n(JJ)J
    .registers 5

    iget-object p1, p0, Lj6/e;->a:Ll5/c;

    iget p1, p1, Ll5/c;->a:I

    int-to-long p1, p1

    return-wide p1
.end method
