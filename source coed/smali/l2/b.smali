###### Class l2.b (l2.b)
.class public final Ll2/b;
.super Ljava/lang/Object;

# interfaces
.implements Lk2/n;


# instance fields
.field public final c:Landroidx/lifecycle/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/x<",
            "Lk2/n$a;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lv2/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv2/c<",
            "Lk2/n$a$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroidx/lifecycle/x;

    invoke-direct {v0}, Landroidx/lifecycle/x;-><init>()V

    iput-object v0, p0, Ll2/b;->c:Landroidx/lifecycle/x;

    new-instance v0, Lv2/c;

    invoke-direct {v0}, Lv2/a;-><init>()V

    iput-object v0, p0, Ll2/b;->d:Lv2/c;

    sget-object v0, Lk2/n;->b:Lk2/n$a$b;

    invoke-virtual {p0, v0}, Ll2/b;->a(Lk2/n$a;)V

    return-void
.end method


# virtual methods
.method public final a(Lk2/n$a;)V
    .registers 4

    iget-object v0, p0, Ll2/b;->c:Landroidx/lifecycle/x;

    invoke-virtual {v0, p1}, Landroidx/lifecycle/x;->j(Ljava/lang/Object;)V

    instance-of v0, p1, Lk2/n$a$c;

    iget-object v1, p0, Ll2/b;->d:Lv2/c;

    if-eqz v0, :cond_11

    check-cast p1, Lk2/n$a$c;

    invoke-virtual {v1, p1}, Lv2/c;->i(Ljava/lang/Object;)Z

    return-void

    :cond_11
    instance-of v0, p1, Lk2/n$a$a;

    if-eqz v0, :cond_1c

    check-cast p1, Lk2/n$a$a;

    iget-object p1, p1, Lk2/n$a$a;->a:Ljava/lang/Throwable;

    invoke-virtual {v1, p1}, Lv2/c;->j(Ljava/lang/Throwable;)Z

    :cond_1c
    return-void
.end method
