###### Class bd.c (bd.c)
.class public final Lbd/c;
.super Lic/c;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.channels.BufferedChannel"
    f = "BufferedChannel.kt"
    l = {
        0x2fa
    }
    m = "receiveCatching-JP2dKIU$suspendImpl"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lbd/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbd/b<",
            "TE;>;"
        }
    .end annotation
.end field

.field public c:I


# direct methods
.method public constructor <init>(Lbd/b;Lic/c;)V
    .registers 3

    iput-object p1, p0, Lbd/c;->b:Lbd/b;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lbd/c;->a:Ljava/lang/Object;

    iget p1, p0, Lbd/c;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lbd/c;->c:I

    iget-object p1, p0, Lbd/c;->b:Lbd/b;

    invoke-static {p1, p0}, Lbd/b;->C(Lbd/b;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_14

    return-object p1

    :cond_14
    new-instance v0, Lbd/k;

    invoke-direct {v0, p1}, Lbd/k;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
