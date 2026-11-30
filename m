Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044543;
	b=x/G7+bBJP2bvc5wRkMOo/j6efrto62tWtFwTxjxAWmKlLaR/KFzrL7Ei4HNyxg0pv2F0
	 dPqNv2ZU55ITt+Z+WYuHg9E6oCJzIwx6EszVqKhAfoOLzKQMqnbmOXu7XiZ/Wt18Icwgu
	 t7ILL7HbklfWhPHckwE7q28niie26USo1dcITKYeHAzzSq3KD4khpJyizRb1mthFhrrky
	 KIj8LfU8Fsfvh+Mrz0Uj9yZm5p55/xqjqaWXP+ZB76XTM6aVQX6vg5vjsGPSVRiqpPCfc
	 n+kTgu8OsxCIfd6ij9Wwm+iIe7hsZfRt3tTL7G8wBuqieRiYigXZLQWbJH3GWH1xrzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044543;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RffgE5jHQ/IpV0gNR093PkJodyV5W3qv8zqlvSHtoWw=;
	b=EB8HaxQxlHdlVwvTQczqI4pYHw0yG8In3PRaAsIGOWv9zNiu0Xvk7pUPW2YkmKpT4b2R
	 s3/E7c/6vqbk2uaIqY5cBrJLr1JoGPfhfMk4adfJO3lBGRA96QWWoWHLXPZ9R08a6pfMb
	 nSgo1KliIwteg6bQEihTBSL6J0jypdeCP/zsQ0AHaIC+n7G4OgmGuAZTnTvotVzauP7fV
	 UuWJj+6S9jbblWDC2nNe4XkHnvXzmX6k3VETrJExzciUrWAbt77IGvXU1PxFGDXJfU13n
	 /9QJn+1XEcVNVhNlJVO6grTTt7CNu09QD1AgbrEBg2DjRIh2TXiHXBVrEZ3TtA2OIag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gTsV5h6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.35
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011035.outbound.protection.outlook.com [52.101.65.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410CD606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 410CD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gTsV5h6P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i3pCFScqkxnKkXWeD5ud4Nykb0oaztb9FdjitIRqom4CI1ayLqeVxAkFvNGvZOeh78olFkapqg1f/HKlSyjSBcNJeMKrlfs6IKCz2rmDAfWZcjRtiwXyTTYH9z7tBmjX2LcZUkW73nCMWgKxDYgmPxZlRc1yB8fL5CQ2qW2KkHKA+8fS1aO8su08vtblU0fZr8tk42QrTZ8cnmkA6TKGHlYwI9JDK8u5Y6IFLgTt9VT0FaVi4pPRVtuffLQAcaxaYLakkYQYs6ZVRWa9gWiWJOQQ0EOkNDF0TusYnDlbrAcKv7pWoZa58MvOdUleD0ZJhdGasX4L9QLNlCLSRaoDLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RffgE5jHQ/IpV0gNR093PkJodyV5W3qv8zqlvSHtoWw=;
 b=ufnWeGBQOGHlaZf7Rqdj8Wd65co8NsvIdFNWiS7Jmw1EOooSAR/NIsT3b8jHFujDUHITJFvCTwBw1HxedaqHO8e25GtgpbOZq5z+ywqWEDW4NIPh0RzC59QyGHWW+e6HX9CgNBEmMQfzAJ36ulpUhFvGcS4n+V3pKwzJgfLNPE593g2CwHizWrh2MYMyJWghohZTAWnKRD+1AsfMxUFQyleFs00LX4zR5zbta9ePgOdqDc0T24AjbwTCstgb1j3UP/SH1+vkyFpTgVKypm9Iv+vY20zHqtjEDeesT6VCE22hfgBbmbOQQGFpMmocjQBY/CoXHnRKitQtc99/stgnJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RffgE5jHQ/IpV0gNR093PkJodyV5W3qv8zqlvSHtoWw=;
 b=gTsV5h6POdVONexZIP4qRVHRnqAwZyhlKgtyEQvGzEYhKkhIfaA2kj9deAia89ggPZ/QrCY7fuk8mN5sZVwJGZ88BIRWT7x6eCwWgT73skTVyEIR4i1/FGHzIpLP7OwGxufqZttiz66qIro9a522KBUc/vF0bmFVvri0zQm470n4K9nII1IvLqOymZ/LDS4iSzXMLVJpvR8q/y3rfdPqoj+LSHRlUDlM9G8EO3yZdeJfLGPkI+SbGcwN9zX8Sm0kS8h8RPCChJkNBAR/Tmv/mrjiwuGfjVcwLiRQOEW5EE1mWeSC0Ty3/wFe7OjVxEM9e3tgfO6KFIBCSVVU9FqtQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by AM9PR04MB7649.eurprd04.prod.outlook.com
 (2603:10a6:20b:2d8::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:15:37 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 13:15:37 +0000
Date: Mon, 30 Nov 2026 21:20:47 +0800
From: Bough Chen <haibo.chen@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Mark Brown <broonie@kernel.org>,
	Liang Yang <liang.yang@amlogic.com>,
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
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-mtd@lists.infradead.org, linux-trace-kernel@vger.kernel.org,
	Frank.Li@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH RFC v2 22/35] spi: nxp-xspi: Reject mixed DTR modes
Message-ID: <20261130132047.igchvhjuku6hp3bq@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-22-5c93f5e5d630@bootlin.com>
 <sashiko-outbox-237651@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-237651@kernel.org>
X-ClientProxiedBy: SI1PR02CA0004.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::12) To PA6PR04MB11909.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|AM9PR04MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: c57a37f0-f389-4af1-2337-08df4ee40656
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	38PMl0ugbQszxD6/rLGKi8epf88fYx/s20efEANtoigT+vxaoSyrxMohJVLangoAha0J5P6nvnsSH8lotCIrYQy+l4vBTZW0ETSQTUgoMn1QCXEiLTNggSnrcvDVvQlhdJdl8zdoeRNlBlnpgqgGqxr4+rsiVCIN31Hr/QTP5v1ItV0lv71E38G8tSmAnkMCupIC6SyUtLN3WCgbuhWVEbIq0Hz2LOu6iloLkz31l1W/JO5vAwVUTO5myL0td1m8bBPT18cCt1pFdXBJ3d1oJGXdmMv7A/mxRMX4uK00CFIcv7xpo+7fQNho+xgDwuQaLl+8+afeDei98iFLM/vYjgXva56yyRFkbqm/z1/Bf50Ie7QmSFWM2lGkVkOQ006NsNT7yBXQS8P4QzhAnRIV+RiA101bOBRfFzBe2MK5hRLgDBMTweCSiI1D5icq8Rb45bcAC4Ra11pjDdpdUJ07R+wYSU6gJLxLgDg9UNQbo+R7U2XgH9IhNyfmJzA0g2/g3/iF1yuwA6j+WlSQE6fQ8HIXwx5wDI2TwKOpQoke2tmyNCWsXl9fq87kLHKW7tXkyOSHpQjA67xsz8bswh/d1KzUOUdMNKF1fmgW/LLrunY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eHA0THMyemZyd2VtSUUySEIrdTh4VmRVRlZnby9JZ0syL3dlclNNc1IxVzU5?=
 =?utf-8?B?L3plOWhSR0lQY3kwa3BGV0x5RDlvbGdlYU9EYmJmR2szREZiWVlFTlJvc3M3?=
 =?utf-8?B?dzF0QXgrakZpOXRoVDJoSzNaNlMvaWpmS0ExcFpjUTF0N3hVM1hyc0MxM3BK?=
 =?utf-8?B?M1hNd2Z5bHAwdmJRT255K2JBTFYxa3NKVGM5R2djc3lxZE9XQmtrRE1JUEZ2?=
 =?utf-8?B?aHdkVWNKWkpaSW1EOEVXM0lmK1ZER2wrS2ErakphRzFlQ2k4QnhjU2VDTHBW?=
 =?utf-8?B?Mi9KQW9heTVKRFNNcklIQ094MGRoOW9tcjVLOEV5UnR5YWJuMnUvUGtQMVZI?=
 =?utf-8?B?cmZxNzZlL1B5QUpRbzR0OURlQVF3QW16UHgzcWFpU2hiU1FnZ2N2SFlFanJk?=
 =?utf-8?B?d1JDUnQ3SVF3a0UvVkQ2YU9XR01NTUtQMlFxb0N1Uk01QnFvRlNsQzlEb1RV?=
 =?utf-8?B?Ry90NEpRSVUzK2RQZHRXZXZZNzRsUm10KzYyTE1CWExHNnF1Q01BeHFPM1Va?=
 =?utf-8?B?QXB5VjB2N2Z3Q1o0TG5tOTVjalphN2Y4MXd6UndJWjBGalRUeWxjd0hCdVZW?=
 =?utf-8?B?aUVoVUFMLytnOVZHa1VBTm9mL3A0UVVKVm44ZTNvQWJWeE9PU2tzRDhJWHdU?=
 =?utf-8?B?cDBlTFZiT0N3d252NnJvUTZYcFE1WG9PaUFhd21yRjdvSk9idlNCdk9PaFpY?=
 =?utf-8?B?aldEK3ZwZFQ2YVBzUUFaM1NFMHMxenNkTFR4RklKUUtZQmdTVDc0bnJHM2hZ?=
 =?utf-8?B?SjM2dWhpQ1FMNExvT2tQeS9nL083S3hBWUFjWjRaTlBQTjczSFpLR1FwODlj?=
 =?utf-8?B?R3F4VG9RT3J4RGdDSFdSbUp3ZVVzckVTRzRpUkZEaWRlbXR4TnlOTTRBY0Vt?=
 =?utf-8?B?dytpT29oK1JzYnlEMlpPMTFWT2toZU55ZW1RK1ptOGt6dm9CUlczZTJRK0VX?=
 =?utf-8?B?c3RlcWU0UnA4aWU2M3JpWTNQcjJLbUM4cWpSalhaWmtoQ3dwczdGUGp3dmor?=
 =?utf-8?B?Wjc4bU54ZDU4N3FqY01BZnFwNXJ5NERJdzhZNDllRVFzUkswTlp3UUZuZjZL?=
 =?utf-8?B?VFAvZ3NmaFB1dklMRHIwWXdGVlh4QVdVdHdEdE01RDJjVnQ2SlJxTWluUVhC?=
 =?utf-8?B?M1dwYkdMTVB0aTNBdXNSYjY0V1lpNTZQUWlFNTBKSDd0MTZBUlZNL3Bhendz?=
 =?utf-8?B?WU5IWU5LRGxWeUZObHphQmpHeGJqYk9VeHBIMC9RMFBjRnl5OG1kWWxCR0FO?=
 =?utf-8?B?OU44NENLRWZFWUVEY1greHhSbTl1L3hXRVRxSU9jYTNnTHNPVjRmQVdUeEsr?=
 =?utf-8?B?UlZLZU80Q1RURktTcm94czcrcm83MjRDcU9aNGdjejRuZlU2TFBRUzgvVUxP?=
 =?utf-8?B?dWtWV2tSYzE0OUFqRzJEQ2hHMm92eWpDZDFSMDluSG5yOHl0Tnh1RHVuYStj?=
 =?utf-8?B?WmY3cnAwY2VDS2VZYnlwQTNEOWNVTm9ISjRtQTFaSXZaUnhGWnpHTWVxRm5R?=
 =?utf-8?B?TlFPVWFRU2RqLy9xaDc5OE1iK05VZkIwWThIVktyL1JnK1ZNQWRoaXIwWmtz?=
 =?utf-8?B?SE1wL0UxM2t6OU52dTM3aTR3emNodFQycThGSTF0ZS94NTBBNzJYTXJ0ZExi?=
 =?utf-8?B?dnFRQTM2cmphdmNZRFY5NHpWMFFXbEhKdEJJWThDRkIzMmlxbWpnN2luMkVC?=
 =?utf-8?B?RDFadzB0WXlVTzlmNGFNaGZ6bHhIb1NQT2tNUERNejFHSWFsNERNdDdGZzdj?=
 =?utf-8?B?Mkd3cGlzWEQxS1FBbzZ0Wm5EYk1nd1hSdlZlSGpLNHNyS3gvc21mMzF4STBN?=
 =?utf-8?B?cnBObmRFMnUrUCtmd2Y2MkRDZlNiWmhza05QemV3QmdzOUx6NzR1Z1lGNkZR?=
 =?utf-8?B?YWl1SnZ6U1gwcDNUdnpPT1Q5VEwwR3dQenZvcEIzVGJKM044RWMvOFN4SHhi?=
 =?utf-8?B?YjBGQ2Z1aDZjaHdzQmNOakEzdEpYanFlOVhBZCtva0dUNFdyK1hlK2ZEc2p1?=
 =?utf-8?B?c2VQSElqQjY5c3F3M1BzWXhPdkwva2lqeG1aMkRqYjlOdkpCNzRBRXU4Wkkw?=
 =?utf-8?B?RWRhM0tBajByYjZRN00yYTZxUlBGYi9XYzhPaDJoV0tCeCtaaE83MFRnUEdo?=
 =?utf-8?B?N1o3dWZZVmtVanFPUWhrdVI3TG5SOWhlZlFtc0JEYVIxRWdscVh2S0ZLSnhl?=
 =?utf-8?B?dmQzeEo3bmZsMDIzamdmN2lVREVWbG1yMEJvcy9lUkRHSEszckNYcDBiaUdm?=
 =?utf-8?B?bHBHT1ByZ2VVcVVkOXdReW9GVmFYWjZsN0xMQTJtd2pFVGZDaTY2RU5uRzhL?=
 =?utf-8?B?TnM4ejRSamdQaDFCcmZQSFMwblZnWk8wVy9LMEJ4bFJqWnFRZDlVd21QcTdt?=
 =?utf-8?Q?VZYDYlV2hl6PVE1QgtWn/msBGmz3kDDzVw2En?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c57a37f0-f389-4af1-2337-08df4ee40656
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:15:37.8266
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hd0nicQkSyxiczckHw0/LlKh2P8Q0b7AYSHrKpSaijHz0HSakwgV2hA+GKRX5oyGjJ8xaUGetmQmp6Lgjzuzdx61Tpzk23flVD/DT7Cz5Sfma4QiyfZDCO1nxAgo53hs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7649

