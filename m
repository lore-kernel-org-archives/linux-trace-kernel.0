Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998479;
	b=V+h/oVpFhcgXIVsnLqjkJPzFO6i3bUCAG70EfMzByiOTJGiKB2KYsNue9rfG06kOKixh
	 17XSHuntv+zk0tycJqyzNKv8ZIsQ8bMbgetrN+AJHiZ5JVcoj2MGqfUQL5l/PEHf4M/6W
	 QimbAYcXG7hQ3095rpi2zhh2wolDuQqFET65JaJ5Kre1nlKQPBbTehcSQtLn0Nn+Wr5+i
	 X5TTIamIkTPhHMEgAk7yIezwVDxymC44PIrnxReQr5CmqoRpr4EaBhyYzMmdhqHMSyG8e
	 zoJib+kb9uJqgxzoHXx+ojcJHQ9sO+mQUf6iBi1qGApkhNQKlEkKt/u60W315N1gcVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dSNZ/9fjWeEzM9uFDUNNQJG7EYdEPf+cDxiv1lJil4I=;
	b=IxniGIrkNa3zGSiGEY9AbhPRWfpBgRkmQhde0NkFYe3+qW3ZUjpFOwo0gZfZn1VEwLBp
	 6L8FdshUJ8+MLvzlNrzP29ro3RS/qgou9WvrQlyRb/2PlP8S6f+wrsaxAyOSSQIDkgugl
	 s4UNcahZVZG37szV/ftKYjaHerPxBEn3agaQ90iJcyWwt6Mb5eOBNxWFNTKX/iGYjBsMS
	 p9UBdbRsE83TuB0K5UjWkSCrCar/vc/VYwKW2S9JKj9ktZ3tFWtTEoltVkGHZk4fOHiF5
	 REm4ko1begGNSvB91XFqPUbb78OwHzsrIYWs68+dcOHfSeOIY+PqIYtkIMSidcqSl0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOb4mbfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CE4606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOb4mbfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7881F0093B;
	Fri, 11 Dec 2026 14:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998478;
	bh=dSNZ/9fjWeEzM9uFDUNNQJG7EYdEPf+cDxiv1lJil4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZOb4mbfXrL6qqTmkdFEZw2atlkEPG1QHdl0s+KcIm5FXzHzR7gUdiVbAQ5mvO8V4O
	 K+tRmQ0aSPE30pXm8gKqM58JUCgJ+lausQaDl7Jn65xg+PZaL49UaSC7G+vKXIG4fb
	 PjYXNWstrWX/bm3XOaLxlldRM7AzTBg7lILgUj4O/MpyI9mBZ4dr5frQRgmDHoqu9E
	 lKNUjl9sIN4H585+zy0qmY0kepht46MI2ql/2K+iFMQtv/tUGwVJDck4AKXgm3hP5H
	 ZKkK8ij5qKsQeqDbwTfsEdTwh3buFm8o1QffPAOUkxbYZToOa3nI9IDpS1xEUZPBro
	 8MQWyqFhlHBYA==
Message-ID: <sashiko-outbox-263637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/8] media: Move visl traces to v4l2-core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Detlev Casanova" <detlev.casanova@collabora.com>
Cc: linux-trace-kernel@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-v4l2-add-ftrace-v6-1-6204ba8e0db8@collabora.com>
References: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
 <20261211-v4l2-add-ftrace-v6-1-6204ba8e0db8@collabora.com>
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
Date: Fri, 11 Dec 2026 14:14:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] media: commit message contradicts V4L2_FLAG output, typo and
  format changes
- [Low] media: v4l2-trace.c exports 32 control tracepoints with no
  modular callers
--

commit 23cc9acf12b22f66c9ab4e6aa913e0c116d2f412
Author: Detlev Casanova <detlev.casanova@collabora.com>

media: Move visl traces to v4l2-core

This commit moves the stateless codec control tracepoint definitions
from the visl test driver into include/trace/events/v4l2_controls.h,
groups them under the v4l2_controls trace system, and exports them from
drivers/media/v4l2-core/v4l2-trace.c.

> Finally, make sure all flags are printed with their full uAPI name.

[Severity: Low]
Does this match what V4L2_FLAG() prints?  V4L2_FLAG(type, name) in
include/trace/events/v4l2_controls.h expands to
{ V4L2_##type##_FLAG_##name, #name }, stripping the V4L2_<type>_FLAG_
prefix (including on V4L2_HEVC_SPS_FLAG_PCM_LOOP_FILTER_DISABLED).

In addition, v4l2_ctrl_vp8_frame_tmpl still maps V4L2_VP8_LF_ADJ_ENABLE
to "LF_ADJ_ENABLED" with an extra trailing D, and
v4l2_ctrl_fwht_params_tmpl and v4l2_h264_dpb_entry_tmpl switch from
single-line to multi-line output without noting it in the message.

[ ... ]

> diff --git a/drivers/media/v4l2-core/v4l2-trace.c b/drivers/media/v4l2-co=
re/v4l2-trace.c
> index 95f3b02e1f849..af9464403f95c 100644
> --- a/drivers/media/v4l2-core/v4l2-trace.c
> +++ b/drivers/media/v4l2-core/v4l2-trace.c
> @@ -5,8 +5,55 @@
> =20
>  #define CREATE_TRACE_POINTS
>  #include <trace/events/v4l2.h>
> +#include <trace/events/v4l2_controls.h>
> =20
>  EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_buf_done);
>  EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_buf_queue);
>  EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_dqbuf);
>  EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_qbuf);
> +
> +/* Export AV1 controls */
> +EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_sequence);
> +EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_frame);
> +EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_tile_group_entry);
> +EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_film_grain);

[Severity: Low]
Do these 32 control tracepoints still need to be exported at the end of
the series?  Commit "media: v4l2-ctrls: Trace stateless controls when
they are set" moves all callers into v4l2-ctrls-core.c, which is linked
into the same videodev module as v4l2-trace.o, and drops them from visl.

Each EXPORT_TRACEPOINT_SYMBOL_GPL() exports three symbols, so leaving
them in place adds up to 96 unused exports to videodev.  They can be
dropped once visl stops calling them, matching internal tracepoints
like v4l2_qbuf and v4l2_dqbuf.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-v4l2-add-f=
trace-v6-0-6204ba8e0db8@collabora.com?part=3D1
