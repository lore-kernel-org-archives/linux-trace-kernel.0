Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213186;
	b=je6DX8JhHGM4yfql+1wEeGGCLAx55naxldeEOUtzNBeOJ6HbB2uvlfbjXbIsKkVpuJUu
	 BgvDV1UbUAWoc1xMQvgb1/5nu6G7VEt2el/e1n1k8XuTJMSP57/cd53DdRReTLH//WPia
	 BxAxmdt7GbbebkBNgfYwhCu4KlAkbKIK5gPCGXhql4gNzuwmCSdPDlJT9RaYEsLvXlVxb
	 H0GFau/kmP8BMijzqGI2oKNZM/KmjJPZOBYQFNDFEQcYxEGA9zXdgWI5NmsGxE+j8p+Vn
	 CaBjd6OWyx1Ndwz48wn/OfZeKA1nukU+MTb7oWwiTWaMHt520GoxKq6kV/yu1J5yRcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213186;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Ao2xVS3ur3mCwTkavXXyz/+1/qPySnjrq8ZgI/L+G3g=;
	b=D3aP6VBV2w1O8too7l+ChTtJtreCIAdIHkNlfZDr2IjOK6vWlYU1dLMx9oYNfvQ+b1cj
	 Jg0Z2gs0DM0k3WLZHhkgDEAyN3Ukh2piQrmVy8s7BBvF1w9rcjiHmPPf/uZ892NslhVcA
	 X8DbEbvXGszwYTDHuzgAUKhrYiU9JaDleK/K97Gus5kQ5pg+FK6itIEpoYlro6fNqQF3q
	 5xjzpdlXfKLrTCJSzc07vd0qFnrUwJq6AgxTBke2t5vItRJzjPurIi4LzwkAA9trPoHxG
	 /Dk52AHy151s10jk+JDeK9ydjU2yp27Glr588AsLlvP4FIfwGMetZ/JQXVIPZ8cqcyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Uq9Sy6/x";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B45606A336
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B45606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Uq9Sy6/x
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E95F04E41841;
	Wed,  2 Dec 2026 12:06:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B0A4D6075F;
	Wed,  2 Dec 2026 12:06:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 977F411EA0F0C;
	Wed, 02 Dec 2026 13:05:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796213176; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ao2xVS3ur3mCwTkavXXyz/+1/qPySnjrq8ZgI/L+G3g=;
	b=Uq9Sy6/xxagTmrxtXuvPfAaka8IUPUAuIjDHWeO77Qit1tfDXvBQ/rNlJxBZNgpN5SSx+u
	rgLqnRJoNWOKrb8WlJWfUmAspEELhnGKqpkurASwKNtIi0FLLas+TOFqxsfqAdtmedw4eS
	Cen/0OC0jVkjOwaTLzTMO9dayVIzyLccfQt9MTFOI9yBMLDjJmxpgT1UwlJI0ainFfUkAn
	/E4jG9Fp3UuwgW925KVZxGGPNVgoPlL0CO0GZELJ9MJcuiSd1f55mp8886BjhiLm0TzZ1l
	K38yTY5kIYB6KIy8/BsJRgXkzGtpIgvbsDnaoK+WMWCg0BGt0FgupmluS264Ng==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bough Chen <haibo.chen@oss.nxp.com>
Cc: sashiko-reviews@lists.linux.dev,  Mark Brown <broonie@kernel.org>,
  Liang Yang <liang.yang@amlogic.com>,  Feng Chen <feng.chen@amlogic.com>,
  Xianwei Zhao <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor
 Dooley <conor.dooley@microchip.com>,  Valentina Fernandez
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
  linux-amlogic@lists.infradead.org,  imx@lists.linux.dev,
  linux-stm32@st-md-mailman.stormreply.com,  linux-mtd@lists.infradead.org,
  linux-trace-kernel@vger.kernel.org,  Frank.Li@kernel.org,
  neil.armstrong@linaro.org
Subject: Re: [PATCH RFC v2 22/35] spi: nxp-xspi: Reject mixed DTR modes
In-Reply-To: <20261130132047.igchvhjuku6hp3bq@shlinux89> (Bough Chen's message
	of "Mon, 30 Nov 2026 21:20:47 +0800")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<20261127-macronix-upstreaming-spi-mem-cycles-v2-22-5c93f5e5d630@bootlin.com>
	<sashiko-outbox-237651@kernel.org>
	<20261130132047.igchvhjuku6hp3bq@shlinux89>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 13:05:58 +0100
