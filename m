Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454178;
	b=jP9AHlZY3yOkWeLJmw+MHBEVpBgmLIKlHJasXc4dEILMqUa5qFLRcBDOKrSE2oSEcKG4
	 TdJVUFL4LBQgNqBzRCJ2wjDqszc87U1+gDlD+iTfKAyAP7D7Xkn2salIfQwVLHcP+5AXW
	 fO0otgiGrBC/zWUIfGBSovqjqtgSGHZ56PU586AgtQlesGOAxuVRN5k96cQsZA3+t7xct
	 SXvFX4a27o3Bes9Agro+/ODIdnaqg11k2dTvYMB+TSmHjQIWuf1YEUY/zZPbPiFz8d17b
	 Wm42RocDc7JJwJsBD8StDnKWkDyghHg1/uxbbz04vOWOcMEr4ZyOLPYZRVIUabPVyJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454178;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 From:To:Subject:Cc:X-Mailer:References:In-Reply-To;
	bh=qvoCcNO96chW2CYlt8XFncFq0bdTfBChx1xOAMO997s=;
	b=zh/vsgGagnoX7v7W2vdQVFdUMca2QYz1FQrCLeDYUCsT79N0UkHTkiKgf6xrbNg6sDDy
	 evJfdWEI4FOvFGmRKZ+v63JsDWkuWrcQndcV6Mbi1tl9YhqcYdTspIvSInj6RshaqvdnB
	 BU6HCQMP4rSAXnlvVkYWxQycKhpouk5FqrrdyjKacZj7wCUCPTZIO7WNHdZjpKpEy4MB4
	 nuJJiSFXuuJH2KFgivbwAyXGLJmy0UW7/DTtwZ5tHGemG++s9qcqg7u3+uwKqz+PKXeKv
	 LzrhN96iUtK24GfuDJv0lDS4wh4L8XQsTv2Y0VgyylAfYoxfPfv2Ln+s4gSI03I5O8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzAUbK38;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B6586606A682;
	Mon, 28 Dec 2026 10:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzAUbK38
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7B8C31F000D9;
	Mon, 28 Dec 2026 10:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454178;
	bh=qvoCcNO96chW2CYlt8XFncFq0bdTfBChx1xOAMO997s=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=LzAUbK38mcnG1WlUvvM4DCkUAjNqUCnuysJFSgE7vExtbHPac3MezTc6jnvfUt+Oj
	 bKDgZyj+rtWIrpsf3Ce/dNeeIDQrb9v06gOMlYgZG5f2J723j7GXJriiOfnlN3IynF
	 AcRnhr7780JV1ackvX4e4Q7rlyFGgzYIkTQAfaQAG+gSz1W0B/yIWTOWSyO8dlGH1N
	 A0jxPMu1+1vwDWIGwyW8ibZJFHO2Mfacx6TnfDHrdLJlKBttU6MM4Z5QC+XNJUOP+4
	 shBBKnE7mtKhqpm4nvThS7WFRGS1zUfKe6SX9XIn28KHNIko3m7UsmOeeSqocfr2HG
	 uKzGkrASPeN1g==
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=e4f0c4f0a75a9fc9af0101f8318b400f4bcbb9c340e421a93e83c0cd2d8e;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 28 Dec 2026 11:36:13 +0100
Message-Id: <DNWASPLJ058G.IIXAHRCTNGVP@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>,
 <Takahiro.Kuwano@infineon.com>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
Cc: <broonie@kernel.org>, <liang.yang@amlogic.com>, <feng.chen@amlogic.com>,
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
X-Mailer: aerc 0.20.0
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com> <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com> <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com> <DNNY8STV3M9W.7BO68LKN6R56@kernel.org> <87a4m2bl37.fsf@bootlin.com> <MA9PR03MB6724383B85555A20BB0A3B54A19326A@MA9PR03MB672438.eurprd03.prod.outlook.com> <874ic3564c.fsf@bootlin.com>
In-Reply-To: <874ic3564c.fsf@bootlin.com>

--e4f0c4f0a75a9fc9af0101f8318b400f4bcbb9c340e421a93e83c0cd2d8e
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 24, 2026 at 11:24 AM CET, Miquel Raynal wrote:
>
>>> >>>>> That being said, there is another angle to this: mode bits. At th=
e
>>> >>>>> moment, spi-nor just conflate both phases into the dummy phase,
>>> >>>>> assuming they are only used for xip, which we don't support or ev=
er
>>> >>>>> intent to support. *But* the jedec standard says the controller
>>> >>>>> shall tristate their output during dummy cycles, so they are not
>>> >>>>> just wait states but also a turnaround time for bidirectional sig=
nal
>>> >>>>> lines (so you don't have two drivers on one signal line). So if a
>>> >>>>> controller will tristate it's output the (conflated) mode bits mi=
ght
>>> >>>>> sample as random values. Thus I think we must not conflate the mo=
de
>>> >>>>> cycles and the dummy cycles. During mode cycles the controller ha=
s
>>> >>>>> to drive a known value on the bus; that is also what the standard
>>
>> Yes, this is a known issue. During 1-4-4 read, if the last 4 address
>> bits match with the pattern, the device enters continuous mode [1].
>
> Aouch.
>
> This would require a lot more than just identifying the mode bits. It
> requires a buffer attached to the dummy operation or, as hinted on the
> wepage, 16 byte aligned reads (which is mostly fine in Linux I guess).

But that should be part of the controller, because it's clearly a
workaround for controllers that doesn't support mode bits.

-michael

> I will have a look this afternoon, I saw the Cadence xspi also seems to
> support mode bits. We will see if I can do something useful with it.


--e4f0c4f0a75a9fc9af0101f8318b400f4bcbb9c340e421a93e83c0cd2d8e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCazI7nhIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/i+HwGAl6vhkgm/eaKfm1MljN9uEp8xUzqWPEQS
8TWY6ksUpLN+g21J9BNJN5jJdU1Dwb8LAXwK3yiYQztlafvHnZcdA6zTZFWBbUnA
nqnSP4ZBXiT0c19XalO0u39y10DaLYSmwMY=
=vA2a
-----END PGP SIGNATURE-----

--e4f0c4f0a75a9fc9af0101f8318b400f4bcbb9c340e421a93e83c0cd2d8e--
