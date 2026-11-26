###### Class d3.f (d3.f)
.class public final Ld3/f;
.super Lic/c;


# instance fields
.field public a:Ld3/a;

.field public b:Ld3/k;

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ld3/a;

.field public e:I


# direct methods
.method public constructor <init>(Ld3/a;Lic/c;)V
    .registers 3

    iput-object p1, p0, Ld3/f;->d:Ld3/a;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Ld3/f;->c:Ljava/lang/Object;

    iget p1, p0, Ld3/f;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ld3/f;->e:I

    iget-object p1, p0, Ld3/f;->d:Ld3/a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ld3/a;->a(Ld3/k;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
