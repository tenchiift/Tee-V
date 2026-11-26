###### Class a1.a0 (a1.a0)
.class public final La1/a0;
.super Lic/c;


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Lkotlin/jvm/internal/a0;

.field public e:La1/r;

.field public synthetic f:Ljava/lang/Object;

.field public final synthetic g:La1/b0;

.field public h:I


# direct methods
.method public constructor <init>(La1/b0;Lic/c;)V
    .registers 3

    iput-object p1, p0, La1/a0;->g:La1/b0;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, La1/a0;->f:Ljava/lang/Object;

    iget p1, p0, La1/a0;->h:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La1/a0;->h:I

    iget-object p1, p0, La1/a0;->g:La1/b0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, La1/b0;->a(La1/g;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
