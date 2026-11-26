###### Class f5.a (f5.a)
.class public abstract Lf5/a;
.super Ljava/lang/Object;


# instance fields
.field public a:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lf5/a;->a:I

    return-void
.end method


# virtual methods
.method public c(I)V
    .registers 3

    iget v0, p0, Lf5/a;->a:I

    or-int/2addr p1, v0

    iput p1, p0, Lf5/a;->a:I

    return-void
.end method

.method public f()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lf5/a;->a:I

    return-void
.end method

.method public g(I)Z
    .registers 3

    iget v0, p0, Lf5/a;->a:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method
