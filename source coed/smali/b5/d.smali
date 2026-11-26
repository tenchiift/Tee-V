###### Class b5.d (b5.d)
.class public final Lb5/d;
.super Ljava/lang/Object;

# interfaces
.implements Li4/l;


# instance fields
.field public final synthetic b:J

.field public final synthetic c:J

.field public final synthetic d:Lb5/e;


# direct methods
.method public constructor <init>(Lb5/e;JJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb5/d;->d:Lb5/e;

    iput-wide p2, p0, Lb5/d;->b:J

    iput-wide p4, p0, Lb5/d;->c:J

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final h(J)J
    .registers 6

    iget-wide v0, p0, Lb5/d;->b:J

    mul-long p1, p1, v0

    const-wide/32 v0, 0xf4240

    div-long/2addr p1, v0

    iget-object v0, p0, Lb5/d;->d:Lb5/e;

    iget-object v1, v0, Lb5/e;->a:[J

    const/4 v2, 0x1

    invoke-static {v1, p1, p2, v2}, Lb5/r;->c([JJZ)I

    move-result p1

    iget-object p2, v0, Lb5/e;->b:[J

    aget-wide p1, p2, p1

    iget-wide v0, p0, Lb5/d;->c:J

    add-long/2addr v0, p1

    return-wide v0
.end method
