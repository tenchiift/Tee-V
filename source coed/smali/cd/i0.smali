###### Class cd.i0 (cd.i0)
.class public final Lcd/i0;
.super Lcd/a;


# instance fields
.field public final a:Lic/i;


# direct methods
.method public constructor <init>(Lpc/p;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/p<",
            "-",
            "Lcd/e<",
            "-TT;>;-",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p1, Lic/i;

    iput-object p1, p0, Lcd/i0;->a:Lic/i;

    return-void
.end method
