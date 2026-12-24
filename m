Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107876;
	b=GMEErGwK44htnVQZJEgm/medS1L2G1TK5iv7AJ8Bc168MHxRvD1AQtDPfwGgCoR215LR
	 3G+cprZz1FCW0AqqYYsIDT1luDbIY2CksGe0+WvamGPwNXyzWTziR56OZvYtwQwRJJ8/x
	 eQIJnozt1+Hel7lSNeqnmH9IpQo5rMYR8LOv52e0IRZQV512OJqkvfaS0Dph2tqpEnoNm
	 tS5Wtwoh/D1hO3ZFp5Z7NHSxYzRmaRcf8if7xI5ef5J9u8rNZQQ9leGYQI1xbGn0tl+0c
	 2QidazUWSNba/Jq758vIbvnH+dzwIfJ94CRaoNA3B2kKIQHqCAJSloZRQC1OoGrJEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107876;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=uL73P5K2Y4Fa6DiklIwMM7onPQ2BPIWI27gJVJIZ9/I=;
	b=ToAHuFh98nqhwzJqy3M7U/bnr4reuMnqVvweNQ/xhLBEE5I5X9u7p179E0A5BhtKyt9s
	 24sgsAkTLMcbsXrKgaDaJaFMxM0jWFDiiy6zmUw4v4n8ZYUw1lsdhkwblsLZK+FDtEysR
	 JGxZ3wGh16jm/PV1XoAX2Px/bvHTFBCGhl4r4olVOTMVXwtbkE3/Xg+U7yXjt0KDM+/s8
	 neaaQ7EeYAA7yJUllKRA4nJRcJJi/H701I0VtDz84SWMy8k4E8Ezln8Hkvwr3TKuckoSr
	 QA1wEmLR8guOrLJntlDt/KXean9+SfUAZ2GnPH6hY1h7OCB9tIbvzzUe+G8BEyv2BZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jNaUqakU;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CEF606A31F;
	Thu, 24 Dec 2026 10:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1CEF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jNaUqakU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 47CA91A1B31;
	Thu, 24 Dec 2026 10:24:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C8B8604ED;
	Thu, 24 Dec 2026 10:24:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23807103C0F75;
	Thu, 24 Dec 2026 11:24:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798107863; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=uL73P5K2Y4Fa6DiklIwMM7onPQ2BPIWI27gJVJIZ9/I=;
	b=jNaUqakUhovHgyI/szOzNrFSDdWKrBMQI0pG8IR7+BbYLaZSlQyCSN82OYAZXHWFJkuJJ8
	5Qt7GNpHbTertmKeoviH3smz9MceVkz9r+ipEzcO0dRv3zfKqRYbj3h7uVBG4HqYztxcTM
	YB/a8CMlTlijcOH8w38HmVQ8rucWmPr+9NWC0OFd2jI2NiCsjE8JBK1yIT3J3BMkHU7QRu
	sPr3fVxEGUPFnZOGUsLYSKGp4dVWVO9/fbdj2r/P9UEjy6Er6xOSCvV6Hpq7OjO5XGgKjO
	mWw4xUQkdpl97cTF3P3Wx3gZ9N7RJSSuQp1lTn+z/UMwmNVVM9NEzFQCfsRCMw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: <Takahiro.Kuwano@infineon.com>
Cc: <mwalle@kernel.org>,  <broonie@kernel.org>,  <liang.yang@amlogic.com>,
  <feng.chen@amlogic.com>,  <xianwei.zhao@amlogic.com>,  <han.xu@nxp.com>,
  <conor.dooley@microchip.com>,  <valentina.fernandezalanis@microchip.com>,
  <daire.mcnamara@microchip.com>,  <haibo.chen@nxp.com>,
  <jyanchou@realtek.com>,  <eleanor.lin@realtek.com>,
  <mcoquelin.stm32@gmail.com>,  <alexandre.torgue@foss.st.com>,
  <pratyush@kernel.org>,  <richard@nod.at>,  <vigneshr@ti.com>,
  <tudor.ambarus@linaro.org>,  <rostedt@goodmis.org>,
  <mhiramat@kernel.org>,  <mathieu.desnoyers@efficios.com>,
  <nicolas.ferre@microchip.com>,  <alexandre.belloni@bootlin.com>,
  <claudiu.beznea@tuxon.dev>,  <matthias.bgg@gmail.com>,
  <angelogioacchino.delregno@collabora.com>,  <yogeshgaur.83@gmail.com>,
  <chris.packham@alliedtelesis.co.nz>,  <j.neuschaefer@gmx.net>,
  <michal.simek@amd.com>,  <thomas.petazzoni@bootlin.com>,
  <alvinzhou@mxic.com.tw>,  <chengminglin@mxic.com.tw>,
  <linux-spi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <linux-amlogic@lists.infradead.org>,  <imx@lists.linux.dev>,
  <linux-riscv@lists.infradead.org>,
  <linux-stm32@st-md-mailman.stormreply.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mtd@lists.infradead.org>,
  <linux-trace-kernel@vger.kernel.org>,
  <linux-mediatek@lists.infradead.org>,  <openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <MA9PR03MB6724383B85555A20BB0A3B54A19326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
	(Takahiro Kuwano's message of "Thu, 24 Dec 2026 09:17:37 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com>
	<DNNY8STV3M9W.7BO68LKN6R56@kernel.org> <87a4m2bl37.fsf@bootlin.com>
	<MA9PR03MB6724383B85555A20BB0A3B54A19326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 11:24:03 +0100
Message-ID: <874ic3564c.fsf@bootlin.com>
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


>> >>>>> That being said, there is another angle to this: mode bits. At the
>> >>>>> moment, spi-nor just conflate both phases into the dummy phase,
>> >>>>> assuming they are only used for xip, which we don't support or ever
>> >>>>> intent to support. *But* the jedec standard says the controller
>> >>>>> shall tristate their output during dummy cycles, so they are not
>> >>>>> just wait states but also a turnaround time for bidirectional signal
>> >>>>> lines (so you don't have two drivers on one signal line). So if a
>> >>>>> controller will tristate it's output the (conflated) mode bits might
>> >>>>> sample as random values. Thus I think we must not conflate the mode
>> >>>>> cycles and the dummy cycles. During mode cycles the controller has
>> >>>>> to drive a known value on the bus; that is also what the standard
>
> Yes, this is a known issue. During 1-4-4 read, if the last 4 address
> bits match with the pattern, the device enters continuous mode [1].

Aouch.

This would require a lot more than just identifying the mode bits. It
requires a buffer attached to the dummy operation or, as hinted on the
wepage, 16 byte aligned reads (which is mostly fine in Linux I guess).

I will have a look this afternoon, I saw the Cadence xspi also seems to
support mode bits. We will see if I can do something useful with it.
