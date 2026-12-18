Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611926;
	b=fx+T5T4ijFOWAwmnKekPbV8t1pG2+N5UoNPaJszM24ux5dCHH9Z/joI75s/6VZNl7/lK
	 HfhUHEVNBd/aknqINmPyb+5HYfWiwnS+t7oH6jqNMxIom9Z1BZmv+ecO3NAVQnQwnZVW6
	 S/g3kvA9Tb+s5CXVK2nHAXPJTC9Zzn03RQ955Kf0yUC8zWuKsrmc2LeNkq1DK+bZS7cSg
	 JNPTQ57JJi/RUV/UJaU/Eqkv4jB9XBzdqcuEDg+0e01gg5G2XhRWMw6s1by9mO703AoBf
	 UOGr8vJ6FuKXRWE5vGHr0BOoFvY6nEbXaPQOFgC34UoBOQ3MxzRSasQQq9NJ/lOEKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611926;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=8zWBDd8wFY88C84V6rwppxleB1Kypup8J+FE6htg5NQ=;
	b=LsmiJnyJf8FvWi1kil+KkbptWz3lM/CKmzAqKwHzxSnD2mRRy1Mdc2Y0npivZm1c2Vg8
	 Bf9021EA/MvBqSo/4EW8k5uth+O6wt8vVbc7qfxjj+x/yZpc7t5vsNLwFzbtXuIOlcXXY
	 Ds+lt5QpP7z2kqPHSVtDWIxZwVJpeW/Pgq0gb0l8Chp6fHnFVky+4nnoLM6siAr6X1ddk
	 LIexICa1e81agmB3bOEBo/OqWFX+K5ZajBenONsbmJIZUCD0ZMTs0O6gFcooOVvLhpab1
	 dI741qFBELscU6EUMfHyjYMaOpFo3CilJG+7mRnwE+16fkU9OOtArfzPgYuc+jvJOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QieJ8Mkc;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A4C606A336;
	Fri, 18 Dec 2026 16:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A4C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QieJ8Mkc
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1E8914E41A2A;
	Fri, 18 Dec 2026 16:38:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DE74B6044E;
	Fri, 18 Dec 2026 16:38:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D93A9103C1ABE;
	Fri, 18 Dec 2026 17:38:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797611916; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=8zWBDd8wFY88C84V6rwppxleB1Kypup8J+FE6htg5NQ=;
	b=QieJ8MkcOj1xy+ZrLybdmIdnPWsX4O81utalpHoFlb9/zXKwAXCuf8guhpqx/xzwkH7QXr
	KSptXs5bqYlEcPm/2eOeAHKtkbsahTPg068GvuMlIA9DwNSwhDIhexlxUQ0/xVoum9APa/
	LBknN4n9gCCtOI8Gso2ByWuNVEtWu9sR6VeJrDKFxBcjJxuOeFd5WxIdN4htUVHbuqxQVg
	brYnfJMkvhRP8f/y9Sy8S/+YtHZiVhS2W/jX/tOwZZ2XVk3zsNQBjKKpizRyj6Id0qF6H1
	d5FBakU1X972ObT4W9DRuQ7yk5/XKKDKuWw1tJB8uPXvaRFu2IXp0sIWZdKj4A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Mark Brown" <broonie@kernel.org>,  "Liang Yang"
 <liang.yang@amlogic.com>,  "Feng Chen" <feng.chen@amlogic.com>,  "Xianwei
 Zhao" <xianwei.zhao@amlogic.com>,  "Han Xu" <han.xu@nxp.com>,  "Conor
 Dooley" <conor.dooley@microchip.com>,  "Valentina Fernandez"
 <valentina.fernandezalanis@microchip.com>,  "Daire McNamara"
 <daire.mcnamara@microchip.com>,  "Haibo Chen" <haibo.chen@nxp.com>,  "Jyan
 Chou" <jyanchou@realtek.com>,  "Yu-Chun Lin" <eleanor.lin@realtek.com>,
  "Maxime Coquelin" <mcoquelin.stm32@gmail.com>,  "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>,  "Pratyush Yadav" <pratyush@kernel.org>,
  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Tudor
 Ambarus" <tudor.ambarus@linaro.org>,  "Steven Rostedt"
 <rostedt@goodmis.org>,  "Masami Hiramatsu" <mhiramat@kernel.org>,
  "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,  "Nicolas Ferre"
 <nicolas.ferre@microchip.com>,  "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>,  "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>,  "Matthias Brugger" <matthias.bgg@gmail.com>,
  "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
  "Yogesh Gaur" <yogeshgaur.83@gmail.com>,  "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  "Michal Simek" <michal.simek@amd.com>,  "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,  "Alvin Zhou"
 <alvinzhou@mxic.com.tw>,  "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
  <linux-spi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <linux-amlogic@lists.infradead.org>,  <imx@lists.linux.dev>,
  <linux-riscv@lists.infradead.org>,
  <linux-stm32@st-md-mailman.stormreply.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mtd@lists.infradead.org>,
  <linux-trace-kernel@vger.kernel.org>,
  <linux-mediatek@lists.infradead.org>,  <openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <DNNY8STV3M9W.7BO68LKN6R56@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 16:04:40 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com>
	<DNNY8STV3M9W.7BO68LKN6R56@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 17:38:20 +0100
