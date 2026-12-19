/*
 * Copyright (c) 2026.
 * Original Author: TeamMoeg
 * https://teammoeg.com
 * Unofficial Version Main Author: kuzuanpa
 * https://github.com/kuzuanpa
 *
 * This file is distributed as part of the Terrafirma: Rescue Unofficial Modpack.
 * Visit whole Source Code on Github:
 * https://github.com/kuzuanpa/Modpack-TerraFirma-Rescue-Unofficial
 *
 * Terrafirma: Rescue Unofficial is a fork of Terrafirma: Rescue, Visit their Source Code on Github:
 * https://github.com/TerraFirmaRescue/TerraFirma-Rescue-Modpack
 *
 * Terrafirma: Rescue Unofficial is a Free and Open Source Software distributed under the
 * Terrafirma: Rescue License: https://github.com/TerraFirmaRescue/TerraFirma-Rescue-Modpack/blob/master/LICENSE
 *
 */
/* Import */
import minetweaker.item.IIngredient;
import minetweaker.item.IItemStack;

/* 物质制造器和物质复制器保留工作台配方。
 * 分子扫描仪仅通过「量子元素制造」授权的研究组装配方制作（ResearchRecipes.java）。
 * 场发生器为12100+档位；30502、30503、30504分别为红宝石、绿宝石、蓝宝石晶体处理器。
 */

/* Variables */
val CasOsm = <ore:casingMachineOsmiridium>;

val ProcessorRuby     = <gregtech:gt.multiitem.technological:30502>;
val ProcessorEmerald  = <gregtech:gt.multiitem.technological:30503>;
val ProcessorSapphire = <gregtech:gt.multiitem.technological:30504>;

val FieldGenLV = <gregtech:gt.multiitem.technological:12101>;
val FieldGenMV = <gregtech:gt.multiitem.technological:12102>;
val FieldGenHV = <gregtech:gt.multiitem.technological:12103>;
val FieldGenEV = <gregtech:gt.multiitem.technological:12104>;
val FieldGenIV = <gregtech:gt.multiitem.technological:12105>;

val AbsIj = <ore:absolutelyPureDustIntellite>;
val AbsNq = <ore:absolutelyPureDustNaquadria>;

val Substrate = <ktfruaddon:ktfru.multitileentity:31112>; /* 量子稳定衬底 */
val Channel   = <ktfruaddon:ktfru.multitileentity:31113>; /* 纠缠信道模块 */
val Drive     = <ktfruaddon:ktfru.multitileentity:31115>; /* 量金驱动模块 */
val Lattice   = <ktfruaddon:ktfru.multitileentity:31116>; /* 量金晶格稳定器 */

val MatterFabT1 = <gregtech:gt.multitileentity:20411>;
val MatterFabT2 = <gregtech:gt.multitileentity:20412>;
val MatterFabT3 = <gregtech:gt.multitileentity:20413>;
val MatterFabT4 = <gregtech:gt.multitileentity:20414>;
val MatterFabT5 = <gregtech:gt.multitileentity:20415>;
val ReplicatorT1 = <gregtech:gt.multitileentity:20431>;
val ReplicatorT2 = <gregtech:gt.multitileentity:20432>;
val ReplicatorT3 = <gregtech:gt.multitileentity:20433>;
val ReplicatorT4 = <gregtech:gt.multitileentity:20434>;
val ReplicatorT5 = <gregtech:gt.multitileentity:20435>;

/* 物质制造器: 拆解元素. 量子稳定衬底负责入门档, 绝对纯智金是不可替代的量子核心. */
recipes.addShaped(MatterFabT1,[[CasOsm, ProcessorRuby, CasOsm],
                               [FieldGenLV, Substrate, FieldGenLV],
                               [CasOsm, AbsIj, CasOsm]]);
recipes.addShaped(MatterFabT2,[[CasOsm, ProcessorSapphire, CasOsm],
                               [FieldGenMV, Substrate, FieldGenMV],
                               [CasOsm, AbsIj * 2, CasOsm]]);
recipes.addShaped(MatterFabT3,[[CasOsm, ProcessorSapphire, CasOsm],
                               [FieldGenHV, Channel, FieldGenHV],
                               [CasOsm, AbsIj * 2, CasOsm]]);
/* T4/T5 起进入量金材料: 绝对纯Nq_522与量金场部件 */
recipes.addShaped(MatterFabT4,[[CasOsm, ProcessorRuby, CasOsm],
                               [FieldGenEV, Drive, FieldGenEV],
                               [CasOsm, AbsNq * 2, CasOsm]]);
recipes.addShaped(MatterFabT5,[[CasOsm, ProcessorRuby, CasOsm],
                               [FieldGenIV, Lattice, FieldGenIV],
                               [CasOsm, AbsNq * 2, CasOsm]]);

/* 物质复制器: 读取数据棒重建目标. 与同档物质制造器同门槛, 处理器换成绿宝石晶体. */
recipes.addShaped(ReplicatorT1,[[CasOsm, ProcessorEmerald, CasOsm],
                                [FieldGenLV, Substrate, FieldGenLV],
                                [CasOsm, AbsIj, CasOsm]]);
recipes.addShaped(ReplicatorT2,[[CasOsm, ProcessorEmerald, CasOsm],
                                [FieldGenMV, Substrate, FieldGenMV],
                                [CasOsm, AbsIj * 2, CasOsm]]);
recipes.addShaped(ReplicatorT3,[[CasOsm, ProcessorEmerald, CasOsm],
                                [FieldGenHV, Channel, FieldGenHV],
                                [CasOsm, AbsIj * 2, CasOsm]]);
recipes.addShaped(ReplicatorT4,[[CasOsm, ProcessorEmerald, CasOsm],
                                [FieldGenEV, Drive, FieldGenEV],
                                [CasOsm, AbsNq * 2, CasOsm]]);
recipes.addShaped(ReplicatorT5,[[CasOsm, ProcessorEmerald, CasOsm],
                                [FieldGenIV, Lattice, FieldGenIV],
                                [CasOsm, AbsNq * 2, CasOsm]]);

/* 大型物质制造器: 由T5物质制造器扩容而来, 仍然是量金场部件支撑. */
recipes.addShaped(<gregtech:gt.multitileentity:17199>,[[CasOsm, FieldGenIV, CasOsm],
                                                       [Drive, MatterFabT5, Lattice],
                                                       [CasOsm, AbsNq * 2, CasOsm]]);
