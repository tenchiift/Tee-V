###### Class o7.j (o7.j)
.class public final Lo7/j;
.super Ljava/lang/Object;

# interfaces
.implements Lo7/o;


# instance fields
.field public final synthetic a:Lo7/o;

.field public final synthetic b:Lo7/n;


# direct methods
.method public constructor <init>(Lo7/n;Lo7/o;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/j;->b:Lo7/n;

    iput-object p2, p0, Lo7/j;->a:Lo7/o;

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 4

    iget-object v0, p0, Lo7/j;->a:Lo7/o;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lo7/o;->a(J)V

    :cond_7
    return-void
.end method

.method public final e(Ljava/lang/Object;JI)V
    .registers 7

    iget-object v0, p0, Lo7/j;->b:Lo7/n;

    const/4 v1, 0x0

    iput-object v1, v0, Lo7/n;->g:Ljava/lang/Long;

    iget-object v0, p0, Lo7/j;->a:Lo7/o;

    if-eqz v0, :cond_c

    invoke-interface {v0, p1, p2, p3, p4}, Lo7/o;->e(Ljava/lang/Object;JI)V

    :cond_c
    return-void
.end method
