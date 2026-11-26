###### Class v9.c (v9.c)
.class public final synthetic Lv9/c;
.super Ljava/lang/Object;

# interfaces
.implements Lu9/f;


# static fields
.field public static final a:Lv9/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lv9/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv9/c;->a:Lv9/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Lv9/e;)V
    .registers 4

    check-cast p1, Ljava/lang/Boolean;

    sget-object v0, Lv9/d;->e:Lv9/d$a;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {p2, p1}, Lu9/g;->d(Z)Lv9/e;

    return-void
.end method
