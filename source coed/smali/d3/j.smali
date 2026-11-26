###### Class d3.j (d3.j)
.class public final Ld3/j;
.super Lic/c;


# instance fields
.field public a:Ld3/k;

.field public b:Ld3/i;

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ld3/k;

.field public e:I


# direct methods
.method public constructor <init>(Ld3/k;Lic/c;)V
    .registers 3

    iput-object p1, p0, Ld3/j;->d:Ld3/k;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Ld3/j;->c:Ljava/lang/Object;

    iget p1, p0, Ld3/j;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ld3/j;->e:I

    iget-object p1, p0, Ld3/j;->d:Ld3/k;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ld3/k;->c(Lh3/g;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
