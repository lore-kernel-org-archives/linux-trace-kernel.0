Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658103;
	b=gANvJGM8oxyPeN+UiUP997QHfPiquCV4UikAE5i2LK91Pfh/nWLbWrrdf2v3YywTV4Cv
	 z7FXNAAgo1XzQ68smlB7e57K3jViz8lXv8SIoNw++zkrdCnQTJhNb4Y2pn316UgVRInwj
	 d/x8EB0Wtvxog/tJe6/QLXVGBOgrE7uNsKDoy9cNVTjjdR3OcQ9izXeU6pmO58UTBPOnj
	 CqdQKAEM4hJ01u/cwIBHS3yJs/5xJ5PoSCtUzvRaQDkMNzjmwdNhGlr5/D2u74D7yUa7u
	 gYvN1AXcJi5/q+Ku4ZB0MXNTRiOGFf38PtX9o76eJBsUA+fJA/cEdim5XB7NBohGZMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JmYKM77LinPqOStBq57v8otX26kV6kt8vuTPcsFEAiE=;
	b=fXYwEeHi6Y0V9dNpj6dmgHm65tOgiEaB1iKFf6lEp38B0tqcEDHOMaOeLHKrd6QjodCY
	 trQpgpXRDbpe2trmrtUpfUlPCUgs+SxgQyWgXrN9OkGBtC60JKttxxy9u+RUm8bUmQzF7
	 jdCENSMktj9e9PVHexlArrT0PZm4JRORoXn7fQmWNOZgq/raixgT04OioeNxPGGpnlUGr
	 SHd52/0sXZrO13tG/KV12Sjk9coqKxmFQS4qiB9TetCXPtgozBQDPmIqZntNoKMwXlqUt
	 l10SC6fzRKVwAOZEwqsMjGKevHddrNjvQDADxZ8DDMMx6tWXGnYC1eQpmx2NYvKJhYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtAeDrCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A27A606A31D;
	Mon,  7 Dec 2026 15:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtAeDrCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B4B81F00936;
	Mon,  7 Dec 2026 15:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658102;
	bh=JmYKM77LinPqOStBq57v8otX26kV6kt8vuTPcsFEAiE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gtAeDrCqGM+fzGwIfvd4QP0UdWGepSLhcPxFWS5XJxJPEHgebPrCqU0iakPiA9+wh
	 uVhUEWZohHVeCkRZLVKL5tE19oDVeqhw/UMxcf5topDJCbqWc8xmTMEXp/lY696ori
	 y0zNrEt9WreXFJ140G2bigzYsK29qdHa21Acm84QYcqb1oBWp/cDS3TRl9T/qyZvgv
	 tDtTvXx9AoeKyeokyYVbtUkNKa7UqrA1Wh5h9Qpp13GeXX5qxzQCMyY4BZ9QOKPmET
	 +g0P9IzHbKF7+G1BwPZpfWQCVjmVJMcEzUvzzGZSGn9w6ARh/JnbLc8LillMf4/Nne
	 FprWN2UcuHZiQ==
Message-ID: <sashiko-outbox-254379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test perf event and
 multi-probe link creation logs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Hwang" <leon.hwang@linux.dev>, bpf@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207143634.40150-5-leon.hwang@linux.dev>
References: <20261207143634.40150-1-leon.hwang@linux.dev>
 <20261207143634.40150-5-leon.hwang@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:41:42 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: commit message misstates tracepoint link_log
  subtest behavior
--

commit 80f85899b1e32ccc8d07a8f88bcddb954e6344de
Author: Leon Hwang <leon.hwang@linux.dev>

selftests/bpf: Test perf event and multi-probe link creation logs

This commit adds perf_event, tracepoint, kprobe_multi and uprobe_multi
subtests to the link_log BPF selftest, verifying the returned errno,
diagnostic message and reported log size for each failed link creation.

> Check the link creation log for a perf event program with an invalid
> target fd and a tracepoint program targeting a software perf event.

[Severity: Low]
Is this description of the tracepoint subtest accurate?  In link_log.c,
the tracepoint case sets .flags =3D 1 with target_fd =3D 0 and checks for
"flags must be zero" (-EINVAL) from bpf_perf_link_attach(), rather than
opening or targeting a software perf event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207143634.4015=
0-1-leon.hwang@linux.dev?part=3D4
