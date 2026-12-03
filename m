Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321327;
	b=RQ7snB+7pYHktTcQF3uSSq+qDDsHOJ5c23JUlr9j/psgiiViN208luhJWY5JXXgH1c4d
	 3vYcqow5/9PVHpYadCHSSGPtyB1uDLK+bZz6vMGN6XCnILAj3Gshz0ShejHHWQpFL488B
	 JlFQX9PTdAVIZXKgpWTh1Mbvh5Jzuw+NaJZTHgyz4qQmcOZ4PyCu+aItQUnwTgllEHVc8
	 +ryJ4Rl3JmBnUfQpJOVjfx0nIF2vdgeeCxmu5ppQnCssPYFA3Gh5FJblNsYecqPjwULJ2
	 SFYO17NZc8WSqrFJlJaNHkg18r2YHCkKsTSxtqmpmZMgu9HUh135JGiki7hzwEYxpTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4n0093hvQEnDjlptOSITnvkggjsC+bwpkF6QOBSJj6s=;
	b=EUZnEGO91r7x2/VP562/MKuH0qhXILMK+YrLl5OjK50TeRfCNn4pRwYOwUgh+KxWQxXY
	 cSB6gK+YUniFV8a/IEQuttQxhor8G7zjhmmUE6dhJroqV6wyG62PnMn48d+whrltlbMRl
	 48P3R0lb2PZk8x9QxzogQmVVph0nCeM6jc2S/WRaZWS7eSQM8VJLeA1YZZyAk+7jJKcQB
	 OTaZTcVbh3npdn+r82huREjmtqJfM7N7NdWyl4VgZ5/r7gOhN3rN42qDlm8Rfk1SNfc/n
	 mEMwt5WpXCmpVXwPtLgXOqBuwzD/QgIy/DRs6IOhA1FvswFchqhjGq6OL/+NEUNL9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/rrRyYy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676F8606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/rrRyYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E97C21F000C1;
	Thu,  3 Dec 2026 18:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321327;
	bh=4n0093hvQEnDjlptOSITnvkggjsC+bwpkF6QOBSJj6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W/rrRyYy+kvcBamcRwiYcrCS8IYb2nR/WcCFPXcXQg7q3+SfGHjDpADfY+d9S8N4F
	 ArK0DGLqqySt9KjcdoXIpVFUBzceIItkQ4aGF4SMctgLgMski0RonomyJUIAP/Vr61
	 VS4oG/uJhc48v7Ilc+jtbEhfBcXbzLggF/K3mAOiBULhWZ3czQYSqOyAgxKNljh7K7
	 nW05bILFH1hGJM64F4Z6ArC4VX6rFaIuGXx8m32SPTy6CZ3qg5BTXYNXcNw/2xAo+s
	 rt6zc8P4v0YZwsgq1LKyN5YIXjyagCW+PDatBLGxE6eGOYa/M76uiIoC9aVErFICtb
	 +tSIbPu3D9dsg==
Message-ID: <sashiko-outbox-248342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: compare named histogram expressions
 recursively
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <179620737571.2194197.15463715908322121429@skku.edu>
References: <179620737571.2194197.15463715908322121429@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:08:46 +0000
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
- [Low] tracing: inaccurate Fixes trailer in commit message
--

commit 54f83021ecfce9222ba92028269f81a02c8cf55d
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

> tracing: compare named histogram expressions recursively
>
> Named histogram matching checks only the outer hist_field properties.
> Different expressions with compatible wrapper fields can therefore share
> the first trigger expression tree, which can read beyond records of the
> second event.
>
> Compare the complete operand trees before sharing named histogram data.
>
> Fixes: 5463bfda327b ("tracing: Add support for named hist triggers")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

[Severity: Low]
Is the Fixes: tag pointing to the right commit?  At 5463bfda327b ("tracing:
Add support for named hist triggers"), struct hist_field had neither an
operands[] array nor expression wrapper fields.

Operand arrays for wrapper fields were introduced in 5819eaddf35b ("tracing:
Reimplement log2"), and expression trees were added in 100719dcef44 ("traci=
ng:
Add simple expression support to hist triggers").  Neither updated
hist_trigger_match() to compare operand trees recursively.

Should this cite 100719dcef44 ("tracing: Add simple expression support to h=
ist
triggers") (or 5819eaddf35b ("tracing: Reimplement log2") for operand trees=
 in
general) so stable backport tracking targets the right commit?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179620737571.219419=
7.15463715908322121429@skku.edu?part=3D1
