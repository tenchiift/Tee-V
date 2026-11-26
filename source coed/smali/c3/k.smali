###### Class c3.k (c3.k)
.class public final Lc3/k;
.super Lic/c;


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lc3/j;

.field public c:I


# direct methods
.method public constructor <init>(Lc3/j;Lic/c;)V
    .registers 3

    iput-object p1, p0, Lc3/k;->b:Lc3/j;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lc3/k;->a:Ljava/lang/Object;

    iget p1, p0, Lc3/k;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lc3/k;->c:I

    sget-object p1, Lc3/j;->f:Lokhttp3/CacheControl;

    iget-object p1, p0, Lc3/k;->b:Lc3/j;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lc3/j;->b(Lokhttp3/Request;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