Message-ID: <87a4m2bl37.fsf@bootlin.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 18/12/2026 at 16:04:40 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Dec 18, 2026 at 11:10 AM CET, Miquel Raynal wrote:
>> On 18/12/2026 at 10:56:53 +01, "Michael Walle" <mwalle@kernel.org> wrote:
>>
>>> On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
>>>>> That being said, there is another angle to this: mode bits. At the
>>>>> moment, spi-nor just conflate both phases into the dummy phase,
>>>>> assuming they are only used for xip, which we don't support or ever
>>>>> intent to support. *But* the jedec standard says the controller
>>>>> shall tristate their output during dummy cycles, so they are not
>>>>> just wait states but also a turnaround time for bidirectional signal
>>>>> lines (so you don't have two drivers on one signal line). So if a
>>>>> controller will tristate it's output the (conflated) mode bits might
>>>>> sample as random values. Thus I think we must not conflate the mode
>>>>> cycles and the dummy cycles. During mode cycles the controller has
>>>>> to drive a known value on the bus; that is also what the standard
>>>>> says. If you prepare such a large series, I think it makes sense to
>>>>> then have both a ncycles for dummy and ncycles for the mode. For
>>>>> both, buswidth and dtr should be ignored. If I read the standard
>>>>> correct, it assumes the mode bit width follows the bit width of the
>>>>> address phase.
>>>>
>>>> There are no users of those mode bits, so I didn't plan to describe use
>>>> them. But if we ever have such a need, the conversion will be much
>>>> easier than today. I am also not aware of any mode bits in SPI NAND at
>>>> this stage.
>>>
>>> Even if there are no users of the mode bits, they actively has to be
>>> driven as either 0 or 1. While during the dummy cycles the IO lines
>>> has to be tristate. Yes, we probably don't do this today either -
>>> maybe some controllers do some magic - but that doesn't mean it is
>>> correct. Thus we need do distinguish between the dummy cycles and
>>> the mode cycles.
>>
>> Yes, but maybe not now? I honestly don't think controllers today make
>> any use of it, because it is too easy to just turn the lines tristate
>> sometimes during the dummy phase. If we ever need this, we can add a
>> spi-mem capability 'mode-bits' and add a second field 'nmodes' next to
>> 'ncycles' in the dummy structure and fill those fields based on SPI NOR
>> SFDP data.
>>
>> But at this stage I would like to spare myself the need to think about
>> those other possible use cases. It's already quite complex to stop using
>> bytes, bus width and DTR information everywhere without breaking all
>> those controller drivers. Let's not extend this 70-patch series with a
>> feature nobody uses today?
>
> If I look at the NXP fspi driver (just because I know that driver),
> I see that it's actually wrong and it uses the dummy bits for
> everything. Honestly, not surprising as there are no mode cycles
> available. I don't expect you to fix all the drivers, but at least
> lay the ground work so that drivers can be fixed. I.e. split the
> dummy cycles into dummy cycles and mode cycles. The spi-nor already
> reads that from SFDP.

Can you show me how to use those mode bits in the fspi driver? If you
can give me a diff that can be applied and writes nmodes and ndummy cycles
to the correct fields, I'll have a look. Don't bother about the external
details, just assume you get those two u8 variables as part of the
op->dummy structure, show me how you would use them.
