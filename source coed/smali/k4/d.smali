###### Class k4.d (k4.d)
.class public final Lk4/d;
.super Ljava/lang/Object;

# interfaces
.implements Lk4/c$a;


# instance fields
.field public final b:[J

.field public final c:[J

.field public final d:J


# direct methods
.method public constructor <init>(J[J[J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lk4/d;->b:[J

    iput-object p4, p0, Lk4/d;->c:[J

    iput-wide p1, p0, Lk4/d;->d:J

    return-void
.end method


# virtual methods
.method public final a(J)J
    .registers 5

    iget-object v0, p0, Lk4/d;->c:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Lb5/r;->c([JJZ)I

    move-result p1

    iget-object p2, p0, Lk4/d;->b:[J

    aget-wide p1, p2, p1

    return-wide p1
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Lk4/d;->d:J

    return-wide v0
.end method

.method public final h(J)J
    .registers 5

    iget-object v0, p0, Lk4/d;->b:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Lb5/r;->c([JJZ)I

    move-result p1

    iget-object p2, p0, Lk4/d;->c:[J

    aget-wide p1, p2, p1

    return-wide p1
.end method
