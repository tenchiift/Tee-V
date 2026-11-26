###### Class wc.k (wc.k)
.class public final Lwc/k;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;


# instance fields
.field public final synthetic a:Lic/h;


# direct methods
.method public constructor <init>(Lpc/p;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p1, Lic/h;

    iput-object p1, p0, Lwc/k;->a:Lic/h;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lwc/k;->a:Lic/h;

    invoke-static {v0}, Lag/w;->i(Lpc/p;)Lwc/i;

    move-result-object v0

    return-object v0
.end method
