###### Class va.b (va.b)
.class public abstract Lva/b;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Object;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public a:Lt3/h;

.field public final b:Lva/b$a;


# direct methods
.method public constructor <init>(Lva/b$a;)V
    .registers 2

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p1, p0, Lva/b;->b:Lva/b$a;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object p1, p0, Lva/b;->a:Lt3/h;

    if-eqz p1, :cond_a

    const/4 v0, 0x0

    iput-object v0, p1, Lt3/h;->c:Ljava/lang/Object;

    invoke-virtual {p1}, Lt3/h;->a()V

    :cond_a
    return-void
.end method

.method public bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lva/b;->a(Ljava/lang/String;)V

    return-void
.end method

###### Class va.b.a (va.b$a)
.class public interface abstract Lva/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation
