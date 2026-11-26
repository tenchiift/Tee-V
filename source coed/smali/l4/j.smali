###### Class l4.j (l4.j)
.class public final Ll4/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:[J

.field public final c:[I

.field public final d:I

.field public final e:[J

.field public final f:[I


# direct methods
.method public constructor <init>([J[II[J[I)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p2

    array-length v1, p4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    invoke-static {v0}, La1/h;->d(Z)V

    array-length v0, p1

    array-length v1, p4

    if-ne v0, v1, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    invoke-static {v0}, La1/h;->d(Z)V

    array-length v0, p5

    array-length v1, p4

    if-ne v0, v1, :cond_1e

    const/4 v2, 0x1

    :cond_1e
    invoke-static {v2}, La1/h;->d(Z)V

    iput-object p1, p0, Ll4/j;->b:[J

    iput-object p2, p0, Ll4/j;->c:[I

    iput p3, p0, Ll4/j;->d:I

    iput-object p4, p0, Ll4/j;->e:[J

    iput-object p5, p0, Ll4/j;->f:[I

    array-length p1, p1

    iput p1, p0, Ll4/j;->a:I

    return-void
.end method
