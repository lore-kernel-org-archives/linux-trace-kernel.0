Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454400;
	b=iDHrTqXDUDt4M947/IsqlbwFF/LsYhskVh2ZHV9PsxeYKlhWXBySJmIm4wbf8aC/wope
	 XwXEtyoD3LM9FM6W56aB50r0+j1+lJ5gWsuSMr74qhtllldDs25mcAMOo9CvJi2PPeS/E
	 N1/mUoAmXG/efWrfyL/MKvcyk9/x076o4eVS/UVZk+IToo77yHohOg8QCDzjw/W1In9RN
	 vH45qsrI+psPSZS2Ueo25xz4vbwn/R+1mumGWz7I88iTO7EpyoCG8t9/ADgnWRGxngijf
	 LEQ0CGsuMZpFobhYCRmLBKu+AaagXvGoHKrwr507nyMG/em1ZJ2r8D38VKmePwRB7kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454400;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:To:
	 Subject:Cc:From:X-Mailer:References:In-Reply-To;
	bh=UKeEBqUZS+Qz8Kf3TH1nbpH/O7PbLkwAu4colb1cRPo=;
	b=4IlH7oZB3ySJ1moH2SpBWF3HuOmsUs/5OWtL6qR35S8So9+nhlm836HxapNUZ3OtapzP
	 Z/u/X2kpWfvUm35l882AgVgLSYP8dD0nmBm/pUKypcMubA73VV0YniqWOLuVlJqkEMWI1
	 9pT3nuEzyIIKpu9x2ruumPS/sVkjyCi7xa1RV2bviRoGmNqoRoy1/DQWUXGxOUD2sApC/
	 eDUzZvlkbCJY274Kp++Oj4NjsImPNj/ea+qQh3WWYBsBeRmKqta4ceDzb66YMelyhWRCY
	 Ff4XgdnNxcVs8Vsi2cvpbJz0lB05QtM+6rS8ioPvWxttspX0krsewpuSDnTC1+dI0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlWn44XL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7D3A9606A683;
	Mon, 28 Dec 2026 10:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlWn44XL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A17451F000E7;
	Mon, 28 Dec 2026 10:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454400;
	bh=UKeEBqUZS+Qz8Kf3TH1nbpH/O7PbLkwAu4colb1cRPo=;
	h=Date:To:Subject:Cc:From:References:In-Reply-To;
	b=QlWn44XLsaOMTThkq7Zmt+kKdOrRiqB9JYsojLL25EbVr+xYZw3wgnhrfVY28MP0B
	 TWHIgPpMIiUZtP+pgsIsSTeKXLYvTmXA31wYGbSe8r587/or2BvWDmIR+m8wgw6CNI
	 q03+drPuYxPZok6dwhjuAnJLqfj8kkZMsd414SOB36NEKPnEnA8g9gdYi9P56Ti+2D
	 gnW2O27YJSJQW0FDMYx5W83Emmhmy5SkDhklKvstJ7VlE8jU/VEHW8C0eJFhhOu3eF
	 jQtpf1CcTYGKO7pLczlPeXgSxwP5r9icnjIQylOBZ3R6C5B0LNDLm/nqph7lv4vMNL
	 Km0Rr9xTrxs6Q==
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
 boundary=8cd142eea624f1b98f6c88e645a00a06f13b853f1f252dd7c9394b4db96c;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 28 Dec 2026 11:39:56 +0100
Message-Id: <DNWAVK26UXIS.1TPOBWP1H38H6@kernel.org>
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
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com> <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com> <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com> <DNNY8STV3M9W.7BO68LKN6R56@kernel.org> <87a4m2bl37.fsf@bootlin.com>
In-Reply-To: <87a4m2bl37.fsf@bootlin.com>

--8cd142eea624f1b98f6c88e645a00a06f13b853f1f252dd7c9394b4db96c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 18, 2026 at 5:38 PM CET, Miquel Raynal wrote:
> Can you show me how to use those mode bits in the fspi driver? If you
> can give me a diff that can be applied and writes nmodes and ndummy cycle=
s
> to the correct fields, I'll have a look. Don't bother about the external
> details, just assume you get those two u8 variables as part of the
> op->dummy structure, show me how you would use them.

Totally untested/unverified:

--snip--
--- a/drivers/spi/spi-nxp-fspi.c
+++ b/drivers/spi/spi-nxp-fspi.c
@@ -652,16 +652,43 @@ static void nxp_fspi_prepare_lut(struct nxp_fspi *f,
 		lutidx++;
 	}

-	/* dummy bytes, if needed */
-	if (op->dummy.nbytes) {
-		lutval[lutidx / 2] |=3D LUT_DEF(lutidx, op->dummy.dtr ? LUT_DUMMY_DDR : =
LUT_DUMMY,
+	/* mode bits, if needed */
+	if (op->mode.nbits) {
+		u8 lut_op;
+
+		switch (op->mode.nbits) {
+			case 1: lut_op =3D LUT_MODE; break;
+			case 2: lut_op =3D LUT_MODE2; break;
+			case 4: lut_op =3D LUT_MODE4; break;
+			case 8: lut_op =3D LUT_MODE8; break;
+			default:
+				/* should of course go into spi_mem_supports_op() */
+				return -EOPNOTSUPP;
+		}
+
+		if (op->addr.dtr)
+			lut_op |=3D 0x20; /* translate LUT_MODEx to LUT_MODEx_DDR */
+
+
+		lutval[lutidx / 2] |=3D LUT_DEF(lutidx, lut_op,
+					      LUT_PAD(op->addr.buswidth),
+					      op->mode.value);
+		lutidx++;
+	}
+
+	/* dummy cycles, if needed */
+	if (op->dummy.ncycles) {
 		/*
+		 * Can we always use DUMMY_SDR, even if address phase and data
+		 * phase is in DDR mode? That would simplify things.  Assuming
+		 * we can. Otherwise use DUMMY_DDR with ncycles * 2.
+		 *
 		 * Due to FlexSPI controller limitation number of PAD for dummy
 		 * buswidth needs to be programmed as equal to data buswidth.
 		 */
+		lutval[lutidx / 2] |=3D LUT_DEF(lutidx, LUT_DUMMY,
 					      LUT_PAD(op->data.buswidth),
-					      op->dummy.nbytes * 8 /
-					      op->dummy.buswidth);
+					      op->dummy.ncycles);
 		lutidx++;
 	}
--snip--

I wouldn't conflate the mode bits with the dummy cycles. The mode
bits has an actual value, thus it should be counted in bits along
with the actual value.

Dummy cycles are really.. just cycles, no matter if SDR or DDR,
though some controllers as the fspi one might need to convert it to
DDR half cycles, if you cannot mix SDR mode cycles with DDR
address/data phases.

-michael

--8cd142eea624f1b98f6c88e645a00a06f13b853f1f252dd7c9394b4db96c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCazI8fRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/h5EQF/cJfo6NsRRHBQWZqB36kDP9RxzDMC7ysz
ZX59j7g2CD1rYlkEwuepFwB6xVr3bcrAAX9KsCsCbjcLLpM3xDrii+iRX/6WJlbZ
6KF7ebD3DIauW9xTZebEJ+gXz4vzAKOVnZI=
=YFEw
-----END PGP SIGNATURE-----

--8cd142eea624f1b98f6c88e645a00a06f13b853f1f252dd7c9394b4db96c--
