###### Class q4.g (q4.g)
.class public final Lq4/g;
.super Lq4/i;


# instance fields
.field public final c:I

.field public final d:I

.field public final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lq4/g$a;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Z

.field public final g:J


# direct methods
.method public constructor <init>(Ljava/lang/String;IIZLjava/util/List;)V
    .registers 8

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lq4/i;-><init>(Ljava/lang/String;I)V

    iput p2, p0, Lq4/g;->c:I

    iput p3, p0, Lq4/g;->d:I

    iput-boolean p4, p0, Lq4/g;->f:Z

    iput-object p5, p0, Lq4/g;->e:Ljava/util/List;

    invoke-interface {p5}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2d

    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v0

    invoke-interface {p5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq4/g$a;

    iget-wide p2, p1, Lq4/g$a;->d:J

    iget-wide p4, p1, Lq4/g$a;->b:D

    const-wide v0, 0x412e848000000000L    # 1000000.0

    mul-double p4, p4, v0

    double-to-long p4, p4

    add-long/2addr p2, p4

    iput-wide p2, p0, Lq4/g;->g:J

    return-void

    :cond_2d
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lq4/g;->g:J

    return-void
.end method

###### Class q4.g.a (q4.g$a)
.class public final Lq4/g$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:D

.field public final c:I

.field public final d:J

.field public final e:Z

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:J

.field public final i:J


# direct methods
.method public constructor <init>(Ljava/lang/String;DIJZLjava/lang/String;Ljava/lang/String;JJ)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/g$a;->a:Ljava/lang/String;

    iput-wide p2, p0, Lq4/g$a;->b:D

    iput p4, p0, Lq4/g$a;->c:I

    iput-wide p5, p0, Lq4/g$a;->d:J

    iput-boolean p7, p0, Lq4/g$a;->e:Z

    iput-object p8, p0, Lq4/g$a;->f:Ljava/lang/String;

    iput-object p9, p0, Lq4/g$a;->g:Ljava/lang/String;

    iput-wide p10, p0, Lq4/g$a;->h:J

    iput-wide p12, p0, Lq4/g$a;->i:J

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 7

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-wide v2, p0, Lq4/g$a;->d:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long p1, v2, v0

    if-gez p1, :cond_18

    const/4 p1, -0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method
