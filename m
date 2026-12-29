Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564103;
	b=fj9fkX3f6Nzu3NZ/sV0y/OjbVIWYRTn2ty7CouY0+kjr+BALGgeLCOKZaWYy2H2TQFIr
	 Hy86cKnt5e6B3VxWKhK9X+pJlwYFvgBdx0CB8DUWnm3SqLOimTIzDrAuaoJZyuLIfsTdl
	 A+w0srIwammKb5cP/3DbFeWHeLjKLioOKn+yVGY49GmJg8RVTalR+af7QdVvm5zq8mb/R
	 kZxtjpLZdzxtmdIOk8YruNrbHPZpaNIn8+V+r3fACWhA5LF5AjkkHstFIq+1afe1WOXBj
	 JIpncRKp0Qa02AbBM+4px8kISfcDMNSA6tDoB3PePzIzIyHB7t+5pRGmEFQriOgtF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q3RfArVtv0vU5dlSSbhP26L1V5JRZAa9Q8frvuTL6PQ=;
	b=weDnK0LZGzgm+Z5DmPP2YM/Ejsqr+EkmnxwLaSQUpZXFZ2bVxcg8cA2k8Y9Nv+cO1Cuc
	 kDXjoocqDaDSjy3sJ366nmYnezqHC+JxPv06CXCXNrMlz9meP17ToZEcVMUULfUn/Jd1a
	 nu82oH1bWM45zd7XZ6h1dki4R2Uz26r/TsRmI7UqIOrE1roScMdGEKmYY1XA4KtjlmOrV
	 DH4wgVZYT1aOp0diusc5T0LcP93OWfJY8tADnSRIr9X73kArtKgRIwAsdHXUKcqta7ejh
	 pdZjkRoavyidMGA46yj+ywBng9DvPEchBljt6qAMubPDVnubP908+1xy/qO4mWfQGqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/1DtJeu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC0C606A687;
	Tue, 29 Dec 2026 17:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/1DtJeu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DACB1F000D9;
	Tue, 29 Dec 2026 17:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564103;
	bh=Q3RfArVtv0vU5dlSSbhP26L1V5JRZAa9Q8frvuTL6PQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e/1DtJeuMtk8vq4hmx4blZxduy0dKVlfy7lTgCW7vkQ/Nys4h/HydtxYNqyfNyvE9
	 sUtnhWXkISbyxQ5SSAfhHCwYdOzX5kgsjr+efD2Xv/ydSSZe6FnDambk02h33kXGkO
	 TXwkstl8pDRH/NaaDrd2Pb04oCRfAyxA9wYnU3rRdlhx1N1sW38xN22Y9NnTHBIQaY
	 TONddsS2sCP80fIKutgjFrgqlCKFZFt8sPIL4Tz1hC7gExQLO8abwwN6Riwgk5S/ME
	 CAd4B7lcwFVadoZCjNbt0U6i6vWn4cYD6tTn45wMnm12BcZmrdRatKZMZQ+SfeHXqq
	 Rvxp+S9JhN7YA==
Message-ID: <sashiko-outbox-291887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/26] fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit
 handler
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229155540.78182-7-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
 <20261229155540.78182-7-mhiramat@kernel.org>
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
Date: Tue, 29 Dec 2026 17:08:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fprobe: Fixes tag cites function-graph rewrite instead of
  ab51e15d535e
--

commit 606cec2cf5ff3a8863fa39fd568ed4220fd84e3a
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

> fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler
>
> FPROBE_FL_KPROBE_SHARED protects callbacks shared with kprobes against
> recursive invocation across normal and interrupt contexts using
> kprobe_running() and kprobe_busy_begin()/end(). However, fprobe_return()
> invoked fp->exit_handler() directly without checking
> FPROBE_FL_KPROBE_SHARED, allowing a kprobe and the exit handler to nest
> across interrupt context or if another kprobe became active before return.
>
> Introduce __fprobe_kprobe_exit_handler() to check kprobe_running() and
> wrap fp->exit_handler() in kprobe_busy_begin()/kprobe_busy_end(), and
> call it from fprobe_return() when FPROBE_FL_KPROBE_SHARED is set.
>
> Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[Severity: Low]
Should the Fixes: tag point to ab51e15d535e ("fprobe: Introduce
FPROBE_FL_KPROBE_SHARED flag for fprobe") instead of 4346ba160409 ("fprobe:
Rewrite fprobe on function-graph tracer")?

That commit only applied FPROBE_FL_KPROBE_SHARED to the entry handler,
leaving fprobe_exit_handler() calling fp->exit_handler() directly, and the
rewrite carried that omission over into fprobe_return().  With Cc: stable,
older stable kernels using rethook-based fprobe would look unaffected:

  Fixes: ab51e15d535e ("fprobe: Introduce FPROBE_FL_KPROBE_SHARED flag for =
fprobe")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229155540.7818=
2-1-mhiramat@kernel.org?part=3D6
