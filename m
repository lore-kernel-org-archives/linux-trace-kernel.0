Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.36.163.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982100;
	b=efHnqQbGZLkbOVMLwQ7lknPf4+IVKl6Uhg+fhX7oJ9jbOAHejDC+QZ6NNSjdXR3cZns3
	 y9+I46tAlczELHDzUHev+utW6xfcubKQN0puVTiR0IZnHPQJ1V0LGFXdJpkFE5z+3u+eB
	 6/fUYmbedKPFbGVsGgkgXlAxc+ivHf3b9BwaV9qOl5jpsj3d1G7w1fr90AxkO1F8onFDr
	 XaQUUYC7dv0rEfyUsNkzZwFmWc8hlQ4P2oKpbtSIY19R40YhYW/rjYYuDnbpGPUhau8WO
	 AgJstatAQ3bbWPcLSL1t+O1Z4U35k/mpMn33xpYR0DNM2rkEXZf5kHYqFFxwPH51kOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982100;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-SEG-SpamProfiler-Analysis:
	 X-SEG-SpamProfiler-Score;
	bh=XyxU8rnsRTziLXeqmndNaFLkvFp9fECpX3JgjxUrIWM=;
	b=xqwiuP0zGkj8y2B5GjbfCfKD+AOl9bVh+wMB2NqB06pTQrqgsbEycPKg9KwIjJkfJJa0
	 TXt4ME/4xWzVDBJ07xlH4k7ZHQzpTw6G8ZCCgxC65BqgpWKMTv0j+VPeZ9Te4pZreXj5c
	 nnyh6qN+cYo83FFJTpfslJ7qIDP+daTYbIZx55EJZ+NR6AVfSVo5YxkCTRNBj0x8ge44A
	 BOVEC9Ky65PysptOrqiaUW51EsLQOYEaFb8wp2sYcLs6lN4kwpEEfp/3vagstRcnR5Kbr
	 O5ZYKlyQuSzSIeTPDRW22nbaRoFKMRPFdI3B9opPqL8c0ZQM2+OICPGKqcQPRdUbOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alliedtelesis.co.nz;
	spf=pass smtp.mailfrom=alliedtelesis.co.nz;
	dkim=pass header.d=alliedtelesis.co.nz header.i=@alliedtelesis.co.nz header.a=rsa-sha256 header.s=mail181024 header.b=o8dEP0kp;
	arc=none smtp.remote-ip=202.36.163.20
