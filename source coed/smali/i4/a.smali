###### Class i4.a (i4.a)
.class public final Li4/a;
.super Ljava/lang/Object;

# interfaces
.implements Li4/l;


# instance fields
.field public final b:I

.field public final c:[I

.field public final d:[J

.field public final e:[J

.field public final f:[J


# direct methods
.method public constructor <init>([I[J[J[J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p1

    iput v0, p0, Li4/a;->b:I

    iput-object p1, p0, Li4/a;->c:[I

    iput-object p2, p0, Li4/a;->d:[J

    iput-object p3, p0, Li4/a;->e:[J

    iput-object p4, p0, Li4/a;->f:[J

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final h(J)J
    .registers 5

    iget-object v0, p0, Li4/a;->f:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Lb5/r;->c([JJZ)I

    move-result p1

    iget-object p2, p0, Li4/a;->d:[J

    aget-wide p1, p2, p1

    return-wide p1
.end method
