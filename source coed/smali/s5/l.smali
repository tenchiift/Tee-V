###### Class s5.l (s5.l)
.class public final Ls5/l;
.super Ljava/lang/Object;


# instance fields
.field public a:Ls5/c;

.field public b:J

.field public c:J

.field public d:I

.field public e:I

.field public f:[J

.field public g:[I

.field public h:[I

.field public i:[I

.field public j:[J

.field public k:[Z

.field public l:Z

.field public m:[Z

.field public n:Ls5/k;

.field public final o:Ld7/x;

.field public p:Z

.field public q:J

.field public r:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [J

    iput-object v1, p0, Ls5/l;->f:[J

    new-array v1, v0, [I

    iput-object v1, p0, Ls5/l;->g:[I

    new-array v1, v0, [I

    iput-object v1, p0, Ls5/l;->h:[I

    new-array v1, v0, [I

    iput-object v1, p0, Ls5/l;->i:[I

    new-array v1, v0, [J

    iput-object v1, p0, Ls5/l;->j:[J

    new-array v1, v0, [Z

    iput-object v1, p0, Ls5/l;->k:[Z

    new-array v0, v0, [Z

    iput-object v0, p0, Ls5/l;->m:[Z

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Ls5/l;->o:Ld7/x;

    return-void
.end method
