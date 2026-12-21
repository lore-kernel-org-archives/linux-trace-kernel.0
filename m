Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871632;
	b=Dit4+IN9K4wsHi+7Zt4JE5x0zrRdFkADkzzVA13y5QdcLt6AhdVRHbAMPaOlslNbePQ8
	 /53UFhwFBaRCmXX00i/Z1h2U08dg9/XDOO1H5/2bkRYsjnFmAJutb5Afgr0ZVUxhgappi
	 lyHESmvcR3TZu6n0wX6j27+1TAqIS5niKnHlHQXSowjbTVaHXy4KqEViWeox1ONYh+u0n
	 xIc5SJ5dvwkZcofungOmJmTvzwNLFHXkQTbYSzAg7bOHCbfARWPIgAbwYprufr1dtiXL5
	 AmXSLQvBugGlQbSWLQpqXJAMiquZsgz0GuR4xXu+Dz+V53po+omYM3d8HKLUuUbuHzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871632;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=qNX2OCz9jDNxmuynrmTB/gvP2BoFVZQmFniNVBRE0SI=;
	b=QjuvSUL+LIFXMZriVNkfniG4AT8ewJ6HQhy/QeJjYuLAI+K2lyEVF7mGpwN5zgwSiXvk
	 /Vh3TehZuDqk+OE+JJ6EtLMF7u3BnsA32xqpafFenYKG0SVuuJvQNe8B42SCaNVS1eIs6
	 g6YRvtVvWJS9CHhv6f4riWv4/YUMv+rWk6ScBdCvWL3vKwWYdJNNbkmpJmXf6nUEZATHF
	 EA8R2FJztPtnwaMld5Nc4DuBVbJ0PgqvERStVd4/VrRbdaWaA9k8WGQSDOwL4WMvmbuuP
	 cMwxZuJV307glUQK9KYI6obC9ok+wklcfzmLHvcMherwvU9CcgJdL9lwKtO1WYTM4iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL0pfCYK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8292F606A31A;
	Mon, 21 Dec 2026 16:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL0pfCYK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C681F000D9;
	Mon, 21 Dec 2026 16:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871632;
	bh=qNX2OCz9jDNxmuynrmTB/gvP2BoFVZQmFniNVBRE0SI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aL0pfCYKyLj328Tc6TZgLXgC0uIq36FOA/lSRPNNaP4nGoH0HKHGQafsym+ybOSaY
	 ZzRu1npjvZU64Ds4O1iMfQDOu8PlWzveW36DvNbKh7myrko1zx9ACOZBKI7Bfv97Jx
	 IGB791GzmwOf4yW/WrdMlgj2SLqZp8ZtIgGGb1fcz/Pa3fUy4NpsSHaC0hckLXrBhE
	 ojykWNHa+kzIwExHPgHxuo4Otk+bQgL1IiyBTnUFfwVXs6L4aCnYQmgVd1YA8k8qLD
	 WaDHvrWXLXqVThZbI+kTFW6UUN0DASelm2PmeiuQCygah1Yyu7Q/CLwD+LMMfx/Psv
	 n+F7KudWViZiQ==
Date: Mon, 21 Dec 2026 16:47:01 +0000
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Liang Yang <liang.yang@amlogic.com>, Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu <han.xu@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Haibo Chen <haibo.chen@nxp.com>, Jyan Chou <jyanchou@realtek.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>,
	Michal Simek <michal.simek@amd.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-mtd@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase using
 cycles when relevant
Message-ID: <7d87de3c-c3b6-4b31-8d58-d978104fd0d7@sirena.org.uk>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
 <878q1nddxf.fsf@bootlin.com>
 <2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk>
 <878q1iaakj.fsf@bootlin.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="r3V0OXfq9b/oOi2B"
Content-Disposition: inline
In-Reply-To: <878q1iaakj.fsf@bootlin.com>
X-Cookie: Love IS what it's cracked up to be.


--r3V0OXfq9b/oOi2B
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 04:59:56PM +0100, Miquel Raynal wrote:
> On 17/12/2026 at 18:22:50 GMT, Mark Brown <broonie@kernel.org> wrote:
> > On Thu, Dec 17, 2026 at 06:17:48PM +0100, Miquel Raynal wrote:

> >> These were marked RFC, I didn't thought you would try to apply them, I
> >> instead wanted to show off what was going on since it is a pretty
> >> impacting series.

> > I track everything with b4 review which works with things in git, and
> > frankly so many people are sending things in various states which can't
> > be applied that I'm just getting incredibly frustrated with the whole
> > idea anyway independently of any given series.

> I haven't transitioned to b4-review yet, looks like a great tool
> though. Maybe it would be worth asking Konstantin for some magic feature
> that sends a message to the author of a series you cannot apply and
> therefore breaks your workflow? LWN shows you've been very **very** busy

I did mention being able to reply to unapplied stuff from within the
tool to him already, though probably the message would be basically the
same as the one I sent you which I've been sending in this situation
since forever.

> during the 7.4 cycle by the way, congratulations!

There's still literally hundreds of serieses of backlog to get through
one way or another ATM :/

> So I guess I'll anyway try sending this massive 70-patch conversion
> series (still working on it), you'll tell me if you want it to be
> handled differently.

Sure, that sounds good - base it off -rc1 when that is released or
something.

--r3V0OXfq9b/oOi2B
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspWAQACgkQJNaLcl1U
h9AIawf/VZvF3SWe23Xi37wFO0mNIYKO7zR5tpCTamuaco+/i04Z4YH1etHEpRx5
1fZbxP7DKw48bOlcHXLQVWBonQYoSCdnv3jxYAOs0pRDVzR3IE9bKdpHRAjbsSmo
kJw6WZJWTy0SaER6qyHNnM2pC+F4HM1AtR2mcZODx1MTg/uBQc1AU5hpdfMJK2LJ
7RdwuRAqUFUrtTUa8um+ZgKKn7J9zO/RtTEkkmL3sHNL8w53Py8wV8OF8ThpE3ly
hxwz1xLKdvUCDoZxTueMfOKKcthq4kwtS1wmUq7eVjVRzkIAFlM8qC8bB0weYfwr
MrLgumw+WOIK3M25eL0uLAIwYMX+rA==
=++fD
-----END PGP SIGNATURE-----

--r3V0OXfq9b/oOi2B--
