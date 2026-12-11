Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009087;
	b=5nd+E2voTdw0zjvj2QvGG9tW4EC0dIcq5NmQy5Rdy1mUO60IFBhYJmmu1aQIzjPtfdo1
	 HVfQ4qllnyG6oaXMI++Y6SvfM/z2NT85M62CbWu7ApBxlwfLwwn2xBq6r6Q/9/1YvEzlk
	 HsqVcQ5+iWPfBk02fNd3XsWThkAPuZWhmDY5b6DNA5vTaK05RH8+hMBAeL0hIOU7d3dNh
	 mB9cZbdrOIfKY4WhVtxbjMx5U1XKl0zI+MySb9r/BGyR4YqkxmQJPCTVO1ld161L2bGlE
	 rl2y6ijSKI5z9JUdCGIn0xInKxZip1sYdJp19TsUIP3qBAgd4QfBNGqpeIWcbQ70Wig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ycuItANKkflm35eN2/3zAGPIu8WqkOKWQNtPfZMU5U0=;
	b=ui8UJzutxZe6S7F+3pQAmySklmZ2dTBGxlyI24rCrldGLc94U/3TLksq5GzcB3QpHOz0
	 PsKC5ZBEd+CNdH+kGruRhhksc/0e53l2TI9JzSvgTxisjXoDM4Eado8zpJuUUQTDKMY6p
	 kRH6VQIcCLjkwXuBdgrtwlFGIB6qXBBkSss1wipZ5LllNXVGlrvI/aSA45KGK4JIKFwGP
	 Bqyey5IuVLE24Wz0tc8Je1r2RbLiwbnGclQkilLh/bGtwHCJiiLurWwwS0axpr4dfxJCs
	 Eun+gEcBl59/xFTFuFLt9WVl18iZMGIfOVS8ReXqH63MEOdKnmqpfzkL3VI0Bk8FTug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9gZvL1B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7DA606A31A;
	Fri, 11 Dec 2026 17:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9gZvL1B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196C21F01562;
	Fri, 11 Dec 2026 17:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009087;
	bh=ycuItANKkflm35eN2/3zAGPIu8WqkOKWQNtPfZMU5U0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n9gZvL1BkbxYTRF7mcfbq5gc6Y+CbzwSzyzdbfwD/V2Q2X5N5daFn+rfH7J6oeale
	 rvQIz4E+fwWxYl5u8usLnKIZkWTQXqiB6rEqNsR7ZOaHNJbJDDCiVRH3/0eeNFSiDf
	 J9jmvWOsLjvNTyYMIAS3qs7rM3PP7Pe38DY2o6HYeBi4oDEk5IoA18KuKKhorOdSBM
	 p/4kWbiHien1Itkzp/e41HqQUBDkSXrnCiB84PbRxfUKLpCj0vRGWtTQgyzR5nU9Kx
	 csBl5HQRa+vK53ZNQZYYXLx+ZO+mcV+KN7+tO27PsNF7wI4afAHkit0mjXvvJYE0Eu
	 QJ+hlnmm3d/bw==
Message-ID: <sashiko-outbox-264080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] dmaengine: qcom: gpi: Add trace event support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Praveen Talari" <praveen.talari@oss.qualcomm.com>
Cc: linux-trace-kernel@vger.kernel.org, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-add-trace-support-gpio-v5-1-31625ab8bd10@oss.qualcomm.com>
References: <20261211-add-trace-support-gpio-v5-0-31625ab8bd10@oss.qualcomm.com>
 <20261211-add-trace-support-gpio-v5-1-31625ab8bd10@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:11:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dmaengine: qcom: gpi: trace_gpi_irq_status() outside loop in
  gpi_handle_irq()
- [Low] dmaengine: qcom: gpi: tracepoints omit gpii_id across shared
  controller
--

commit e25428c5d334dc5691a35ecef14cb2e2680dda0d
Author: Praveen Talari <praveen.talari@oss.qualcomm.com>

dmaengine: qcom: gpi: Add trace event support

This commit adds tracepoint definitions in gpi_trace.h and wires initial
trace events into the Qualcomm GPI DMA engine driver for command dispatch,
IRQ status, channel control IRQs, event processing, and transfer queuing.

> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> index f2a2f653cc0b3..3bd1e556a317a 100644
> --- a/drivers/dma/qcom/gpi.c
> +++ b/drivers/dma/qcom/gpi.c
[ ... ]
> @@ -841,6 +846,7 @@ static irqreturn_t gpi_handle_irq(int irq, void *data)
> =20
>  	offset =3D GPII_n_CNTXT_TYPE_IRQ_OFFS(gpii->gpii_id);
>  	type =3D gpi_read_reg(gpii, gpii->regs + offset);
> +	trace_gpi_irq_status(gpii->gpi_dev->dev, gpii_id, type);
> =20
>  	do {
>  		/* global gpii error */

[Severity: Low]
Should trace_gpi_irq_status() be inside the do-while loop?

At the bottom of the loop, gpi_handle_irq() re-reads
GPII_n_CNTXT_TYPE_IRQ_OFFS() into type and repeats while it is
non-zero.  Newly asserted IRQ status on later iterations is therefore
omitted from gpi_irq_status while inner handlers still emit events.

Moving trace_gpi_irq_status() to the top of the do block traces the
initial read and every subsequent non-zero iteration without tracing
the trailing zero.

[ ... ]

> diff --git a/drivers/dma/qcom/gpi_trace.h b/drivers/dma/qcom/gpi_trace.h
> new file mode 100644
> index 0000000000000..e0c45e888ec36
> --- /dev/null
> +++ b/drivers/dma/qcom/gpi_trace.h
> @@ -0,0 +1,320 @@
[ ... ]
> +TRACE_EVENT(gpi_send_cmd,
> +	    TP_PROTO(struct device *dev, u32 chid, u32 cmd, const char *cmd_str=
),
> +	    TP_ARGS(dev, chid, cmd, cmd_str),
> +
> +	    TP_STRUCT__entry(__string(name, dev_name(dev))
> +			     __string(cmd_str, cmd_str)
> +			     __field(u32, chid)
> +			     __field(u32, cmd)
> +	    ),
> +
> +	    TP_fast_assign(__assign_str(name);
> +			   __assign_str(cmd_str);
> +			   __entry->chid =3D chid;
> +			   __entry->cmd =3D cmd;
> +	    ),
> +
> +	    TP_printk("%s: chid=3D%u cmd=3D%s(%u)",
> +		      __get_str(name), __entry->chid, __get_str(cmd_str),
> +		      __entry->cmd)
> +);

[Severity: Low]
Should these tracepoints also record gpii_id?

All GPII instances on a GPI DMA controller share the same
gpi_dev->dev, while each GPII has its own gpii_id and independently
uses chid 0 and 1 (and MAX_CHANNELS_PER_GPII in gpi_send_cmd() for
event commands).

While gpi_irq_status, gpi_gen_err_irq, gpi_ev_ctrl_irq, and
gpi_already_state include gpii_id, the other 10 events in gpi_trace.h
omit it.  When multiple peripherals share a controller, their events
collide on (dev_name, chid) and cannot be filtered by gpii_id.

Since tracepoint schemas are exposed to userspace via tracefs, adding
gpii_id consistently across all qcom_gpi events before merging avoids
locking in an ambiguous format.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-add-trace-=
support-gpio-v5-0-31625ab8bd10@oss.qualcomm.com?part=3D1
