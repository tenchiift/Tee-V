###### Class p5.d (p5.d)
.class public final Lp5/d;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/j;


# instance fields
.field public final a:J

.field public final b:Ll5/j;


# direct methods
.method public constructor <init>(JLl5/j;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lp5/d;->a:J

    iput-object p3, p0, Lp5/d;->b:Ll5/j;

    return-void
.end method


# virtual methods
.method public final a(Ll5/u;)V
    .registers 3

    new-instance v0, Lp5/d$a;

    invoke-direct {v0, p0, p1}, Lp5/d$a;-><init>(Lp5/d;Ll5/u;)V

    iget-object p1, p0, Lp5/d;->b:Ll5/j;

    invoke-interface {p1, v0}, Ll5/j;->a(Ll5/u;)V

    return-void
.end method

.method public final b(II)Ll5/w;
    .registers 4

    iget-object v0, p0, Lp5/d;->b:Ll5/j;

    invoke-interface {v0, p1, p2}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    return-object p1
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Lp5/d;->b:Ll5/j;

    invoke-interface {v0}, Ll5/j;->e()V

    return-void
.end method

###### Class p5.d.a (p5.d$a)
.class public final Lp5/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/u;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ll5/u;

.field public final synthetic b:Lp5/d;


# direct methods
.method public constructor <init>(Lp5/d;Ll5/u;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp5/d$a;->b:Lp5/d;

    iput-object p2, p0, Lp5/d$a;->a:Ll5/u;

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    iget-object v0, p0, Lp5/d$a;->a:Ll5/u;

    invoke-interface {v0}, Ll5/u;->c()Z

    move-result v0

    return v0
.end method

.method public final d()J
    .registers 3

    iget-object v0, p0, Lp5/d$a;->a:Ll5/u;

    invoke-interface {v0}, Ll5/u;->d()J

    move-result-wide v0

    return-wide v0
.end method

.method public final g(J)Ll5/u$a;
    .registers 11

    iget-object v0, p0, Lp5/d$a;->a:Ll5/u;

    invoke-interface {v0, p1, p2}, Ll5/u;->g(J)Ll5/u$a;

    move-result-object p1

    new-instance p2, Ll5/u$a;

    new-instance v0, Ll5/v;

    iget-object v1, p1, Ll5/u$a;->a:Ll5/v;

    iget-wide v2, v1, Ll5/v;->a:J

    iget-wide v4, v1, Ll5/v;->b:J

    iget-object v1, p0, Lp5/d$a;->b:Lp5/d;

    iget-wide v6, v1, Lp5/d;->a:J

    add-long/2addr v4, v6

    invoke-direct {v0, v2, v3, v4, v5}, Ll5/v;-><init>(JJ)V

    new-instance v1, Ll5/v;

    iget-object p1, p1, Ll5/u$a;->b:Ll5/v;

    iget-wide v2, p1, Ll5/v;->a:J

    iget-wide v4, p1, Ll5/v;->b:J

    add-long/2addr v4, v6

    invoke-direct {v1, v2, v3, v4, v5}, Ll5/v;-><init>(JJ)V

    invoke-direct {p2, v0, v1}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object p2
.end method
