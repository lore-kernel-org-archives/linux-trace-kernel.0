Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586001;
	b=wBga9PGayMYqiK8BI2yz1E4Ex78MOO8KIb0KXwoQyf7UZ3Ci+CikNfM9PppkmBhkT4oh
	 vNbUnu0FkOSLEjjGlm6h89tixkxtUAayyb82+GjHerqEL3f6L7LxALry7jFeLB8Llt9Rv
	 fjUou7z6KwMgmGHtMTGDwT11spoB4pE5nNJOY/b1hxaL/7Kc831CSWP6YPaLhlb2bwa4n
	 enqBBBejet6hBTqleJiA73XkyAZw2NnMqc2Ca1f4HK07QJsFDlYNBEh/FIA1qmj7a50mS
	 b/v3LFHfgMuqmgEmS2O7I4tyTufEWcD7zxlu1WD510aC064wdjGzhG1paj8lnaPfUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586001;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=JR9lRlol3RJvZschoMKK9n9MGkh5EaCjG9UuSS+K20I=;
	b=wTeTMLc9eQUaAq3ozAOAwK+rv/hHpibZMdMmqXFZ8Y46rW2apykYyX62vwzqT8dJSMhM
	 zkJf4N+Hx9XQfTuvexClDxTFgHmoa81k70tej2l+heLW4Of0SDg7vozb0BgYt76/u2vxL
	 LSdgGKbpl3K5hYobHw6pvhe+Y1A4+j5F+oqYRmoNAz6NFylXZOrmlL2vB21pqtHyG7FOy
	 fbJgCLMV2zNBQXpz0FSAtxMPqtBqQNk+VQK4Yv3T3BjwZ27RxGlJeoYSn7s71zHCuzAFe
	 R2GKOzgy+7deqyMtGuDYdst3KBmCy5HNk59Q4oNsBToTraZQdvJLd7UnHcC/NJMG1nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g35JONmm;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA33606A32D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g35JONmm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 48B2DC072B7;
	Fri, 18 Dec 2026 09:26:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 51B2D6054E;
	Fri, 18 Dec 2026 09:26:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D761B103C11C5;
	Fri, 18 Dec 2026 10:26:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797585995; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JR9lRlol3RJvZschoMKK9n9MGkh5EaCjG9UuSS+K20I=;
	b=g35JONmmLGyVRNFG7gzcyzeNyJ3+VaCfSEXxk7YnlXM6krIUh3Fo0XvohKqS0lH05smTbM
	GBzzLITEpQSqiKMZC7BO85w+6qt2GVlHRD4mYitJBJCEIAozjS/XWlaPxmW4PzGszB6n0X
	mzLY/qBHzNLBbp7JRP3cAog29GnmVjNNCe8EK3xUWyGgUXC88rVvpu0Tw/o3nh4qLflYo0
	e6u2qCfi1Fg4W1HftdKHA7Cg42t1qBfz/omxYMrUbC9ieQDVh2KUbRlkbaTCTs7XGfCk/s
	pEheyKnckxIOjEqH/yQFqhWRvuDEWlkZ581/wBcKcyv1MfnC05AQcKxjaaviIA==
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
In-Reply-To: <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 10:16:36 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 10:26:18 +0100
Message-ID: <87qzffaqit.fsf@bootlin.com>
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

Hi Michael,

On 18/12/2026 at 10:16:36 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Nov 27, 2026 at 3:22 PM CET, Miquel Raynal wrote:
>> SPI NOR SFDP data gives dummy cycles. SPI NAND devices express the dummy
>> phase using cycles as well. Those numbers are converted to bytes, then
>> passed to the spi and spi-mem controller drivers. A non-negligible
>> amount of those controller drivers convert bytes into cycles before
>> programming the registers.
>>
>> When the conversions are lossless, it is not a big deal, just time
>> spent. However these silent conversions sometimes hide bugs and
>> sometimes also prevent using certain chips/configurations, as recently
>> reported on Macronix 1-1-8 chips requiring 20 cycles. Not all
>> controllers can do that, but the ones that can, would anyway reject
>> those chips.
>
> Did you read the past discussion [1] about this? I'd like to re-ask
> the question if we need the dummy bus width and dtr properties at
> all. I'm still convinced you only need the number of (full!) clock
> cycles between the address and data phase. The standard says that
> the controller shall tristate it's outputs during these cycles. If
> I'm understanding your last reply here correct, you're about to go
> into that direction, right?

Yes that's exactly what I'm doing. Getting rid of dummy.nbytes,
dummy.buswidth and dummy.dtr. They will all be replaced by
dummy.ncycles. And that's why it's becoming such a big series: all
controller drivers are impacted. But I must say, I truly like the way it
looks, because it removes a lot of useless churns in most drivers.

> That being said, there is another angle to this: mode bits. At the
> moment, spi-nor just conflate both phases into the dummy phase,
> assuming they are only used for xip, which we don't support or ever
> intent to support. *But* the jedec standard says the controller
> shall tristate their output during dummy cycles, so they are not
> just wait states but also a turnaround time for bidirectional signal
> lines (so you don't have two drivers on one signal line). So if a
> controller will tristate it's output the (conflated) mode bits might
> sample as random values. Thus I think we must not conflate the mode
> cycles and the dummy cycles. During mode cycles the controller has
> to drive a known value on the bus; that is also what the standard
> says. If you prepare such a large series, I think it makes sense to
> then have both a ncycles for dummy and ncycles for the mode. For
> both, buswidth and dtr should be ignored. If I read the standard
> correct, it assumes the mode bit width follows the bit width of the
> address phase.

There are no users of those mode bits, so I didn't plan to describe use
them. But if we ever have such a need, the conversion will be much
easier than today. I am also not aware of any mode bits in SPI NAND at
this stage.

Cheers,
Miqu=C3=A8l
