###### Class bd.d (bd.d)
.class public final Lbd/d;
.super Lic/c;


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lbd/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbd/b<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public c:I


# direct methods
.method public constructor <init>(Lbd/b;Lic/c;)V
    .registers 3

    iput-object p1, p0, Lbd/d;->b:Lbd/b;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lbd/d;->a:Ljava/lang/Object;

    iget p1, p0, Lbd/d;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lbd/d;->c:I

    sget-object p1, Lbd/b;->b:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    iget-object v0, p0, Lbd/d;->b:Lbd/b;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move-object v5, p0

    invoke-virtual/range {v0 .. v5}, Lbd/b;->D(Lbd/l;IJLic/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_1b

    return-object p1

    :cond_1b
    new-instance v0, Lbd/k;

    invoke-direct {v0, p1}, Lbd/k;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
