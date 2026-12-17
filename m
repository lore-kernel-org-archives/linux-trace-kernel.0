Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531774;
	b=tqC14Q9TI0suQ3/+iHKHDvA0hB8bGi0KJ/VSN9O4e206urkefzSjQ2wpnK6fe49gGVC+
	 BIE9W/82H3EfHA+W01ksCQNg9iQQrAO6/b9ukygaJezUJF1tDtBFIU0QSXyQeEqzQ7oRQ
	 4sA+PjH3CrqVTvFM+lkUZZEk4rZoy69nVYtCV9AGg7o11rBX1JBOzqaSplcaXlC88grNm
	 y3FhXQOT2uXQybhQ9E9ektsy2Oze0OZuYLhPvalxw0SmoBdI+XLvgLLGI1pZf1AP7oPeQ
	 v0LT17bvoovlLEhwvmxgqhB/lCMJDem9s9TGOjlcAmj0378NlTRSHQ3IsrS6/+lFpsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531774;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=mBn7Ym5D+QvhR6lrJHdO0NNrZSp39OyIlv9cj151lDs=;
	b=fFismRHc7fTVEp22m4CJvqtfw7U2jVvwgnyUWlemuTr1s+m3qM6HnD/2izg2xbPdrU8z
	 IL2RasHuVZ8Yik9OicIFKzi0uhg59Svtvg9QHuga6dk19/LKZsr6YoEgwDm2EpowSSW+M
	 zf0Wb4q1JtqkgGN57G/kAIlLKL/Z9F6Ncwf2gHPSlECnCziU+4KjN3rgxypuLJ4WScG7O
	 yqK8lW8024v53DBzxuUglWwlnjiN9cb7Vc8itaxZj7Ty1XL635BlCZGOv/iJSpNLLgecT
	 txJTPHl96VtftfKVDPYowtEbWiXm0Fg3qX515M59eTG8xlrw40sxv4LFlOOr/vU8eEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU21k3Ir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1087A606A31D;
	Thu, 17 Dec 2026 18:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU21k3Ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 759F51F000D9;
	Thu, 17 Dec 2026 18:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531773;
	bh=mBn7Ym5D+QvhR6lrJHdO0NNrZSp39OyIlv9cj151lDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MU21k3Ir1aP7TnIphRPgXndtKSFhllVIhdMg31wZf+GLKatJFSEvVRB5IUYRuWM3O
	 eHyJmA/rRsp3pdevyHpr6tWEnkTDrAC42RdpWeUS7m79XbtnYJN0vuaj6dz6EqmgI1
	 nuNfRU5mxPxeSZ8YwUS6IUqPNOgb76Filu5qnIfwCaZr9Yv/6R58NeAO5cBw70fCbK
	 gl6TXyF7iwLhRdaiNvDjd73G9ue5PyGOdjqfsEBqGQWQ8SQHePSABVERKad8DwQ+rm
	 EwP+Ih5z50Y8ZAQqDUoamsbWsXRY0qdb99o/O4rvX3YYXpxVVA+nVMY7Il9V5Ibeiv
	 o1q813b6lMF4A==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 8283A38FC7EE; Thu, 17 Dec 2026 18:22:50 +0000 (GMT)
Date: Thu, 17 Dec 2026 18:22:50 +0000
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
Message-ID: <2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
 <878q1nddxf.fsf@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="khxZv6B6daAeNJ1a"
Content-Disposition: inline
In-Reply-To: <878q1nddxf.fsf@bootlin.com>
X-Cookie: Phasers locked on target, Captain.


--khxZv6B6daAeNJ1a
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 06:17:48PM +0100, Miquel Raynal wrote:

> > Please do not stack serieses on top of of each other like this,
> > especially not enormous ones like this.  It makes it far too difficult
> > to track what is going on.

> These were marked RFC, I didn't thought you would try to apply them, I
> instead wanted to show off what was going on since it is a pretty
> impacting series.

I track everything with b4 review which works with things in git, and
frankly so many people are sending things in various states which can't
be applied that I'm just getting incredibly frustrated with the whole
idea anyway independently of any given series.

--khxZv6B6daAeNJ1a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayQodgAKCRAv73Ows9A4
iV1oAQDCroVCUwJ3KuGUNvco7OCrciWhZlmZ8nilmAa4+7pc8AEAuhlYoxwSrh4O
TrZenGiKrHQ1pDxJf8BJNzNyOJ6UwA0=
=PksW
-----END PGP SIGNATURE-----

--khxZv6B6daAeNJ1a--
