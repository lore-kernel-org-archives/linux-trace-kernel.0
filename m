Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037546;
	b=Xgx12TY9N6d2vlHx5Ad3rhdOCHYWnOuW/OosqeeZawo7RQbg1gg5hEzNVhqxQLnWrlgd
	 LBJzppiSr4OGu+MubOfFPbkLB3JUcR8yfUUoccAohkzIYtfZwBGHmwoif9+JZ7DDjj0Xc
	 U9THwKwEBvWS4NA9MHJcoBd0IQwak+tCNil24/z+5DRLAh0r6Va8y0nDtkntb8O/ZbFBu
	 jehElDe3IjqBwE0LhdI0azRzyJkTlNw6twX7s0z29/OsEQGl0iPjmK02IWjC9fCWwlIRo
	 cp51b1HaS4Fdcr+Q5bhW16z7egFitFhN2r1l+NwKtRIjwsoUSMpRb+4KMqzDKPddcAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037546;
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
	bh=KeT4CNlcoAUDo2k5FrFmDDGj1IJKIHGQIM/hakxcbdQ=;
	b=gRm3v6o8rOXLnzKa9rrhk7g7SX0+lglpHH42eclxZ70/JH8lQw4KV102nJVfmPvIy2I7
	 Ap+vgB9RPOC2N+NZPmgNbqpsvb8cT6AeRlNUOfyQtACyoIbGO10lRMenoaEM6wVLUng5g
	 CwtBpJ9dXCyK3FaDY/jY0UPbsKUPBRWIg1cibKdTe4MEQnaTgXDSb1efd111VP973i8Au
	 yI5gfYwmBGjkKYTdYoAzCu36gZ4ID/Bjs/Z6FrKobQWkLv1Hzkrp9RYu/bEmd+yt0vHps
	 HaxZF7TQ2MkRDnC5WYbjxHbd5rerblzIUyCDecM8WKm6xlrscC8nel/qQf+1UZK5VDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sTob41x0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.30
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011030.outbound.protection.outlook.com [52.101.65.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99939606A31C;
	Mon, 30 Nov 2026 11:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99939606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sTob41x0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vRfyN7WTEMvUKVEdyZifaBCVWpudggtBZ8XDRSOuElhKl3CZUUXBBMoq0V0rNt3NszBMCF1OnFGZU7Mfg7b4+bCCi1VxwYRTicMU/PKAwEnLfjA+ndYIqfRpj6Zon+WNT2IQ0g02Pr14nMsMQK+X3Hv5VDjL471vawO3z9o6DXkVFgaL2iMwkOhE1T/FhOl3+HNSga39rumJyzBALFnaoiEq9qoLOISonQGHUgWeGYaXoys5XOh4V61acxg9+p49gla2KjmyPAUdrEUOR2KNsUZ2F3fbT95FC57jp5M1gD8P5tpZYalQrumZiueORhbNbbfel11Jvtl2kptrDP22jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KeT4CNlcoAUDo2k5FrFmDDGj1IJKIHGQIM/hakxcbdQ=;
 b=KuvpVU3/Kmf5K00momOUNq5xF6dnWNowrW5fBkAviIZyM+MfzxKakfSSMbLnHpaqF7TWRMFwQNV/wCyu2K+SzBuLkgLUzXSnExZ15My0Giy2gZMVE4EndvcueZzmfEkp1I+KIVv7m0CbM5CpDnwuCF9pCLJS3kud6TMSKPAvk5eoApij4ZX/DAzdXXnrRjUUhwXMTPz7aL4rMANJu2SgpgmRkITf/fZZdw32Jp+FswAR+pxfxjfoVBzJdusSVgN0YVld8wI/05zxHIhN1U4lln3gQuyehBflSwyg7AOXeUCrqoanK3re+QKtN17sZNXor8iOtlMb4e4GruFYW1x2yQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KeT4CNlcoAUDo2k5FrFmDDGj1IJKIHGQIM/hakxcbdQ=;
 b=sTob41x0BRphafTltXvVfMhOdWsIjrDeTNx4rwfuijrACNhuVXlOCbNKJYzirgLlv86Cez4Va5EpOJrwu10n8xPWuhw3wyRpiPU7wKlrZCJeeYCquzX7lrWanNXmmOJr5OSinUm+h8saMbFArznaYoVLOjAvAu9SUwkVR6wLwaBlPyBy9tmXGpzVEfsX+UTlZ4gRqGaxDZ0uR6nFaYZpA6w0PJur9ZEjnkJSSRDaHtPrH564dCb/Aq/MQOrTgZsIn2d1QEubXMKvp/f6kV3BS2QP/Bu5d3GtuJhNDbSgRsZ5Es2/n8PU7j8wRTWGe4+Jq5JzpBt7+xXdqdHcM9HXHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by PA4PR04MB7903.eurprd04.prod.outlook.com
 (2603:10a6:102:b9::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:19:01 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:18:59 +0000
Date: Mon, 30 Nov 2026 19:24:08 +0800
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
Subject: Re: [PATCH RFC v2 15/35] spi: fsl-qspi: Consume dummy cycles directly
Message-ID: <20261130112408.koedt4v4jkh5gyh2@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-15-5c93f5e5d630@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-15-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI2PR02CA0012.apcprd02.prod.outlook.com
 (2603:1096:4:194::7) To PA6PR04MB11909.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|PA4PR04MB7903:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cdacb66-5fd1-47c6-925a-08df4ed3bb1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|1800799024|366016|23010399003|11063799006|4143699003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	xNZv9W4sfrYUY2dbQUvtLpkj337+KBX+KWBN/zZdMQls40IT6WppDxvfjcegEsuQmPNHdaYJJ5B1m0YrLuNQOqetvZOJiBIMXtdRL1r5Abd8HnqwgtC2z5IE0fRGs8im3WXXJLrZvUAQKaTuycfkqe93Y2kcv20TL3A+rTAXpHh5Q2L7KkUfqn7mFbC9rlEd7aBrTUDLzmnIhNf2mqzDw2UiK0yUiTy4HBn7klEuc/bnIO0UFhCAb5r30IOePK/uLVF3VlBMy5+YCqYl59j5so6PxEAuouvJSgsrDGZzMq3dbrqSoQxWxdADfFUOzc3d9xL9i81XlcY8ZGqA1E/bGG0mcw35wNvbHWaEuSQoHtBYFHwh5vJRzOquWT0UQVWyDmlkaGDm8QCbBQL1ax46Z2nRu+OKVnmXn2nrxuK9Ch898FnOJ+2z4Ib7ZLnIShrDABan0JtocK0vG3StMG7ct5rmEV6grzjeUQ09Ek+7dS+S/CUY3A+BzYOODVjCI0QNhj/ITXVKwxiMAKh6yjFtQOY/LBvNJrSb223YD8XIEBob1kTXmCXRFY7dbDuxAZxo1IsVjorsCUsiZLWVCX3ArPmf8PYhiSGQo+kUjVulQ2rXeAQCVwWk/Jnn7lDewRYDqgCeyjPRM1HslUIJWftT2DAU/Hl2UyM6k3owRmVkGn8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fb2+pHnGL8RCfvtP+0/N2qQ7BtLFOYdPPz6Uq67UocGook5j9qR7hyr7L/LC?=
 =?us-ascii?Q?WECeGxIK+z5UwowWF4el5T9cofr9KJFY4YvfAwjHPr6lbktxmiUOxHA4xFCC?=
 =?us-ascii?Q?EEN6wAkcVyA1xDbdNExmVb7c/u9oSO4pmIKOwvx2NGMqW4mXls3K/dRpYrzR?=
 =?us-ascii?Q?THDT9hryj0wDTtIAjwe8nTxpkOklr3DTwLNoVTPhT0TBB096HVxnu7UDH6+/?=
 =?us-ascii?Q?iJuXf3l3MR4KEyZyW/0+m6oBNu9Byjq6ap9tUxEpgrUSZiVPLyHNkgc7RRlA?=
 =?us-ascii?Q?kpeuEqRJThD9ogVRkoMjEefVF4x11H9ap0WEM3w0t0qpLb7uPFJx46DYMe3Q?=
 =?us-ascii?Q?dSFtxo+hCC4Xbn25kLz8y+HJ8zC3l1Pmh6Jc3wJXNbyB4sCFI3GzJ+q0haAr?=
 =?us-ascii?Q?9Nsi+WgSc798Ry7ueUnmj6cfsAk4ROe74zO76f5qeC1HQdycdVARITWLjw3u?=
 =?us-ascii?Q?u7+S85eVRTnIZBO0fAixn++BCHYLyz9kRAQLhnH6Y6tL2ZhCnEw0YKLCLiHk?=
 =?us-ascii?Q?ddboyEBZgu0WWUNm2/iHqdZ0wn0GdPsww6StVrDFo5pPiyaIj10iUs6HNgz3?=
 =?us-ascii?Q?dEBQr3dK1dLIx6dTd17LVpmvF2T7ouQpW2SA2QdcgBfMjiVbZxls8UaweE1c?=
 =?us-ascii?Q?kjWztLwlq6UVaNq/KTYb+lIZ32cjyKXAaDZhchr5CmK7ktu/jDo9a1QM9OpL?=
 =?us-ascii?Q?ojVasiuMxLipSUPNHEUNoW/2YXiuXkpDEVheYVmZkhGJoWVtLfsBpxLMAbg+?=
 =?us-ascii?Q?90R2e93ap0l9e807/QAcDSPCsL1MEdYl0ccTMbO4peSsBG7pd+VAYatATHLp?=
 =?us-ascii?Q?wdniI/Uezqifq8LZUtu2/xvNOz9RYUtzz29ARKmJbnXvaAvLjL4yiHSj3x37?=
 =?us-ascii?Q?uENXpLeu8RzVZ1Buk+zKZZh9TfgJ84FmOugoEPBF9pzjYHiT7gPcDHKx3Bcu?=
 =?us-ascii?Q?NWKmBjpiWevsnkHjGP4cDno4IuUX43N2zdY6aPzDzvFUlimfBnfEvXue6UhT?=
 =?us-ascii?Q?1eavcVBa8TLYXiBTzYN7j4+FLKSjsZ0Uwp9QImTZHsV/E5zAR21F8CU+byo0?=
 =?us-ascii?Q?bNHAOh/5GQqiPEOxxl1qNNr5nzd6cJihQZsqN+E17UPcW3eGawhbnmONPAHO?=
 =?us-ascii?Q?ioLMXW+PPUcKHS/zVahQVaWasETFMzpxStBv11o1NMRX6IucvTJWY0wOag9U?=
 =?us-ascii?Q?rxnUVHAgN5YBZmxe6i3pHlLn61w5L6mCu20TgZZ92kLJ1bVVEDB7xA6E+bCy?=
 =?us-ascii?Q?Cu8g/1XjPNHTxC8f4grhuAFixLXl6y+XObkV7whTowmlQ37MUbssNZRmN3iA?=
 =?us-ascii?Q?hWsVnP2zYNWvZJbMB1MC2qv3PYAtUS0dcyrBE9FC+tHdJcM4lWLr4LivkTB3?=
 =?us-ascii?Q?thsECP8iAKNIW3FvEbEg1fSbsVW1HG3EON1hn5qmEf4IucAiI1QzGupKfwDr?=
 =?us-ascii?Q?QbQ3Z8vMeOW+zcjuC4k7YAxvDiV3LKzip93CQrCJO4MhyGfAjU+jYKfHvwQy?=
 =?us-ascii?Q?qytgnvNv/Z8KtX4m8cRHBCQ4bMFUEPDz0PJrg3pljShDfdJnfn3uPExwp8dy?=
 =?us-ascii?Q?SxJQgYkx1MBbyBPHgqKc5UpLE+plROIT/3WL8QJNyUULBWQueCGR9nGWhoGN?=
 =?us-ascii?Q?cW1mXBYAixlc5vcolUrpyUA8H5qWqW8t2CVr9c/Bw2/JF93AFPIo1bmvFH9o?=
 =?us-ascii?Q?TSQiH5ZJNaj7Ylx6HBQt4J14c8PK21i8NaBSrpl638JLHtWICmbc2NuE5YMW?=
 =?us-ascii?Q?m/UDUagS7Ewi6bqks4mACsTRfaMIMiZhMljNT/yFREbLTS9FJr1d?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cdacb66-5fd1-47c6-925a-08df4ed3bb1c
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:18:59.6986
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gfKn9KVLkvyralOkxTU57pZQDVxtaV9H3fYJFtGbo9ecTV500fSPVMIfmhTRwg/NJA1o20gU0ke3IZd4SJQwxyFPmf3mIN6AsRQ5UeMhLuUSjXayoO+ktJDHgH7NN/M3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7903

On Fri, Nov 27, 2026 at 03:22:37PM +0100, Miquel Raynal wrote:
> The controller programs the dummy phase in clock cycles, but the driver
> converts the legacy dummy byte count into cycles. Advertise the
> dummy_cycles capability and use op->dummy.ncycles directly.
> 
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>

Test on imx6ull-14x14 evk board with one 4 bit spi-nor with the following params:
So: 
Reviewed-and-Tested-by: Haibo Chen <haibo.chen@nxp.com>


root@imx6ul7d:~# cat /sys/kernel/debug/spi-nor/spi4.0/params
name            n25q256a
id              20 ba 19 10 40 00
size            32.0 MiB
write size      1
page size       256
address nbytes  4
flags           4B_OPCODES | HAS_4BAIT | HAS_LOCK | SOFT_RESET

> ---
>  drivers/spi/spi-fsl-qspi.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/spi/spi-fsl-qspi.c b/drivers/spi/spi-fsl-qspi.c
> index d2c2090442f8..383915b3ed41 100644
> --- a/drivers/spi/spi-fsl-qspi.c
> +++ b/drivers/spi/spi-fsl-qspi.c
> @@ -399,7 +399,7 @@ static bool fsl_qspi_supports_op(struct spi_mem *mem,
>  	if (op->addr.nbytes)
>  		ret |= fsl_qspi_check_buswidth(q, op->addr.buswidth);
>  
> -	if (op->dummy.nbytes)
> +	if (op->dummy.ncycles)
>  		ret |= fsl_qspi_check_buswidth(q, op->dummy.buswidth);
>  
>  	if (op->data.nbytes)
> @@ -413,13 +413,12 @@ static bool fsl_qspi_supports_op(struct spi_mem *mem,
>  	 * to fit into a single LUT entry.
>  	 */
>  	if (op->addr.nbytes +
> -	   (op->dummy.nbytes ? 1:0) +
> +	   (op->dummy.ncycles ? 1:0) +
>  	   (op->data.nbytes ? 1:0) > 6)
>  		return false;
>  
>  	/* Max 64 dummy clock cycles supported */
> -	if (op->dummy.nbytes &&
> -	    (op->dummy.nbytes * 8 / op->dummy.buswidth > 64))
> +	if (op->dummy.ncycles > 64)
>  		return false;
>  
>  	/* Max data length, check controller limits and alignment */
> @@ -460,11 +459,10 @@ static void fsl_qspi_prepare_lut(struct fsl_qspi *q,
>  		lutidx++;
>  	}
>  
> -	if (op->dummy.nbytes) {
> +	if (op->dummy.ncycles) {
>  		lutval[lutidx / 2] |= LUT_DEF(lutidx, LUT_DUMMY,
>  					      LUT_PAD(op->dummy.buswidth),
> -					      op->dummy.nbytes * 8 /
> -					      op->dummy.buswidth);
> +					      op->dummy.ncycles);
>  		lutidx++;
>  	}
>  
> @@ -872,6 +870,7 @@ static const struct spi_controller_mem_ops fsl_qspi_mem_ops = {
>  
>  static const struct spi_controller_mem_caps fsl_qspi_mem_caps = {
>  	.per_op_freq = true,
> +	.dummy_cycles = true,
>  };
>  
>  static void fsl_qspi_disable(void *data)
> 
> -- 
> 2.56.0
> 
