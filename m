Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036257;
	b=BPevUX+TMYuOUyVXmP2PkkZjawehrKQ4KQt8cFkjjWrbCcgz7HvJdW4TY8EgTJaLQwEX
	 TR3tCyVRxjpEdBbjEVuzjtzzN9bt/KLBR+nOiWhpmQXUsGT6p0yuu80RPqwcPYYF6xEMY
	 wEzOeekh+/eC+CAQRXpS+8ZLN3z0mga4iVmL5FkqzSGKnIM9mjjIUb/sAz9VsfwXY1ENP
	 hNP9RN3rNwM6W/uNYG5LfoEPSqIoK/kVPDbtB0KAHvGGgzqyEXGi9RIbzHHwDY3HSyKJ2
	 mHxMD1f+qLjGYpODorsuACgIOOE1116/3f1QWBKXxjMhAVnNSwMxjv9UeN0HUlmoqbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036257;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=CjuekHTg1IPIHHzcUJJtGa2Wwxx5iSrUjpvG7vu6QUg=;
	b=ITcLUvGoCsFu++6AfMy7w504nE+hyRM4uoXfBhLUDCRRWu+RFr76QGHFLoj7VAifqpY0
	 2cEoM2HVdTsK15hYUH7rCCVXO44yebqZziphwDhqPXiV5IkndJLQyoYoueQ+tBylCyvw3
	 16brR1NdCbVvCq/jVHM9E+Di8Jvc9zL3IxcZ+UQiOBbOVxFschpn2i7c/y98pa0S95U0N
	 CaZmQYKwEBcCMIZv2wGUB4MsPqQi54//tKiy5tmnFv57PZa3Zj/x0ksbZSf3DSGCNtuVu
	 FfWMnm0xkdXDwspg/4wWMsBk1Q4BdQD3549pdL3FrqdlUbhtWA0ZEbZ1lnZgFD0nZtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="R7WEizO/";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1130606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1130606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R7WEizO/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 121C71A17E6;
	Mon, 30 Nov 2026 10:57:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D1DC86007C;
	Mon, 30 Nov 2026 10:57:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 434E111EA0FA2;
	Mon, 30 Nov 2026 11:57:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796036250; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CjuekHTg1IPIHHzcUJJtGa2Wwxx5iSrUjpvG7vu6QUg=;
	b=R7WEizO/k0O2grLL/B1fSYSXS05Y5d+P+CB20QzkLGsozfTE2ktN6QYnLLPscZmrwMrECD
	BIuoB3GAvHTGd2ynu8w7wfLF1ZJfT5roYR9+5Ng87AdvqbOIVMLRc0o/hQb9MvOI/npgFv
	5OCVfoEK/xJrScqg3QelCs/wG0KRxKULrC7SCGrj/76pR/M31XpFllUR2Y8lz/aHCxRDQM
	N3hrp7MKRsA4gTr4zejct6ZSjMmJQnVFWFHC4xril7CYP4eTBUdHtTsDGqKp5ZjEvPFcbB
	/Ge3qUpCGF3UT8llnIpGOUus/+27HKkFwjbkq1ypVYlspVbdKNIPyQ4I2f6E+w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bough Chen <haibo.chen@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>,  Liang Yang <liang.yang@amlogic.com>,
  Feng Chen <feng.chen@amlogic.com>,  Xianwei Zhao
 <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor Dooley
 <conor.dooley@microchip.com>,  Valentina Fernandez
 <valentina.fernandezalanis@microchip.com>,  Daire McNamara
 <daire.mcnamara@microchip.com>,  Haibo Chen <haibo.chen@nxp.com>,  Jyan
 Chou <jyanchou@realtek.com>,  Yu-Chun Lin <eleanor.lin@realtek.com>,
  Maxime Coquelin <mcoquelin.stm32@gmail.com>,  Alexandre Torgue
 <alexandre.torgue@foss.st.com>,  Pratyush Yadav <pratyush@kernel.org>,
  Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Tudor Ambarus
 <tudor.ambarus@linaro.org>,  Steven Rostedt <rostedt@goodmis.org>,  Masami
 Hiramatsu <mhiramat@kernel.org>,  Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Nicolas Ferre
 <nicolas.ferre@microchip.com>,  Alexandre Belloni
 <alexandre.belloni@bootlin.com>,  Claudiu Beznea
 <claudiu.beznea@tuxon.dev>,  Matthias Brugger <matthias.bgg@gmail.com>,
  AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
  Yogesh Gaur <yogeshgaur.83@gmail.com>,  Chris Packham
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  Michal Simek <michal.simek@amd.com>,  Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>,  Alvin Zhou
 <alvinzhou@mxic.com.tw>,  Cheng Ming Lin <chengminglin@mxic.com.tw>,
  linux-spi@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-amlogic@lists.infradead.org,  imx@lists.linux.dev,
  linux-riscv@lists.infradead.org,
  linux-stm32@st-md-mailman.stormreply.com,
  linux-arm-kernel@lists.infradead.org,  linux-mtd@lists.infradead.org,
  linux-trace-kernel@vger.kernel.org,  linux-mediatek@lists.infradead.org,
  openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 04/35] spi: spi-mem: Sanitize mixed DTR modes
In-Reply-To: <20261130103040.4yj5iue7j4hkmxnm@shlinux89> (Bough Chen's message
	of "Mon, 30 Nov 2026 18:30:40 +0800")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<20261127-macronix-upstreaming-spi-mem-cycles-v2-4-5c93f5e5d630@bootlin.com>
	<20261130103040.4yj5iue7j4hkmxnm@shlinux89>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 30 Nov 2026 11:57:13 +0100
Message-ID: <875wxe37ue.fsf@bootlin.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3


>> +	/* xD-xS-xS is not allowed */
>
> better change the comment to xD-xS-xS-xS, add dummy inside.

I have mixed feelings about this, I think SPI NOR maintainers prefer the
more common triptych.

But I'm open on that.

Thanks,
Miqu=C3=A8l
