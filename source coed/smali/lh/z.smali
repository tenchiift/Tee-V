###### Class lh.z (lh.z)
.class public final Llh/z;
.super Lic/c;


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Llh/a0;

.field public c:I


# direct methods
.method public constructor <init>(Llh/a0;Lic/c;)V
    .registers 3

    iput-object p1, p0, Llh/z;->b:Llh/a0;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Llh/z;->a:Ljava/lang/Object;

    iget p1, p0, Llh/z;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Llh/z;->c:I

    iget-object p1, p0, Llh/z;->b:Llh/a0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Llh/a0;->a(Ld3/k;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