Received: from gate2.alliedtelesis.co.nz (gate2.alliedtelesis.co.nz [202.36.163.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084AF606A323
	for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084AF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=alliedtelesis.co.nz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alliedtelesis.co.nz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=alliedtelesis.co.nz header.i=@alliedtelesis.co.nz header.a=rsa-sha256 header.s=mail181024 header.b=o8dEP0kp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alliedtelesis.co.nz;
	s=mail181024; t=1795982091;
	bh=XyxU8rnsRTziLXeqmndNaFLkvFp9fECpX3JgjxUrIWM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=o8dEP0kpD/DQ1FxNSJA+mvnVZWWHYm8sVGQXVPhsBJBgO1c9+jwFllIymrg03pxX2
	 8M/qrKM91pNHScKWdfVdDdSOWU3aQPyRWsO/1ez3q2us/0D7CVdAFnI2GgTG36Rsdb
	 qlBjHxma4h0ljQfzLruGFOiZCA+aVthNnDYXk5zoQ5jeZZuYbMHiOUARLsWP3lEaoI
	 pTir583xCTPP+sXp4bH9ijG4KAOFn4CurP+srf2rYqRPzGe2k5228XgaPC1RnwRjY4
	 H9FFkh6AiyVEG0IHt8psShjgGCtrziGroTUNicEtl/u8Q1fRaxoegFFCc97vu79f0Y
	 RidKdtMQbnKmw==
Received: from svr-chch-seg1.atlnz.lc (mmarshal3.atlnz.lc [10.32.18.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(Client did not present a certificate)
	by gate2.alliedtelesis.co.nz (Postfix) with ESMTPS id 21B062C01B0;
	Mon, 30 Nov 2026 08:54:51 +1300 (NZDT)
Received: from svr-chch-ex2.atlnz.lc (Not Verified[2001:df5:b000:bc8::76]) by svr-chch-seg1.atlnz.lc with Trustwave SEG (v8,2,6,11305)
	id <B6b0c830b0000>; Mon, 30 Nov 2026 08:54:51 +1300
Received: from svr-chch-ex2.atlnz.lc (2001:df5:b000:bc8::76) by
 svr-chch-ex2.atlnz.lc (2001:df5:b000:bc8::76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:54:50 +1300
Received: from svr-chch-ex2.atlnz.lc ([fe80::a9eb:c9b7:8b52:9567]) by
 svr-chch-ex2.atlnz.lc ([fe80::a9eb:c9b7:8b52:9567%15]) with mapi id
 15.02.2562.057; Mon, 30 Nov 2026 08:54:50 +1300
From: Chris Packham <Chris.Packham@alliedtelesis.co.nz>
To: Miquel Raynal <miquel.raynal@bootlin.com>, Mark Brown
	<broonie@kernel.org>, Liang Yang <liang.yang@amlogic.com>, Feng Chen
	<feng.chen@amlogic.com>, Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu
	<han.xu@nxp.com>, Conor Dooley <conor.dooley@microchip.com>, "Valentina
 Fernandez" <valentina.fernandezalanis@microchip.com>, Daire McNamara
	<daire.mcnamara@microchip.com>, Haibo Chen <haibo.chen@nxp.com>, Jyan Chou
	<jyanchou@realtek.com>, Yu-Chun Lin <eleanor.lin@realtek.com>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Pratyush Yadav <pratyush@kernel.org>,
	"Michael Walle" <mwalle@kernel.org>, Takahiro Kuwano
	<takahiro.kuwano@infineon.com>, Richard Weinberger <richard@nod.at>, Vignesh
 Raghavendra <vigneshr@ti.com>, Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
	"Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, Nicolas Ferre
	<nicolas.ferre@microchip.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Yogesh Gaur
	<yogeshgaur.83@gmail.com>, =?utf-8?B?Sm9uYXRoYW4gTmV1c2Now6RmZXI=?=
	<j.neuschaefer@gmx.net>, Michal Simek <michal.simek@amd.com>
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Alvin Zhou
	<alvinzhou@mxic.com.tw>, Cheng Ming Lin <chengminglin@mxic.com.tw>,
	"linux-spi@vger.kernel.org" <linux-spi@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
	"linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mtd@lists.infradead.org"
	<linux-mtd@lists.infradead.org>, "linux-trace-kernel@vger.kernel.org"
	<linux-trace-kernel@vger.kernel.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "openbmc@lists.ozlabs.org"
	<openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 23/35] spi: realtek-rtl-snand: Drop redundant check
Thread-Topic: [PATCH RFC v2 23/35] spi: realtek-rtl-snand: Drop redundant
 check
Thread-Index: AQHdfntO5zWrX1uk50u48O4I3Qyo+bdEoBcA
Date: Sun, 29 Nov 2026 19:54:50 +0000
Message-ID: <63409a27-5ee9-4fe4-8ce1-8c46cc62e23b@alliedtelesis.co.nz>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-23-5c93f5e5d630@bootlin.com>
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-23-5c93f5e5d630@bootlin.com>
Accept-Language: en-NZ, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-ID: <ED466D67A0E5DF43B5D0EB3793C5CA8E@alliedtelesis.co.nz>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-SEG-SpamProfiler-Analysis: v=2.4 cv=Hs/VGFTS c=1 sm=1 tr=0 ts=6b0c830b a=Xf/6aR1Nyvzi7BryhOrcLQ==:117 a=xqWC_Br6kY4A:10 a=drD7vYo3kbIA:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=P-IC7800AAAA:8 a=TN3tQTKVxuuONqAUpoAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-SEG-SpamProfiler-Score: 0

SGkgTWlxdWVsLA0KDQpPbiAyOC8xMS8yMDI2IDAzOjIyLCBNaXF1ZWwgUmF5bmFsIHdyb3RlOg0K
PiBUaGUgY29yZSBhbHJlYWR5IHNhbml0aXplcyB0aGUgc3BpLW1lbSBvcGVyYXRpb25zLCB0aGlz
IGNoZWNrIGlzDQo+IHJlZHVuZGFudCBzbyBsZXQncyBkcm9wIGl0Lg0KPg0KPiBTaWduZWQtb2Zm
LWJ5OiBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFsQGJvb3RsaW4uY29tPg0KUmV2aWV3ZWQt
Ynk6IENocmlzIFBhY2toYW0gPGNocmlzLnBhY2toYW1AYWxsaWVkdGVsZXNpcy5jby5uej4NCj4g
LS0tDQo+ICAgZHJpdmVycy9zcGkvc3BpLXJlYWx0ZWstcnRsLXNuYW5kLmMgfCAyICstDQo+ICAg
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pDQo+DQo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL3NwaS9zcGktcmVhbHRlay1ydGwtc25hbmQuYyBiL2RyaXZlcnMvc3Bp
L3NwaS1yZWFsdGVrLXJ0bC1zbmFuZC5jDQo+IGluZGV4IDYxZmU1NGQ4MTY3YS4uZTIzOTQ4NDI4
MDBiIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3NwaS9zcGktcmVhbHRlay1ydGwtc25hbmQuYw0K
PiArKysgYi9kcml2ZXJzL3NwaS9zcGktcmVhbHRlay1ydGwtc25hbmQuYw0KPiBAQCAtNTQsNyAr
NTQsNyBAQCBzdGF0aWMgYm9vbCBydGxfc25hbmRfc3VwcG9ydHNfb3Aoc3RydWN0IHNwaV9tZW0g
Km1lbSwNCj4gICB7DQo+ICAgCWlmICghc3BpX21lbV9kZWZhdWx0X3N1cHBvcnRzX29wKG1lbSwg
b3ApKQ0KPiAgIAkJcmV0dXJuIGZhbHNlOw0KPiAtCWlmIChvcC0+Y21kLm5ieXRlcyAhPSAxIHx8
IG9wLT5jbWQuYnVzd2lkdGggIT0gMSkNCj4gKwlpZiAob3AtPmNtZC5idXN3aWR0aCAhPSAxKQ0K
PiAgIAkJcmV0dXJuIGZhbHNlOw0KPiAgIAlyZXR1cm4gdHJ1ZTsNCj4gICB9DQo+
