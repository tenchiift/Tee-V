###### Class d3.e (d3.e)
.class public final Ld3/e;
.super Lic/c;


# instance fields
.field public a:Ld3/a;

.field public b:Ly2/b;

.field public c:Lh3/g;

.field public d:Ljava/lang/Object;

.field public e:Lh3/l;

.field public f:Ly2/c;

.field public g:Lc3/h;

.field public h:I

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ld3/a;

.field public k:I


# direct methods
.method public constructor <init>(Ld3/a;Lic/c;)V
    .registers 3

    iput-object p1, p0, Ld3/e;->j:Ld3/a;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iput-object p1, p0, Ld3/e;->i:Ljava/lang/Object;

    iget p1, p0, Ld3/e;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ld3/e;->k:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v0, p0, Ld3/e;->j:Ld3/a;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v6, p0

    invoke-virtual/range {v0 .. v6}, Ld3/a;->d(Ly2/b;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
