###### Class kg.d3 (kg.d3)
.class public final Lkg/d3;
.super Ljava/lang/Object;


# static fields
.field public static final e:Lcc/n;

.field public static final f:Lcc/n;

.field public static final g:Lcc/n;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:I

.field public final d:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/m0;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lah/m0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lkg/d3;->e:Lcc/n;

    new-instance v0, Lah/q0;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lah/q0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lkg/d3;->f:Lcc/n;

    new-instance v0, Lah/a3;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lah/a3;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lkg/d3;->g:Lcc/n;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;ILjava/lang/String;)V
    .registers 8

    const-wide v0, 0xaa3500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xaa3800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lkg/d3;->a:Ljava/lang/String;

    iput p1, p0, Lkg/d3;->b:I

    iput p3, p0, Lkg/d3;->c:I

    if-eqz p3, :cond_28

    const/4 p1, 0x1

    if-eq p3, p1, :cond_21

    goto :goto_2e

    :cond_21
    const-string p1, " Transparent"

    invoke-virtual {p4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    goto :goto_2e

    :cond_28
    const-string p1, " Glass"

    invoke-virtual {p4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    :goto_2e
    iput-object p4, p0, Lkg/d3;->d:Ljava/lang/String;

    return-void
.end method

###### Class kg.d3.a (kg.d3$a)
.class public final Lkg/d3$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkg/d3$a$a;
    }
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Lkg/d3$a$a;
    .registers 2

    sget-object v0, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkg/d3$a$a;

    return-object p0
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3

    invoke-static {}, Lkg/d3$a;->c()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkg/g3;

    if-nez p0, :cond_d

    goto :goto_2d

    :cond_d
    sget-object v0, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkg/d3$a$a;

    if-eqz p0, :cond_2d

    iget p0, p0, Lkg/d3$a$a;->d:I

    invoke-static {p0}, Lag/h0;->z(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_2d
    :goto_2d
    const/4 p0, 0x0

    return-object p0
.end method

.method public static c()Ljava/util/Map;
    .registers 4

    const-wide v0, 0x8a4000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkg/g3;->g0:Lkg/g3;

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x8a4300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkg/g3;->h0:Lkg/g3;

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x2

    new-array v0, v0, [Lcc/j;

    const/4 v1, 0x0

    aput-object v3, v0, v1

    const/4 v1, 0x1

    aput-object v2, v0, v1

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

###### Class kg.d3.a.C0266a (kg.d3$a$a)
.class public final Lkg/d3$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(ILjava/lang/String;II)V
    .registers 8

    const-wide v0, 0xb73e00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lkg/d3$a$a;->a:Ljava/lang/String;

    iput p1, p0, Lkg/d3$a$a;->b:I

    iput p3, p0, Lkg/d3$a$a;->c:I

    iput p4, p0, Lkg/d3$a$a;->d:I

    return-void
.end method
