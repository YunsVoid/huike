.class public final Lcom/ache/replay/GameTag;
.super Ljava/lang/Object;
.source "GameTag.java"


# static fields
.field public static final ALL:Ljava/lang/String; = "\u5168\u90e8"

.field private static final CURRENT_WINDOW_MS:J = 0x927c0L

.field private static final GAMES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final GLOBAL:[Ljava/lang/String;

.field private static final KULO_HYPERGRYPH:[Ljava/lang/String;

.field private static final K_CUSTOM:Ljava/lang/String; = "custom_v1"

.field private static final LOOKBACK_MS:J = 0x493e0L

.field private static final MIHOYO:[Ljava/lang/String;

.field private static final NETEASE:[Ljava/lang/String;

.field private static final OTHER_CN:[Ljava/lang/String;

.field private static final SEP:Ljava/lang/String; = "__"

.field private static final SP_CUSTOM:Ljava/lang/String; = "replay_games"

.field private static final TENCENT:[Ljava/lang/String;

.field public static final UNKNOWN:Ljava/lang/String; = "\u672a\u5206\u7c7b"

.field private static volatile sCustom:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 42

    .line 45
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ache/replay/GameTag;->sLock:Ljava/lang/Object;

    .line 47
    const/4 v0, 0x0

    sput-object v0, Lcom/ache/replay/GameTag;->sCustom:Ljava/util/Map;

    .line 53
    const-string v1, "com.tencent.tmgp.sgame|\u738b\u8005\u8363\u8000"

    const-string v2, "com.tencent.tmgp.sgamece|\u738b\u8005\u8363\u8000\u4f53\u9a8c\u670d"

    const-string v3, "com.tencent.tmgp.pubgmhd|\u548c\u5e73\u7cbe\u82f1"

    const-string v4, "com.tencent.tmgp.pubgm|\u548c\u5e73\u7cbe\u82f1"

    const-string v5, "com.tencent.ig|PUBG Mobile"

    const-string v6, "com.tencent.tmgp.cod|\u4f7f\u547d\u53ec\u5524\u624b\u6e38"

    const-string v7, "com.tencent.tmgp.kr.codm|\u4f7f\u547d\u53ec\u5524\u624b\u6e38\u56fd\u9645\u7248"

    const-string v8, "com.tencent.tmgp.cf|\u7a7f\u8d8a\u706b\u7ebf\u67aa\u6218\u738b\u8005"

    const-string v9, "com.tencent.tmgp.cfgame|\u7a7f\u8d8a\u706b\u7ebf"

    const-string v10, "com.tencent.lolm|\u82f1\u96c4\u8054\u76df\u624b\u6e38"

    const-string v11, "com.tencent.jkchess|\u91d1\u94f2\u94f2\u4e4b\u6218"

    const-string v12, "com.tencent.tmgp.dfm|\u4e09\u89d2\u6d32\u884c\u52a8"

    const-string v13, "com.tencent.mf.uam|\u6697\u533a\u7a81\u56f4"

    const-string v14, "com.tencent.tmgp.speedmobile|QQ\u98de\u8f66\u624b\u6e38"

    const-string v15, "com.tencent.KiHan|\u706b\u5f71\u5fcd\u8005\u624b\u6e38"

    const-string v16, "com.tencent.tmgp.sgzz|\u4e09\u56fd\u5fd7\u6218\u7565\u7248"

    const-string v17, "com.tencent.tmgp.dmagic|\u5929\u5929\u9177\u8dd1"

    const-string v18, "com.tencent.pao|\u5929\u5929\u9177\u8dd1"

    const-string v19, "com.tencent.feiji|\u5168\u6c11\u98de\u673a\u5927\u6218"

    const-string v20, "com.tencent.tmgp.qqx5|QQ\u70ab\u821e\u624b\u6e38"

    const-string v21, "com.tencent.tmgp.WePop|\u8dd1\u8dd1\u5361\u4e01\u8f66\u5b98\u65b9\u7ade\u901f\u7248"

    const-string v22, "com.tencent.tmgp.wuxia|\u5929\u6daf\u660e\u6708\u5200\u624b\u6e38"

    const-string v23, "com.tencent.tmgp.bh3|\u5d29\u574f3\u817e\u8baf\u670d"

    const-string v24, "com.tencent.tmgp.mhxy.sqsy|\u68a6\u5e7b\u897f\u6e38\u817e\u8baf\u670d"

    const-string v25, "com.tencent.tmgp.dnf|\u5730\u4e0b\u57ce\u4e0e\u52c7\u58eb\u8d77\u6e90"

    const-string v26, "com.tencent.letsgo|\u5143\u68a6\u4e4b\u661f"

    const-string v27, "com.tencent.tmgp.nfs|\u6781\u54c1\u98de\u8f66\u96c6\u7ed3"

    const-string v28, "com.tencent.tmgp.lmzz|\u9ece\u660e\u89c9\u9192\u751f\u673a"

    const-string v29, "com.tencent.tmgp.sssy|\u5723\u6597\u58eb\u661f\u77e2"

    const-string v30, "com.tencent.tmgp.dfjs|\u5927\u8bdd\u897f\u6e38\u817e\u8baf\u670d"

    const-string v31, "com.tencent.tmgp.pvz2hdtxyyb|\u690d\u7269\u5927\u6218\u50f5\u5c382"

    const-string v32, "com.qqgame.hlddz|\u6b22\u4e50\u6597\u5730\u4e3b"

    const-string v33, "com.tencent.tmgp.kuangshi|\u5168\u6c11\u7a81\u51fb"

    const-string v34, "com.tencent.tmgp.ttd|\u5929\u5929\u5fb7\u5dde"

    const-string v35, "com.tencent.tmgp.mgame|\u5929\u5929\u70ab\u6597"

    const-string v36, "com.tencent.tmgp.leita|\u96f7\u9706\u6218\u673a"

    const-string v37, "com.tencent.tmgp.hero|\u5168\u6c11\u8d85\u795e"

    const-string v38, "com.tencent.tmgp.zqmyh|\u5984\u60f3\u5c71\u6d77"

    const-string v39, "com.tencent.tmgp.baye|\u767d\u591c\u6781\u5149"

    const-string v40, "com.tencent.tmgp.supercell.clashofclans|\u90e8\u843d\u51b2\u7a81\u817e\u8baf\u7248"

    const-string v41, "com.tencent.tmgp.supercell.clashroyale|\u7687\u5ba4\u6218\u4e89\u817e\u8baf\u7248"

    filled-new-array/range {v1 .. v41}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/GameTag;->TENCENT:[Ljava/lang/String;

    .line 97
    const-string v1, "com.miHoYo.Yuanshen|\u539f\u795e"

    const-string v2, "com.miHoYo.ys.mi|\u539f\u795e\u5c0f\u7c73\u670d"

    const-string v3, "com.miHoYo.ys.bilibili|\u539f\u795eB\u670d"

    const-string v4, "com.miHoYo.GenshinImpact|\u539f\u795e\u56fd\u9645\u670d"

    const-string v5, "com.miHoYo.hkrpg|\u5d29\u574f\u661f\u7a79\u94c1\u9053"

    const-string v6, "com.miHoYo.hkrpg.bilibili|\u5d29\u574f\u661f\u7a79\u94c1\u9053B\u670d"

    const-string v7, "com.HoYoverse.hkrpgoversea|\u5d29\u574f\u661f\u7a79\u94c1\u9053\u56fd\u9645\u670d"

    const-string v8, "com.miHoYo.enterprise.NGHSoD|\u5d29\u574f3"

    const-string v9, "com.miHoYo.bh3|\u5d29\u574f3"

    const-string v10, "com.miHoYo.bh3.bilibili|\u5d29\u574f3B\u670d"

    const-string v11, "com.miHoYo.bh3.huawei|\u5d29\u574f3\u534e\u4e3a\u670d"

    const-string v12, "com.miHoYo.zzz|\u7edd\u533a\u96f6"

    const-string v13, "com.miHoYo.zzz.bilibili|\u7edd\u533a\u96f6B\u670d"

    const-string v14, "com.miHoYo.Nap|\u7edd\u533a\u96f6"

    const-string v15, "com.HoYoverse.Nap|\u7edd\u533a\u96f6\u56fd\u9645\u670d"

    const-string v16, "com.miHoYo.bh2|\u5d29\u574f\u5b66\u56ed2"

    const-string v17, "com.miHoYo.HoukaiGakuen2|\u5d29\u574f\u5b66\u56ed2"

    const-string v18, "com.miHoYo.TearsOfThemis|\u672a\u5b9a\u4e8b\u4ef6\u7c3f\u56fd\u9645\u670d"

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/GameTag;->MIHOYO:[Ljava/lang/String;

    .line 118
    const-string v1, "com.netease.party|\u86cb\u4ed4\u6d3e\u5bf9"

    const-string v2, "com.netease.dwrg|\u7b2c\u4e94\u4eba\u683c"

    const-string v3, "com.netease.onmyoji|\u9634\u9633\u5e08"

    const-string v4, "com.netease.onmyoji.bilibili|\u9634\u9633\u5e08B\u670d"

    const-string v5, "com.netease.sky|\u5149\u9047"

    const-string v6, "com.netease.mrzh|\u660e\u65e5\u4e4b\u540e"

    const-string v7, "com.netease.stzb|\u7387\u571f\u4e4b\u6ee8"

    const-string v8, "com.netease.tom|\u732b\u548c\u8001\u9f20"

    const-string v9, "com.netease.yjwj|\u6c38\u52ab\u65e0\u95f4\u624b\u6e38"

    const-string v10, "com.netease.mc|\u6211\u7684\u4e16\u754c\u7f51\u6613\u7248"

    const-string v11, "com.netease.my|\u68a6\u5e7b\u897f\u6e38\u624b\u6e38"

    const-string v12, "com.netease.my.mz|\u68a6\u5e7b\u897f\u6e38\u624b\u6e38"

    const-string v13, "com.netease.my.uc|\u68a6\u5e7b\u897f\u6e38\u624b\u6e38"

    const-string v14, "com.netease.dhxy|\u5927\u8bdd\u897f\u6e38\u624b\u6e38"

    const-string v15, "com.netease.dhxy.huawei|\u5927\u8bdd\u897f\u6e38\u624b\u6e38"

    const-string v16, "com.netease.hyxd|\u8352\u91ce\u884c\u52a8"

    const-string v17, "com.netease.aceracer|\u738b\u724c\u7ade\u901f"

    const-string v18, "com.netease.ldd|\u730e\u9b42\u89c9\u9192"

    const-string v19, "com.netease.qnm|\u5029\u5973\u5e7d\u9b42\u624b\u6e38"

    const-string v20, "com.netease.rc|\u9006\u6c34\u5bd2\u624b\u6e38"

    const-string v21, "com.netease.h72|\u54c8\u5229\u6ce2\u7279\u9b54\u6cd5\u89c9\u9192"

    const-string v22, "com.netease.moba|\u51b3\u6218\u5e73\u5b89\u4eac"

    const-string v23, "com.netease.wyclx|\u4e00\u68a6\u6c5f\u6e56"

    const-string v24, "com.netease.g93yd6|\u9634\u9633\u5e08\u5996\u602a\u5c4b"

    const-string v25, "com.netease.sdzz|\u9634\u9633\u5e08\u767e\u95fb\u724c"

    const-string v26, "com.netease.pm02|\u5b9d\u53ef\u68a6\u5927\u63a2\u9669"

    filled-new-array/range {v1 .. v26}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/GameTag;->NETEASE:[Ljava/lang/String;

    .line 147
    const-string v1, "com.kurogame.mingchao|\u9e23\u6f6e"

    const-string v2, "com.kurogame.mingchao.bilibili|\u9e23\u6f6eB\u670d"

    const-string v3, "com.kurogame.wutheringwaves.global|\u9e23\u6f6e\u56fd\u9645\u670d"

    const-string v4, "com.kurogame.haru|\u6218\u53cc\u5e15\u5f25\u4ec0"

    const-string v5, "com.kurogame.punishing.grayraven|\u6218\u53cc\u5e15\u5f25\u4ec0\u56fd\u9645\u670d"

    const-string v6, "com.hypergryph.arknights|\u660e\u65e5\u65b9\u821f"

    const-string v7, "com.hypergryph.arknights.bilibili|\u660e\u65e5\u65b9\u821fB\u670d"

    const-string v8, "com.hypergryph.exastris|\u6765\u81ea\u661f\u5c18"

    const-string v9, "com.hypergryph.endfield|\u660e\u65e5\u65b9\u821f\u7ec8\u672b\u5730"

    const-string v10, "com.bluepoch.m1999|\u91cd\u8fd4\u672a\u67651999"

    const-string v11, "com.bluepoch.m1999.cn|\u91cd\u8fd4\u672a\u67651999"

    const-string v12, "com.moonshine.AISNO|\u65e0\u671f\u8ff7\u9014"

    const-string v13, "com.sunborn.girlsfrontline.cn|\u5c11\u5973\u524d\u7ebf"

    const-string v14, "com.sunborn.girlsfrontline2.cn|\u5c11\u5973\u524d\u7ebf2\u8ffd\u653e"

    const-string v15, "com.bilibili.azurlane|\u78a7\u84dd\u822a\u7ebf"

    const-string v16, "com.RoamingStar.BlueArchive|\u851a\u84dd\u6863\u6848"

    const-string v17, "com.hermes.pcr|\u516c\u4e3b\u8fde\u7ed3ReDive"

    const-string v18, "com.bilibili.priconne|\u516c\u4e3b\u8fde\u7ed3ReDive"

    const-string v19, "com.mica.doll|\u5c11\u5973\u524d\u7ebf\u4e91\u56fe\u8ba1\u5212"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/GameTag;->KULO_HYPERGRYPH:[Ljava/lang/String;

    .line 169
    const-string v1, "com.ztgame.bob|\u7403\u7403\u5927\u4f5c\u6218"

    const-string v2, "com.supercell.clashofclans|\u90e8\u843d\u51b2\u7a81"

    const-string v3, "com.supercell.clashroyale|\u7687\u5ba4\u6218\u4e89"

    const-string v4, "com.supercell.brawlstars|\u8352\u91ce\u4e71\u6597"

    const-string v5, "com.supercell.hayday|\u5361\u901a\u519c\u573a"

    const-string v6, "com.supercell.boombeach|\u6d77\u5c9b\u5947\u5175"

    const-string v7, "com.supercell.squad|\u7206\u88c2\u5c0f\u961f"

    const-string v8, "com.youzu.bs.huawei|\u8352\u91ce\u4e71\u6597\u6e20\u9053\u670d"

    const-string v9, "com.lilithgame.roc.android|\u4e07\u56fd\u89c9\u9192"

    const-string v10, "com.lilithgame.dislygame|\u5251\u4e0e\u8fdc\u5f81\u542f\u7a0b"

    const-string v11, "com.lilithgame.afk|\u5251\u4e0e\u8fdc\u5f81"

    const-string v12, "com.igg.android.lordsmobile|\u738b\u56fd\u7eaa\u5143"

    const-string v13, "com.topwar.gp|\u53e3\u888b\u5947\u5175"

    const-string v14, "com.elex.coq.gp|\u5217\u738b\u7684\u7eb7\u4e89"

    const-string v15, "com.seasun.jx3|\u5251\u7f513\u6307\u5c16\u6c5f\u6e56"

    const-string v16, "com.pwrd.hotta|\u5e7b\u5854"

    const-string v17, "com.pwrd.hotta.bilibili|\u5e7b\u5854B\u670d"

    const-string v18, "com.zlongame.mhmnz|\u68a6\u5e7b\u6a21\u62df\u6218"

    const-string v19, "com.zlongame.lzg.zq|\u9f99\u4e4b\u8c372"

    const-string v20, "com.xindong.torchlight|\u706b\u70ac\u4e4b\u5149\u65e0\u9650"

    const-string v21, "com.xd.TLglobal|\u706b\u70ac\u4e4b\u5149\u65e0\u9650\u56fd\u9645\u670d"

    const-string v22, "com.xd.rotaeno.tapcn|\u65cb\u8f6c\u97f3\u5f8b"

    const-string v23, "com.xd.rotaeno.googleplay|\u65cb\u8f6c\u97f3\u5f8b\u56fd\u9645\u670d"

    const-string v24, "com.ChillyRoom.DungeonShooter|\u5143\u6c14\u9a91\u58eb"

    const-string v25, "com.minitech.miniworld|\u8ff7\u4f60\u4e16\u754c"

    const-string v26, "com.playdigious.deadcells.mobile|\u91cd\u751f\u7ec6\u80de"

    const-string v27, "com.sofunny.party|\u9999\u80a0\u6d3e\u5bf9"

    const-string v28, "com.papegames.lyzk|\u604b\u4e0e\u6df1\u7a7a"

    const-string v29, "com.papegames.nn4|\u95ea\u8000\u6696\u6696"

    const-string v30, "com.papegames.ly|\u604b\u4e0e\u5236\u4f5c\u4eba"

    const-string v31, "com.bf.sgs.hdexp|\u4e09\u56fd\u6740"

    const-string v32, "com.bf.sgs.hdexp.huawei|\u4e09\u56fd\u6740"

    const-string v33, "com.gbits.atm|\u95ee\u9053"

    const-string v34, "com.gbits.atm.huawei|\u95ee\u9053"

    const-string v35, "com.yinhan.hunter.tx|\u65f6\u7a7a\u730e\u4eba"

    const-string v36, "com.taomee.molenew|\u6469\u5c14\u5e84\u56ed"

    const-string v37, "com.taomee.molenew.huawei|\u6469\u5c14\u5e84\u56ed"

    const-string v38, "com.yongshi.tenojo|\u4e16\u754c\u4e4b\u5916"

    const-string v39, "com.netease.gp.zz|\u5b9e\u51b5\u8db3\u7403\u7f51\u6613\u7248"

    filled-new-array/range {v1 .. v39}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/GameTag;->OTHER_CN:[Ljava/lang/String;

    .line 211
    const-string v1, "com.mojang.minecraftpe|\u6211\u7684\u4e16\u754c"

    const-string v2, "net.kdt.pojavlaunch|PojavLauncher"

    const-string v3, "com.epicgames.fortnite|\u5821\u5792\u4e4b\u591c"

    const-string v4, "com.epicgames.portal|Epic Games"

    const-string v5, "com.activision.callofduty.shooter|\u4f7f\u547d\u53ec\u5524\u624b\u6e38\u56fd\u9645\u670d"

    const-string v6, "com.activision.callofduty.warzone|\u4f7f\u547d\u53ec\u5524\u6218\u533a\u624b\u6e38"

    const-string v7, "com.riotgames.league.wildrift|\u82f1\u96c4\u8054\u76df\u624b\u6e38\u56fd\u9645\u670d"

    const-string v8, "com.riotgames.league.wildriftvn|\u82f1\u96c4\u8054\u76df\u624b\u6e38\u8d8a\u5357\u670d"

    const-string v9, "com.mobile.legends|\u65e0\u5c3d\u5bf9\u51b3"

    const-string v10, "com.garena.game.kgtw|\u4f20\u8bf4\u5bf9\u51b3"

    const-string v11, "com.garena.game.kgvn|\u4f20\u8bf4\u5bf9\u51b3\u8d8a\u5357\u670d"

    const-string v12, "com.garena.game.kgid|\u4f20\u8bf4\u5bf9\u51b3\u5370\u5c3c\u670d"

    const-string v13, "com.garena.game.codm|Garena\u4f7f\u547d\u53ec\u5524"

    const-string v14, "com.levelinfinite.sgameGlobal|\u738b\u8005\u8363\u8000\u56fd\u9645\u7248"

    const-string v15, "com.dts.freefireth|Free Fire"

    const-string v16, "com.dts.freefiremax|Free Fire MAX"

    const-string v17, "com.vng.pubgmobile|PUBG Mobile\u8d8a\u5357\u670d"

    const-string v18, "com.vng.mlbbvn|\u65e0\u5c3d\u5bf9\u51b3\u8d8a\u5357\u670d"

    const-string v19, "com.vng.speedvn|\u6781\u901f\u9886\u57df"

    const-string v20, "com.kiloo.subwaysurf|\u5730\u94c1\u8dd1\u9177"

    const-string v21, "com.imangi.templerun2|\u795e\u5e99\u9003\u4ea12"

    const-string v22, "com.outfit7.mytalkingtomfree|\u6211\u7684\u6c64\u59c6\u732b"

    const-string v23, "com.blizzard.wtcg.hearthstone|\u7089\u77f3\u4f20\u8bf4"

    const-string v24, "com.blizzard.diablo.immortal|\u6697\u9ed1\u7834\u574f\u795e\u4e0d\u673d"

    const-string v25, "com.ubisoft.rainbowsixmobile.r6.fps.pvp.shooter|\u5f69\u8679\u516d\u53f7\u624b\u6e38"

    const-string v26, "net.wargaming.wot.blitz|\u5766\u514b\u4e16\u754c\u95ea\u51fb\u6218"

    const-string v27, "com.t2ksports.nba2k20and|NBA2K20"

    const-string v28, "com.ea.game.pvz2_row|\u690d\u7269\u5927\u6218\u50f5\u5c382"

    const-string v29, "com.epic7.google|\u7b2c\u4e03\u53f2\u8bd7"

    const-string v30, "jp.co.craftegg.band|BanG Dream"

    const-string v31, "jp.konami.pesam|eFootball"

    const-string v32, "com.tgc.sky.android|\u5149\u9047\u56fd\u9645\u670d"

    const-string v33, "com.tencent.toaa|\u5168\u6c11\u67aa\u62182"

    const-string v34, "com.sy.dldlhsdj|\u5927\u8bdd\u897f\u6e382"

    const-string v35, "org.vita3k.emulator|Vita3K"

    const-string v36, "com.valvesoftware.source|CS\u8d77\u6e90"

    const-string v37, "com.the10tons.dysmantle|\u8fea\u65af\u66fc\u7279\u5c14"

    filled-new-array/range {v1 .. v37}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/GameTag;->GLOBAL:[Ljava/lang/String;

    .line 252
    invoke-static {}, Lcom/ache/replay/GameTag;->builtin()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/ache/replay/GameTag;->GAMES:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 583
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 584
    return-void
.end method

.method public static addCustomGame(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    .line 327
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 328
    :goto_0
    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const-string v1, "="

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "\n"

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "\r"

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 329
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_b

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_4

    .line 333
    :cond_2
    move p2, v1

    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x2e

    const/4 v4, 0x1

    if-ge p2, v2, :cond_9

    .line 334
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 335
    const/16 v5, 0x61

    if-lt v2, v5, :cond_3

    const/16 v5, 0x7a

    if-le v2, v5, :cond_7

    :cond_3
    const/16 v5, 0x41

    if-lt v2, v5, :cond_4

    const/16 v5, 0x5a

    if-le v2, v5, :cond_7

    :cond_4
    const/16 v5, 0x30

    if-lt v2, v5, :cond_5

    const/16 v5, 0x39

    if-le v2, v5, :cond_7

    :cond_5
    if-eq v2, v3, :cond_7

    const/16 v3, 0x5f

    if-ne v2, v3, :cond_6

    goto :goto_3

    :cond_6
    move v4, v1

    .line 337
    :cond_7
    :goto_3
    if-nez v4, :cond_8

    .line 338
    return v1

    .line 333
    :cond_8
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 341
    :cond_9
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-gez p2, :cond_a

    .line 342
    return v1

    .line 344
    :cond_a
    new-instance p2, Ljava/util/HashMap;

    invoke-static {p0}, Lcom/ache/replay/GameTag;->custom(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 345
    invoke-static {v0}, Lcom/ache/replay/GameTag;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    invoke-static {p0, p2}, Lcom/ache/replay/GameTag;->saveCustom(Landroid/content/Context;Ljava/util/Map;)V

    .line 347
    return v4

    .line 330
    :cond_b
    :goto_4
    return v1
.end method

.method private static all(Landroid/content/Context;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 394
    invoke-static {p0}, Lcom/ache/replay/GameTag;->custom(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    .line 395
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 396
    sget-object p0, Lcom/ache/replay/GameTag;->GAMES:Ljava/util/Map;

    return-object p0

    .line 398
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    sget-object v1, Lcom/ache/replay/GameTag;->GAMES:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 399
    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 400
    return-object v0
.end method

.method private static appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 504
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 508
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 509
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 510
    iget v1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v1, v1, 0x81

    if-nez v1, :cond_1

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 511
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 513
    :cond_1
    return-object v0

    .line 514
    :catchall_0
    move-exception p0

    .line 515
    return-object v0

    .line 505
    :cond_2
    :goto_0
    return-object v0
.end method

.method public static buildFileName(Ljava/lang/String;Ljava/util/Date;)Ljava/lang/String;
    .locals 3

    .line 546
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/ache/replay/GameTag;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "__"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd_HHmmss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ".mp4"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static builtin()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 255
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 256
    sget-object v1, Lcom/ache/replay/GameTag;->TENCENT:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ache/replay/GameTag;->putAll(Ljava/util/Map;[Ljava/lang/String;)V

    .line 257
    sget-object v1, Lcom/ache/replay/GameTag;->MIHOYO:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ache/replay/GameTag;->putAll(Ljava/util/Map;[Ljava/lang/String;)V

    .line 258
    sget-object v1, Lcom/ache/replay/GameTag;->NETEASE:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ache/replay/GameTag;->putAll(Ljava/util/Map;[Ljava/lang/String;)V

    .line 259
    sget-object v1, Lcom/ache/replay/GameTag;->KULO_HYPERGRYPH:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ache/replay/GameTag;->putAll(Ljava/util/Map;[Ljava/lang/String;)V

    .line 260
    sget-object v1, Lcom/ache/replay/GameTag;->OTHER_CN:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ache/replay/GameTag;->putAll(Ljava/util/Map;[Ljava/lang/String;)V

    .line 261
    sget-object v1, Lcom/ache/replay/GameTag;->GLOBAL:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ache/replay/GameTag;->putAll(Ljava/util/Map;[Ljava/lang/String;)V

    .line 262
    return-object v0
.end method

.method public static builtinCount()I
    .locals 1

    .line 384
    sget-object v0, Lcom/ache/replay/GameTag;->GAMES:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public static currentGame(Landroid/content/Context;)Ljava/lang/String;
    .locals 9

    .line 468
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "usagestats"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/usage/UsageStatsManager;

    .line 469
    if-nez v1, :cond_0

    .line 470
    return-object v0

    .line 472
    :cond_0
    const-string v2, "power"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    .line 473
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v2

    if-nez v2, :cond_1

    .line 474
    return-object v0

    .line 476
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 477
    const-wide/32 v4, 0x927c0

    sub-long v4, v2, v4

    invoke-virtual {v1, v4, v5, v2, v3}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v1

    .line 478
    if-nez v1, :cond_2

    .line 479
    return-object v0

    .line 481
    :cond_2
    new-instance v2, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v2}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 482
    nop

    .line 483
    const-wide/16 v3, 0x0

    move-object v5, v0

    .line 484
    :cond_3
    :goto_0
    invoke-virtual {v1}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 485
    invoke-virtual {v1, v2}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 486
    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_3

    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 487
    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v7

    cmp-long v7, v7, v3

    if-lez v7, :cond_3

    .line 488
    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v3

    .line 489
    move-object v5, v6

    goto :goto_0

    .line 493
    :cond_4
    if-eqz v5, :cond_5

    invoke-static {p0, v5}, Lcom/ache/replay/GameTag;->isGame(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 494
    invoke-static {p0, v5}, Lcom/ache/replay/GameTag;->gameName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 496
    :cond_5
    return-object v0

    .line 497
    :catchall_0
    move-exception p0

    .line 498
    return-object v0
.end method

.method private static custom(Landroid/content/Context;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 281
    sget-object v0, Lcom/ache/replay/GameTag;->sCustom:Ljava/util/Map;

    .line 282
    if-eqz v0, :cond_0

    .line 283
    return-object v0

    .line 285
    :cond_0
    sget-object v0, Lcom/ache/replay/GameTag;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 286
    :try_start_0
    sget-object v1, Lcom/ache/replay/GameTag;->sCustom:Ljava/util/Map;

    if-eqz v1, :cond_1

    .line 287
    sget-object p0, Lcom/ache/replay/GameTag;->sCustom:Ljava/util/Map;

    monitor-exit v0

    return-object p0

    .line 289
    :cond_1
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 291
    :try_start_1
    invoke-static {p0}, Lcom/ache/replay/GameTag;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "custom_v1"

    const-string v3, ""

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 292
    if-eqz p0, :cond_3

    .line 293
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, p0, v4

    .line 294
    const/16 v6, 0x3d

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 295
    if-lez v6, :cond_2

    .line 296
    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 297
    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 298
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 299
    invoke-virtual {v1, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 293
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 305
    :cond_3
    goto :goto_1

    .line 304
    :catchall_0
    move-exception p0

    .line 306
    :goto_1
    :try_start_2
    sput-object v1, Lcom/ache/replay/GameTag;->sCustom:Ljava/util/Map;

    .line 307
    monitor-exit v0

    return-object v1

    .line 308
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static customGameList(Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 365
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 366
    invoke-static {p0}, Lcom/ache/replay/GameTag;->custom(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 367
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 368
    goto :goto_0

    .line 369
    :cond_0
    new-instance p0, Lcom/ache/replay/GameTag$1;

    invoke-direct {p0}, Lcom/ache/replay/GameTag$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 375
    return-object v0
.end method

.method public static detect(Landroid/content/Context;)Ljava/lang/String;
    .locals 14

    .line 407
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "usagestats"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/usage/UsageStatsManager;

    .line 408
    if-nez v1, :cond_0

    .line 409
    return-object v0

    .line 411
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/GameTag;->all(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v2

    .line 412
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 413
    const-wide/32 v5, 0x493e0

    sub-long v5, v3, v5

    invoke-virtual {v1, v5, v6, v3, v4}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v1

    .line 414
    if-nez v1, :cond_1

    .line 415
    return-object v0

    .line 417
    :cond_1
    new-instance v3, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v3}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 418
    nop

    .line 419
    nop

    .line 420
    nop

    .line 421
    const-wide/16 v4, 0x0

    move-object v8, v0

    move-object v9, v8

    move-wide v6, v4

    .line 422
    :cond_2
    :goto_0
    invoke-virtual {v1}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 423
    invoke-virtual {v1, v3}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 424
    invoke-virtual {v3}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v10

    const/4 v11, 0x1

    if-ne v10, v11, :cond_2

    .line 425
    invoke-virtual {v3}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v10

    .line 426
    invoke-virtual {v3}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v11

    .line 427
    if-eqz v10, :cond_4

    .line 428
    cmp-long v13, v11, v4

    if-lez v13, :cond_3

    .line 429
    nop

    .line 430
    move-object v9, v10

    move-wide v4, v11

    .line 432
    :cond_3
    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 433
    if-eqz v10, :cond_4

    cmp-long v13, v11, v6

    if-lez v13, :cond_4

    .line 434
    nop

    .line 435
    move-object v8, v10

    move-wide v6, v11

    .line 438
    :cond_4
    goto :goto_0

    .line 440
    :cond_5
    if-eqz v8, :cond_6

    goto :goto_1

    :cond_6
    invoke-static {p0, v9}, Lcom/ache/replay/GameTag;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    return-object v8

    .line 441
    :catchall_0
    move-exception p0

    .line 442
    return-object v0
.end method

.method public static gameName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 461
    invoke-static {p0}, Lcom/ache/replay/GameTag;->all(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 462
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lcom/ache/replay/GameTag;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static hasUsageAccess(Landroid/content/Context;)Z
    .locals 13

    .line 520
    const-string v0, "appops"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 521
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 522
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "android:get_usage_stats"

    invoke-virtual {v0, v5, v3, v4}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v0

    .line 523
    if-nez v0, :cond_0

    .line 524
    return v2

    .line 526
    :cond_0
    const/4 v3, 0x3

    if-ne v0, v3, :cond_2

    .line 527
    const-string v0, "android.permission.PACKAGE_USAGE_STATS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_1

    move v1, v2

    :cond_1
    return v1

    .line 531
    :cond_2
    :try_start_0
    const-string v0, "usagestats"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/usage/UsageStatsManager;

    .line 532
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 533
    if-eqz p0, :cond_3

    .line 534
    const-wide/32 v3, 0xea60

    sub-long v11, v9, v3

    .line 535
    const/4 v4, 0x0

    move-object v3, p0

    move-wide v5, v11

    move-wide v7, v9

    invoke-virtual/range {v3 .. v8}, Landroid/app/usage/UsageStatsManager;->queryUsageStats(IJJ)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v4, 0x0

    move-object v3, p0

    move-wide v5, v11

    move-wide v7, v9

    invoke-virtual/range {v3 .. v8}, Landroid/app/usage/UsageStatsManager;->queryUsageStats(IJJ)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_3

    .line 536
    return v2

    .line 539
    :cond_3
    return v1

    .line 540
    :catchall_0
    move-exception p0

    .line 541
    return v1
.end method

.method public static isBuiltin(Ljava/lang/String;)Z
    .locals 1

    .line 389
    if-eqz p0, :cond_0

    sget-object v0, Lcom/ache/replay/GameTag;->GAMES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isCustom(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 0

    .line 379
    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/ache/replay/GameTag;->custom(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isGame(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 447
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 448
    return v0

    .line 450
    :cond_0
    invoke-static {p0}, Lcom/ache/replay/GameTag;->all(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 451
    return v2

    .line 454
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->category:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_2

    move v0, v2

    :cond_2
    return v0

    .line 455
    :catchall_0
    move-exception p0

    .line 456
    return v0
.end method

.method public static parseGame(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 550
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Lcom/ache/replay/GameTag;->parseGame(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseGame(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 555
    const-string v0, "\u672a\u5206\u7c7b"

    if-eqz p0, :cond_2

    const-string v1, "__"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_1

    .line 558
    :cond_0
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 559
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, p0

    :goto_0
    return-object v0

    .line 556
    :cond_2
    :goto_1
    return-object v0
.end method

.method private static putAll(Ljava/util/Map;[Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 266
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 267
    const/16 v4, 0x7c

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 268
    if-lez v4, :cond_0

    .line 269
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 272
    :cond_1
    return-void
.end method

.method public static removeCustomGame(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 352
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 353
    return v0

    .line 355
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-static {p0}, Lcom/ache/replay/GameTag;->custom(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 356
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    .line 357
    return v0

    .line 359
    :cond_1
    invoke-static {p0, v1}, Lcom/ache/replay/GameTag;->saveCustom(Landroid/content/Context;Ljava/util/Map;)V

    .line 360
    const/4 p0, 0x1

    return p0
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 563
    const-string v0, "\u672a\u5206\u7c7b"

    if-nez p0, :cond_0

    .line 564
    return-object v0

    .line 566
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 567
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 568
    return-object v0

    .line 570
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 571
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 572
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 573
    const/16 v4, 0x2f

    if-eq v3, v4, :cond_3

    const/16 v4, 0x5c

    if-eq v3, v4, :cond_3

    const/16 v4, 0x3a

    if-eq v3, v4, :cond_3

    const/16 v4, 0x2a

    if-eq v3, v4, :cond_3

    const/16 v4, 0x3f

    if-eq v3, v4, :cond_3

    const/16 v4, 0x22

    if-eq v3, v4, :cond_3

    const/16 v4, 0x3c

    if-eq v3, v4, :cond_3

    const/16 v4, 0x3e

    if-eq v3, v4, :cond_3

    const/16 v4, 0x7c

    if-eq v3, v4, :cond_3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_3

    const/16 v4, 0xd

    if-ne v3, v4, :cond_2

    goto :goto_1

    .line 576
    :cond_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 574
    :cond_3
    :goto_1
    const/16 v3, 0x5f

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 571
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 579
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "___"

    const-string v2, "_"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "__"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 580
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_3

    :cond_5
    move-object v0, p0

    :goto_3
    return-object v0
.end method

.method private static saveCustom(Landroid/content/Context;Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 313
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 314
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 315
    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 317
    :cond_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    goto :goto_0

    .line 319
    :cond_1
    invoke-static {p0}, Lcom/ache/replay/GameTag;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "custom_v1"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 320
    sget-object p0, Lcom/ache/replay/GameTag;->sLock:Ljava/lang/Object;

    monitor-enter p0

    .line 321
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    sput-object v0, Lcom/ache/replay/GameTag;->sCustom:Ljava/util/Map;

    .line 322
    monitor-exit p0

    .line 323
    return-void

    .line 322
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 277
    const-string v0, "replay_games"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
