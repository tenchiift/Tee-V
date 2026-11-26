###### Class cd.v0 (cd.v0)
.class public final Lcd/v0;
.super Lic/c;


# instance fields
.field public a:Lcd/w0;

.field public b:Ldd/n;

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lcd/w0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/w0<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public e:I


# direct methods
.method public constructor <init>(Lcd/w0;Lic/c;)V
    .registers 3

    iput-object p1, p0, Lcd/v0;->d:Lcd/w0;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/v0;->c:Ljava/lang/Object;

    iget p1, p0, Lcd/v0;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/v0;->e:I

    iget-object p1, p0, Lcd/v0;->d:Lcd/w0;

    invoke-virtual {p1, p0}, Lcd/w0;->a(Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
