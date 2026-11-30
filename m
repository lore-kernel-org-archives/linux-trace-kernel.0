Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034000;
	b=2xNi1byGwrqtp8JGueDkDVCc5hdPlvcJ1eIpGsp4cgOpa1QZz+ACXikH2HbK43JzUFjw
	 aseI1S2858tUAroLA3PcH1fhqQq86VGPzEi6Tb6IDflf7c8rtc/iAe2Dnbq3un8keOiUa
	 YKPUhhPlSl08BzcKVjMlDE3ICmUQssjCOGrR5lerEX/G4Vd8te0ICU+aR2hQmw2uTVnY6
	 3y8HYH29IzwNGXLX/cqkjlzUJQ11/CIWfd+2dPfRecbCFvjbhha0jVTUyzbF5SCcgYqOP
	 tUHJ/IHpWAVZ+TKmsp+8ieEno4M8VrcIC/e+U1VxclpIaABoPKvzl1iyPlJMHde3ZHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034000;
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
	bh=FJn2KP0j9ZYufqkRtfmOTcO4J7voHuQF4m6d9uPEvXY=;
	b=KbcRTBqO+i61EEFmB7n7EZOJrkG3LKOe4eQ/nwNqSgdSOP13SCnwnrFb9RAs6eDndqvy
	 bMyIQqbOnpoyaB2T2EnFRXpK3iPqDAWQWR6MYRT9PnHME7P1Ph/fbfNfDgeNW/+TJcMZ7
	 v5IBYAHEXL4BYLvW8GzyU6h3on9Y39qU2qJPjkHDIVxd769xwLSu3m0c2FhSgByWlPzt5
	 EjgA0+y0aYFf+6R6OIp0sGunlpQV3LqPKSqW85TT4RG5bpya39ycFlcIFd0THs1BkzbOd
	 bGz8Q47tY13xD/OPMEtthxnWBT009OKlomjmL7X/Sc0KgWHL1a3fgM2wXM58U6s1jYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AidPYLoy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.4
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011004.outbound.protection.outlook.com [40.107.130.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFCF606A32C;
	Mon, 30 Nov 2026 10:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFCF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AidPYLoy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y/QZgDEwivR0qSbdlyzY4TCgumBJI/zBqnKlLsab5JK46QoJgUe7BaHtxFJPVILO1Dvm5Zvpq2j8rhFndFe4X1pJ0+jiRYLyJks5DbrjatwVtMbt7yzqUzdYIGJgVAmA+mxfwCM+IggRXNlmMVySyuWRgN5L/bsTlBzQprCrNs/ueBRyji/w6/FfuMtbT7AqxwTmAvm4JaNKKMS5nGNsXsGCL79yyiVneIdcI8X2xOFS2W3kMxsM0vL2sQLjDSq1MlXammVPyleTXgdET38mqRajvlNpk5rmFF/v/JZZxX68YC/03cVEQXG/2HDbL3GvakfmD63vTfqhguZLtLGxlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FJn2KP0j9ZYufqkRtfmOTcO4J7voHuQF4m6d9uPEvXY=;
 b=rA//uwaCueJWar5k3vydr/T5RB+sg/iVR1j3WLzmBaKl9YFqn4sfTc2+Jwg9KDtLviHQWqptb2EdNw33a/vW1ZPfiZstzXah00kzKfy1tR4ZJZMaKSa1NdsVNEDE7Xg7W4UCouNDzXIsHxmqQjK4bJTd4StmmKeDkiiIY6qAI+AOoZ+2Ff0SP5xNoP6n7GHLtJl91YhriLauCIBXl6RfQ9w8wsVw6qQ9ASwU+INKzFMdiw3yq1dC/Ala4/1lTQwZbnl0DqMBupzz1sNScXb7QokaqYszD2kU/YJvUMmwqwFeDpWE4+d4KNJ6BOM0r8QhqTwPZiWmZI/F4olqdmT9FA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FJn2KP0j9ZYufqkRtfmOTcO4J7voHuQF4m6d9uPEvXY=;
 b=AidPYLoy9sLlwwkuDotmniyigps1sv45ZBAvEZn87lE3ACwtroSzvQgxkiunCpFlgh0Ue4HFcKuPdqFGat/Lzi+gD/r7bbR4vwjDWMF0UIo5DLPUYCwVi8XvBp3iE5pZD6C7bjZnoXrQ4Uz3pwTBG5THAykbNXPdt+hXhDqTDmEryT3lyiJXN2+bnf/JQO3/SivSevf0Oh73z45gjKT74wRz7rH+f0th1bAVwgTqsIyb7RTHzukB6q4ZeuScuJRNkcFK+o93hWF6buNTLxy4SX3moJpN2ASP/5yhhdL5DhgvPG1D7hV79+G+ZXAHvdD2RRakf25M9ksfSguel0wkQw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by PAWPR04MB9767.eurprd04.prod.outlook.com
 (2603:10a6:102:383::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:19:54 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:19:54 +0000
Date: Mon, 30 Nov 2026 18:25:03 +0800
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
Subject: Re: [PATCH RFC v2 03/35] spi: spi-mem: Handle a corner case while
 sanitizing ops
Message-ID: <20261130102503.4fklshyh3vuiy343@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-3-5c93f5e5d630@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-3-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI2PR06CA0007.apcprd06.prod.outlook.com
 (2603:1096:4:186::9) To PA6PR04MB11909.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|PAWPR04MB9767:EE_
X-MS-Office365-Filtering-Correlation-Id: b507c378-43d4-442e-4e4a-08df4ecb7a12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|5023799004|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	ytMl/pHeyER+KfKkI3xakL1VQFP4ACDeBWr/7QbJWGrdsG1yXPsShDSeNTbj0NebeP9Kf+wyM2XUn8VyiGl06wuaneP3pgTpIGGl+aQpAz13kl+CloNa91UG+QBEj3ssJKFKRRcSdDBK4HazvjPpx1KP6k2oA3ljsfkT0E8JKwqBHJ7U34mVGvh1KSHYuPSCOF3mCJ01muPDUES7enOmFSRz4+CpJ7s9RijKu5H48Nf68ahe8nnGQby9oYyQyatP4uhmIKju+E6KcfK25hSDpwE6WfoZ5/6vcFn8QcsKl7ClgVLs73/WDb/QqRKbO/aDVJKfHS4u/3Qc1O6Ia8gz7q3+xusgM2F1v/wNsyKEND5488uA4JdJ5aRkrjghahJuBPnk3XtCHmL9kS3sZrM5lnagaYiP4cSMPieAoU1q5QQMEk44dJwQPmWfruIDOyCrqRviRMaBjZ+2+NiVOrwn5JMQ6akSF7HWaJcpNMTvhShQGBfMuOrAoPxWms8UZydEoVhM4EbA/yP9dOwQvW0J5XHJYlrRs5tyTDVGPxaa6QpvJhYwDziDmgayc2VLuEkE7/t44Ndx+uk+qbLJAdl3gWS03pEdSPoB8Wyqt2i4qGXh9EHQ/cqz4iQlyszTufd+i85p0G8hC/ckealu1e4iY/B2cvlvt3bDDb7Ohjkv/6Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(5023799004)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?t3SSUdNJass+wVol1B380zIDZSu2yWQZCyuAY//m8ilhxNHqK/3jugldQPcv?=
 =?us-ascii?Q?BcBt9GBgbKjdpXMhz6dXU9drPs6io/pUu8wNmiTGcYhwsuBQfjGeNp/ROiEx?=
 =?us-ascii?Q?sqGWuakUoMzQuvbvjbWMLLuWUA+nxsvYK35BZgLmBy+U9+jhm9awJ9oqhqPo?=
 =?us-ascii?Q?NrXeJ6L2XDnju3D8reyj45m212th6QiKBB1XybjFBoyN52D8dDV8yoZeaiyd?=
 =?us-ascii?Q?dOny0hr/jUkvWK8cIa9wuxmscebAID1FL6UP15HDNwHVzCOt8r4cGeAwe7uW?=
 =?us-ascii?Q?CkUOLPJANgq+hhZEO+njhIXaJdQijRoL642ujxPRXSTLfDCoDa1WW9QuZhAT?=
 =?us-ascii?Q?cx5Gp9eGp2UvCD2EyE4oAuw24FkOr5wAtwXo1FpNiPsHVTmiPpE8J58LfBlp?=
 =?us-ascii?Q?bAALeqLcRGmi39jNlBBKjsvWNsj+MH4tspDy6XHiCnPhsh3K2cxqMQ0Np2PW?=
 =?us-ascii?Q?5PjIr36OJ7/4lDPlw6dbM2LCB5YUT8FeIe0sXlHFGH/yiXDpZYDe8GkUCN2v?=
 =?us-ascii?Q?8QCTi0sujPUqZSHHdJ15nIb6znlOCUUMifzVnSqvQcDNfNjvTn3+MhqBUQEa?=
 =?us-ascii?Q?bUbxBgH+t4Uzl8TN45CPHP4WdBH+bHJs/g40TD0T3KSHmo89u9OJ3ttM2OpA?=
 =?us-ascii?Q?r3wPeBIolrXVF75IH5ZEpkdQsBZVjABSO1nek3XT3n1s5O/WLRPxkwP+/s1c?=
 =?us-ascii?Q?+10BlvN/rDArCkXnAo3xbsyspdh+WIePboedSdav2EXXBRrpOAVJKU25VesE?=
 =?us-ascii?Q?1+OpI+cFoReirHwUvBvv2CXIIQo1laQ+Ei+NGoc71zDLNmeyKjyNqTZ87YI9?=
 =?us-ascii?Q?G41UByl8jISGpkyZqBWwSeP7rbVqwvLs8c4BszwE4zisTxlXJD9UF6jsRdyI?=
 =?us-ascii?Q?kRq+MZp2Z4CiQMMqH9Fq6pbnANUeLdFwwwnsjvQlTUuKBuTOzJG5wzXWHM/v?=
 =?us-ascii?Q?1Wmc9PnrT00b4D9IpjOItV4PPMENZcYrfVMO7/co+kemp+/ZTVs6gh2d2vck?=
 =?us-ascii?Q?dLrMNcDopE2bEUE1FGdwNMI67jLcWBTz/N3PZcDujY+p8ZukIH0HkF5TJNWZ?=
 =?us-ascii?Q?/JO5K+nvVYfXWpzRwQdbOeSUeDEXvv+Dd17yzUHkez9pMAPk6L2OhxXzxmRX?=
 =?us-ascii?Q?UslsJtH1wm4tynxjJi3r4MtmJpCjr6lukJ3DYaCVoQRVEnlJObbsOY+Kujyc?=
 =?us-ascii?Q?28FlHYRqEjKj4LIu5RdpdHc3b56B+76XlEDEawrzt4tOJsISGz5aOhZrpXuW?=
 =?us-ascii?Q?OSINQQPo7h+AkYXw1bi8CfDxbEBJNsMeDHaTbxJSfCx6rChRoM1Qc1jqYMIM?=
 =?us-ascii?Q?usIC+M3/ar0kCXP3+02oJIswkT7QG2mi5UZ6BpDTFdhXcomt9xe5fXjDUq9K?=
 =?us-ascii?Q?4HGCABPPbeMfeieFm2Rro8EIBp3q/iDPtvf4uD0MkkZz2WP1lNs07TF8gEMa?=
 =?us-ascii?Q?ODZ68poEr9PqRYrdXCY35Hfn2xAyC0iAc4sPnhGNXfhBK91gs+fRJFfCdE9a?=
 =?us-ascii?Q?FT2qSfq71Gy3XZSArboZq1MfprGLwj8fMqFnNVG8pLSCh7fsBSzV/OvdkQZe?=
 =?us-ascii?Q?joZyThQ7XmjNEY3mMT9sGDpC8//2VNkWcIbugldHi+UvTegwFggwfJdM2znK?=
 =?us-ascii?Q?3BtHhX604qmiA8yYN5uEmxazuAgWttLFfFcmqLY15JhofaMqEiRacoced9Nb?=
 =?us-ascii?Q?RNfdRA9En/lP2K3N2e9rhOGHwnI4FpOA6G+DOYn90ZILf0q9dVVZRlbeHHC2?=
 =?us-ascii?Q?sVC0j5NOJK7lqQWSrqEvTqfFKdMEhCEehmrYCkc6dWvJKX8LHCJG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b507c378-43d4-442e-4e4a-08df4ecb7a12
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:19:54.6413
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fSQKZ6NlBTk6KWnOmlL02J7ymZGUz6rKI7+eo/A9APUezn4b03MDCLtgbDwO/gYhk6I6QRud7NgHhhZrnwpzokJNLdCL3zvpbltCBVC5FqGqA8I0i4mywpxHohPRRHz2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9767

On Fri, Nov 27, 2026 at 03:22:25PM +0100, Miquel Raynal wrote:
> Mixed DTR operations (eg. 1S-xD-yD) set op_is_dtr but do not enter the
> ODTR checks, so their command size is never validated.
> 
> Always check the command size: one byte, or two bytes in ODTR mode.
> Require an even byte count only on 8-bit DTR phases, which carry two
> bytes per clock cycle. Narrower DTR phases may use odd counts.
> 
> Regarding the dummy phase, either the controller is only supporting
> "bytes", in which case the check must be performed, or (soon) they might
> advertize the dummy_cycles capability for which sending an even number
> of dummy bytes is irrelevant. The check can remain though, since in this
> case dummy.nbytes will be 0 (those values are mutually exclusive, the
> core will check that).
> 
> Fixes: 8618271887ca ("spi: spi-mem: Limit octal DTR constraints to octal DTR situations")
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>

Reviewed-by: Haibo Chen <haibo.chen@nxp.com>

Regards
Haibo Chen
> ---
>  drivers/spi/spi-mem.c | 28 +++++++++++++---------------
>  1 file changed, 13 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
> index f4d71f740163..3989017dd86f 100644
> --- a/drivers/spi/spi-mem.c
> +++ b/drivers/spi/spi-mem.c
> @@ -171,6 +171,7 @@ bool spi_mem_default_supports_op(struct spi_mem *mem,
>  	struct spi_controller *ctlr = mem->spi->controller;
>  	bool op_is_dtr =
>  		op->cmd.dtr || op->addr.dtr || op->dummy.dtr || op->data.dtr;
> +	bool op_is_odtr = op->cmd.dtr && op->cmd.buswidth == 8;
>  
>  	if (op_is_dtr) {
>  		if (!spi_mem_controller_is_capable(ctlr, dtr) && !ctlr->dtr_caps)
> @@ -178,23 +179,20 @@ bool spi_mem_default_supports_op(struct spi_mem *mem,
>  
>  		if (op->data.swap16 && !spi_mem_controller_is_capable(ctlr, swap16))
>  			return false;
> +	}
>  
> -		/* Extra 8D-8D-8D limitations */
> -		if (op->cmd.dtr && op->cmd.buswidth == 8) {
> -			if (op->cmd.nbytes != 2)
> -				return false;
> +	/* Command phase is single byte, except in ODTR mode where it is two */
> +	if ((!op_is_odtr && op->cmd.nbytes != 1) ||
> +	    (op_is_odtr && op->cmd.nbytes != 2))
> +		return false;
>  
> -			if ((op->addr.nbytes % 2) ||
> -			    (op->dummy.nbytes % 2) ||
> -			    (op->data.nbytes % 2)) {
> -				dev_err(&ctlr->dev,
> -					"Odd byte numbers not allowed in octal DTR operations\n");
> -				return false;
> -			}
> -		}
> -	} else {
> -		if (op->cmd.nbytes != 1)
> -			return false;
> +	/* ODTR phases shall carry even byte numbers */
> +	if ((op->addr.dtr && op->addr.buswidth == 8 && op->addr.nbytes % 2) ||
> +	    (op->dummy.dtr && op->dummy.buswidth == 8 && op->dummy.nbytes % 2) ||
> +	    (op->data.dtr && op->data.buswidth == 8 && op->data.nbytes % 2)) {
> +		dev_err(&ctlr->dev,
> +			"Odd byte numbers not allowed in octal DTR phases\n");
> +		return false;
>  	}
>  
>  	if (op->data.ecc) {
> 
> -- 
> 2.56.0
> 
