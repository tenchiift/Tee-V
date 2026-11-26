###### Class b7.i (b7.i)
.class public final Lb7/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:[Lc5/l1;

.field public final c:[Lcom/google/android/exoplayer2/trackselection/b;

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>([Lc5/l1;[Lcom/google/android/exoplayer2/trackselection/b;Lcom/google/android/exoplayer2/trackselection/c$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb7/i;->b:[Lc5/l1;

    invoke-virtual {p2}, [Lcom/google/android/exoplayer2/trackselection/b;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/google/android/exoplayer2/trackselection/b;

    iput-object p2, p0, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    iput-object p3, p0, Lb7/i;->d:Ljava/lang/Object;

    array-length p1, p1

    iput p1, p0, Lb7/i;->a:I

    return-void
.end method


# virtual methods
.method public final a(Lb7/i;I)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    iget-object v1, p0, Lb7/i;->b:[Lc5/l1;

    aget-object v1, v1, p2

    iget-object v2, p1, Lb7/i;->b:[Lc5/l1;

    aget-object v2, v2, p2

    invoke-static {v1, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    iget-object v1, p0, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    aget-object v1, v1, p2

    iget-object p1, p1, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    aget-object p1, p1, p2

    invoke-static {v1, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    const/4 p1, 0x1

    return p1

    :cond_22
    return v0
.end method

.method public final b(I)Z
    .registers 3

    iget-object v0, p0, Lb7/i;->b:[Lc5/l1;

    aget-object p1, v0, p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method
