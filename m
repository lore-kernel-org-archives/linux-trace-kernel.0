Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.160
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798103874;
	b=3pz88HaMexxR8Y0nrWqhkXNb+xxNq/P7U6qLRu3mKEcOHMj6MxHmV/hgaZjwI5V//Z5l
	 gXZYr96MUcJME0uG0ftEOdNEQb6a3rIojZNo6KeN96Gf4rbTZJFHp9d9W8F1uFTYzRPBS
	 FqG0Ov97z6cb9l0lyBpc3QeXOpMcTluL73SU5TEaJyTYMu4U79vBBbVfhwLOrf4oZjVg/
	 eASPklBk2FejViCzIhqT7MoREeswVzLORcRYjF+Pc14hCngbuHbI3BVS45poOIEPZKp6X
	 br3mM7H46lXTQS3FLkB8BUNwLQoh1+nEQklnAyEQcfScc9V9Y7YsbK2/uqZZga4qVkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103874;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=QaPOo6aWI4t2JhuqCjhYQefUouVJ0VWNqTyhLKuAZyU=;
	b=cWSigHuki28luqQVgZfDXaxyLfOnyIo6lq0fAPFbP6SigVntyuN04SjdS/hp5qYDruuM
	 YWpRH9dK0fryhBioKR5puvupBhvVE/p3z6K+oPOvqciYL9TkSggs8K5kI77LEoNr1m/nv
	 TR+ru/0yPfjcrwiGHy07WUGe3FNM5YZ8blnA3ETSkHbt1GAFETKfYSZuqbVpWBKFBNsr6
	 0BbaL5oEz+p31C1L6rnCxs51bH/0TresZa1KkDtF7U0GLLeXzlebXMY9wZx+09z4sP/Pm
	 FZMoY/2pu0W8KsvlI999nn5GhZgQ3svAu5ehrS7SLsdPEishLc3jj6Yk939sF7khOCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=GIyq++yp;
	dkim=pass header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=VZm3UBrQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.160
