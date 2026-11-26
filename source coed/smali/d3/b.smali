###### Class d3.b (d3.b)
.class public final Ld3/b;
.super Lic/c;


# instance fields
.field public a:Ld3/a;

.field public b:Lc3/m;

.field public c:Ly2/b;

.field public d:Lh3/g;

.field public e:Ljava/lang/Object;

.field public f:Lh3/l;

.field public g:Ly2/c;

.field public h:Lz2/f;

.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ld3/a;

.field public l:I


# direct methods
.method public constructor <init>(Ld3/a;Lic/c;)V
    .registers 3

    iput-object p1, p0, Ld3/b;->k:Ld3/a;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iput-object p1, p0, Ld3/b;->j:Ljava/lang/Object;

    iget p1, p0, Ld3/b;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ld3/b;->l:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v0, p0, Ld3/b;->k:Ld3/a;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v7, p0

    invoke-static/range {v0 .. v7}, Ld3/a;->b(Ld3/a;Lc3/m;Ly2/b;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
