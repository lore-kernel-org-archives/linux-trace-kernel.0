Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796038341;
	b=y5GQh4ehCn19iE04YojUNmlsOn3a1K0O+MVCdasoZ3Le/j2PYtLGCsBO5jEkV1qFpZ4H
	 eVN95j06TXOUWGUv8LQcyS4eOfkEeRnNYwfVv8uhuPKstMskkqBa9YN5YLPvyC4Itjiwi
	 alsh5bodG67uMtuCwNLju5j54BmITpmFkYYN42dSOgtRfmVohKIxkLtl+LzLNFJI32hwA
	 bTmI6b4g1WD4ugb2urqIWfmkZjrk8pJMkHw0T375ktHtdspvEMvbQw6FyrB1DuLLf6Ork
	 ZVS1D4w/LHDTsNlfmN60JYB0asMcXBKKF/XoX4BFGeIvdOVR3sjJ1Mi6+x3qsXKyLKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038341;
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
	bh=w8gvmTGAf6qJnWyiqdi7JmdEbXY2xb/CKClGFLK7qng=;
	b=vHKD76/85+DoiHGNeSNTWqQh3a99uGjxvVaKjdmB5bjHzsASu+0MA6IEN0Alcir3eb1E
	 ERerQU4qUmEO6S0suh+Amr18Kapj7AnnvKqowpfKcx+ezmrUSZgOjZIciroItvTsXBnrX
	 Z1s9rSCRo6ZKBaEvWoMylXediEmpsp1eL7ArPM8RWaGGBwKxSs8LDU+2NLRygTM0cB8Po
	 kqBNn09VN9pvqmI6u5EnKvKMbmIqz1xrymQucn4mS373HFom7rZHMoLpnHNmiYmkxR10b
	 zwmnFvBOicjrRiS7NCOrFyiRQgMF4qXMzbAC/XBplVoLzT4GOMsVMjkz8YYhPc+QasQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oCoMVM3m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.11
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010011.outbound.protection.outlook.com [52.101.69.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75086606A320;
	Mon, 30 Nov 2026 11:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75086606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oCoMVM3m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fb7xdKWYZGUZxd9k/ncD+2XRSCN/QgF5F0hR9BC4wtBLpCnBNjFnwUYpXDQxSw9RUbD0cK79ktyzOsUFkKTtZVrZNoAQunNeO1eelv1JE1lrZozEHZqGDNMyo+3iM1lOiPTcltsuXrJUE/Sb+PgrrjLrkgyVv/kCVlFdqTO3AJRXNfRTBAwURNU+bnagLw7+BMkX3g4LUT720RMT27WTaUU+A8BXYNO7k1qSsLFpU2Vk0gCVSMT7sq2F5z0caOJLcBdmPFrQZt4hYm/k11rvQXKHdfBfpBON+7EV8pgGv9hYmRv2FAg6+AFcPdJJ2q5wE24g8maQNAZ112msvYQ4jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w8gvmTGAf6qJnWyiqdi7JmdEbXY2xb/CKClGFLK7qng=;
 b=FlAzvou1sm+YlSkWcYl0GYJ4ko0nR+8lLpQ3AhqThjZcgXEV+IRT8oWOVff9xrUwVmS2E/io/72mYddPaPaOU0yOur5znMrm4fX97lr9DSTmBQ355c/m1aiCUjMgS+TUICoa5vTOVbOlXojfWmJWiEfb456S6LL8urzsYtW539iTCDCtaH7/34etc3AKjgHX7YAwbWKmCSJUu3OoajzWUiCSi6LaYCrQLiY4pfU8movnti6nPOYk+Y4uyliNq/wz5Htl9wauxAa7R/DQgNZtrM05mE62ULr/pBOjpql+S3a8t9chBykyrFacietRyAZW0iczMptVnvUeLDfenPJimg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w8gvmTGAf6qJnWyiqdi7JmdEbXY2xb/CKClGFLK7qng=;
 b=oCoMVM3mqw0aE4khtjmxp28a5fRNr1VLaLbDxeROlv4MAnCbAVwcP0iMxgRB2FTu3SfxdzHDj9C1u65y7Sv9lTD4Tx4XwdVQ9qJEOWaRFKgyxkNlhUKue5EV7wwsV4L7dDBc8U/fzEADREWwUb2OzIrha71Di2o9SsINGVZir2KFfmusIoPcbrQMGtQ2trIAo3FOH9JlB9C3ZOnJaK8HtQtJdOad+i4W1SEBOR20ptLzwIkIwtT/wwOkn9m7vKq8YPedFcARtZ/khWS99chLPCNewgoXut2UKQQ51ptfXuR9UGTS52+fFvV3JrRETJ+OKgrFKwGAG0EuJBDmAaRJMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by MMZPR04MB084377.eurprd04.prod.outlook.com
 (2603:10a6:190:52::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:32:16 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:32:16 +0000
Date: Mon, 30 Nov 2026 19:37:25 +0800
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
Subject: Re: [PATCH RFC v2 20/35] spi: nxp-xspi: Consume dummy cycles directly
Message-ID: <20261130113725.ocyjmnlwc3wdvfvo@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-20-5c93f5e5d630@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-20-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI1PR02CA0032.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::12) To PA6PR04MB11909.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|MMZPR04MB084377:EE_
X-MS-Office365-Filtering-Correlation-Id: 0810a5d0-ca2a-4da2-677c-08df4ed5960d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|7416014|376014|1800799024|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	TT8uvrAEQi41+Hf041MCG+xYR4x1fm7TiXx4Ait7sA3nZN9on22RixwP3ks1iFn1LzKj8tGAJbmpNh0yHUBlABVakRnn3HcEF95XX5ZUkswSsBgSwgQg0PxEXrwiw6dRlhOzUWCVTPcau6eYvbfQrsHjwUnbQS9os5Fir2pfEJt7fWTq4gu1f3qN81IG90lOZIpEYwoPuPofes5G9jO4U7YwQG0bVSMeFAutdzVNYlTIzbKZNQnEWzStOAVigMCkfDUU203TnFospOTIO0Q3XELcIIzdrQvZRYDIw8HnUACWyLSsSyID79E5u7tS5y1YEnYR1ukTdIh9bVbOjt9cCfoi8sJ0RTghJhugtDE2PgjFPAGNweFn4orDsLKNVVlcR9OoxuicD7TjsjbJXSt9xUZXnht0sUy0XDPUquW2OeZMV64UpJvJzIn2KUvF8UVhDEKEteMTv+ppMfXoP3+TRe2ygsfBmBBZ9dSOacJCLsflwAR4gdrq3eocFXjBCf46oqd7z1DbN7NGBuyrEfl5F44tUH1cczCb1lQPtqDyXV1xH1/Ok5hOYRwk5Oz/y+pv2nzGU8MU0xogXBtdo0lM8OunkkLxLuOMJn8aTGrJCkQh4cRTbd4wgu9CeyA5mbgRRqNptfwR11bc/FocOaFWrF8IM8O0+g+0KMbofgNvyDs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(7416014)(376014)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BjXvR9Eq1/iaIwFpLdbZVdlWa4Ke0TL8V6GDraIyjJcFap904PxVtp3hv4FI?=
 =?us-ascii?Q?NOcCfh7p3myGzeBd5RvR6e8+GnFYqcV5272zv3khVzTtnPurdiALG9ilX9id?=
 =?us-ascii?Q?vVxlw6FAaaAPpKaNaDxI43di+LMmMsojNTbwoEYUcI19IXDLkABC1mklMIx3?=
 =?us-ascii?Q?K6azzM6xjDwkELTT35/3QAuy3PBCRWHZR+Qd4kEjmuJMRu9jIi28bElAbH3F?=
 =?us-ascii?Q?PVLTPwgTtP/KB5fvZIu/7De5PnIp6lq8lDX+EonPJQ/vctJxliacgpfx1IHs?=
 =?us-ascii?Q?lyVXCiUo0+7yPFkz6N+RlxN14V06HiScXcMbTCPFPVmeB0IkgylpKyHLQQPg?=
 =?us-ascii?Q?WMeYQhwq2NgzTeczX/7uMDArXlwQgvGY+S3KSDkNX48WtLK/MocQFDcT6Y5Y?=
 =?us-ascii?Q?YiS3VoT5ZY1KJJtgmNZe6breXs7qQTtmnw3c1k83ZEkYmMc9YYpri1sFRodn?=
 =?us-ascii?Q?GMSEeaP5gUjoZBXKfOVUV5bsPXoeg6O8YgdYTAd8kKdGSQyfXPKkqbN4L9YI?=
 =?us-ascii?Q?2s5VuvD5fd7OoyEUPZ9kPzMrDVTv3qYLs/pAXCDSIuJJ6rcwWh/g6NgmxrBy?=
 =?us-ascii?Q?i7NN43X8aGOJ6AWCafjTe/aJCTBOu2y2eZVXhmRU7UVSQ8+O75Nkp40BMWbx?=
 =?us-ascii?Q?ZQBEJxB0ExthkuDS8KkCiux/S+a8L/7gKnU17stYhBfwZFIb4reeB0YOgykF?=
 =?us-ascii?Q?X+yYc80kgFs1dADkFNMDG9yQQ+9S6mt+2l85Tei+3X9JxnNGz6M5Ogp55Jxl?=
 =?us-ascii?Q?raydpB26Vnqu0vWzqF2dhbNrK7GRo33kJ4DO28KPYXK2OkHUOHaPAnYTXyJI?=
 =?us-ascii?Q?K3cqPauIfwtoz5HjGmaE5RgxOAHmq89IaKuqx80TXfzJ/XncF6GErYCN8ZVX?=
 =?us-ascii?Q?HF0lvudx18vXdqNl0bi87AZhpr+NBGYKPLUNQVcZdHi/giCkpwMc4jKbUFq1?=
 =?us-ascii?Q?Em9MbWXznJ5hezzOcWJ4DT+WJ/2/q9C/rXoUEvJu/9Q95jMo4U5ZEMYkdAdc?=
 =?us-ascii?Q?t3E2j9obAmdjV9XunZB5lMuJT/v7xigOS51fmG10nPc6lKEiJN3TzwWk+8Yn?=
 =?us-ascii?Q?AC7+N3dTqb0dFNZrFBEMSanZgNoGaZoWkLgfiHHLLW6MsRx6WdRVDv6etjZ1?=
 =?us-ascii?Q?BRRVSGjnKi0xZ/0vbcmvTveSVzOsfsLmDvecZ55plJGQ2KxM6siLVPD4BuiC?=
 =?us-ascii?Q?3noI2hRP+jFYO2US5mF534+Y4pJxupb2RgTZJ5EDppzdpa6GMLyHEiRzl2el?=
 =?us-ascii?Q?di8Gv5qmgeQTNR+f8QglJ1MH0HR0Y7NMqdT6qaJfHaBincTFLc6PAqyl4Cus?=
 =?us-ascii?Q?LIenlORiiXwjIdNfIcK/3mE9alSGeHXeBTLK7crtNDY22q1nO9wBbWUZ1Yx5?=
 =?us-ascii?Q?Rme2xiaDdpCd5svxsI5wf2LqdkvakaJHPPKbhBB+xQkw9UZ6BiA4T0fkW088?=
 =?us-ascii?Q?j3v6I48t3HjxbprU1Dx6Or3FAE24XEjkDt7PfwI6s6RujrFKQiacWno1sq71?=
 =?us-ascii?Q?w2NAOH1DIL2AjXezsGOlt3bIFL86DBDe5BmZvrQox3JBPXBUBLEZxuphGwjB?=
 =?us-ascii?Q?GoaA//IaFPtyJgvrrVCNBVQ0GX2Plkof15odWOL7jZkw6oJAK3T+IAvRW4of?=
 =?us-ascii?Q?27TsRfjFg1E5oRXdkwUgHUmRjfkKGAHPGHqvK8SsAgHhXm4RHnnB3fnNYA9f?=
 =?us-ascii?Q?hltkIjMyxD4QblDgv2eXi7iUPhIKH/ebM/DVCokaNp0+8+kFYYPDdtFXhJSr?=
 =?us-ascii?Q?dbrPobrg6Axzm8qdRNfrEPjSn5kURFN0egEbExcZLLOU2MyKX89r?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0810a5d0-ca2a-4da2-677c-08df4ed5960d
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:32:16.4892
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FwLZEm6SqchIEVxvaUau/8tC0eni6Q4UQJ4i2omDPm+UFXbpqHr/Y/dJ2JlTiVnmrT364IXqYUQCrhC9v/mXz74y9X/yltmBHPWCeDE4xEywP+0Lt/TyrO0YxllSCxuV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB084377

On Fri, Nov 27, 2026 at 03:22:42PM +0100, Miquel Raynal wrote:
> The controller programs the dummy phase in clock cycles, but the driver
> converts the legacy dummy byte count into cycles. Advertise the
> dummy_cycles capability and use op->dummy.ncycles directly.
> 
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>

Tested on imx943-evk board, no issue find.

Reviewed-and-Tested-by: Haibo Chen <haibo.chen@nxp.com>

Regards
Haibo Chen
> ---
>  drivers/spi/spi-nxp-xspi.c | 12 +++++-------
>  1 file changed, 5 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/spi/spi-nxp-xspi.c b/drivers/spi/spi-nxp-xspi.c
> index 38c8d6269aad..8b836662a5da 100644
> --- a/drivers/spi/spi-nxp-xspi.c
> +++ b/drivers/spi/spi-nxp-xspi.c
> @@ -392,7 +392,7 @@ static bool nxp_xspi_supports_op(struct spi_mem *mem,
>  	if (op->addr.nbytes)
>  		ret |= nxp_xspi_check_buswidth(xspi, op->addr.buswidth);
>  
> -	if (op->dummy.nbytes)
> +	if (op->dummy.ncycles)
>  		ret |= nxp_xspi_check_buswidth(xspi, op->dummy.buswidth);
>  
>  	if (op->data.nbytes)
> @@ -408,8 +408,7 @@ static bool nxp_xspi_supports_op(struct spi_mem *mem,
>  		return false;
>  
>  	/* Max 32 dummy clock cycles supported */
> -	if (op->dummy.buswidth &&
> -	    (op->dummy.nbytes * 8 / op->dummy.buswidth > 64))
> +	if (op->dummy.ncycles > 64)
>  		return false;
>  
>  	if (needs_ip_only(xspi) && op->data.dir == SPI_MEM_DATA_IN &&
> @@ -453,12 +452,10 @@ static void nxp_xspi_prepare_lut(struct nxp_xspi *xspi,
>  	}
>  
>  	/* Dummy bytes, if needed */
> -	if (op->dummy.nbytes) {
> +	if (op->dummy.ncycles) {
>  		lutval[lutidx / 2] |= LUT_DEF(lutidx, LUT_DUMMY,
>  					      LUT_PAD(op->data.buswidth),
> -					      op->dummy.nbytes * 8 /
> -						/* need distinguish ddr mode */
> -					      op->dummy.buswidth / (op->dummy.dtr ? 2 : 1));
> +					      op->dummy.ncycles);
>  		lutidx++;
>  	}
>  
> @@ -1307,6 +1304,7 @@ static const struct spi_controller_mem_caps nxp_xspi_mem_caps = {
>  	.dtr = true,
>  	.per_op_freq = true,
>  	.swap16 = true,
> +	.dummy_cycles = true,
>  };
>  
>  static void nxp_xspi_cleanup(void *data)
> 
> -- 
> 2.56.0
> 
