###### Class cd.o0 (cd.o0)
.class public final Lcd/o0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcd/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/d<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:I

.field public final c:Lbd/a;

.field public final d:Lgc/f;


# direct methods
.method public constructor <init>(Lcd/d;ILbd/a;Lgc/f;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/d<",
            "+TT;>;I",
            "Lbd/a;",
            "Lgc/f;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/o0;->a:Lcd/d;

    iput p2, p0, Lcd/o0;->b:I

    iput-object p3, p0, Lcd/o0;->c:Lbd/a;

    iput-object p4, p0, Lcd/o0;->d:Lgc/f;

    return-void
.end method
