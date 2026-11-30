Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033329;
	b=wNs+qnt33TMUlQ94ntQtO0pjrqs51UwHWyG+6Bi4hDVMC2rV0NtyRGi87c496P3OMZQ7
	 QqiO2dpPrVbMvn7tdP7L1ZHudm/pjR5BsWRR4JNpinQB337tl+uFU/W4JPtcNO43YKmj9
	 bX5QFfu890JeIAqZBOW8NbOU8AzKlVdonwAMzgZ/EydujU73/i0jrjoZRhgG1EkuS1zzm
	 +GlY//8YKu37MX7WgQizNUDDJ26s4ibaPzDmGn50grEfIAbAWTUcwu3IgEpORrLogeIwt
	 1S55mCcPjEGzqUQhl/h4n/58AR7V8jqZ8DAtKoriL3JjmmUArOO0CGhZn3kGWxnPn1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033329;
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
	bh=KQllSg4Z1beZQKcB+mv3y0EbFo8DykvpsJPv2eszuYA=;
	b=hZzHmDTvHRL+ipSSDbJNbEtXtXt0CabD0G/cTJ9ACje+/wmFaxsENRJFvhjJ0Q7kfWSf
	 jsIzctAXy8tu311wsxblw0/MyykDIr2oV5IIsi+I41FKGKp6yC67ogE9nTiHkZMutZg2g
	 5AVXYGHA4kVOYSI/73RAG628AFSc8+cltyHZjGky+qtqyR9wmV/pogG6SKEexl1Bsw/+Y
	 cVyPkWn5EbIWhf7g1rTbt8ZcDmsJVkmDJnMYJHPF7haL5OQ+Jtj3gui9tnxWLMXT6wqzd
	 U4uLwJ0e3vM/JCUy0nmfqbNE4bQ+8u4Mw8KlZ3ozQRcGfOdELHyeEUlLRSxbRdHDkFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HLtUyGwK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.0
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011000.outbound.protection.outlook.com [52.101.65.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480ED606A320;
	Mon, 30 Nov 2026 10:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HLtUyGwK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sj14CNQqNG8ITPP/6UB+Mr8V+FihonMUeP8XYflzNILKwXjn0eU94IuuiySAvRZPClPAqb5FZqVbBu5xHPh3mcfOQgBIe7+96GF/YDSRRQIUbZPIlTSQSowXPXX6X+NyOAqIE/mj/c5PPHKOM0FL7ycKExddFAzsvWWMh3kAxC3+TUT4lNse35L3S6FYXAzjxf5PIG+lEpuHeXQAFjyixju5WjpN4jwcbUrVB7+8c+rMne/UK6R4ixK/2Ha4bCnRyL+VxOict5vN4IRYSMy7MipDteDuOiIUX0vL4YHNS9mTs8rqobDbH4/7tgKNa9Ga/U/RUlDGoVXcPDk34la89A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KQllSg4Z1beZQKcB+mv3y0EbFo8DykvpsJPv2eszuYA=;
 b=ddorpoLVfgLkiO5/D64cXACB9vLJuuEEFkGeOhmT3qY71Zm5ZD8I8QoUlufxjusUDVeS5jGvD3xHaevV/eDFZkralzvZZ5pb7Dhq8WSILa+LaGKusyUrr+UzAjkfDFILv7FHUrfDY62RNKEhtbhFXzhsp+pNic/CiSDfrQhjhniAkBMrDPEVP0UM62mIbEonpAaTln83CdJQiL9GbY94XdwqYcXttCGAKcG/eDxvedR9heiDaWxUiRbhDufU+NOkS4vjFnwEI2bta6uUhVxEYw3L+NPWikagCsRbROLujmBoIbWIIUiXhfALdCQz5i7lNrutb7TtCELsfoy9m/kbfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KQllSg4Z1beZQKcB+mv3y0EbFo8DykvpsJPv2eszuYA=;
 b=HLtUyGwKmAi5ob6EE46Y9pQ36t/Y3REAQSZLblguOHosq4Cx45Z4gVfKzF2v+ltqqsMolVBHrLNd4YvRy+JXWo2+LJUogW473Gy8elDmkL2eHcnGIYLiiIXLR9mSmJx2vqCfAFMnM635kYun/VxFEX1P1Y4B+EzIB9GPt91D7yisfa0rd7KvmrR4JfPBDLnZm20WUi566n1mCFFMNLYpz39WYTqyQXlrtc6m8U+/dtJbM7PE3ufhQdTCIVFvAbrn5n34aQ3F3z3iYkjZNCNgL+m7mAypPMBue4pKXXSezbE1l+zSmDPpPjgj5KZS3lSrVzXpy60AbZlLJDBjJpxdsQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by GVXPR04MB10327.eurprd04.prod.outlook.com
 (2603:10a6:150:1e2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 10:08:43 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:08:43 +0000
Date: Mon, 30 Nov 2026 18:13:52 +0800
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
Subject: Re: [PATCH RFC v2 02/35] spi: spi-mem: Fix the odd byte count error
 message
Message-ID: <20261130101352.tfvrdbfvrgh2rzli@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-2-5c93f5e5d630@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-2-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI2P153CA0029.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::16) To PA6PR04MB11909.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|GVXPR04MB10327:EE_
X-MS-Office365-Filtering-Correlation-Id: 089f550c-0c46-4a54-7228-08df4ec9e9a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|3023799007|260925021311599003|260925021911599003|260925022911599003|56012099006|10067099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	Mhk6ZlB172Rb5LdFitNfbyRkM+JbyGxK5+MPRdJlF8knWbp51K9JW8E6vnfCLBBB5TVsFpN9A8X9mrbD2Kch4/Nni/NJ8UNa35SaH5bjO8+omMffNKpt5vcaoyADB1/48OfIuRkaCIhNGPDTFeA0hRjZksOMrDgaeAzG8bb+Riq7aN/E6/ztFK7CYh8sj7xdBKbPgDbnx/5TRXUpZ29oQ80BM0Ns05HiJ/oVyB1bOmfquCZWaM9C+uxsjotpnoMVVpORrJ/wrj4TxzmYKZzNw+ptU8w4o+BKnCdv7m2cXO3CM2jZkYrNL7OglHZcAgJPSaLTmaEF8GZIDHMN6aI4w6dEgUCn8d9KPH6oWbarJNXbBtTEfRBLr/+W02h+mn/S0mSyL7xKibikpLiSoPfYX29jbCsZQC4ltY963TQnWUY2k6w6/RhJGqWE8QDywh36BDVYDCpiI/TpUM8DtK+S+hawLxUXDQaM1/XsQTU3zx7Mu5XPhDTgiv4oiPWWeABPIgFZrNWzs74UprKpGP5TfFo/L9/o+Unu6M88toWj8rnPdu/k9A5cVqnjlnyBPmEWCKKCBN2AKvoQRAVLDVTYZgCJz9u3YgEMvZiFTAWRduMpXpN0pN6utwWAY6XGGw15cuF8oclW5DoMzrTt91gByGhKZS7N30a6QaGwxNIYKBU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(3023799007)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9KNSWAJrsPOEXGsAlDLmErNdiIe1c1+4mG1WimR7Z6nBPqTZNLVtXNQ60r6F?=
 =?us-ascii?Q?T6oQc/ibTzTQHgH77wRrrM9/IL4Zv8C51r8AUNPj/UUiU/X0/O61Is1opsBI?=
 =?us-ascii?Q?Vsb+tCaPFxbP4/na56yvpmXtzLPMZMxp9YotOxtD7DRmFQN5A286MBAY5XQ7?=
 =?us-ascii?Q?H13Hi4L+K16CTCwfLYOwx2hik0C1qsDo/fffs3qlFyFnqi9+yWDza7blKeG1?=
 =?us-ascii?Q?iO3D1It7UwFrT9O+CPeQUutfI93Mel3tEJ1wbxJNzsKQXHst1xncTXvgm3jp?=
 =?us-ascii?Q?GceY7r2pojN9fergZ4iSFXrR2+ge7tZbmg/bfycCgU+PvXZzw5tj1m/JAu8Z?=
 =?us-ascii?Q?b0/23bTFDpUaIuG8qvCmrNOYeIuvhaE/102nrGDRG58jxw2klTy/lZpYKHiw?=
 =?us-ascii?Q?DTpS1wssHYqBu6Q+W1sae6tz76E3hTJySh4360AX9wQzlHGqvn5SQJYz9C4T?=
 =?us-ascii?Q?Hy4A6E8s3QUCANnjKTsLW9SKT+uRQkudJu4jQ9JQQOQlJj8eQwe75CKSCmGQ?=
 =?us-ascii?Q?MbZYHJgPcGZ+mjM1MxziV7SgtGC3QmoDWHIhoBCm9m5mbaR938BY7mOafNVV?=
 =?us-ascii?Q?pCYtjbGjAZNQUf+Vd9zBVYwiffM2bNY2Jq9A3exg+eW4Oeo8tCS+d23A+Mw7?=
 =?us-ascii?Q?J9QbtiivHpM9GdlYC3XL4AWF0g1r2Tbo5KkEY0b+LeqizaDPrWaRTk8xBJdK?=
 =?us-ascii?Q?MPUqVp92j8ts6qdDByqfsPiKlgU9/69RSoB1j8Z66ZRr51PfKeVa3sWIVhL2?=
 =?us-ascii?Q?VS8HWU3o7qaplMta/HeW88m8jQjr6Vfw02ilSWubKXDJdVl4SUpakoaWRSVE?=
 =?us-ascii?Q?Sl8ntAvXxIQiElz6P5IYzE5BGyrEDyk578LiAOU/iRYEK58RGSBmydxiiZf3?=
 =?us-ascii?Q?NGqE4N0X9PSlzXjyqBLcxr/++LH+h7m622Yu4J9b+Z6FQGBXCzGjJjEq1fcR?=
 =?us-ascii?Q?eyVjKGBinHZJ82gUbmcLlCGdMS6VZm5wNJBx5KBu9G+KhYAQu7kEyem+YFkM?=
 =?us-ascii?Q?hFavJSpcdX0CPI+tMozHDiKuOX67m/F+boy9OwGwH8yC+n7YqqK4stsVSrTN?=
 =?us-ascii?Q?K7loWeW7r59MH+eKyL9WmwT5RU+23kIcCethVBc+tJnS28hWuDq9iOwR9X4T?=
 =?us-ascii?Q?KLATvyXbE7oFXaPlO20h79fd7Q9ZAzecLmFa4LcV5ZY3rViDwrd3Zci2YZBk?=
 =?us-ascii?Q?rP0bUjGhpDa9AlNN0RWRBkNwpIGGfBkMjOil4ZPiRKdnxe+mZUzlcKtwjvJX?=
 =?us-ascii?Q?NaP3pGL9mHMSX2+AvT3L9qReqB2rYTqxGX1Rs7tlr6g5dmK3Y3G2zgkPlNJJ?=
 =?us-ascii?Q?xQgVcEmwvHYVh/RvA7H5HGaQUqUULL4GIpNUXXmAlqNssWI3uyBXKjxD0LGC?=
 =?us-ascii?Q?u5fmGiVYxl1S75p/aRQilNKvpa4gJQHULZwSczuVLmb/yrxPuOwS6BxaDalF?=
 =?us-ascii?Q?TdCUqiQ+gJ6TeMhBgCgvnBv8UqiT2sWDcNxRqrtMye6RM8ye15Dsmm0wGT7v?=
 =?us-ascii?Q?k/tSHttLo2j605YhbQ2YRBxK+6AxZpytEbLkP7lEnODeIm3KQhNH2QoOWa1T?=
 =?us-ascii?Q?JisdcvX0GmeG3wCLsCkP1WY8gu4qpH4WKZoKrirBWjjsTtJd4VIpijOy8tor?=
 =?us-ascii?Q?I5jiHCF1mMUq9gvh096zMADWnRIFPmFjh64VG6ccfjZCwe+1c/Vi+OIQHvZH?=
 =?us-ascii?Q?I49bQU1a5RykgmnmM6vsTifWTi9i9oFmnoA/NsLDabZHUYplSggRGTNmpThc?=
 =?us-ascii?Q?msws32Gb8xVrcweMZMf0Ki+zkr2Kohnz1kRe0U9DYjihMWussO7C?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 089f550c-0c46-4a54-7228-08df4ec9e9a9
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:08:42.9255
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yZozWDVp/VmVzvh/+sHETzxaSfj8mVmS+APpcS69aPKgID0f9Lx9kEK6I99BoBe3wMUfuKNLzUUZqlbcDokdaoJMEVqsnj/16d0pcK9rHIVaQZ7X20C7yT8gkWcUEF9F
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10327

On Fri, Nov 27, 2026 at 03:22:24PM +0100, Miquel Raynal wrote:
> The check rejects odd byte counts but the error message claims that
> even byte numbers are not allowed. Fix the wording.
> 
> Fixes: 8618271887ca ("spi: spi-mem: Limit octal DTR constraints to octal DTR situations")
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>

Reviewed-by: Haibo Chen <haibo.chen@nxp.com>

Regards
Haibo Chen
> ---
>  drivers/spi/spi-mem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
> index 648982350863..f4d71f740163 100644
> --- a/drivers/spi/spi-mem.c
> +++ b/drivers/spi/spi-mem.c
> @@ -188,7 +188,7 @@ bool spi_mem_default_supports_op(struct spi_mem *mem,
>  			    (op->dummy.nbytes % 2) ||
>  			    (op->data.nbytes % 2)) {
>  				dev_err(&ctlr->dev,
> -					"Even byte numbers not allowed in octal DTR operations\n");
> +					"Odd byte numbers not allowed in octal DTR operations\n");
>  				return false;
>  			}
>  		}
> 
> -- 
> 2.56.0
> 
