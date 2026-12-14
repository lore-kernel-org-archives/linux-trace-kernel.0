Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225385;
	b=fm6FvWEtNbCUlLZ328d7xmmJzCoLkZ7fNqGSsotR99iiZG9vvhhg6fYofAVvxzFrpGMr
	 Ssixbe6hN+NXlGmNp57k+9HsJbw0hhNzxxce4tiJ+UodcOLhhH0eZkfrqMMBltii8Jv7o
	 qIZm84scxlpWfNNusmAAd3m73Z9tRIxI4Z9vA33HFrOqpkR61iZbeg7l7MBH294mk5A4s
	 dy0ivs7nn+dWwI+4StF58lXItDKglCC6XU4HIFu7ZRP7H/gVAgDlW5irWoeFnRgzq8wT+
	 Vu1W0ZCX6Qr3XCqUZEEh5yctBzXb0EmceOHB0rg2X/c5HUziBOR0dw1A8u3z9MPopIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kuanCnkq/wVro3uO+T3wEPrgUGEzN6tvNDjf//2+Rnw=;
	b=1HACAv1sz1hb5PE8H2x9/qCIBM6ZRop52Vy/ZxFKvSgkq74VQzPfA3mrVgpa4FP328F/
	 ryyxSYPb3UztOgVCPm935iLd/AeKaPNH6BFSGOcSkmcZd09jExdKZWPapY14KiBxjYvuV
	 giBeOoHescdSGtE5BwSG5M9M7K6K12R8CEx+YsgiDLwHkhhFnLIA5K6++O1kBxlUwa3Kj
	 HtrgaCnJt2CqD4F8PQMSv2Bi7LBRrU1R5P8gqXi6I1J3pjG+Fto53nRxcrbu6CHgEHaoL
	 X3cxqIaRw4MG5nsJlcg/HqdpNMNtL3yWevNIEsqr96IcVbQaAGXfbJEr3LGOQfJcIIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq5slJuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFF8606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq5slJuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7ED1F01563;
	Mon, 14 Dec 2026 05:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797225385;
	bh=kuanCnkq/wVro3uO+T3wEPrgUGEzN6tvNDjf//2+Rnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nq5slJuDZhOlYRvmg7anFPKwH9mLYvxCgBKQ+qIE1q51JcQILN0nCca4hMZBvW1hl
	 AEDp5Vd1WBXkviFL1Xwe4d6cXm0Dr+9BCz3JAv/gctgyp3ELINQ+F95g4I5m16ASY2
	 DC84IZIwsvwtfWKem0M7UeI9h58muR5JWSxoTNs0FahZ9iNLmvFaTQecAJf3KmrBV0
	 WyGbrJCWkYCwbwL2Vkvn17270gyE4dpwyCMdOE2aZIOxuxLtRzGdYMwlQbcNH/++/m
	 zTvX89upboyJOV+QgNsZrHg7+MDrsKsJAhP4sI8Hoj1tX4qjUfc2m5u+ic2+oaUKix
	 0DXhfsLxAQrnA==
Message-ID: <sashiko-outbox-267829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] docs: tracing: Explain how uprobes handle file
 replacement
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyi Chen" <hi@tychen.cc>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261214050808.2913602-1-hi@tychen.cc>
References: <20261214050808.2913602-1-hi@tychen.cc>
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
Date: Mon, 14 Dec 2026 05:16:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs: tracing: replacement instructions omit removing old probe
  or renaming event
--

commit aab49da8521f9cd55af7cfdb2c9545490f651c18
Author: Tianyi Chen <hi@tychen.cc>

docs: tracing: Explain how uprobes handle file replacement

This patch documents in uprobetracer.rst that uprobes look up the pathname
at probe definition time and match mappings by inode and offset, leaving
existing probes attached to the old file after replacement.

> diff --git a/Documentation/trace/uprobetracer.rst b/Documentation/trace/u=
probetracer.rst
> index 01f6a780fb044..b4ccd68e891b0 100644
> --- a/Documentation/trace/uprobetracer.rst
> +++ b/Documentation/trace/uprobetracer.rst
> @@ -18,6 +18,16 @@ current_tracer. Instead of that, add probe points via
>  However unlike kprobe-event tracer, the uprobe event interface expects t=
he
>  user to calculate the offset of the probepoint in the object.
>
> +The kernel looks up ``PATH`` when you define a probe. Uprobes match mapp=
ings
> +by inode and file offset, so running the same executable through a hard
> +link can also trigger the probe.
> +
> +If you rename a different file over ``PATH``, ``uprobe_events`` still sh=
ows
> +the same pathname, but the probe applies to mappings of the old file.
> +The kernel does not look up ``PATH`` again when you re-enable the event.
> +To trace the replacement, define a new probe at the appropriate offset
> +in the new file.

[Severity: Low]
Should this also instruct users to disable and remove the old probe first,
or define the probe under a new event name and enable it?

When a file is replaced with the same offset (such as a byte-for-byte copy)
or redefined with the same explicit event name, register_trace_uprobe()
finds the existing event via find_probe_event() and calls
append_trace_uprobe() instead of replacing it.

Because append_trace_uprobe() neither removes the old-inode probe nor
enables the newly appended probe on an already-enabled event, defining a
new probe alone leaves the replacement untraced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214050808.2913=
602-1-hi@tychen.cc?part=3D1
