###### Class v4.b (v4.b)
.class public final Lv4/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public final a:J

.field public final b:Z

.field public final c:[Lf5/a;


# direct methods
.method public constructor <init>(JZ[Lf5/a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lv4/b;->a:J

    iput-boolean p3, p0, Lv4/b;->b:Z

    iput-object p4, p0, Lv4/b;->c:[Lf5/a;

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 6

    check-cast p1, Lv4/b;

    iget-wide v0, p0, Lv4/b;->a:J

    iget-wide v2, p1, Lv4/b;->a:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_f

    const/4 p1, 0x0

    return p1

    :cond_f
    if-lez p1, :cond_13

    const/4 p1, 0x1

    return p1

    :cond_13
    const/4 p1, -0x1

    return p1
.end method
