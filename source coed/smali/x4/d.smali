###### Class x4.d (x4.d)
.class public final Lx4/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:F

.field public final b:F

.field public final c:I

.field public final d:F


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x1

    const/high16 v1, -0x80000000

    invoke-direct {p0, v0, v0, v0, v1}, Lx4/d;-><init>(FFFI)V

    return-void
.end method

.method public constructor <init>(FFFI)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lx4/d;->a:F

    iput p2, p0, Lx4/d;->b:F

    iput p4, p0, Lx4/d;->c:I

    iput p3, p0, Lx4/d;->d:F

    return-void
.end method