Received: from smtp14.infineon.com (smtp14.infineon.com [217.10.52.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6F1606A31A;
	Thu, 24 Dec 2026 09:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=GIyq++yp;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=VZm3UBrQ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1798103874; x=1829639874;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=QaPOo6aWI4t2JhuqCjhYQefUouVJ0VWNqTyhLKuAZyU=;
  b=GIyq++ypHVO/l1RoMIxitNyzrxfpNH3VpX6NuXuYFbnaFcEblq64BlfM
   n4G0C98vFMasahvvIt7zhHB+GpeC7Fpp0iwnOZRMqEVoLMNbo8myzNo/y
   B9NCLu7odjefKcdZ61KSqcCI93JTCr9dbr8dltk3wgJ3h4m0VLj4PyKCy
   4=;
X-CSE-ConnectionGUID: I8Tpy8PXRiabeyokO5bCdA==
X-CSE-MsgGUID: vibvjbEOS0adgtsqV3Oj/g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="161951854"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; 
   d="scan'208";a="161951854"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE814.infineon.com) ([172.23.29.40])
  by smtp14.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 10:17:45 +0100
Received: from MUCSE817.infineon.com (172.23.29.43) by MUCSE814.infineon.com
 (172.23.29.40) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 10:17:45 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE817.infineon.com
 (172.23.29.43) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 10:17:45 +0100
Received: from AM0PR07CU002.outbound.protection.outlook.com (40.93.65.66) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 10:17:45 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=explbLaPp0tUXdko/q+PuWacZApOeAbMqpFfDd/VBowKQVRq+R5X+JudhIf4R3jw6CO8mCNhy4FZHvpD6oT8iql6hkb21pnZ/0Gu1LfMKDsNH/zOq50DcvkJh6oE2hqsnW7NPw4Luy0PoUQWW2G5+bUs73kfuC5PzlePqx/5rZlqv9sTLz/boL+JlUsW4014ww4/HyP1/tsVmxI1qYzmarx3ngY0YopAuKo4aQo3jjPkLUQ2IJsODypltvYRJbnLddmROgvqUr+1iBt4JzrrWPLYtaBp2a5ixSCCwJScsmpMR1VDGQV7TmPMrnBUHQGRVqQnBYMJpv1kWeq2P2RqaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QaPOo6aWI4t2JhuqCjhYQefUouVJ0VWNqTyhLKuAZyU=;
 b=qZydqZNb4Kb9A68+MgxLpGBCfkFh53L5pofbmTXfPoSDL+oxCXlA98jDZzbsTalkogAptD86i1DmEBVugRLc3ZdVWeiZWxKpa/k04Xt4Dn+sonrf3byvT2UUE2XMfUNSkVJ//Sx1NatgTGupSkbHwhkHeyYL3w2fdhxusyfM6It0HRZ2qY1QFf8Jt/JwrL1dpyVQ/PTLhWfzzggr7d/klykw7NCoZvu8t3I5oX5B1BmCh5oSWVQBQLevWDYkHLjgno/3/bkmPg5912EkaPc9/oUPWZ20E0oHxAjNn4N+UAd3U6f40AA+0Bu0+lnq2NkzkqgTMBuuRFBD6OGOS9JmAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QaPOo6aWI4t2JhuqCjhYQefUouVJ0VWNqTyhLKuAZyU=;
 b=VZm3UBrQLvhUNHzr906XGq7muxeb6LUsqsn8lLy58LMDcmNVaDLFQRdk55yVnybTXONKVjqHLADc5lmWeYGC2si2px2GVwIlzGOA4/Q35Hp6degiW0AIXDxXJFdL65Qjae/MjdRoIcW/4t6MDOJU0NMJa3pSeEfEwI+EZ44sHsk=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by GV2PR03MB8850.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 09:17:41 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 09:17:37 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <miquel.raynal@bootlin.com>, <mwalle@kernel.org>
CC: <broonie@kernel.org>, <liang.yang@amlogic.com>, <feng.chen@amlogic.com>,
	<xianwei.zhao@amlogic.com>, <han.xu@nxp.com>, <conor.dooley@microchip.com>,
	<valentina.fernandezalanis@microchip.com>, <daire.mcnamara@microchip.com>,
	<haibo.chen@nxp.com>, <jyanchou@realtek.com>, <eleanor.lin@realtek.com>,
	<mcoquelin.stm32@gmail.com>, <alexandre.torgue@foss.st.com>,
	<pratyush@kernel.org>, <richard@nod.at>, <vigneshr@ti.com>,
	<tudor.ambarus@linaro.org>, <rostedt@goodmis.org>, <mhiramat@kernel.org>,
	<mathieu.desnoyers@efficios.com>, <nicolas.ferre@microchip.com>,
	<alexandre.belloni@bootlin.com>, <claudiu.beznea@tuxon.dev>,
	<matthias.bgg@gmail.com>, <angelogioacchino.delregno@collabora.com>,
	<yogeshgaur.83@gmail.com>, <chris.packham@alliedtelesis.co.nz>,
	<j.neuschaefer@gmx.net>, <michal.simek@amd.com>,
	<thomas.petazzoni@bootlin.com>, <alvinzhou@mxic.com.tw>,
	<chengminglin@mxic.com.tw>, <linux-spi@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-amlogic@lists.infradead.org>,
	<imx@lists.linux.dev>, <linux-riscv@lists.infradead.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mtd@lists.infradead.org>,
	<linux-trace-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<openbmc@lists.ozlabs.org>
Subject: RE: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase using
 cycles when relevant
Thread-Topic: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase using
 cycles when relevant
Thread-Index: AQHdfnrlM0uKM20Ahku/G1LADhE8A7dipAAAgAAC+lCAAAhHgIAAA/NFgABSDACAABpgo4AI7YEw
Date: Thu, 24 Dec 2026 09:17:37 +0000
Message-ID: <MA9PR03MB6724383B85555A20BB0A3B54A19326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com>
	<DNNY8STV3M9W.7BO68LKN6R56@kernel.org> <87a4m2bl37.fsf@bootlin.com>
In-Reply-To: <87a4m2bl37.fsf@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|GV2PR03MB8850:EE_
x-ms-publictraffictype: Email
client-request-id: 3b8515dd-cfe4-4cb4-9ece-597bee022234
request-id: 0bb522fd-451a-4755-734f-08df619ec0e0
x-ms-office365-filtering-correlation-id: 0bb522fd-451a-4755-734f-08df619ec0e0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|7416014|1800799024|376014|23010399003|366016|22082099003|18002099003|261028144727099003|261021121427099003|10067099003|261026140227099003|38070700021|261022105027099003|261022075727099003|261026121527099003|261022115727099003|261102123227099003|261009223027099003|5023799004|56012099006|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info: lUA73sWsFGkTl3Vsfobl8wNUO9lhamlO9NMcH3YA67JCr1nVBuvznsRzd6FjaCvWyLMiw94yB+lhg4gOO4akuNVVQ2NTswlstikECTw1/zUsiZyYV5EcXezjG89XkbnM6XuSfoq/LFyYOpJzw2+RplDTxlMSD4XZXmeshd4wiNg2PIKWjw0maqKVN2AQQiSUpRU4mbjTqGd4VulDf4W6sMJfz+6+jxFhctagkaNcIE25KvZ5kOoemE1u3ap2NmFh5Mvohkf+JmV98U4ZXeztr1lmC2hrp8A+KgXEFdDOB7Q6NxoYtCdM25OrruZlgYH1LDuUXiChOz3CIMhaOZSl2UZmwJarFR+BFIHq1ma5grZisgPzAYAWph+w/NyhENjmSINuIO9lMoCSsu/b+/aH4AWeURMly/mWa+Dpw/CbcxER9fImX88fjyPGyKZNCrEgxjOv1FxVFByc3Ea73OJcsbctDA4y1XXBODRVgQx/4ZfQRk2e46UaNkXDzpttNeihWjFWcaIVSc6aRfJduWhTi5DpxC2Vrr0l9LfudF+UmS37KeHYw+134uUQATr9v9BJG0ySi6LgYh2D41FloPd+I8Wau1+xmcJYnRaDoYfrWrgYlfKRvKVZYwbFdOaMgQc9659ww5Jws2BD29ZPyZL+7vMCSSO7Zj8NDYZf/cJ1VjM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(7416014)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(10067099003)(261026140227099003)(38070700021)(261022105027099003)(261022075727099003)(261026121527099003)(261022115727099003)(261102123227099003)(261009223027099003)(5023799004)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?I/+lKh6nbMRPqkYsq8AOxOfBbV4ak6B10pPnGSUUrwaPcmcvKpVq8y2zsc?=
 =?iso-8859-1?Q?mxmt/XZlkoq+ujbBSM0aReolwTTxcPaNxZJi/rEg57dx587Fa11i3nbvZW?=
 =?iso-8859-1?Q?X4W3L7duOmr/9YMn/3y7ZgQokY3rNT5paaXA0s3If9H+3x3t7MUT87dsuj?=
 =?iso-8859-1?Q?NzECefW5K47kOSukXGQEKsTqGNgV/xzFKIMRG8H57lgVznIUEy0OhT7RU3?=
 =?iso-8859-1?Q?K3NxyZ6UjTKo14nZnj2wNiGlhr/PDIpoYgYwSNnFu6aRmZbn1KkgboXtbh?=
 =?iso-8859-1?Q?WsoQRBUW6XdMeLUqtG+JvGSRHXGNGOLOxQpp2rMdrLfbkjjQ6JvQRwVwhL?=
 =?iso-8859-1?Q?da0KcMZzoRkGo1yVTWTb5H5yaLssToQnMmK6anJkk8u7X/HvToR7dV6RK2?=
 =?iso-8859-1?Q?RW2LT2cC4ARkVicIyMaTOAgpaLLPVpGoAdMjFh5LBC1y64c/U8szNdMJMj?=
 =?iso-8859-1?Q?0lM9TkZuRJQ/44L2xp/OmNqhOwTToUcPZeVyqPC5eAIFovYedBmQt+Az38?=
 =?iso-8859-1?Q?zqh+j56bMw8fe6nNaK1YPifHNRA9+wU0suq5bkA2sgU0oQx5P3eub31WeD?=
 =?iso-8859-1?Q?nr1hTmPVwL+mHWtmEAvqtfTEGngpWda4SkqUHuXxAJlW2RfBqfklVhGKd0?=
 =?iso-8859-1?Q?mdGVQu8cX2PckHEzd+LE/GmIlLelNynsVXGY8YEBiaLGT+xql1xoL4boQv?=
 =?iso-8859-1?Q?ys2ScQiZ99EeKIElH1m9ybxYlFW3sfHhhpWpdbffbX8kN0pib1Z8/0H8z5?=
 =?iso-8859-1?Q?kKRffowbszNuPc/L0pspG/yPjdEKexNDr6dO8IugooIhDe7I6TQfWyRhW2?=
 =?iso-8859-1?Q?fDrSyQAu/XDNxFjhhxQbAwyfbeLJ48MkvoeriO+z/OAIbvwMGWKBjx+G9z?=
 =?iso-8859-1?Q?Eg5qMP2c2ywm9RkWhRYy0IroQ1v/Qn7ghOiSWeb/sIoAY5/Yp6RpZ9W14t?=
 =?iso-8859-1?Q?Fjy9Y8H56hGueIIov3GL6IajlKKwjuVojz+fgGxe1ci5HM0Cx5yNC/4md3?=
 =?iso-8859-1?Q?ZCfhMCVo0YcqQ1T28vl0OOxx3DdnPvruK9qtoCQa7vsajK1QPqVAsAJoOx?=
 =?iso-8859-1?Q?cEJzKtQSVT4z/HvaiA5S/ODxDSFlE3e/4S0lWRqGsEbHXB2DDhcfX1q2hj?=
 =?iso-8859-1?Q?nCjeS4DAVkt2CTeOrjH2NZJEzCGVjgRlHCkitVDTGkaFz7LW4tSGtopkCi?=
 =?iso-8859-1?Q?iW8xKfvkgyMlbHy8PoEoeqVRGVfHZ+n1S5sWlTYWXMXANv6JWDyw7ZkZf7?=
 =?iso-8859-1?Q?DvenSu/ab3X2JT0xGHJkx2ygr8fxSNVMJKE7iL7m22mdwV7uPNZW0SPKGk?=
 =?iso-8859-1?Q?sFJ+arwC6AAsXgGbq/9izH+LxfgCDVGm/lmGtqdDzlgQGPBB/Ivg6nSkr9?=
 =?iso-8859-1?Q?dd8pqe8wXRu5bOBd0dOTfv/0quk5o0qV+fTlHbySfRQm1HVR4xLfYumrBU?=
 =?iso-8859-1?Q?sHnJlKXpCZHVSAOWVjr2NMQWCIZQsxoSr5MQJP+c5wunVaHfUjc9HGKSmH?=
 =?iso-8859-1?Q?N/3vmbBecp7UqSaxBwomZHBA1C8/g5Tzc/JtQYZR+4qcg5JjdYk9BhulWj?=
 =?iso-8859-1?Q?n1AKZq5WOwmip/0FKNq0QoyE93PspNvS/ELkNzxPkPzTkkI1sbwAkOwHjd?=
 =?iso-8859-1?Q?FeTRPN9NBgX7TuUns2rBbuCf/e2huiOhpGhstfBUkyeidAf3WXp1A7CyWe?=
 =?iso-8859-1?Q?3tzcMTRM3C/ZWbFrFQAf9tAIAAM8fszGgdQNF4xg/aBPB1pBqEijrWVarP?=
 =?iso-8859-1?Q?3++8tAD4vw52oADD09emT/K4GDxU7sCkT0/MDvd6+n1+2HofI47BEsZKMC?=
 =?iso-8859-1?Q?q/boifRyEmHwjh8YaO0CZb+xapee3kU=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gVfjWArdjFdteAqf+cIpKq6Al661/RCE/H+iN5aycqQralAn0e7+5KU1O/3Oz3GvZthA3DFXcUMfqBzoYZFINoJonUPvz003ZBsmTBdiS6PzPGKcLOv/bDxAKXtmJTArPOWgsMoqzx3+Qrn01HWG9XN4vIoUGxQzXAIuDPnPOBH7L8juEZCtGAWj72eKD8SWImdZ2k7g7i7NUHQD8kLn4OW8GwRxN5gHIAPIzcZN9K4Xfm12XI2CaYiU5CKo/kYa0wgjHETIITZ3pPXYwOmJmH8BRPkhJoANPDN/AK4L1st/Yjm2mGbEzjVV3fOIrMUN7Wv5MvWXGv67smEI4Ko/8g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bb522fd-451a-4755-734f-08df619ec0e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 09:17:37.7587
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jECIQKRdIhL8rVlkVi4kqWQhglYr9Ewiq2zpa/kDXVWBzlpZmD6wUKDApoiXuGu4GwudIHmPOUSbuy9K49aMVPyF2YI9RHRxhsDtf6A141E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR03MB8850
X-OriginatorOrg: infineon.com

> On 18/12/2026 at 16:04:40 +01, "Michael Walle" <mwalle@kernel.org> wrote:
>=20
> > On Fri Dec 18, 2026 at 11:10 AM CET, Miquel Raynal wrote:
> >> On 18/12/2026 at 10:56:53 +01, "Michael Walle" <mwalle@kernel.org> wro=
te:
> >>
> >>> On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
> >>>>> That being said, there is another angle to this: mode bits. At the
> >>>>> moment, spi-nor just conflate both phases into the dummy phase,
> >>>>> assuming they are only used for xip, which we don't support or ever
> >>>>> intent to support. *But* the jedec standard says the controller
> >>>>> shall tristate their output during dummy cycles, so they are not
> >>>>> just wait states but also a turnaround time for bidirectional signa=
l
> >>>>> lines (so you don't have two drivers on one signal line). So if a
> >>>>> controller will tristate it's output the (conflated) mode bits migh=
t
> >>>>> sample as random values. Thus I think we must not conflate the mode
> >>>>> cycles and the dummy cycles. During mode cycles the controller has
> >>>>> to drive a known value on the bus; that is also what the standard

Yes, this is a known issue. During 1-4-4 read, if the last 4 address
bits match with the pattern, the device enters continuous mode [1].

> >>>>> says. If you prepare such a large series, I think it makes sense to
> >>>>> then have both a ncycles for dummy and ncycles for the mode. For
> >>>>> both, buswidth and dtr should be ignored. If I read the standard
> >>>>> correct, it assumes the mode bit width follows the bit width of the
> >>>>> address phase.
> >>>>
> >>>> There are no users of those mode bits, so I didn't plan to describe =
use
> >>>> them. But if we ever have such a need, the conversion will be much
> >>>> easier than today. I am also not aware of any mode bits in SPI NAND =
at
> >>>> this stage.
> >>>
> >>> Even if there are no users of the mode bits, they actively has to be
> >>> driven as either 0 or 1. While during the dummy cycles the IO lines
> >>> has to be tristate. Yes, we probably don't do this today either -
> >>> maybe some controllers do some magic - but that doesn't mean it is
> >>> correct. Thus we need do distinguish between the dummy cycles and
> >>> the mode cycles.
> >>
> >> Yes, but maybe not now? I honestly don't think controllers today make
> >> any use of it, because it is too easy to just turn the lines tristate
> >> sometimes during the dummy phase. If we ever need this, we can add a
> >> spi-mem capability 'mode-bits' and add a second field 'nmodes' next to
> >> 'ncycles' in the dummy structure and fill those fields based on SPI NO=
R
> >> SFDP data.
> >>
> >> But at this stage I would like to spare myself the need to think about
> >> those other possible use cases. It's already quite complex to stop usi=
ng
> >> bytes, bus width and DTR information everywhere without breaking all
> >> those controller drivers. Let's not extend this 70-patch series with a
> >> feature nobody uses today?
> >
> > If I look at the NXP fspi driver (just because I know that driver),
> > I see that it's actually wrong and it uses the dummy bits for
> > everything. Honestly, not surprising as there are no mode cycles
> > available. I don't expect you to fix all the drivers, but at least
> > lay the ground work so that drivers can be fixed. I.e. split the
> > dummy cycles into dummy cycles and mode cycles. The spi-nor already
> > reads that from SFDP.
>=20
> Can you show me how to use those mode bits in the fspi driver? If you
> can give me a diff that can be applied and writes nmodes and ndummy cycle=
s
> to the correct fields, I'll have a look. Don't bother about the external
> details, just assume you get those two u8 variables as part of the
> op->dummy structure, show me how you would use them.

[1] https://community.infineon.com/t5/Knowledge-Base-Articles/QSPI-NOR-Flas=
h-Special-Considerations-for-Mode-Bits-Usage/ta-p/349775

