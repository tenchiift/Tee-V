###### Class f7.d (f7.d)
.class public final Lf7/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lf7/d$a;

.field public final b:Lf7/d$a;

.field public final c:I

.field public final d:Z


# direct methods
.method public constructor <init>(Lf7/d$a;Lf7/d$a;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf7/d;->a:Lf7/d$a;

    iput-object p2, p0, Lf7/d;->b:Lf7/d$a;

    iput p3, p0, Lf7/d;->c:I

    if-ne p1, p2, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    iput-boolean p1, p0, Lf7/d;->d:Z

    return-void
.end method

###### Class f7.d.a (f7.d$a)
.class public final Lf7/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:[Lf7/d$b;


# direct methods
.method public varargs constructor <init>([Lf7/d$b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf7/d$a;->a:[Lf7/d$b;

    return-void
.end method

###### Class f7.d.b (f7.d$b)
.class public final Lf7/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:[F

.field public final d:[F


# direct methods
.method public constructor <init>(I[F[FI)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lf7/d$b;->a:I

    array-length p1, p2

    int-to-long v0, p1

    const-wide/16 v2, 0x2

    mul-long v0, v0, v2

    array-length p1, p3

    int-to-long v2, p1

    const-wide/16 v4, 0x3

    mul-long v2, v2, v4

    cmp-long p1, v0, v2

    if-nez p1, :cond_17

    const/4 p1, 0x1

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    invoke-static {p1}, Ld7/a;->b(Z)V

    iput-object p2, p0, Lf7/d$b;->c:[F

    iput-object p3, p0, Lf7/d$b;->d:[F

    iput p4, p0, Lf7/d$b;->b:I

    return-void
.end method
