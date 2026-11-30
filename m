Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035221;
	b=lJ/s3ZL0CBtfUxLEzR3pzUWAKC/6q7s/WvxpqxOs2WCz5c2J08qzfS7OQpGU0H3IguKb
	 kT/yAFElpqr1oGCYjgW3y/+s3LdZzQgYqpCSyk6VGVy4mPuYoeOSlZYrZZDk0nTCp8cRc
	 c/T1cnmVJJQwx8ez7wR/gjshsdZ+1fKF92vi7wFTPO+kISdU7vHOmr1RQN9bvpeaWBL6E
	 EUCKr57x8FP+4XiAbQEGXLvDBMLcSyPGsrxv53/OUx3P8+HPVfC0KRXsEjaGtGHQmpjTW
	 lSJbi4rlHN73XrrGF3FYXJIAJCmM+oGhJc3J27JSmtmd9pqTukQ7ahOaCb0hdZxBlfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035221;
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
	bh=ZLTsSKJTUsEnTRlcimtsAQzYedhLPqH1T/YUTAYggYM=;
	b=4jNl7TRMDsM9C9XxBXQXH6Loo0wwRGh3vQUGtBZXe37q/jD93qEW9fDFPbJvpSHKpIPR
	 hGP7fVPqNgoq39gJ4/sX9W0QVk1XEFObs9AvNOzeGDR6c69Lhh1XfEvDXHGo5eShRba3v
	 27ODq8aUwRSGSt3WfN04Vpu6qMtRAJ9iCY1NCu3OvUwnklHf502B1Mtq6GBezVijHU4lM
	 tAy3qbPQ5v58b3tVYLtn8ooMKaqtRdpikrCx2OSzdXSLGL1kNnuDvCVNY5fOjOV2QI5JP
	 CvgdmCX/yXnlQ+Ej/k/DZPN4i2jkvzGSl+jGAxOt1OH9Ym2ISQQwV2w6weHeB/KP4lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=chMNoWe7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.43
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010043.outbound.protection.outlook.com [52.101.84.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C64606A327
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C64606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=chMNoWe7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XfN5g7v9LtuHdRj+owjW/hypAR1LhJBVBTU7Y1UITYgP23zbv5XPDYgLIaGvfu8kTaU+DDawg34/vWrIWqLgC6jg/jjhMlFTmmwmnp55ISaq4ApHjOLbBC10tr5gZubvfgTERQdN5ttlisqHnBjZgigmFM0JqyMFPAD+A/9gQAe6YyrtVRfK8pHXsp3KokzTcjWPCU1tShmA8org50Vx6I9Z2sXAQTZV4c/ov1Rgl7axHjK8+GBU+6jj1nP221+Ldvx42W8eSynpdZf7MkKHxejOnRBw/dRyApcOnwLti9TdhwdNE76tKH2iy4wFNLkN3BEZdAF2O2ekP/6ogsdHMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZLTsSKJTUsEnTRlcimtsAQzYedhLPqH1T/YUTAYggYM=;
 b=aaP4QpzhFqeNB5N34lIDk7lSC6SWTNBAgichBuZerLX6PBvU2JAxbGy1H6/sAExIVHHMy7qGiOF/8a6gwW7mrCS5t/sx4OnUxH6GwTwluGxwTfVqMY7SW/q5MyF7JId/DAvObNHAhGAEDRUKkurMsc42JnKpwjbk+IzvqGGVVqyqq0y5l6qPavcLovW+Ph0s2k/9x5W7xY/9HN/tbbxH6XMnNnTduCdUTveoTCBqWt3Up4/k6DHPlVWurJ6JVtvjjaoKYbyo3ZQRIQ2NIckc2AmYNj3ugpZ3S8jFAt3Qw1LL5DWVTPF7DsNkIuJH7nYgOclcoqinQvzhGQb4n6sTHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZLTsSKJTUsEnTRlcimtsAQzYedhLPqH1T/YUTAYggYM=;
 b=chMNoWe7wLG/Rh9m9gcY3M3v3E5XbqGBCTXkHy53x/frNV7qUUj3yx/6QNIZcneCnd6oYI5YGqnP2L8RLTRrIGCQjK3xamQuZsQdsX4DS4hXsAM3oN+FqjyOyyFyR34sxzN6J/F8akr0KYu4HZUxLCXbYaJa/IdvV+GY/kLYfpPSNRfpiXFBe7N8rpvi1gaioUNv8dTjfgJyVil190U+uudoEFbxSNZS9Per8ehkjmFan3evv5WQa4YH4qITgwCSCfsoA7XWvbKBBX2QCJ4mE+c/jRyJwkMdn0X7ANdFcyGPJipYIA/AFog2cwy5zEZyyclIBzJwIkEe9QKiZXmlEg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by PAXPR04MB8864.eurprd04.prod.outlook.com
 (2603:10a6:102:20f::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:40:15 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:40:15 +0000
Date: Mon, 30 Nov 2026 18:45:24 +0800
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
Subject: Re: [PATCH RFC v2 06/35] spi: spi-mem: Add support for dummy cycles
Message-ID: <20261130104524.i57i4bceokdcmoys@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-6-5c93f5e5d630@bootlin.com>
 <sashiko-outbox-237589@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-237589@kernel.org>
X-ClientProxiedBy: SI3PR01CA0001.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::17) To PA6PR04MB11909.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|PAXPR04MB8864:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c6280a3-df10-4b26-6de0-08df4ece516e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261102130727099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	KsyurE4WxzOiOoazqyKy05kT1JHozrCm/gLNJhSvHw041SSmxgE1xb8/as0U9ZEaHuhWGXEBAgB2VG3ujHwh2etWL1g+JNqiYjj3GCwHMeevLwgPiUGMyLrEWDrFsgLaJamHLq+NNUowVKjCm3MSpRG2oyCC+UIastwyMzhH9xZpvnEMCjPFwtz5B8mmSvtZ/wNbTcw9klpsVf4QO8UBG/V+QbrHFY0i2PbFqQ9G7S6RVlOfbQtJE3RvFAf25M4G2oU+GSv1L1zMxkn9e8MI9ovrYI87xIsprHd2II3qQDueOnfPhQuZLK33ZqeoI/sCv17asX/zsv0Pgl7DHyfUd1bcPtBuaV6SKkJ88hL1SkJ74pVykLvAX/+LFclDdtwRavFA0WT3vzXPJ/nAJn/XsPh0DBe3VKn3n3T9F7W2CgrOehA09yvy0KSQNbJJleOutVbM7TFodCENL+a2Fww27T8caDsoNPiKc+u+cRZu1wWVit0LPZfTKUu8fChdlUAxaMTW/SwYc596WsnjjidqKsoVq5tOAoBkUFYoY0o69kykuFVMfoFZqgFGUC2aE9zJC6eoS0/GNO6vJnpCbom8BNWYqtEd6etyaJzrORYRV5k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261102130727099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NVlMMDZrWHBMM1YrelpOOE1FenM5MXlodUUrQlBDY0w4M0RTUWpNdHF2RGtj?=
 =?utf-8?B?RzkvaW1DSDdQUXpyWE9seUk4cGRZaS85U09IVmRUcEtNNDYvdmpBQ0V0ZGh6?=
 =?utf-8?B?N1VtSVgxT3ErQ3BpK0hXY1RGci82di9TZXY0ajVpNnp2NHIvbTBJaVRpdkxE?=
 =?utf-8?B?QlNCZndWaHI1QzdldThFK3NWcDNhdkh3SU9NZUZkd0lQc2JaRTlPMjZWUFJT?=
 =?utf-8?B?ekx2a0psLzAySVA2VlVUYU91ZG5mdGsxODhNanp3R1FsdmhtRElnVmxCb3Bv?=
 =?utf-8?B?ZjEyRGwwbkRsd283d0FCY1ZFamR2ZVV5Q0FPSjlOOWI1TkllbXgzd2x5RDJv?=
 =?utf-8?B?UjB1NzRnbk15bkU5TzltUXQzdXZVOHZyMllHM3RZVnFMM0xpK0phMkxxaElz?=
 =?utf-8?B?YVdhSFhyeXg3MHRTOUlBU05ydnlhMGxIcjFQa2Vaczg5U1F4NnpEWG5EWnpk?=
 =?utf-8?B?WHF3eUFJU2lMVURIQTR2NERsUURtQzlRNUw1MHUraUQzVXBtbTFPTFpNTjVz?=
 =?utf-8?B?L0kxWnFjQ29nTUdiSmwrVms0VWN1SjUwaUYvSmxRWGFmS3pPOWswMlA4VEJm?=
 =?utf-8?B?RnNHVkdxdUdWWmNIVHBVVlVRTmd3U0pUd2Rnb2lOalB5c08vbEU1OHdQWFhS?=
 =?utf-8?B?akVkdGZDeXdiOThCR3p5OC94ZThDRVVEL1c4b3lWZFJQNlBOaTUrbVJYSEV1?=
 =?utf-8?B?a216RUpqUEQ5WjZSWDVtc1RnaXBTbFo1KytOY1hLN1c1MG1PZnpGVHVoL2Ex?=
 =?utf-8?B?cy9kUTJhdWpSd1JkQ2REeEUxbVhNZkFOVjYyeWZSazlDSEhoUHVCWTQxMHg1?=
 =?utf-8?B?VkZ6S3BTTlB4bS81dVQycDVqOUJhdUJkdGNDMHFDY21DTlFUcWNqdGRpQW1Z?=
 =?utf-8?B?YUY4Nmh4OVJMbkJWTDhzT0JsRHJLU29icnhxNHZndTY4M1FMUTd3Z0dwdk9j?=
 =?utf-8?B?bUtVdnRMZldYRnlsNDk5OVdtNXZibGdObE41NDF6QVczQWlVTXVkdm9LV0k2?=
 =?utf-8?B?RGdtVGQ4NlNDd0ZWRXMxajUzMExOYlZoSE84eUY4VnVTSmhUdWtXb1UzRlJo?=
 =?utf-8?B?MTNUR2tRN1BQcE5lUUNKR0ZFeVpQdnBmdUhyWnFURUlZTVpsTlFoc0pPNTA4?=
 =?utf-8?B?ekFDVGhZeUVYRSsrS1IzMm92MlgyUmRYcFhuRUxkTVljUlc4b3pWQ0pIdlBl?=
 =?utf-8?B?czN5aDVTMWRTK3FaLzNTUCsrbjVNTzA4MGo0Y0V3akhLNUJKLzMvU25DSU4w?=
 =?utf-8?B?V0lzaUo5T2RLMkZYZW9yZE5IWlBHcUx5SHhMb0J3bWRvb3pWdjljczlpNHI0?=
 =?utf-8?B?NkZ1YVFvUVpqL1JoTHc1UGFFRWwrdzM5ZTd0Q2JlVlE5OXg2bkovWmd3eGNS?=
 =?utf-8?B?SjJoUjY1OWdSODFNeEkzTW5pN1ZwK01YVmVrVDVERk5vb0o1RXFHWXVQSkNy?=
 =?utf-8?B?azlyRUh2bm9aNkhKb21UeFMzbjd5Sk1DRjhWZVhSdDRkd21JNmVuRGM1ZmVY?=
 =?utf-8?B?dCtMaHdWc0g5cW9BTXBseWJNR1Vqcm9XdS83RmNtUHBzVGRIM1Myb3RHeW5k?=
 =?utf-8?B?dTZyR0N0SnJBaElIRFA4cjBpTjNTZzNBUlNnSFlKYTRCR3FrZCtLZVRTZGNQ?=
 =?utf-8?B?SWFLU3FqWW1zTHVMN0d4YXg0Tmd3Mm1xRStoemZFRjhFVWJGdHN1cnNXOXlv?=
 =?utf-8?B?TThFUXhONXp0YjJMK0pzOXZ3UWh4V2J0WnJ5OG40VS9CaXZhYTF5dXVKVFdR?=
 =?utf-8?B?TGNCRGkwYlBqcVowMmptSnlLSGZWZ2FVSnBqSGJraEQzeVdpU29ZaHY1bTgv?=
 =?utf-8?B?bDhWWVBBemNtekpHSU1hYnBvdTZ1M0JjNWtoM2xhbVhXSmFpdVRMQXVDMEpF?=
 =?utf-8?B?V3UyaGQ0VEMwYVkwUDBhbTZZUXFOQjhSNEFvZDlMU0pIa1N4c2tqNm9INDB3?=
 =?utf-8?B?cy8reVZ2TGY3K0JkT2dYTG9RaHJWQzVENEJTUStrZnpWTURrdVB3SlZrZUtM?=
 =?utf-8?B?b0dqZTAzeVVSNnpqWFlVOGFMMmRIbEZEbm1aRGFnUys0VjFvMXFYa2o3YUJx?=
 =?utf-8?B?TFhPSEtsN29LVHJna2s3dmJOUzlNZjJNYVpPUnFJU1B6Z0xVWUVMNTdZeGhV?=
 =?utf-8?B?dnQ2Ny8vcGoxMWhNVytDbWloazJBc2pLc21pVXV0aDBEU2Z1VXNsRmZCQndv?=
 =?utf-8?B?L2lBQkNDNHF1SHhjeWppK25xdlRFUlcxbnQ5WmRtRXdWUXhraUdxVEN0Umpl?=
 =?utf-8?B?RzZETnFnd2JWTGV3RTZJdVJWUXQ3alJ6aEp5ekhlWEZrKzAvMEZQb0VBQWhQ?=
 =?utf-8?B?NkE2WSt5VE8rZjIyNGdET3RaM3AvUGEybFQ5UDQxR2I2VFRIakVDR0JIZGdH?=
 =?utf-8?Q?5sT+zsDWKF0oTN1800uP6h8bcIcI/YUO86KmS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c6280a3-df10-4b26-6de0-08df4ece516e
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:40:15.0395
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1xg2IGg8dq6hdqKapBu+KDTVkAV6mIjZIJD65AcqfrOB9xApbm4WOnJjC1xmCyF7Y09xr7PwuP06Fq9aY10XP2FVHrBrE5FgqVHJgUPs5LOwb5gJ3VQBI6P8SHV4xZMJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8864

On Fri, Nov 27, 2026 at 02:43:03PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] spi: spi-mem: missing dummy.ncycles checks in
>   spi_mem_default_supports_op()
> --
> 
> commit 5399654721195bff49303bc619a04db290c22c52
> Author: Miquel Raynal <miquel.raynal@bootlin.com>
> 
> spi: spi-mem: Add support for dummy cycles
> 
> This commit adds a dummy.ncycles field to struct spi_mem_op and a
> dummy_cycles capability to struct spi_controller_mem_caps, converting
> between dummy bytes and dummy clock cycles depending on controller
> capabilities.
> 
> Link: https://lore.kernel.org/all/20220911174551.653599-1-sergiu.moga@microchip.com/
> Link: https://lore.kernel.org/all/20250115134158.19908-1-pratyush@kernel.org/
> 
> > diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
> > index a1f129c476984..1642388b70048 100644
> > --- a/drivers/spi/spi-mem.c
> > +++ b/drivers/spi/spi-mem.c
> 
> [ ... ]
> 
> > +/*
> > + * Controllers either program the dummy phase in clock cycles or in whole
> > + * bytes. Convert the representation used by the operation to the one the
> > + * controller expects.
> > + *
> > + * Return: 0 if the operation is lossless, -EOPNOTSUPP otherwise.
> > + */
> > +static int spi_mem_convert_dummy(struct spi_mem *mem, struct spi_mem_op *op)
> > +{
> > +	struct spi_controller *ctlr = mem->spi->controller;
> > +	int n;
> > +
> > +	if (op->dummy.ncycles) {
> > +		if (spi_mem_controller_is_capable(ctlr, dummy_cycles))
> > +			return 0;
> > +
> > +		n = spi_mem_dummy_cycles_to_bytes(op);
> > +		if (n < 0)
> > +			return n;
> > +
> > +		op->dummy.nbytes = n;
> > +		op->dummy.ncycles = 0;
> > +	} else if (op->dummy.nbytes) {
> > +		if (!spi_mem_controller_is_capable(ctlr, dummy_cycles))
> > +			return 0;
> > +
> > +		n = spi_mem_dummy_bytes_to_cycles(op);
> > +		if (n < 0)
> > +			return n;
> > +
> > +		op->dummy.ncycles = n;
> > +		op->dummy.nbytes = 0;
> > +
> > +		return 0;
> > +	}
> > +
> > +	return 0;
> > +}
> 
> [ ... ]
> 
> > @@ -321,6 +448,9 @@ bool spi_mem_supports_op(struct spi_mem *mem, const struct spi_mem_op *op)
> >  	if (spi_mem_check_op(&eval_op))
> >  		return false;
> >  
> > +	if (spi_mem_convert_dummy(mem, &eval_op))
> > +		return false;
> > +
> >  	return spi_mem_internal_supports_op(mem, &eval_op);
> >  }
> >  EXPORT_SYMBOL_GPL(spi_mem_supports_op);
> 
> [Severity: Medium]
> Should spi_mem_default_supports_op() also check op->dummy.ncycles in its
> dummy-phase DTR and buswidth checks?
> 
> When a controller advertises dummy_cycles, spi_mem_convert_dummy() leaves
> the dummy duration in op->dummy.ncycles with op->dummy.nbytes set to 0
> before spi_mem_supports_op() and spi_mem_exec_op() call
> spi_mem_internal_supports_op().  Because spi_mem_default_supports_op() only
> tests op->dummy.nbytes:
> 
> drivers/spi/spi-mem.c:spi_mem_default_supports_op() {
> 	...
> 	/* xS-xS-xD-xS is not allowed */
> 	if (op->dummy.nbytes && op->dummy.dtr) {
> 		if (op->data.nbytes && !op->data.dtr)
> 			return false;
> 	}
> 
> 	/* Bus width can only grow across phases, ie. 1-4-1, or 1-8-4 are not allowed */
> 	if ((op->addr.nbytes && op->addr.buswidth < op->cmd.buswidth) ||
> 	    (op->dummy.nbytes && op->dummy.buswidth < op->cmd.buswidth) ||
> 	    (op->data.nbytes && op->data.buswidth < op->cmd.buswidth) ||
> 	    (op->addr.nbytes && op->dummy.nbytes && op->dummy.buswidth < op->addr.buswidth) ||
> 	    (op->addr.nbytes && op->data.nbytes && op->data.buswidth < op->addr.buswidth) ||
> 	    (op->dummy.nbytes && op->data.nbytes && op->data.buswidth < op->dummy.buswidth))
> 		return false;
> 	...
> }
> 
> those checks are skipped whenever op->dummy.ncycles is used, allowing
> operations with invalid DTR transitions or decreasing buswidth across the
> dummy phase to pass spi_mem_supports_op() and reach controller execution.

I think this is a false alarm.

Regards
Haibo Chen
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com?part=6
