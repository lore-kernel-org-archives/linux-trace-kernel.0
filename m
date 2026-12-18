Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587818;
	b=y8qnNEQrYhDQzOCaCzANdfKX2uoeYHQ9fClxK6PbCZ4fNpFdctxb0IigWsCfanSYIqYP
	 cEN0hFocUyXMro4QkEOB8CfHyutCX+JEDhx9e3gsesywga1ZuX6i8/h2XwvTM35pBNGCb
	 siNIlM89+wL5G2Z1JgOrQCP92KjNdnTEPIDiJjYZbFv4J4WqshriTl4+r4v/9PLb3DkPE
	 f+HnIPYUBWNSi9aDy+zhPY9/KBWDMxyMLBGbdYmLRqwnv+BUVlqiSyiXHiPbnah0yz7iY
	 htr+/ptjDYhJbd42vQXQpUIfgxQgUjavTr0pHQQ/bg7ijc31yjBpeLYjF7uuQAWwRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587818;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:To:
	 Subject:Cc:From:X-Mailer:References:In-Reply-To;
	bh=BYDRRN2i5TzuXlWUohpN7RCGIS/LWXdNXT9pvrQVfpE=;
	b=IPkfYQmJV4jcJSXQjShs+8yr6TILjJs9Y6TiFqL9vtHgcmJ6/Gv6myjxI+JiojaooP5m
	 pbnRSQwn0O16nrh1CXCEAzuPh/vmJSERxhNdz2U7FE20n64LG7qeNMCWTDsG+kblawi9h
	 izdYo4pRBs4rMxU3vmzDbnKy5iqY4IyCNKJlkUo2y9RV/9WZs4KCo9LAd5cabVMlxtgx3
	 g8psp1jHldw9zGwhr+rQD/V412Q3vArWEVKmRrfsE0bsZ49PpUU5TPTtxbVLUFutSQhX4
	 qcVL5U1VMwjx22GkHAdlkM755yL0ljB6aD/P+ZHselJAn0wYNSn/qTwkk6ur87FjFSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McT4D+gj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E59D1606A32F;
	Fri, 18 Dec 2026 09:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McT4D+gj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CF77C1F000DA;
	Fri, 18 Dec 2026 09:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587817;
	bh=BYDRRN2i5TzuXlWUohpN7RCGIS/LWXdNXT9pvrQVfpE=;
	h=Date:To:Subject:Cc:From:References:In-Reply-To;
	b=McT4D+gjcfhEdshIM5HJPojZYNaNvkRuS5BnEcALenVWjwnbEewvhfQ76f7xlEL1Q
	 CJlc/WOC8DoVEkhBv/cOrvNkw2V5NsVEztTamWpUU3uFlESWehEq/zY8KXYfDGxg1p
	 PIfOuaDih4EKq5aS0XTrE4fYPv+nqfH9SJE0ApnXFR7efjS6ZPMVX33Ao+iMOlQI5N
	 1jftOU5eYu2r2pbszED49mMlvz0GUD5KFd1F961Y4skxaOmwAXXaxlOruv3MDjqf2e
	 xEgl8Ipwn7RozCjyuMjler1AADz9EEnyfHnqEgXZIdvJNEY6fbcq7ex0Fnu/2T4+9+
	 +uvEzJU/VLGgQ==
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
 boundary=a9850549ffd697296f1d9181ac7757404e4fa5e2986850288e96ca7989b5;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Fri, 18 Dec 2026 10:56:53 +0100
Message-Id: <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org>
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
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com> <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
In-Reply-To: <87qzffaqit.fsf@bootlin.com>

--a9850549ffd697296f1d9181ac7757404e4fa5e2986850288e96ca7989b5
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
>> That being said, there is another angle to this: mode bits. At the
>> moment, spi-nor just conflate both phases into the dummy phase,
>> assuming they are only used for xip, which we don't support or ever
>> intent to support. *But* the jedec standard says the controller
>> shall tristate their output during dummy cycles, so they are not
>> just wait states but also a turnaround time for bidirectional signal
>> lines (so you don't have two drivers on one signal line). So if a
>> controller will tristate it's output the (conflated) mode bits might
>> sample as random values. Thus I think we must not conflate the mode
>> cycles and the dummy cycles. During mode cycles the controller has
>> to drive a known value on the bus; that is also what the standard
>> says. If you prepare such a large series, I think it makes sense to
>> then have both a ncycles for dummy and ncycles for the mode. For
>> both, buswidth and dtr should be ignored. If I read the standard
>> correct, it assumes the mode bit width follows the bit width of the
>> address phase.
>
> There are no users of those mode bits, so I didn't plan to describe use
> them. But if we ever have such a need, the conversion will be much
> easier than today. I am also not aware of any mode bits in SPI NAND at
> this stage.

Even if there are no users of the mode bits, they actively has to be
driven as either 0 or 1. While during the dummy cycles the IO lines
has to be tristate. Yes, we probably don't do this today either -
maybe some controllers do some magic - but that doesn't mean it is
correct. Thus we need do distinguish between the dummy cycles and
the mode cycles.

-michael

--a9850549ffd697296f1d9181ac7757404e4fa5e2986850288e96ca7989b5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCayUDZRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/hG/QGAnW59qjY/v2NnOUecD5pzr1sOKwe1cOsY
k584IUdFLMW3ud1MAJMeeLtyZHj7hpBoAX4gWQ+4uxEnIg/0kJrykKIL8P7OsJET
5oW3FEK2OJccRB/6dSgr0nyNmQqFv/7OIlU=
=rGMc
-----END PGP SIGNATURE-----

--a9850549ffd697296f1d9181ac7757404e4fa5e2986850288e96ca7989b5--
