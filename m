Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003379;
	b=vvr+rF2h2JLv6Vx2mDzQ0Nqa5ggS/PLUu2ZdkRajbvWlaV9AfaGdtU5kUJOlMbP3lr4e
	 HlCNI+tO4z3rZfZDA1Amp263USUKwLitilyBLOOm/s5jtvvSTNnpOTCMCJyT8OEHVjLEl
	 V2uILmjobXGdoLbwiTCwDZWlzTsTebJcfhY29cz0C6yFD1SjUAHg+PHzPfuKtrTnzbRVp
	 hBob18cAEQ99JD5otT37E3mZxsJFtoV2/PFoKkoCLv9oGPB+FKafoKpXZksyVd2WLHXso
	 JJqKmzF+HLIa8zGQn1l7fW1I80NZL2RmgH1KDA2By2pAzcWZGFclS99j2yQAEVnTtkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tRygQV+A1NmKNkajExA+YKDz2UrMYpQAYaadizdsoX0=;
	b=sDWhmYO3g3El3MEIMqGOCZQMo6/c4VWDAKZ0rgsO94zSaCbQ811S89HuLjnrI4ruxkg+
	 E1avNYi7GDtBctehkyU6IEWJZ3s6Y30iePC9LJWTsMKyb1oy47J7emxz9F5/RrncjMPfv
	 qALvt8SExuMWzijjWxgJ7gjlJo/vTmtnNYuxMq3nq363HzzHLsKk7wuLBPEslmtVNjeYr
	 LnktlE90dLy3L6cVANqcB/ct3MYNshFzXvCo5dBGbrktomVAab7svzmPr+t2pCgB0Kf/x
	 XblwvazI0x8E1XWCSUtAfwEqJ9FEHc2vE+BxcC0okFK8CP0HawAWYda8KCQe1A08rkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9QoUjoR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7462D606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9QoUjoR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3E71F01563;
	Fri, 11 Dec 2026 15:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003379;
	bh=tRygQV+A1NmKNkajExA+YKDz2UrMYpQAYaadizdsoX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K9QoUjoR28tbKI2OjbJKJPDgqvOZo9XqQmN56aLUnkRpkhWUtr0p94uu/fzBo/RBB
	 rdHGYeywqfpWynjeqN9oQgL2H/nZpHmxUXdUJiyp5rtsERr8SGcjB+WWFd7/rkF1vB
	 ScdQLFVTGEwhqLLu3cPpKLtzPMSOtFE08sZBjhBSCu4IxPL+iur1dB3tkOoi+c5FzZ
	 Rjo8tZGl7oj6jdch+VAOO7hlM43TAn5+RXNIVW9B1hvkphJHD1slO0BBBhXEImREPH
	 /7iVKOAlvSNZHTWzVavu9iPWaycR0OCUm4hOWxpDFLcOXVX+2CXwDwXldexSCSce5J
	 H9lhtXAUgJYUA==
Message-ID: <sashiko-outbox-263838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/8] media: hantro: Add v4l2_hw run/done traces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Detlev Casanova" <detlev.casanova@collabora.com>
Cc: linux-trace-kernel@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-v4l2-add-ftrace-v6-8-6204ba8e0db8@collabora.com>
References: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
 <20261211-v4l2-add-ftrace-v6-8-6204ba8e0db8@collabora.com>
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
Date: Fri, 11 Dec 2026 15:36:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: hantro: spurious v4l2_hw_run/done traces on prepare-error
  paths
--

commit 42a370e6d3c9abcfff301ac6f4c784d76c77306a
Author: Detlev Casanova <detlev.casanova@collabora.com>

media: hantro: Add v4l2_hw run/done traces

This commit adds v4l2_hw_run and v4l2_hw_done tracepoints to the hantro
driver, recording cycle counts in the IRQ completion path and zero on
watchdog timeout or VP9 prepare failure.

> diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/me=
dia/platform/verisilicon/hantro_drv.c
> index 03b3e41add5d7..392b946d1f74e 100644
> --- a/drivers/media/platform/verisilicon/hantro_drv.c
> +++ b/drivers/media/platform/verisilicon/hantro_drv.c

[ ... ]

> @@ -178,6 +184,8 @@ void hantro_end_prepare_run(struct hantro_ctx *ctx)
>  	v4l2_ctrl_request_complete(src_buf->vb2_buf.req_obj.req,
>  				   &ctx->ctrl_handler);
> =20
> +	trace_v4l2_hw_run(ctx->fh.client_id);
> +
>  	/* Kick the watchdog. */
>  	schedule_delayed_work(&ctx->dev->watchdog_work,
>  			      msecs_to_jiffies(2000));

[Severity: Low]
Should trace_v4l2_hw_run() be placed in hantro_end_prepare_run() when
prepare-error paths call it without starting the hardware?

On a failure in rockchip_vpu981_av1_dec_prepare_run(), the prepare_error
path in rockchip_vpu981_av1_dec_run() calls hantro_end_prepare_run() and
hantro_irq_done() without writing av1_dec_e.  That emits a phantom
v4l2_hw_run/v4l2_hw_done pair and distorts utilization accounting.

Similarly, the manual trace_v4l2_hw_done() in hantro_g2_vp9_dec_run()
papers over calling hantro_end_prepare_run() on prepare failure, which
also arms watchdog_work without cancelling it.

Separating V4L2 request completion from starting a hardware run would
avoid both spurious trace events and arming the watchdog on prepare
errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-v4l2-add-f=
trace-v6-0-6204ba8e0db8@collabora.com?part=3D8
