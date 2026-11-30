Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033276;
	b=difzOLnwH8pGAf8vaW0Sv0lAcMlcn7j7tnFD7LWc08j7i4l73DpkfP7W9Yxv5ahvCGZJ
	 8NiJ93ldwvPqa6WPgSFU+NP3aKb6+gA4fuqwvgGFbhHYGLfntTB/ULcPfOAqsQrSkSkq4
	 eYyC7zWRFjW/vQqwGUU7o+XbExLMiSVJSuEbwIbRnU1SkuYP+oN+FOLZBPWdy9wIJL8ic
	 EuQR05TCsDcip2PZP2bQiJnojba9GCTAfWtkyuI1eqL4P5JGZbsRIp0HPSMcXy1fx3Nvw
	 99tM3751LfCL7R606/DEMcJaPnaSwOEc0DmnovODVX0dSSsNXFWKfHhyaWyVAV3oMtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033276;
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
	bh=Xu6/OJMeokZoiOGFHdEW86d8SZgUY5tUwbYanGPnX3c=;
	b=32Y8nZ6SRiGb2MbMXQp+Z6OkA3JzTUmeKj1IeEFQidVwihh3MvbaYS5OLmKhxGYe/3bp
	 +HxzrRrhS9Hmfqkk7M9hcJGKqX/fqOCGbM3RAnPlDNlidmvONVh9fHpGY1acVuIIhxtr0
	 yf8FqEKc4K/IhothO6AQtkptRw0ATgsGBhYeI1qs+ZKeVkRuLct6AWXA3WZ/O/c5U0aW/
	 JYJen1OytlF9h5UrrZPeeWnZS2gC55vX2qUqTIu763FAvZuJElOjRmHtuy3xOOnsYuO2R
	 yBI7897bVM7rZuPmlio5RZI4Pqd9yecTW1ZKZlPWmXRcbMaPv9+/AKFM8HKYliiEwFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rDoy0tZG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.25
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013025.outbound.protection.outlook.com [52.101.83.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FF4606A31C;
	Mon, 30 Nov 2026 10:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FF4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rDoy0tZG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fhpU9nEIt5oOwcPAwj0on5cRqkAEqXKkNCffNaZmFg224wLKhsYhWqEka+NIjJH4wly09U5p2zAuFGBAxQI4RlLjy4jgFKRGLTZHEZ7y38SG/cq8imY8J77bslf8gWMinQQ2wM+mcoTqZGUWeGh/jozhYAdKcaZiOLYMU32ugq9AiMXwJ3uAVU+sjyrEc6CKMP5tE0ONB/gGqQ10LfvOEiIhC15SjA0QS55HcMne4RHphlXTpBeNSOytJ+9+qL3pzaiRwNAPOCLSnFCOp6PuHSWeEysjBJNXEqcTyALKIRTg6VmpNHZNu1jA9IX17tc0HjluCQ+v4nhncjAYuYu69g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xu6/OJMeokZoiOGFHdEW86d8SZgUY5tUwbYanGPnX3c=;
 b=IS3UfzEga88S4zmx/WPEIE84jDLLWiKz8TuASS0MMge6mlzPS2hpVia0u0Cgedxswi40cEi6FhKzQ1aUH21tgAC/j/h7oCDIMnye1i1KcCDhXo5sytY/4LpiTu1kSO2hLGQ48tjJIWYiP51hy5NlashZoWpiLcojazEcFvukr1qSJodcBkk7aNEPGLjkc6bdVhQ1rCKV7n27FBDiABrvs62K8d5aJkX8IAknOeX5BlFDGdXfaYhrLK5tYgwU3DH5XsuQgbQooT1fzZ3TLDqTl50rf0drY7ObmSCmcVM9+WbsvaJlt4Wcb0W2Vi9l9Rg3u6dmRa+VFdF9z0j/jH1l2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xu6/OJMeokZoiOGFHdEW86d8SZgUY5tUwbYanGPnX3c=;
 b=rDoy0tZGuhhmH7HUG9DKvHNjzlakpD6pt4YDSa4pqdjOVVAVacTYCaMxtbT5Lu9Nh7HRlJjQu83IBoRvxnn7ebXDSE6WtXF5LWKZwm8ZdyQmH1wOL7xxW/OIH5fPh3yYwshc7TqRNW+RMWpRJ8CSM8WbJh2Gl+JQaMOU46aY63y+yhdaTkOr2eYN5/C4T84ND/reTRBKh33gJej8CYjT+Y9P4oJXj6uKoX105f115iinIDG8ZONS6A/7AvnFqbSj7+xWiTiQAjVxNTE5myVPx+uIkOg7yIxdhWlhlYjUUIGwK3kiGLXJb+dkN7f02Hqhw+XGI69l+BLE13bLq5F5dw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by GVXPR04MB10327.eurprd04.prod.outlook.com
 (2603:10a6:150:1e2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 10:07:48 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:07:45 +0000
Date: Mon, 30 Nov 2026 18:12:54 +0800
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
Subject: Re: [PATCH RFC v2 01/35] spi: spi-mem: Stop checking the dummy
 buswidth against board wiring
Message-ID: <20261130101254.ythmlshetshmtmuv@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-1-5c93f5e5d630@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-1-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI2PR01CA0045.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::19) To PA6PR04MB11909.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ecefed3c-1cb0-4182-b832-08df4ec9c76b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	Uu5m+NxYnyjRCq2gzEEpm7b8swhZhjW7+1fpP6M/1Z9P5zPwdAnAhG0sNjTV2VLmBaFe5iikR0vNGfbAOfGDP5OBKHwxYJ+AC3ANnYD954oq+cYzQWnRt/p/wDCuYHLFyn28V90XAa3CbAN8cgrwjl1O9OXcGxwy6Cv8cpy0QKJYEkn9xMFdKSRDlz/w3M0B8H93deFjmqRWVsI0xFlWp7kLSkt+KZ6eIP/nuwV72bzYnHYEumUCr+blsk3WCjVa2pOQmaG2SQfq5u21NvOdPfGug+JevXEkQoW9+BN06VFkDHGt2yZzZqOxvAdoy0KmN3AHke+RMAUW4UiAnVyrsSQigkCQ+iHwzkJ/YJBv4M0gOjtNL5OUh5zn326cmdVC2A5+7oEymaqe/7ZTr7R07jPRpGzDsteSMbEE9SaZQZKLI0MkJQTBXCtNM9uuhpjyi58iUcQ6ODDD2BDKRqySQf4D6MpMTESDHW+kaqC4gjomNJ0bm4/hUgFhDYWZ8R9N2gbzOU8XwCm72Ahcq4fetYO6Tga1Squ09RbNEdfFXRW7un93O7IC8yNbAJHfcKEMJJJGS4F5MPFuxByaDq2QYFpWXwCaJoyUZemqVuEOQ0U0TXhvZI6lRBVoiZFo6GCG
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5O+9efG8ft6wFPy70f3cD0tOgotc4PvW3a7RQ9kHt61Ao3nTQlq8kdd9CrBg?=
 =?us-ascii?Q?SwiB3NG58SBXUSvBZu3q4z/B8PMh/xM/5K/0aVbwigAl/n1kvsgxDl1PrXYS?=
 =?us-ascii?Q?AqhDLUhAAnoLb5If4twYaChlBSD7KkiSRZitxiyfZEgKQsZo08t3pQ+ONiPd?=
 =?us-ascii?Q?2vcRNQt1dwhPr34ZzdMky0Wo4LHRJOTZNzeQIE6gapTM0QTswyg3yWL/3VRQ?=
 =?us-ascii?Q?O5cTh5AWCorkIgPbppkzmiAI32J/qvLM4Y7FWdyBCtodhyjGzdDdx6p6haha?=
 =?us-ascii?Q?+2k75fsWh7ByAFEHYiUWtNYpCloz46FQcMbo9t6AUsE6ptORCG61Y7VGd90m?=
 =?us-ascii?Q?mpBGQc7wnCsfZ9wbm3dDAw5XfTL/eGIBSiBxExH1yJJmyPYas4laL8bSs0E5?=
 =?us-ascii?Q?u1Rfb3s9fV9dsqTvyJxIJX6AfYm5G859UHy3YiWbRDmRB5qsqh8a/gjHcf2H?=
 =?us-ascii?Q?MfKkT2EDD11jOehwPqhyNXPwYGl+xeMJVZAJJvjxjd/8g8EksY9SM4Xrq5GB?=
 =?us-ascii?Q?3lyxdeBKVvh/O1neK7aDANVJoEpPai7MEEhZU4WzWcGiz1N4ukd13w4Qb2Ko?=
 =?us-ascii?Q?hr0flVDQYmKExOsMN3sMQZoswUr62VrWz53gDv26XD7N6C+Y8aRbe6vp07VG?=
 =?us-ascii?Q?QuUsU69XEt+ZebJR2vnPirwQyn5nd+YYj64jIv2RtqMbWYQPGzuCmsTjpu1S?=
 =?us-ascii?Q?pIYGnXdDF6xTOaV/LQJbZwn+fr+XL2ArGSj7RC1e4cHsOzMcKqW8fv2rl933?=
 =?us-ascii?Q?Uwz3TEhJ6dBOQiPU8rP2jVt/35zjpzUTdBTcNj3g/Eo5qHX6CXZZMdREyfpo?=
 =?us-ascii?Q?H90sPSScYwGePt4rWbb2UOpY/6Bost4bYB0gyS4Mucvnqyn2SAbItHQR4fH1?=
 =?us-ascii?Q?chDhGlf/pCh4kKyCeNlUvBBVbGay0f1FZV6KYVzVw1vt6J0svaxoTk/MH34E?=
 =?us-ascii?Q?kxtGVZgoa2+R50q1lIVBuHscwdtPiKb2zpVauF29gEAQz7QiUfDTr5nNVcY3?=
 =?us-ascii?Q?UprJ7wfBCON+XuhhgHGNeEHZgxw/BA/P4yJMWulSwtYRThtzajX3kRsU+Ab2?=
 =?us-ascii?Q?TJJFTaWA8Xu9QENOr7hwKi7pvxbHQ6JqJ2llGP83mmz42GLugrsTXamB27dO?=
 =?us-ascii?Q?oBHwyl2p7RQoQ3g3kp52dqqLfaVPTncqP84FznIEBX106wHQ52BAkcHnXdKT?=
 =?us-ascii?Q?8vHmtgURAv99BFTFXyiiimvX5OqcoYGY7lzgY0XH4b0vij97qItPPmPgLBC3?=
 =?us-ascii?Q?EqV+rW2i59sXwczNWexqw6TdftkXoBPgkFvpf6o+Y7RLKGoAvj/dkd2MG3Ja?=
 =?us-ascii?Q?qCEYZJkiYxh6QA816xbQ4zs/0vJ8FIPxkAN9NVOJk56vIRW3sURFq5z55QKB?=
 =?us-ascii?Q?fiHUIy38GMoM/IBjvj0mS5GkhnGqE9AvzOJd5NNgjNB5P0IlAcAqYVH5x6bE?=
 =?us-ascii?Q?BHKKxQzRUBKLr+ooaj3tUltNg9PhELkjgmMuvJTjLpWQJDg+yR4Muvt95Zwi?=
 =?us-ascii?Q?3Wp+7L6CbA8KJiO8tu3b4wxykponWJY8sjeru3ACnOh6ryURqU+44tDPXIav?=
 =?us-ascii?Q?Jw2mtXoG9GFsMsJwqgnvqJKVXdWUmmSl6WPNkp+hvOGc64Lcz5B2aiOunP4g?=
 =?us-ascii?Q?/hzpqWMbGRDd/WphMvyfzfxuku03Do5d1+nE4DzU3xw8cz0zfEgEfVaqw2iN?=
 =?us-ascii?Q?2mu3DhZdm/8/4MkVOa1aEpNAD+zRzUZ12D9ExXfnKb6TIfmL7xFd5JnZSbro?=
 =?us-ascii?Q?3UUa61/zyBVFai+TDGZPbydbOo3BtHPBjJbZxKWyxdAkR8mV9mdn?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecefed3c-1cb0-4182-b832-08df4ec9c76b
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:07:45.5737
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M0bJeMtbTEO3Kkh3MDBfPtDt6Z9b+04KtJQjMsZeQxYkjly7ZouQFGLfRTfFmYPizq+LNhL0a9utQbajAzOEbGt5Ev+oOXFbmZsPznxUN+rL1Os1ILwFqO7SIANfmWwT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10327

On Fri, Nov 27, 2026 at 03:22:23PM +0100, Miquel Raynal wrote:
> The dummy phase does not transfer any data. Its buswidth only describes
> the pin state during the dummy cycles, so it must not be validated
> against the board's Tx/Rx wiring.
> 
> Drop that check (the sanity check in spi_mem_check_op() stays).
> 
> Suggested-by: Pratyush Yadav <pratyush@kernel.org>
> Link: https://lore.kernel.org/linux-mtd/20241112075242.174010-1-linchengming884@gmail.com/T/#m7cc1a5055702f5a42a8f3949c968842d845914d7
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>

Reviewed-by: Haibo Chen <haibo.chen@nxp.com>

Regards
Haibo Chen
> ---
> This is not really a fix, so no fixes/cc:stable is on purpose.
> ---
>  drivers/spi/spi-mem.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
> index 8047b7508c8d..648982350863 100644
> --- a/drivers/spi/spi-mem.c
> +++ b/drivers/spi/spi-mem.c
> @@ -152,9 +152,10 @@ static bool spi_mem_check_buswidth(struct spi_mem *mem,
>  	    spi_check_buswidth_req(mem, op->addr.buswidth, true))
>  		return false;
>  
> -	if (op->dummy.nbytes &&
> -	    spi_check_buswidth_req(mem, op->dummy.buswidth, true))
> -		return false;
> +	/*
> +	 * The dummy phase implies no actual transmission nor reception.
> +	 * Its buswidth therefore does not matter much.
> +	 */
>  
>  	if (op->data.dir != SPI_MEM_NO_DATA &&
>  	    spi_check_buswidth_req(mem, op->data.buswidth,
> 
> -- 
> 2.56.0
> 
