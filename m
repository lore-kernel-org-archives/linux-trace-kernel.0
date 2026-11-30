Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043020;
	b=gOkODTSO3N+VFZ/cdRN2tydLP4s62it5G3gFWnKk2rpH6XIbiE+nzv/Q48DqarLK0bZa
	 99/ZbWAdmMmuHu28Ql2uZjDjJJU1NV2TdHKQMtjjg8s6Cb0+YCGFLqgQnZDgzKBLU/zKg
	 taDPwReg1DuSgHHv7olbJrLOlM9uDc/5r/VKEIE3r5xhdky6JtCBZyQnWA3z6YNzdqv3s
	 yZmMG0BpJWnoRWCMvnXu+D3GLKDrPy8dpxJQQy4r1onIOpbLk+ruBV/VbY5oFkmbHFkuL
	 D3j2eiuALuhefqirPTdOsP/kKnvPILg4sHGbJRfwfyG/8gkmGuKBy1Sq6wh+s/rwu5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043020;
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
	bh=q5RycL2ieU1luPUm3i0Bbkt1xihiW1PFDfZq4P72/Lc=;
	b=FNY/Ud+amXcockrF21qvIWPJ7ZJIBRq4dNQc02+7I8/BBlvGz5PIQNEG3b44xyaUlre+
	 BDBe898lyoVwTvFMItFoCYNhGbSWcCqo76DyZ2Mx1azGi80AxBOQXcxxIRXfjRh3eD68Z
	 NSvthAyz/UQ9szzk2y+Ka1bP/hnpePA94mRgXh0zGAj6V+O7eAT3gaTnfL3UntMCt50E+
	 urAvvWLZ0aK8gX4xDJRJSMK9cvhTTai9lIX6mpL6GbcUbAA97v+Ul0RRnPq7lVjm4IA1O
	 slbJfmrgDUGjbgRh5GyROmAmbmNPHi93FmNLstaCHJOA0LtNMOjjYN973Zb6tl/48JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YB5HcAY9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.26
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013026.outbound.protection.outlook.com [40.107.162.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25CB606A320
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25CB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YB5HcAY9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pzGKoBlEPhhuLlkvkXozwfRLJD5r0WpmKngylgY1XAMoiE4PVwom7poW36lKk9eHEO9xIw/fMGLQixw7O+dRfvMY1C8Bh2LSKH5SHXLU/amDs2JiGrc+w8LAka2W6Eridm+6tKs0Rm+uo49C19SO/Dir489bv7z+/d6rLn1YW4GVhg1yuQEqyZO0LcMGviEkHd4EX2feASK4wD3ZxV47PlVV8dIk3xIjQG88lgHmfpmILyFV9ZigSUMOVNuBDJ+qE4aMmJMujRz5b4C8RoQWs3+S6gfGKA20e8xLnkrg2VwRqVSgQYdfdG7FRmfKX4hzvP2ouKkWysOSn2HZgvRnOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q5RycL2ieU1luPUm3i0Bbkt1xihiW1PFDfZq4P72/Lc=;
 b=iy9upkp6Gy0vJ4x7dqCXBAN8zPqckKfv0JYVm2nGel5V3rONoGwii6l/5bXrJv/VwhOEie06vATQDRJVG17sMQMRl0uh8YYcnrVGpKzwydFzUYMajtrK3IW0blxLSzVn47jCPuh+/eKprsWYVL8x6Cife0emtane70XeUAK+LQ1rtDqODuEKk2ZrIIYu03NUhFxGWiwRUdtOPtccz9lXESXL42EMcrqZHqLxFq/92DN5ovP7djwQMEzjxFWJemcGa/P2AEQbjtvnE79C8wvoLU83QiDQRez5/R0E7Xu+/VwuDXr2fHUjU91zJH2Q2USZCSd83v+BzNmppNFrd81n5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q5RycL2ieU1luPUm3i0Bbkt1xihiW1PFDfZq4P72/Lc=;
 b=YB5HcAY9I/mknTIX2o35V8kzAK5Mh92PCpWoEjCecWYv631tGNWjmO68dMBE2tPpe6T11/MRaJMYPn+WlvgsYvyPSDAHx1hvcuVhQKDtcFJQP5nCm+WyQN41lD2XK0K9ZmZoiqwLIjI+KdJYyihhlgfoGzbatdxmJPRRU0kQHkwodQBjgCZ+Swo8j1Bfhisr841liBfxvzMmxL604oZUItJdHYymcCdNQSRzBspu360dXDc0lLxudUKIK7DfDajIZCwA6g65f48Bke3xOGKzlB/QXlMMidl8vb1WJbgPynionmXM4FgU3C3UEaj4tUEy5YY4CrcJVHRBciWQ5relCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by AM0PR04MB7108.eurprd04.prod.outlook.com
 (2603:10a6:208:19e::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:50:10 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:50:10 +0000
Date: Mon, 30 Nov 2026 20:55:19 +0800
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
Subject: Re: [PATCH RFC v2 19/35] spi: nxp-fspi: Reject mixed DTR modes
Message-ID: <20261130125519.3jjrli4fkrnvt5qw@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-19-5c93f5e5d630@bootlin.com>
 <sashiko-outbox-237658@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-237658@kernel.org>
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
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|AM0PR04MB7108:EE_
X-MS-Office365-Filtering-Correlation-Id: 69cd02ca-a295-490b-1de1-08df4ee0777b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|19092799006|10067099003|56012099006|11063799006|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	z6BvZnihK+nqKN+R+lNZTTsgnA8puNYEd9+vfc1IAer70SMweMhHBEt3MlT3I47UVJnzRXvLcgYJARBWHp86i7p8icNt4F6lnjbRVHH/wVxGBvLyJ8AkZ167oWSqqS+3GKV/WiuoluByGvDLId2HTezL82Cq6TH8x0ss7sssA2fhJGo4boiLecWeOhSIV2fTIs31vEyIszLrulLVabEwTsZew//vVjTzpoVzhVR89ILSIwY9MAD0JIGv8LehWM6KxPgvwIleBGuZTNCL+cJN+rc4uaQT7yM5y09X5mU0gykXQcW3stKpz6v2MLXxp5FDtGuhmmrIyufgbQrDXsse2C0BAbAIyvGrL+1HHf202QHgTRasBpM4xnPq872UVFHrVCvMz2fhJ+mUx/8CnJpl3n89YMklnFyL+173gri4j/nI190XHe5yhS7VGOs6eoNJrjqO18TcNPddDyEU9ZrXjZVhRR3+R6ngC98RqGQx8kBwGLm91zMf7CWH+7LzuOJRQhYurUXALHis/Kfv0HutlItirLxceJT4vp+N1BiVO1c1XM48JBDrhoBy98ZOi/t4Q+D6+Whhsa9Hu8SdKottzteyiPt6KDFw3EP6vgu96wk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(19092799006)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MEVoZEdXajlCODkzV0Z3MXBJSmxmQmNQSno5cWZ0TU9TYTkwaGJoQjlSNlF2?=
 =?utf-8?B?QnRLcmVNUktXdnZ6dnFFNlB3U0lWYnhyYmluaWcwZmNTR2YrNnlEaWVTMTZH?=
 =?utf-8?B?NjJpNlRneHdmb2RPWDlTL0h5YmVCcmtzVmUzRWVGN3hERVV5dGR5YXJtWWNy?=
 =?utf-8?B?c3NtNlpEU3BJNy82aURHcnBvMlBpNVlkQ2VxYTV4NnpRZFhMZ1M4cXJRVXIw?=
 =?utf-8?B?UFdxTW9PRUhscE0ydm5CSm82d2VVK1F1L3dZRDlyU3pqRUR3Y0xxZkk3TW56?=
 =?utf-8?B?SjBhYXNVVHRuOEJnSDBjTk9EOTVuaXFydnl3NHZ1RmJCNmFkM3puK1RvWWV3?=
 =?utf-8?B?ZWZGNHlDNm5IWU9ybHNUSTBWQ0YvQzU3NXFHbDdBYzBEVmErR2lEU09OMmM0?=
 =?utf-8?B?eXVhN1dvMGd3WW1vNWxndVYxMkRYajAxYURDY3V2UlJMTFZMVkdwWG1tMFZC?=
 =?utf-8?B?OTFiQjdYdUVnUGRIRWVLVHBjMXM2Y2ZSN29VTnh5aU54M3NuSU5CVXZIbG5R?=
 =?utf-8?B?NCtRRG1pSktwQVNGTmVkV1JFakxFQlpQd3k1VTROek5aYVFxZDZQNnhJZHRR?=
 =?utf-8?B?cTJRbUVlTEkzdExyU3V0TW84b2IxSWh2TlRmTzZMV2tmR083Q0pUdmxjRnBF?=
 =?utf-8?B?aXlpN2tGMW8wbFMyS3pXUVRWNDdBMnlGOGxJUHpLbHp5Y3FFaklPeTBmNFJV?=
 =?utf-8?B?NjU1WHk5V2NxUG5jSEg1UFhEK09md25jV1FjSU1YMldYK0xCeEVNM0VxMS93?=
 =?utf-8?B?dGhkM0krcWpXNDJMS1Vham5VWkgvMllwaXc1UVNVZGlsUGxobnNMaDJLNW1K?=
 =?utf-8?B?REpEU2NONGo4dWUwQnNESit5QWpnRE5zeEZLTTJLU0orNmJZTkI3VkM0dGRW?=
 =?utf-8?B?TGMrU3NCMkplaWRBVHBCUFpWRllTSmIwN1o3ZTlGRmMxYmlRVHdlRkx1Qy9H?=
 =?utf-8?B?OXBJWU0vdnJNZnNxNFNlNEJVRG5sSVExT2JtbThRMzBqMHpMck5wL3kwTzlW?=
 =?utf-8?B?Qng3d1VKRnlRYnVaLzlVNitvcnErWGtPdk9TNHJDZnBBNGR6MUR5T0VNc1Vo?=
 =?utf-8?B?dFVBZUhQZjB0M1U1Y2pMQTVWY28ydkpWQVJyeThlZ1VCTTZ0VnF0WVQydVY2?=
 =?utf-8?B?UTNEVU9TWDlIcm9OeGo5aFBRQ1prcThwZmtjSUVhMENCZ3FoemNucUdwQzh5?=
 =?utf-8?B?YmRZTnZ2U0I5cllaRGcxS0RMcmRCUERCVm8veVpibXRhVkpZMTV2V2JGd0kx?=
 =?utf-8?B?R1BEeUFwcU4zUWRwTi9icUpqVXQ1TFRLL1JKOFlEY0VzTjZUUXBEQ3BRcG1a?=
 =?utf-8?B?ekRyRG8zVGRvTStLbHhCR3htUlNTbjNyeXhSdVdkZm9aZUtHUHdteXV3YWhx?=
 =?utf-8?B?MnV2RjNmKzBQK214cnc2NTQwM2Zxa2R5WmxDZ3F5WXVndUIvMytBRGRVRVBy?=
 =?utf-8?B?WTdEbFM0RGlmV0RMdEJiQ3dyb3VLWk1nVkJNMXQ5Y2lDYW9DTUh3emkwTER3?=
 =?utf-8?B?bzBML1hxOVhIYjh2RGw0Nm16aUwxUVpROFJqQUNKa1JaNURhdWhQNVJsaW9L?=
 =?utf-8?B?eE9kaURKc01jNDdkK1ozakZiemRZTDdPRHkwandOK242N1ZUeGJTUDR4cmVN?=
 =?utf-8?B?MGY3WFlMNWF5Qjg3L3ZoZlk2Rk5PUnpwM3VCRmc3ekZIUzBQWHNIZmtWT2lR?=
 =?utf-8?B?cmJUSjZPK1dPTEc1VjJUY0p1Q3oxcFhaaHdtdGJzUmpXdmx4Z3RRL082eXJS?=
 =?utf-8?B?UVIvdTBqektUa1l0U3pleDJsM2VnVENrTGJnRzRCTTZRSUZxeXU1ZlRXNmRh?=
 =?utf-8?B?c2VtdDlHbHI5Nm1HNkQ3dDlyWmQzSjlObU9aKzVZbVN6UXhaaGRlL1lISjlj?=
 =?utf-8?B?TzJqdTd0dDI5ckhUUlRkUDJhZ1VEeWRIRWVWWTI1cGZUQno0TTBNVGRJVTZO?=
 =?utf-8?B?Nk9yUGJYZ3ZjVTVUWmtMOHRlU0E4RUtkNnJXbk52YVB1TUk4N0JOQnVzMG8v?=
 =?utf-8?B?aVNHQmU1ZEJCRmQ0RWdpTjY3NEtPb2llcTZSVGxVbWFrMUNkRUJ6Q1FPc3pj?=
 =?utf-8?B?MFpuQXRkOUlOU0NLUklYS2pGZ3o5Z3U1QWU2T0g3cWVQVzdGSVp2aWduNk5F?=
 =?utf-8?B?aHBPV2pJblZ2MjFmN2tnTmRtRlhXalVncWZ6YUZFZFNyYkcyM1I5VVNvT1FH?=
 =?utf-8?B?eC9zRENvYTVVZWNrTXFXQVBCOVB3QmhDd0Q0V3RvbFdCYlZhSDhIOTcrMy80?=
 =?utf-8?B?Y0ZaVTlMZzNYcndmVlYrTlR6SWNFRmYzbEJRQ0NqM3Iwczg5WUN5TGJlcHpD?=
 =?utf-8?B?VWtNWWVvYVU1cnBVM0Z3VjNta2ZyQXFxNVNMT0NjZ1lybm14dG9iOWRtL3RX?=
 =?utf-8?Q?6cximkNmqw5Abu8BdcidIn6ZCh8RwWHRQwPdF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69cd02ca-a295-490b-1de1-08df4ee0777b
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:50:09.9193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w1UZft4vbS/k79EXM33h2SpXgNxuVkBFpzR5jYTpV81zoVo/Y1w93zaD4vuVTWkCbfW9tGuBqvh51mZHJG3MkxKYtQDvKr3HFJybwGXhO8lvg75YPydJO8JIDj9TqQuV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7108

On Fri, Nov 27, 2026 at 03:00:45PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] spi: nxp-fspi: missing dummy.dtr check in
>   nxp_fspi_supports_op()
> --
> 
> commit d17e73cd13692fc9ae92cbd1176efe56ea596829
> Author: Miquel Raynal <miquel.raynal@bootlin.com>
> 
> spi: nxp-fspi: Reject mixed DTR modes
> 
> This commit adds checks in nxp_fspi_supports_op() to reject spi-mem
> operations that mix SDR and DTR phases.
> 
> > diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
> > index e6fdded67a00e..04999369dd1bd 100644
> > --- a/drivers/spi/spi-nxp-fspi.c
> > +++ b/drivers/spi/spi-nxp-fspi.c
> > @@ -536,8 +536,18 @@ static bool nxp_fspi_supports_op(struct spi_mem *mem,
> >  				 const struct spi_mem_op *op)
> >  {
> >  	struct nxp_fspi *f = spi_controller_get_devdata(mem->spi->controller);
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
> Should all_true and all_false also check op->dummy.dtr when
> op->dummy.ncycles is non-zero?
> 
> Because nxp_fspi_mem_caps sets dummy_cycles = true,
> spi_mem_convert_dummy() converts op->dummy.nbytes to op->dummy.ncycles and
> clears op->dummy.nbytes before nxp_fspi_supports_op() and
> spi_mem_default_supports_op() run.  Since spi_mem_default_supports_op()
> only checks op->dummy.nbytes, an operation whose dummy phase has a
> different DTR setting from the command, address, and data phases passes
> validation.
> 
> Unlike other drivers that ignore op->dummy.dtr once dummy bytes are
> converted to cycles, this driver still uses op->dummy.dtr to program the
> LUT and to select the controller DTR mode and clock rate:
> 
> drivers/spi/spi-nxp-fspi.c:nxp_fspi_prepare_lut() {
>     ...
> 	if (op->dummy.ncycles) {
> 		lutval[lutidx / 2] |= LUT_DEF(lutidx, op->dummy.dtr ? LUT_DUMMY_DDR : LUT_DUMMY,
>     ...
> }
> 
> drivers/spi/spi-nxp-fspi.c:nxp_fspi_select_mem() {
>     ...
> 	/* flexspi only support one DTR mode: 8D-8D-8D */
> 	bool op_is_dtr = op->cmd.dtr && op->addr.dtr && op->dummy.dtr && op->data.dtr;
>     ...
> }
> 
> Also note that all_true permits empty addr or data phases to have .dtr
> set to false, whereas op_is_dtr in nxp_fspi_select_mem() requires all four
> .dtr fields to be true unconditionally.

Whether add dummy.dtr here or not do not impact the whole logic.
But just as Sashiko pointed out, add dummy.dtr here align the logic of op_is_dtr
in nxp_fspi_select_mem(), seems better.

Regards
Haibo Chen
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com?part=19
