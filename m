Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868828;
	b=zXalZnvHIDMHROtBoVGKn1zMx8DdCeSsBRJGiA2VFofSVCa7IK+SqXM6LafihbcdKpzU
	 NWLUiA3xJ9s4jLjLj9x+BiNicTto5h+h080TPi+S1PIRAEU7oZji5wCwYDYRhjX123h7I
	 oh4J1wG2ccwmf0l2V/R9/02iOkPDNzKPfeh5Y+2qBkQzY9mrkK9JRc3/KeZ2RnL609QdT
	 9eDuGoJ8f29wXAvHkxEP9loJ2PQdUEiE2HU/EYirlxssf7yEiDWsdc89XzgfjgGTfdZHE
	 kSBERRfEztNCONIb8WmMk+fjeUWF3qgRAFwXotXcxRBhKMcVS2IuhdtjWfdu+K0flVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868828;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=/6fQ+ibrHnTmXbkqR8++KvBMsNkMnCztmrNW6msHah8=;
	b=U0dK1Zx9Gcy8Cj5C2kEhGxDfu2hdlmEgWg2bqaRFK9O+QatBTpBZ82wCLjBhjJzUhBeV
	 grfHujFRUkE+NqhfsGqD7HGnBM9RWxC5C8vDV0Z6xkTp3IW//vVFIvQexiJRW+2zVNkUV
	 psEZqR+XCgjPbqRPv/Nefp+MdwtsTEL5WzN9ERqvDmL7qzoVkyLB0j+H3WUQr5Lrn0wFo
	 nqrDd2rhOpI8zaNTAacNhzxz0xaHM0y1rnVCVvEiyFmopx75RNsocsqcrf7WC1RUurg8O
	 AwicED/7psoB2mlDSdlDWjzPQTXlQ9doFJBUhpkXnVpE1lq0WF2uspX/3/6up0fDjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bx2HzUC6;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CD2606A337
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CD2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bx2HzUC6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 604A31A1B86;
	Mon, 21 Dec 2026 16:00:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 27BD560360;
	Mon, 21 Dec 2026 16:00:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E7FBB103C10FE;
	Mon, 21 Dec 2026 16:59:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797868817; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/6fQ+ibrHnTmXbkqR8++KvBMsNkMnCztmrNW6msHah8=;
	b=Bx2HzUC6P6cB0iW/YTueqKTqI9ELf1nDVC0Ftjq2tlCSveJylH7AesSw1zXgf5DYLPHSW8
	5OulSigpVxv0PhDJtj0pNZJcqDTScjMenpMnlh8QF6D+tkGLrpcGUJO97eL8r/WygDA3bp
	jmZhNivupM9pvW43wGfGw8inWVob7mSJ9Wib1dhJcKrlhCRAlgeuegMW5sYPxonuuDWIs0
	Q7dywYI5a8zAaLTCJeFYYNVOhY3IRT58GkLFmD3uRYiQ2fudbivjW6FKAqP+t9R+GdqDnq
	pEAD7H3xiHHVd4IeJxyCTLQrn2Rss9rDzbWOp89cI8LpaA2j4dou9EMwQZYEsA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liang Yang <liang.yang@amlogic.com>,  Feng Chen <feng.chen@amlogic.com>,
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
  linux-spi@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-amlogic@lists.infradead.org,  imx@lists.linux.dev,
  linux-riscv@lists.infradead.org,
  linux-stm32@st-md-mailman.stormreply.com,
  linux-arm-kernel@lists.infradead.org,  linux-mtd@lists.infradead.org,
  linux-trace-kernel@vger.kernel.org,  linux-mediatek@lists.infradead.org,
  openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk> (Mark
	Brown's message of "Thu, 17 Dec 2026 18:22:50 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
	<878q1nddxf.fsf@bootlin.com>
	<2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 21 Dec 2026 16:59:56 +0100
Message-ID: <878q1iaakj.fsf@bootlin.com>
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

On 17/12/2026 at 18:22:50 GMT, Mark Brown <broonie@kernel.org> wrote:

> On Thu, Dec 17, 2026 at 06:17:48PM +0100, Miquel Raynal wrote:
>
>> > Please do not stack serieses on top of of each other like this,
>> > especially not enormous ones like this.  It makes it far too difficult
>> > to track what is going on.
>
>> These were marked RFC, I didn't thought you would try to apply them, I
>> instead wanted to show off what was going on since it is a pretty
>> impacting series.
>
> I track everything with b4 review which works with things in git, and
> frankly so many people are sending things in various states which can't
> be applied that I'm just getting incredibly frustrated with the whole
> idea anyway independently of any given series.

I haven't transitioned to b4-review yet, looks like a great tool
though. Maybe it would be worth asking Konstantin for some magic feature
that sends a message to the author of a series you cannot apply and
therefore breaks your workflow? LWN shows you've been very **very** busy
during the 7.4 cycle by the way, congratulations!

So I guess I'll anyway try sending this massive 70-patch conversion
series (still working on it), you'll tell me if you want it to be
handled differently.

Happy end of year celebrations,
Miqu=C3=A8l
