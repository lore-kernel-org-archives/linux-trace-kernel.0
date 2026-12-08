Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765723;
	b=a7EwbRylJzr1cD0bnKmNFigg6UI7UUuTpREKobIvF3hany73vF+Q/bxWFHw8gRAyrCho
	 S6H8LFXtgiz8bvsY2RC+/ng7nAwE71AuixLWNG3AEFTPRWCPo6zKQ/zfaksYSqQXMEl8l
	 fhMilA+qIcfxntLnFrozAarEfDkGhyrF/SnHdTpHaXj3tBGFzv054/Ij3iV9/BU99fInx
	 sbjI4iyXuTZGRshkD1Q77xdZKuDztixvPL5aR1zp/Nppip/xbZ29oQzmVn5AA/uGYSF5u
	 kLFMSMOuacm3ivq2WBmg/WmrergM+cBnWDZXRLUe3l0ryPljLM+Ytqg5cYCPrU0iKhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W0BzVohb0fXPpp0/YWYRJamfbFCGx0r8JsWBu2PvDQQ=;
	b=1A8urZOf9ZWgmVLSYwVcJBya0oEVnKSGTKZPEiHIF2j7F4mvQqoeJj7PuVjgNohIdd1t
	 eIpT+ekd/jEPo08JFn3P8bCr5jnyCTNcOz09NydOV8GvwvHSlySzUEV9n6OSDSJkETVAA
	 HKfM/J2xYmWEpxnxRjfSR6yJ83bzNYQAv6ROIm8hoqUtOxmECbvjhxwBdcgUWwPNvYUO/
	 p9zzfzzbW1mMvvDr4kGH2yHUjWD2S6njvBTNPfsuzeIK5nXi1g3dMQiYot0pwVL7XrhKv
	 Q65EuRW4iukiyq2jDcfK/7A/9ZroTJ0gkrEi6jGL9c9ps8NzL2PeL/llvsdTwrY0vyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=As2srN0w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F975606A33A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=As2srN0w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518C91F0092B;
	Tue,  8 Dec 2026 21:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765723;
	bh=W0BzVohb0fXPpp0/YWYRJamfbFCGx0r8JsWBu2PvDQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=As2srN0w9++1AoPQlAQkVX/JFLneOBGXrF9YCX00vaNbD68CssYIrmhCcKHn5/yZc
	 +1A695WPsOCA/PVQdn7jBvqiPB6t+9YlSxuW1mkDkFWAxCHpIr9GtTPZXmNn78Fkp+
	 0jef60ygOLPpMt1cDahTOsHuvOpDb2SWTt8zZ1GYLk7aY7XCPX6UZoZD1udLP2zJj1
	 KKW1PlpQkJqTNYM0ViNcsg3gs7Fkgf5IHZCrn2hrvCcGLtB9R5iIFkuWzHUQ7NLWYZ
	 rRGivt2eOOLPhecera5e86MQowiKhXeh5Z/19cKgH8PQiMxNoJUPGp21QAXRbibtMi
	 5KK+YMpFRQMCA==
Message-ID: <sashiko-outbox-257520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/8] media: hantro: Add v4l2_hw run/done traces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Detlev Casanova" <detlev.casanova@collabora.com>
Cc: linux-trace-kernel@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208-v4l2-add-ftrace-v5-8-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
 <20261208-v4l2-add-ftrace-v5-8-4ae586a6635a@collabora.com>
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
Date: Tue, 08 Dec 2026 21:35:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: hantro: spurious v4l2_hw_run/done traces on prepare-error
  paths
--

commit e32829a63871c1174b4756ae4bd59e020e7ca9ce
Author: Detlev Casanova <detlev.casanova@collabora.com>

media: hantro: Add v4l2_hw run/done traces

This commit adds v4l2_hw_run and v4l2_hw_done tracepoints to the hantro
driver on run preparation, IRQ completion, watchdog timeout, and VP9
prepare failure.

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
Should trace_v4l2_hw_run() live in hantro_end_prepare_run() when codec
prepare-error paths also call it without starting the hardware?

In rockchip_vpu981_av1_dec_run(), prepare_error (for example, when a
frame exceeds AV1_MAX_TILES) calls hantro_end_prepare_run() and
hantro_irq_done() without writing av1_dec_e.  This emits a spurious
v4l2_hw_run/v4l2_hw_done pair when the hardware never ran.

Similarly, hantro_g2_vp9_dec_run() calls hantro_end_prepare_run() on
start_prepare_run() failure and emits a synthetic v4l2_hw_done, which
also leaves watchdog_work armed before returning an error.

Separating V4L2 request completion from tracing v4l2_hw_run and arming
watchdog_work would avoid both fake trace pairs and the uncancelled
watchdog on prepare failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v4l2-add-f=
trace-v5-0-4ae586a6635a@collabora.com?part=3D8
