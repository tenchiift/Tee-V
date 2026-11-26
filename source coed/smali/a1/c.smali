###### Class a1.c (a1.c)
.class public final La1/c;
.super La1/j0;


# instance fields
.field public final a:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final b:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    invoke-direct {p0}, La1/j0;-><init>()V

    iput-object p1, p0, La1/c;->a:Ljava/lang/Object;

    iput p2, p0, La1/c;->b:I

    return-void
.end method
