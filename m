Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606284;
	b=N09/1voOZGg70tgWAOy8KpSYukZPIbOQsmPyJ72YPiE42dAZCJwOSh7lEFu4nAikQP4W
	 4HR+2UUqkOvN86Ho3xXeWceaCW3/ABA2DknZtVSVf2ehVNwXBVxGqaWvLPuQ15H6IGUdu
	 v7elQNOBD621KZQBeld5zrvnx0Aw1ye6mifFM0QB3ee/ttIAmhEUg0ytzYzcOENHwvWHY
	 SyovihN14VpHbrFTTZwnJrD0uK4p19SFXrpDBzGo+sMotY1XvB+2p8zK/gdjB0eRYSHQH
	 xxdd1A8ecr8Guo45IzUd4DkO8d5Jt2Hd+DsKMkqBDwOwLBKRMjnzbsX0tnHUvwZSnEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606284;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:To:
	 Subject:Cc:From:X-Mailer:References:In-Reply-To;
	bh=iOeKbCMfIZ6BTzor+Q0Xy4huvjc1/iLo5tmbduewgxE=;
	b=jJbtkIUyvGA23GwLmQuS8/35CmXmzjqFwoA3HHPYqyJdjxsMZKJ3XDDF2ztaDE8bB+Dx
	 bo+pvP21IVeW3fN3dflAaT+7WLqf9ncIPVmqmU9VXcMjm9GmzUd7ATCfWGWpf3PSG5jnu
	 QfmuVJOtJAOcbCOYzpO/cVu8iZPcnUeXn6Xh7SM6M+7ojW9QldO3/VI53swJgEjArJFrz
	 qE5aPP6MvqCN29EO3hJLsnz9ceRwsd9Ly9Cxchfl7V3hp42NIl56HzebGSdQLApkEMwtF
	 SujdW6QajyggMgQ18twjchk2WTuQhElFUt9C9Q9L3NkgD9t1mSw2UN7qPA0HSSIwamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxD513KP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DD7A9606A32E;
	Fri, 18 Dec 2026 15:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxD513KP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D07F61F000DD;
	Fri, 18 Dec 2026 15:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606284;
	bh=iOeKbCMfIZ6BTzor+Q0Xy4huvjc1/iLo5tmbduewgxE=;
	h=Date:To:Subject:Cc:From:References:In-Reply-To;
	b=KxD513KPfg3/BpfWt2hKAiFRSSnQYWrewr3nGt+tJKUFfGI+0/WG6RwAuPxkglzL1
	 myvk4/aet4UP2m25KTIx/IuWTb5PjXJuDbfq1pL5rpk/SXAuM++hplzybWUAyqNLZz
	 dMAggleRF9uafEdjdzsws1Q+wGyzzQoCToJDEonlBjvHXCsHxcTS1wjq8j7H6Pcu/J
	 sB2vjZI20DlGDMeVR0Pp6mns6tMh2yXFTxUTWIu4zhRNBV/dYK1FO9DpQq1rlBWtMj
	 bay/VDy3QrD3IowDB10pHUwnHrFEJmaEONyjCJMCbSToHVe/St1+0dQ/ajRiQdbCya
	 C0uIs0Ul1V3GA==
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
 boundary=a29f96cb8642ad2eb00b6138b6a08baf4c8fd21c60c4c26a64a2115398f2;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Fri, 18 Dec 2026 16:04:40 +0100
Message-Id: <DNNY8STV3M9W.7BO68LKN6R56@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
Cc: "Mark Brown" <broonie@kernel.org>, "Liang Yang"
 <liang.yang@amlogic.com>, "Feng Chen" <feng.chen@amlogic.com>, "Xianwei
 Zhao" <xianwei.zhao@amlogic.com>, "Han Xu" <han.xu@nxp.com>, "Conor Dooley"
 <conor.dooley@microchip.com>, "Valentina Fernandez"
 <valentina.fernandezalanis@microchip.com>, "Daire McNamara"
 <daire.mcnamara@microchip.com>, "Haibo Chen" <haibo.chen@nxp.com>, "Jyan
 Chou" <jyanchou@realtek.com>, "Yu-Chun Lin" <eleanor.lin@realtek.com>,
 "Maxime Coquelin" <mcoquelin.stm32@gmail.com>, "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger"
 <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Tudor Ambarus"
 <tudor.ambarus@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Nicolas Ferre"
 <nicolas.ferre@microchip.com>, "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>, "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>, "Matthias Brugger" <matthias.bgg@gmail.com>,
 "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Yogesh Gaur" <yogeshgaur.83@gmail.com>, "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>, =?utf-8?q?Jonathan_Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>, "Michal Simek" <michal.simek@amd.com>, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>, "Alvin Zhou"
 <alvinzhou@mxic.com.tw>, "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
 <linux-spi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-amlogic@lists.infradead.org>, <imx@lists.linux.dev>,
 <linux-riscv@lists.infradead.org>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-mtd@lists.infradead.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <openbmc@lists.ozlabs.org>