Message-ID: <87jylrnazd.fsf@bootlin.com>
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

On 30/11/2026 at 21:20:47 +08, Bough Chen <haibo.chen@oss.nxp.com> wrote:

> On Fri, Nov 27, 2026 at 02:58:51PM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] spi: nxp-xspi: inconsistent DTR detection in
>>   nxp_xspi_supports_op()
>> --
>>=20
>> commit ce8d7a3ff5fbe9ec51a6d3a172d4b7891aaf62c1
>> Author: Miquel Raynal <miquel.raynal@bootlin.com>
>>=20
>> spi: nxp-xspi: Reject mixed DTR modes
>>=20
>> This commit updates nxp_xspi_supports_op() to reject SPI memory operatio=
ns
>> that mix DTR and SDR phases.
>>=20
>> > diff --git a/drivers/spi/spi-nxp-xspi.c b/drivers/spi/spi-nxp-xspi.c
>> > index ccd00c744d186..f2a847b5fd27d 100644
>> > --- a/drivers/spi/spi-nxp-xspi.c
>> > +++ b/drivers/spi/spi-nxp-xspi.c
>> > @@ -385,8 +385,18 @@ static bool nxp_xspi_supports_op(struct spi_mem *=
mem,
>> >  				 const struct spi_mem_op *op)
>> >  {
>> >  	struct nxp_xspi *xspi =3D spi_controller_get_devdata(mem->spi->contr=
oller);
>> > +	bool all_true, all_false;
>> >  	int ret;
>> >=20=20
>> > +	all_true =3D op->cmd.dtr &&
>> > +		   (!op->addr.nbytes || op->addr.dtr) &&
>> > +		   (!op->data.nbytes || op->data.dtr);
>> > +
>> > +	all_false =3D !op->cmd.dtr && !op->addr.dtr && !op->data.dtr;
>> > +
>> > +	if (!all_true && !all_false)
>> > +		return false;
>>=20
>> [Severity: Medium]
>> Does this DTR check match how nxp_xspi_select_mem() detects DTR operatio=
ns
>> and how the dummy phase is validated?
>>=20
>> In nxp_xspi_select_mem(), op_is_dtr requires dtr to be set on all four
>> phases unconditionally:
>>=20
>> drivers/spi/spi-nxp-xspi.c:nxp_xspi_select_mem() {
>>     ...
>> 	/* xspi only support one DTR mode: 8D-8D-8D */
>> 	bool op_is_dtr =3D op->cmd.dtr && op->addr.dtr && op->dummy.dtr && op->=
data.dtr;
>>     ...
>> }
>>=20
>> Standard Octal DTR templates that omit an address, dummy, or data phase
>> (such as SPINAND_PROG_LOAD_8D_8D_8D_OP or SPINAND_WR_EN_8D_0_0_OP) leave
>> dtr as false on the unused phase via SPI_MEM_OP_NO_DUMMY,
>> SPI_MEM_OP_NO_ADDR, or SPI_MEM_OP_NO_DATA.  Those operations pass
>> all_true here, and nxp_xspi_prepare_lut() emits DDR LUT instructions for
>> the active phases, but nxp_xspi_select_mem() evaluates op_is_dtr as false
>> and calls nxp_xspi_disable_ddr().
>
> This is a really good catch. I double check the spi nor, for spi nor WR_E=
N,
> it is 8D-0D-0D-0D, add.dtr, dummy.dtr and data.dtr are all true.
> xspi and fspi do not run any OCT DTR spi-nand before, so the bool op_is_d=
tr
> maybe not correct.
> Can we just change the spi nand to align with spi nor?

While I agree there is a problem, I don't really like this proposal. If
there is (for exemple) no address phase, I do not expect any settings to
be set for this phase. Forcing DTR=3Dtrue there seems the wrong way to
tackle the problem. Either the driver shall be fixed (for not evaluating
op_is_dtr as false) or supports_op() shall return false in some well
crafted conditions.

Thanks,
Miqu=C3=A8l
