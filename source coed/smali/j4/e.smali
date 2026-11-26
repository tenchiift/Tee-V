###### Class j4.e (j4.e)
.class public final Lj4/e;
.super Lj4/d;


# instance fields
.field public final c:Lb5/m;

.field public final d:Lb5/m;

.field public e:I

.field public f:Z

.field public g:I


# direct methods
.method public constructor <init>(Li4/m;)V
    .registers 3

    invoke-direct {p0, p1}, Lj4/d;-><init>(Li4/m;)V

    new-instance p1, Lb5/m;

    sget-object v0, Lb5/k;->a:[B

    invoke-direct {p1, v0}, Lb5/m;-><init>([B)V

    iput-object p1, p0, Lj4/e;->c:Lb5/m;

    new-instance p1, Lb5/m;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Lj4/e;->d:Lb5/m;

    return-void
.end method