From: "Michael Walle" <mwalle@kernel.org>
X-Mailer: aerc 0.20.0
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com> <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com> <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com>
In-Reply-To: <87ld5mc329.fsf@bootlin.com>

--a29f96cb8642ad2eb00b6138b6a08baf4c8fd21c60c4c26a64a2115398f2
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 18, 2026 at 11:10 AM CET, Miquel Raynal wrote:
> On 18/12/2026 at 10:56:53 +01, "Michael Walle" <mwalle@kernel.org> wrote:
>
>> On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
>>>> That being said, there is another angle to this: mode bits. At the
>>>> moment, spi-nor just conflate both phases into the dummy phase,
>>>> assuming they are only used for xip, which we don't support or ever
>>>> intent to support. *But* the jedec standard says the controller
>>>> shall tristate their output during dummy cycles, so they are not
>>>> just wait states but also a turnaround time for bidirectional signal
>>>> lines (so you don't have two drivers on one signal line). So if a
>>>> controller will tristate it's output the (conflated) mode bits might
>>>> sample as random values. Thus I think we must not conflate the mode
>>>> cycles and the dummy cycles. During mode cycles the controller has
>>>> to drive a known value on the bus; that is also what the standard
>>>> says. If you prepare such a large series, I think it makes sense to
>>>> then have both a ncycles for dummy and ncycles for the mode. For
>>>> both, buswidth and dtr should be ignored. If I read the standard
>>>> correct, it assumes the mode bit width follows the bit width of the
>>>> address phase.
>>>
>>> There are no users of those mode bits, so I didn't plan to describe use
>>> them. But if we ever have such a need, the conversion will be much
>>> easier than today. I am also not aware of any mode bits in SPI NAND at
>>> this stage.
>>
>> Even if there are no users of the mode bits, they actively has to be
>> driven as either 0 or 1. While during the dummy cycles the IO lines
>> has to be tristate. Yes, we probably don't do this today either -
>> maybe some controllers do some magic - but that doesn't mean it is
>> correct. Thus we need do distinguish between the dummy cycles and
>> the mode cycles.
>
> Yes, but maybe not now? I honestly don't think controllers today make
> any use of it, because it is too easy to just turn the lines tristate
> sometimes during the dummy phase. If we ever need this, we can add a
> spi-mem capability 'mode-bits' and add a second field 'nmodes' next to
> 'ncycles' in the dummy structure and fill those fields based on SPI NOR
> SFDP data.
>
> But at this stage I would like to spare myself the need to think about
> those other possible use cases. It's already quite complex to stop using
> bytes, bus width and DTR information everywhere without breaking all
> those controller drivers. Let's not extend this 70-patch series with a
> feature nobody uses today?

If I look at the NXP fspi driver (just because I know that driver),
I see that it's actually wrong and it uses the dummy bits for
everything. Honestly, not surprising as there are no mode cycles
available. I don't expect you to fix all the drivers, but at least
lay the ground work so that drivers can be fixed. I.e. split the
dummy cycles into dummy cycles and mode cycles. The spi-nor already
reads that from SFDP.

-michael

--a29f96cb8642ad2eb00b6138b6a08baf4c8fd21c60c4c26a64a2115398f2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCayVLiBIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/h1ggF+KRqXmc9f73gQKrEOWiw+gVQYdOHjUHAQ
zXCKbYyGjAEFmm4zwKL0Emps5d7t418iAYChYXaf1ThtiQwEzL5EYpVweGo2zMRI
fa4s3egBVXlw8HkpimNVkwYu52KMz1l2EfE=
=qysw
-----END PGP SIGNATURE-----

--a29f96cb8642ad2eb00b6138b6a08baf4c8fd21c60c4c26a64a2115398f2--
