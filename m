Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034549;
	b=AGDjNuUK2XeIK2HUovCpwWRg5OV4ebOrN4daHXIMV1/G3c4aclHrCjlKJafNdpSVJCE2
	 gsL1KKP+TsL0v+idaptBQVJ1bEzKYLZ9PJq3xUjEOujIEK5bvKQdRqEkagCLeROjn1+BZ
	 yPZq9W26U0Bf2SFp7T8p0jjLoc/hMIghM7UJ16b5FR8jrYHFZ+Rc5sAgZJ2wFPvMk7jB5
	 iJn6gf4NvQd5yTjKunxFDdUVKmcx57UMhWfBTE1KK5UqWSbe2vHbjq79/bUfDubhonWxF
	 nhfsQloPKgo02+ELG7MX35+wC+xkoDKN02lq6P0u6/ruMWBBrNprPZRi02Rz2IHtAcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034549;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=iTjHg+5tsCIHIDWLyVPcQQ/yQfKuWkRg0/pYJwAtPcs=;
	b=24C5ZH7phATl+lRCZpZHHapWAsBrujrmGft8BdLwLm0PiYowm39SdtjO3tKGAkkIOtFf
	 VeznFk7835a9/cyy9pUV0Uc6YaigxKlTJp7RJhUKd95h+u56s2LixG2tDH8T1bVujNDsf
	 vzDz+3EnSBU2kx5+HGnKGtUwmU9Lpy8RmLkPJ9GU0reaxh2ELM9V2KSi3193kxzj+Znvy
	 bySPHy0FewieTgDizMdggti/SpkSsWvYDFv10Fa7hKwF0yTEPVRvDh6l+qtppA2+4unkB
	 29B8jEAx61sV/MBP1SE9wggbwdmwtfEmFlIzGrqPVNNV8qNbyMBmWJkUNHO7+IvefXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rAcXiwxV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.57
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010057.outbound.protection.outlook.com [52.101.69.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF770606A689;
	Mon, 30 Nov 2026 10:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF770606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rAcXiwxV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fQRoxL2zrzu/jL+Ii34GmOrN3lsFmms5g/+uSXO3oi/rbET1QJXUsmXISzm9IwU18M9KntiJpaAIU4nebbVd3CkC/bxVhza79zB1e5sMBSXm13OG0UCvSHBdhMomMFtgxbfrP4QxeCcVyFm5BU5066XkP4TAJnka8SaDWso3FZTN6n33OtsG+BmrBsBP1vSo38tMUQ9SvCP/aVOCI7CLplKPBH1uchJVgsEFrhp12ZrTX+s05BsJQxGbHEH5gHvR1iZ+66G6STBblruElA/NbrDje4htkq2kCIC1tWbctSNI2Vly7izHfZrmhPrlhVDZh6xfMKlpplWjzyGY3lQHGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iTjHg+5tsCIHIDWLyVPcQQ/yQfKuWkRg0/pYJwAtPcs=;
 b=KuOUpVvHN9UnD7WC6iozcES0WM9UOAZDt9b+OcnSxs3rbLZ/ZAccgvyNrVdpov+jTZxsvjslOEkUQ/czlFG/7dQ/NlhecTEDS8QAW3/Ux1XNhDHieB2OQCr2oYIN4sfjzJV5XWUmSz5MbMjMX7CKHUKhGqRT4XB2ykeKb30196+4fh1qYWApyAH54Yvzig10CiOGF+u6SHnJyM9Nkv3GtvYDnhYoisV/9v89FSDGzoYu349indh8Kq227iXZzifc744jNT+FDoSdHAz69xqwJNKyOpyjaBrgM5RNKy3j7CPZUuPjOE4G2wVuK1AgCLGLU3RxdOMLGnLD3hMDYlbGfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iTjHg+5tsCIHIDWLyVPcQQ/yQfKuWkRg0/pYJwAtPcs=;
 b=rAcXiwxVeUVjaYAESGrUvHNatpXxKB7CY/OOuJUvzLdmqr/q8Fkec5Uk8SX6bK8JQWEV9GJ/NqZp4/F+HmO1prip7c+Dec9KCEtPWS0qUfHZffxNbG076Fzis2kvUuHSa9LzvIERcPP1iWTiOUcrIV2PKbwiruSqt4kHCkFcbseNwKlHrsfet2xScavSjpelbtOr3rE26QQad6qw4ENdVm5AoeBq0nRE9MNK6kSyvhjabbVaFJq6R9koiO5j2IgUQDCLKyPxMU+DC5fjntgHQej3CHtqB0PUIkQyzj1GQbhBAJshvwFoVtZae4LKxv2csBhSlDSEFPCY4BxuFF92KQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by AS8PR04MB9510.eurprd04.prod.outlook.com
 (2603:10a6:20b:44a::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.592.10; Mon, 30 Nov
 2026 10:28:49 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:28:47 +0000
Date: Mon, 30 Nov 2026 18:33:55 +0800
From: Bough Chen <haibo.chen@oss.nxp.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Mark Brown <broonie@kernel.org>, Liang Yang <liang.yang@amlogic.com>,
	Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu <han.xu@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Haibo Chen <haibo.chen@nxp.com>, Jyan Chou <jyanchou@realtek.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Jonathan =?utf-8?Q?Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	Michal Simek <michal.simek@amd.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-mtd@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 05/35] spi: spi-mem: Sanitize mixed buswidth
Message-ID: <20261130103355.upbagyc5ejfs3uwt@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-5-5c93f5e5d630@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-5-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI1PR02CA0057.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::10) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|AS8PR04MB9510:EE_
X-MS-Office365-Filtering-Correlation-Id: 6285bf62-d36b-44ab-f418-08df4eccb782
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|19092799006|23010399003|4143699003|5023799004|261022075727099003|261028144727099003|261021121427099003|261009223027099003|261026121527099003|261022105027099003|261102123227099003|261026140227099003|56012099006|11063799006|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3UkkkJHAuh9Uwhg4xFhXJQkOGAr6rAhDnUNv1MDt/AfGTQbqVU3moG2mJd7gOPw0oiZWjLKljzjDmXJCRbZCMW7hB41iM+CSHzu13j7gIuJNTsmDrolcU3HKGniLB1gj1Y6saYGRtdAfdmQ8Wx7EnWrMCV1YnnaWhLqwp+hIFB/kMiODEAHRIUkr1HxKtg81+or+xFEgWH0FkZ/92KeEwuDLH4hWR8bS2faYGOM1MUnolVpe3hohOV4IFY7ujoDawSJH5UexLFWVf0x1ceSpMFbg32PqhY1Kq4w+kcStdZO9ZeFJadyRcNWGNYf/Yi4YDYCzHR4rT9gc6G3Vo3wkse6oMBUcsk0ip4eBcm2FfiySZZw+HqInmYW8DUJEmwuMoQhfLz8lvmE3TJq48Qf1OrjgnHfA2wGG2b4en6WRW8vaZOTn1pkiZOUYQD8Zfx3v7+A/KtzOCyvgeQUSsFeqv6FFmSgxQpNSjuGh4i7U2B5tlCEBdsUDh3SjFbCN9UYeYFpwHNF1oHW4eJ4ulQYtIo8+vfYlQtEFYM4KYVq9bU/vxStXnvLF6pnih1SXuq9u5PapHYm0RVffIDUQR5T/daCPTU/e6tvs5s+1nP1GZt5DRDniIjai44YNmVPpivohKz3OAclTfMkrNny8WzyLue2okGVTGLvaw6FPJmWLju0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(19092799006)(23010399003)(4143699003)(5023799004)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(261026121527099003)(261022105027099003)(261102123227099003)(261026140227099003)(56012099006)(11063799006)(18002099003)(22082099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Cd8EencNWPdMUYlkURkS4JPWJ3D/79OwIu0cKBNVueucWFxCnBloAnnhSkFW?=
 =?us-ascii?Q?NsVAPOiHCILEtorAsV9aiOB9iIoac9irw7pewvYtliF499toJxc/7Og2oGBA?=
 =?us-ascii?Q?XfTd0YQYHETPEPssqb0pfD8TnrHyLM1PZscnpjiBhP7zLlEdT97cpuMTEwKU?=
 =?us-ascii?Q?U4r8fE9CVw+HYcyRFVPhLRUWi2XomCUi8brrjBjBl1YIk+GhfXUsAwwloM05?=
 =?us-ascii?Q?JOc3s9VSidIJrCQVCgRStIZnjajJ+gDi1c4RUFsgUbwwJU0dOTKqBuk7dXBn?=
 =?us-ascii?Q?xs8Dg1rKfQHnGlDYZTEhf57uM3Jl4T89/GKyImxzv+3SI7KDzdoANo0tl3jO?=
 =?us-ascii?Q?kxxnjsn2g2HHxRUjM+5TcgPfN3qvwMGaUT+ezoTyTIFiGwSsHxIFfViM5EtJ?=
 =?us-ascii?Q?L2zj9xj86Acc0BtbTVuNtIgG7/lc3sDyat0gxmAwr8wD/vkyxsEoUdCsMOvh?=
 =?us-ascii?Q?3EDGxBL8siechI/IMZBrDC/EA/cZIbw+VzD1cmDiaJtQx+4+kT2+SHWHylLJ?=
 =?us-ascii?Q?sTUZ9VsH5Vb/k0UdCyFbrnr6R8Fv2ZJA0Za4U0f1Gt4EyYRN1taIVCJ2pq4A?=
 =?us-ascii?Q?+RT6AE+Ar1Jfuw5DjVwe73SVZVzGE1UYSvme1LFElTWsQCkvHRU6aMLbN1M4?=
 =?us-ascii?Q?9owlaYwbd/ypANDt3XnUye+ArMDtx/euv4+P6nZtNOQy+PvJ6F5QK1xmvaam?=
 =?us-ascii?Q?Nz+gAqIOP+rtnB8I/0OVyXEUK3qvHXf6SGr4SuDWPa83vO67iZoP3UfDKoK5?=
 =?us-ascii?Q?EoX27fjbFoI25p+HT/8O9GXjvVvawzwxZuvX1IHtqJzRL3zCwqKTE4Vja4O3?=
 =?us-ascii?Q?OS5hFmThphCtqPGBuUtwp2Ok90n4PG9akHj1l3WUgfjEg6dmytVrTKDgvC+P?=
 =?us-ascii?Q?52L5Dhz17CqYVM/5mqAIX/yE7NsCcPMC1CVK7SAax3yoIuLu52knsEBPHpyC?=
 =?us-ascii?Q?mrcf8RnN6BuQXcd1HJ+JOiF/blK++r4S/DGx2wdiWy79Cck0RMDIHtIqVeMn?=
 =?us-ascii?Q?ujxCPZLw3619kPXnib5Th9m90If8NINiSG/MXzhTMcHuZ8i0nrOCLs1G48wk?=
 =?us-ascii?Q?imWEz3VR07cEfLjhe6/526PQKgtYeFnLYhf0FiYATTHliOXnhmGscp+xDeTD?=
 =?us-ascii?Q?iudvfFMIiS+vXI1z+T7gQww7RKlGo4e37RR1CVbuv2ZlqMh725PgCYf7f2Yr?=
 =?us-ascii?Q?pqsjfthZU8922K9eJEswAbutefeEc8IVMJTa0s4knwdU9YLnNwhkKI2qxjaw?=
 =?us-ascii?Q?c37VcsPCBq34FJKYOWMw6TTpT2Cl5Asy5RNdxpLf9ICuLevOnA1XyRHykoNm?=
 =?us-ascii?Q?dNrPqswiGk/lOjt/fNZ9j6ovZqoG9O9hphOcGicp6E7bN1EgPzdDns/HZ/JA?=
 =?us-ascii?Q?40Abwn+Xbu8tjzyJBm94/K+znIFIIyC3byYGOqzyXmPSYIduA9CR1G8UYZJh?=
 =?us-ascii?Q?KPM97heR+OVaDfiOE0OiPgbyczqQSU6o/m4xcsJMiMsZKNbsQL+FIt/JTeyB?=
 =?us-ascii?Q?Rs/B7iBxys6311219q7+WfQplNDr8BYLPx4l0x9o7W7CIF4bfubXabAIK/hn?=
 =?us-ascii?Q?9t9684NF4IWm5cSXa3+3dKzzuaq2NNH8M3m3iyc3dbicX3MVPGiNOwvl5fKX?=
 =?us-ascii?Q?007goH9OcQiFDwyKA9F+kbIGr/NcICfsDgQV+MlTPskFN7qZtZZY0P7vhnq9?=
 =?us-ascii?Q?KzgG7h+Hs/xZrzYQLfy29SNMxPR00TCCDVTHwbmwObX4LoipcKd3h1bQ+SKQ?=
 =?us-ascii?Q?e6JpREwS0Bs15c+G+DO/20WfjGX478CAUza4y2DqrdBU6Zei9DBT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6285bf62-d36b-44ab-f418-08df4eccb782
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:28:47.0455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SfcJ3Fu/oYw5WzC6S+B8Z5f54DGUCMaj+Y7OPjmZoig9570o77+5lyPtFW3zYseYEGoFMD6wvuYuBlG0SbAW6xGfEzd8+5bv++SOe62ICv2Dz4VKWdy3evdwxxzPqdUW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9510

On Fri, Nov 27, 2026 at 03:22:27PM +0100, Miquel Raynal wrote:
> Buswidth is allowed to evolve over phases. Many controllers strictly
> apply the settings passed by the core. In practice for an X-Y-Z
> operation where X, Y and Z represent the buswidth of the command,
> address and data phase, respectively. We do not support:
> - Y < X
> - Z < Y
> - Z < X
> 
> Make sure those conditions are sanitized early by the core, to avoid the
> feeling that these needs to be checked in controller drivers. The
> implementation also covers the dummy.nbytes case with the same logic.
> 
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>

Reviewed-by: Haibo Chen <haibo.chen@nxp.com>

Regards
Haibo Chen
> ---
>  drivers/spi/spi-mem.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
> index 25f795d5e9ba..a1f129c47698 100644
> --- a/drivers/spi/spi-mem.c
> +++ b/drivers/spi/spi-mem.c
> @@ -216,6 +216,15 @@ bool spi_mem_default_supports_op(struct spi_mem *mem,
>  			return false;
>  	}
>  
> +	/* Bus width can only grow across phases, ie. 1-4-1, or 1-8-4 are not allowed */
> +	if ((op->addr.nbytes && op->addr.buswidth < op->cmd.buswidth) ||
> +	    (op->dummy.nbytes && op->dummy.buswidth < op->cmd.buswidth) ||
> +	    (op->data.nbytes && op->data.buswidth < op->cmd.buswidth) ||
> +	    (op->addr.nbytes && op->dummy.nbytes && op->dummy.buswidth < op->addr.buswidth) ||
> +	    (op->addr.nbytes && op->data.nbytes && op->data.buswidth < op->addr.buswidth) ||
> +	    (op->dummy.nbytes && op->data.nbytes && op->data.buswidth < op->dummy.buswidth))
> +		return false;
> +
>  	if (op->data.ecc) {
>  		if (!spi_mem_controller_is_capable(ctlr, ecc))
>  			return false;
> 
> -- 
> 2.56.0
> 
