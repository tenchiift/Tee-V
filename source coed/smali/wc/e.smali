###### Class wc.e (wc.e)
.class public final Lwc/e;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;
.implements Lwc/d;


# static fields
.field public static final a:Lwc/e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lwc/e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwc/e;->a:Lwc/e;

    return-void
.end method


# virtual methods
.method public final bridge synthetic a(I)Lwc/h;
    .registers 2

    sget-object p1, Lwc/e;->a:Lwc/e;

    return-object p1
.end method

.method public final bridge synthetic b(I)Lwc/h;
    .registers 2

    sget-object p1, Lwc/e;->a:Lwc/e;

    return-object p1
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 2

    sget-object v0, Ldc/t;->a:Ldc/t;

    return-object v0
.end method
