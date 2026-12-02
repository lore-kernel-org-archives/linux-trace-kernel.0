Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212479;
	b=pnK2zHJ23jQwafJKEWFRt7Zji9oF1G8uZ+JKO04g0R8a9OnavisBz+0f8ZUZ/BNF3Ovq
	 rsUYr85YJH/1w1jwgyuTqKTTayzmWFttYEDU6xNj2enYSJi82+I8ckY6AUdkNjSfIFV0V
	 9Bij/B8fu6x9i3xQI3ic5UtqYcMbpmdS+gFlBnYWbVfg547dT5Q//FZzj9ltKuhW0z8xY
	 59aLu/9nTn5AXM6zM64NqES6nhORMEWQYo03RW836YvUCUu87JqcWSDGs0wCkKgg864bO
	 kiBltHsgxRNTNwXn3X1YMieATFn/GgWqpiDB1sa5/dFePlvX4hsoIHdM2SYq0cvqOaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212479;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=aJAATmRqAEyZC5JjGORjzIlMfd297oGDtM8IdC5AIHc=;
	b=QzBJwnjuo/935qLNVaLkWdjQcFB35k880gk6HhBjio5WeAf2C+tGGG2hYGeixeMFDrIg
	 d5e5m/slwaDgTzKKG7BrU1aO36hp9Y7n9vtZ2MUbokMvA2wJgFAkcVMEo1LEjAoyc6575
	 7kV5JiEoiBauA1LOW0M9Po77qBfs3MZCIGMSdv1K6KVtevgEOowRZlpz85w7h12IsxmCZ
	 cpLfXcegvf0MpkFP6aB+5048FetQxB+UOtBbmuFL5d78QiRyWp09V6aZEOPehmmUlhToG
	 zO/tk6MdWSYTy9zanLRbuEOswk2pJlSbekmCpLezpafrQ+S4OTxM2QOlbTO7FZmWdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C27606A322
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C27606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 381F84E4183F;
	Wed,  2 Dec 2026 11:54:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F10D56075F;
	Wed,  2 Dec 2026 11:54:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6807311EA1797;
	Wed, 02 Dec 2026 12:54:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796212469; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aJAATmRqAEyZC5JjGORjzIlMfd297oGDtM8IdC5AIHc=;
	b=1EGg0uI7bGYnpgYIMFYCN2Ik+wsHkCuMRboGfmAcMtmThBlKPoQhdnzwz4ThZVj7ARZshP
	JcRNkXA29RGBJUvuygLp4TP8AlB0Tc1PMNcEEp/shA/LTrtk0tqmV4+mVtEd6Od7r/zFyY
	lE9N7sfswBqBO0FmHOl3DZv7/y5wMcWyK5mkL8+pNZHYYnnSV9bLxucCxne84ijND20Y2z
	iBTJC0Su4chistChIhxuokJo/JGpR6wTAnfiJeamUWtZAzbQPYshgH02rvQTtleMQh1NWy
	NZgdYCvjVY4CWhWuZnfH4HgySSq4eb92vyy1BY/1uvx06IKFOKLU1yTPeK6J4Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bough Chen <haibo.chen@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>,  Liang Yang <liang.yang@amlogic.com>,
  Feng Chen <feng.chen@amlogic.com>,  Xianwei Zhao
 <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor Dooley
 <conor.dooley@microchip.com>,  Valentina Fernandez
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
Subject: Re: [PATCH RFC v2 15/35] spi: fsl-qspi: Consume dummy cycles directly
In-Reply-To: <20261130112408.koedt4v4jkh5gyh2@shlinux89> (Bough Chen's message
	of "Mon, 30 Nov 2026 19:24:08 +0800")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<20261127-macronix-upstreaming-spi-mem-cycles-v2-15-5c93f5e5d630@bootlin.com>
	<20261130112408.koedt4v4jkh5gyh2@shlinux89>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 12:54:10 +0100
Message-ID: <87v75bnbj1.fsf@bootlin.com>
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

On 30/11/2026 at 19:24:08 +08, Bough Chen <haibo.chen@oss.nxp.com> wrote:

> On Fri, Nov 27, 2026 at 03:22:37PM +0100, Miquel Raynal wrote:
>> The controller programs the dummy phase in clock cycles, but the driver
>> converts the legacy dummy byte count into cycles. Advertise the
>> dummy_cycles capability and use op->dummy.ncycles directly.
>>=20
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>
> Test on imx6ull-14x14 evk board with one 4 bit spi-nor with the following=
 params:
> So:=20
> Reviewed-and-Tested-by: Haibo Chen <haibo.chen@nxp.com>

Nice! Thank you very much for testing (and reviewing)!

I'm not sure this double tag exists. I will instead pick-up:
Reviewed-by: Haibo Chen <haibo.chen@nxp.com>
Tested-by: Haibo Chen <haibo.chen@nxp.com>

Thanks,
Miqu=C3=A8l
