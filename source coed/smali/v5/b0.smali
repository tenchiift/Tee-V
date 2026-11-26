###### Class v5.b0 (v5.b0)
.class public final Lv5/b0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ld7/g0;

.field public final b:Ld7/x;

.field public c:Z

.field public d:Z

.field public e:Z

.field public f:J

.field public g:J

.field public h:J


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/g0;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ld7/g0;-><init>(J)V

    iput-object v0, p0, Lv5/b0;->a:Ld7/g0;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/b0;->f:J

    iput-wide v0, p0, Lv5/b0;->g:J

    iput-wide v0, p0, Lv5/b0;->h:J

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Lv5/b0;->b:Ld7/x;

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;)V
    .registers 5

    sget-object v0, Ld7/j0;->f:[B

    iget-object v1, p0, Lv5/b0;->b:Ld7/x;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v2, v0

    invoke-virtual {v1, v2, v0}, Ld7/x;->y(I[B)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lv5/b0;->c:Z

    invoke-interface {p1}, Ll5/i;->d()V

    return-void
.end method
