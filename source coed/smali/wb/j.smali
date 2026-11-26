###### Class wb.j (wb.j)
.class public abstract Lwb/j;
.super Lwb/b;


# instance fields
.field public b:Ljava/lang/Object;

.field public c:I

.field public d:I

.field public e:Z


# direct methods
.method public constructor <init>(IILjava/lang/Object;IZ)V
    .registers 6

    invoke-direct {p0}, Lwb/b;-><init>()V

    iput p1, p0, Lwb/j;->c:I

    iput p2, p0, Lwb/b;->a:I

    iput-object p3, p0, Lwb/j;->b:Ljava/lang/Object;

    iput p4, p0, Lwb/j;->d:I

    iput-boolean p5, p0, Lwb/j;->e:Z

    return-void
.end method