On Fri, Nov 27, 2026 at 02:58:51PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] spi: nxp-xspi: inconsistent DTR detection in
>   nxp_xspi_supports_op()
> --
> 
> commit ce8d7a3ff5fbe9ec51a6d3a172d4b7891aaf62c1
> Author: Miquel Raynal <miquel.raynal@bootlin.com>
> 
> spi: nxp-xspi: Reject mixed DTR modes
> 
> This commit updates nxp_xspi_supports_op() to reject SPI memory operations
> that mix DTR and SDR phases.
> 
> > diff --git a/drivers/spi/spi-nxp-xspi.c b/drivers/spi/spi-nxp-xspi.c
> > index ccd00c744d186..f2a847b5fd27d 100644
> > --- a/drivers/spi/spi-nxp-xspi.c
> > +++ b/drivers/spi/spi-nxp-xspi.c
> > @@ -385,8 +385,18 @@ static bool nxp_xspi_supports_op(struct spi_mem *mem,
> >  				 const struct spi_mem_op *op)
> >  {
> >  	struct nxp_xspi *xspi = spi_controller_get_devdata(mem->spi->controller);
> > +	bool all_true, all_false;
> >  	int ret;
> >  
> > +	all_true = op->cmd.dtr &&
> > +		   (!op->addr.nbytes || op->addr.dtr) &&
> > +		   (!op->data.nbytes || op->data.dtr);
> > +
> > +	all_false = !op->cmd.dtr && !op->addr.dtr && !op->data.dtr;
> > +
> > +	if (!all_true && !all_false)
> > +		return false;
> 
> [Severity: Medium]
> Does this DTR check match how nxp_xspi_select_mem() detects DTR operations
> and how the dummy phase is validated?
> 
> In nxp_xspi_select_mem(), op_is_dtr requires dtr to be set on all four
> phases unconditionally:
> 
> drivers/spi/spi-nxp-xspi.c:nxp_xspi_select_mem() {
>     ...
> 	/* xspi only support one DTR mode: 8D-8D-8D */
> 	bool op_is_dtr = op->cmd.dtr && op->addr.dtr && op->dummy.dtr && op->data.dtr;
>     ...
> }
> 
> Standard Octal DTR templates that omit an address, dummy, or data phase
> (such as SPINAND_PROG_LOAD_8D_8D_8D_OP or SPINAND_WR_EN_8D_0_0_OP) leave
> dtr as false on the unused phase via SPI_MEM_OP_NO_DUMMY,
> SPI_MEM_OP_NO_ADDR, or SPI_MEM_OP_NO_DATA.  Those operations pass
> all_true here, and nxp_xspi_prepare_lut() emits DDR LUT instructions for
> the active phases, but nxp_xspi_select_mem() evaluates op_is_dtr as false
> and calls nxp_xspi_disable_ddr().

This is a really good catch. I double check the spi nor, for spi nor WR_EN,
it is 8D-0D-0D-0D, add.dtr, dummy.dtr and data.dtr are all true.
xspi and fspi do not run any OCT DTR spi-nand before, so the bool op_is_dtr
maybe not correct.
Can we just change the spi nand to align with spi nor?

Regards
Haibo Chen
> 
> In addition, neither all_true nor all_false checks op->dummy.dtr when
> op->dummy.ncycles > 0.  Because this driver sets dummy_cycles = true in
> nxp_xspi_mem_caps, spi_mem_convert_dummy() clears op->dummy.nbytes to 0
> before nxp_xspi_supports_op() and spi_mem_default_supports_op() run, so a
> mismatched op->dummy.dtr is not caught by spi_mem_default_supports_op()
> either.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com?part=22
