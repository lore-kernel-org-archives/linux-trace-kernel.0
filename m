Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585638;
	b=SZ1hZ9NL/OXTlgnUx41NtaO/YgzhldE09IjEZmgoWihgrsEln2fQhroXZVrASwaKX/F4
	 8k2f88kZMxn8rWpHCNjEB5k3gPi/5J23Yj95Kp6PDyOa/gf/A7CATvdxJFPeT6IY5Rsff
	 6EKs2Zu536el4r7lmGrixKQizygu6Lmovju2TQILjB4bsY5cgazp8d8U9k386z/c0odZd
	 nOO9Id3ghiKR+HFVrjLcm+Mn3bNeP0s3S2y+87ua8n0oYdzQMlrWGrAM19xBM3bu7akIs
	 XXQ4f6+e+TDK7LUk1vee0YzTWdnGoOOviS6TIavgzybIH8o9E4tLqI88s9evbJcIegg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585638;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 Subject:Cc:From:To:Content-Transfer-Encoding:X-Mailer:References:
	 In-Reply-To;
	bh=J8UnPP3YjI78b2uxN/2WDu75KD8FmEiZwKu8eKW10KA=;
	b=limdA9umm+EyIH7MP0NA9G5dmKCKy/i0Tm52sqwwL63LwqB2r+if8WdaJe7smJAdQWKT
	 5hdw1YyAYrLFa4PGKpl8apG2jXugg9SEKUItBudzBziytq7fSzOjrPRg7Fj0qg/a0eJ2c
	 0Aanhl/rRTGcRPB473mUABboopeN3bXTVNKxfEz9tGEUXOQHp6psZhsKea9fGTHC5q6eT
	 TMJllY8KHnIULYOWpCDHtfcyUHF5ZbIvqM/Lw6WfUzo/zGPOXKbY2q2a/WYImc/TSuvBv
	 IlYKjMFWlXNa4D/zB4EnVlXthDhLVxnWfGzCO8U6Pc0YwP5kZg1frCmSYeNNvDzdFpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cis/LtXg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3EA55606A32D;
	Fri, 18 Dec 2026 09:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cis/LtXg
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1F9451F000D9;
	Fri, 18 Dec 2026 09:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585637;
	bh=J8UnPP3YjI78b2uxN/2WDu75KD8FmEiZwKu8eKW10KA=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=cis/LtXgpzUT54t5poyft1mtLDkDFEOY+BInHEVwlt3P0S+RZSHubRTEEb/NPs54Q
	 yBxZpOggvPTI6C60IPO2hTrX7z9e6s60QFgUHRO7PCYUeY2qTP9akh9RFa+LnkS9aN
	 tL+Y1/dADOnajr0g9dWmWQXcayWVEDTlth8rTlCPXGYoiBIPWIl+IgMJ8MaophhSSa
	 iyfDxuLZbyC27J+S0ZBrosgjJbT2TjNvKcFNLGteqzmEv4czdW28fEonapSiG0dZRC
	 Jq1A3e4NTQAZgLR4qNj+b7dELkH1sTkaiHgzugvRpLYT3UGeD1YXfSiWMs435ZsiDR
	 gvKgDV5D+5gEg==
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
 boundary=7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Fri, 18 Dec 2026 10:20:34 +0100
Message-Id: <DNNQXC1E6BKJ.AR4MJBJ74KZX@kernel.org>
Subject: Re: [PATCH RFC v2 04/35] spi: spi-mem: Sanitize mixed DTR modes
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
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Bough Chen"
 <haibo.chen@oss.nxp.com>
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.20.0
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com> <20261127-macronix-upstreaming-spi-mem-cycles-v2-4-5c93f5e5d630@bootlin.com> <20261130103040.4yj5iue7j4hkmxnm@shlinux89> <875wxe37ue.fsf@bootlin.com>
In-Reply-To: <875wxe37ue.fsf@bootlin.com>

--7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 11:57 AM CET, Miquel Raynal wrote:
>
>>> +	/* xD-xS-xS is not allowed */
>>
>> better change the comment to xD-xS-xS-xS, add dummy inside.
>
> I have mixed feelings about this, I think SPI NOR maintainers prefer the
> more common triptych.

Yeah, esp. because the jedec standard also uses that format. That
being said, I had to look twice if that is not a typo. Maybe replace
the four-tuple with a "only dummy cycles in DTR aren't allowed"
or similar. But as I said in my previous reply, this field should be
ignored anyway - or be checked that it is always false.

-michael

--7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCayT64hIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iZiAF9Hh8VsesNqtT0s3/7RxbEN0x77/a9ZSH4
hTqT2B8IfYjKTq0OmSzGoIsqLXKz+nqyAYCz4269sZiVjS+mqFsyKAVSsBYSQ4uK
3yzbkH0fpl204Nrl1kjq1KEYObR2o0N1kCE=
=yno+
-----END PGP SIGNATURE-----

--7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db--
