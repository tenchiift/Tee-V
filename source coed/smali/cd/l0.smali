###### Class cd.l0 (cd.l0)
.class public final Lcd/l0;
.super Lic/c;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.SharedFlowImpl"
    f = "SharedFlow.kt"
    l = {
        0x17e,
        0x185,
        0x188
    }
    m = "collect$suspendImpl"
.end annotation


# instance fields
.field public a:Lcd/k0;

.field public b:Lcd/e;

.field public c:Lcd/n0;

.field public d:Lzc/j1;

.field public synthetic e:Ljava/lang/Object;

.field public final synthetic f:Lcd/k0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/k0<",
            "TT;>;"
        }
    .end annotation
.end field

.field public g:I


# direct methods
.method public constructor <init>(Lcd/k0;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/k0<",
            "TT;>;",
            "Lgc/d<",
            "-",
            "Lcd/l0;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcd/l0;->f:Lcd/k0;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/l0;->e:Ljava/lang/Object;

    iget p1, p0, Lcd/l0;->g:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/l0;->g:I

    iget-object p1, p0, Lcd/l0;->f:Lcd/k0;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lcd/k0;->i(Lcd/k0;Lcd/e;Lgc/d;)V

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method
