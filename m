Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349592;
	b=u2ELcCCpiFqdDw6XUp0MEjugERkYFC0piDZWloB6z3gnr3ECH11jv++MuUiCRGU7FLdi
	 h6AybFx43yD0aa1Vc3IzwN3FDoleYjjnjHkCqGiEcPQqVXKXaWM+4fmXmviNc99wD0Zth
	 QVO6S9LfwdvWDpAGQ8VEPJAoOvQ6T5JdFePUPHqC0zdlnT0bCF12XmJSuB4l4EzKWsM6l
	 epCI5LvKoaLk8+uP06dibw/AB/qiDfkS46OSang4dSvzq6JBytVb6DgHp0jneVKR0Nqox
	 xOW2Furqv0ZnXdL42hM6BKNaUUP10KEerf5jjNwfhjeCtxo29f4SV8oGvNk+yM1mZ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4OSI1axOmyWAk0gXslCBXAfacOXpk3fEMGuYdP5TFwg=;
	b=c54P9L+6Kz0YVE10w+BU4PhGw8BzySDvxpR3YkQDtkV6n2aiuixn/4odYTWw/YKC5ycW
	 sIQg1lJhddzWrjcxvmGRdoW8Pt5QKncxhAGPfGv4XgkBbqVGhyJj+/wolZ7WIACdtfWtL
	 HnnaRFx9XTtqhLjsgvFSDdUGL3Xacku+0itm+ZAFe4YS7bwewwFMMuzNzj7odUKliExAK
	 MuiTRIkzuYkMJPMbAig1GeYwezafH0wEog7iwfaYLGh5MZgRD6AF0/12+3DcOCyLn+XK0
	 5z0wRxNtWr2o/+HclqhOH1KF2CT9XziWi+NEEL3eXIcSNOAP752Hlhv929wwle9dyeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OO7zMofq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0B2606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OO7zMofq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F0851F01567;
	Tue, 15 Dec 2026 15:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349591;
	bh=4OSI1axOmyWAk0gXslCBXAfacOXpk3fEMGuYdP5TFwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OO7zMofq4lDZPh82DF+q5eBdGQ2Fk+4iVJzqJHSsojvO5IuNJ3Ny59B4EZsHKN5Nn
	 Cw9iFfE4NMaveMmEjCuDpbJsB6tPwIOLS9BS0YIX/OBBKEzEL/wKSE+Q6OGE/wv+P9
	 MB7M+AVS0NWJSNubqdsGntckZutCxQT9LQ+MeW9/qYES4EJLJ+ocUefbQYWferEr3h
	 gefKZ7jYhVWOscE3HL6pv9AXPB6h2a+zwVicByDgeoevYZZKcGk+1luXHNXEa0gE1E
	 XDuT+RY1zIlt4B0W8Nf15V5MG/cg97BbSX4JcJj6BSKu9T/621Gi0suCFlOCqG9f13
	 sjqIpL4asKZQQ==
Message-ID: <sashiko-outbox-271000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] tools/build: Fix ldflags check for libcheck
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriele Monaco" <gmonaco@redhat.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215153748.520313-2-gmonaco@redhat.com>
References: <20261215153748.520313-1-gmonaco@redhat.com>
 <20261215153748.520313-2-gmonaco@redhat.com>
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
Date: Tue, 15 Dec 2026 15:46:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools/build: missing Fixes trailer for commit 153e211fc74a
--

commit 200152b868f87402e7e27c77f5c94f9d7ff0a28a
Author: Gabriele Monaco <gmonaco@redhat.com>

> tools/build: Fix ldflags check for libcheck
>
> The libcheck in the feature check uses the hardcoded -lcheck, which
> works fine on distros like Fedora but not on Ubuntu.
>
> Dynamically get the correct ldflags using PKG_CONFIG to have the check
> succeed also on Ubuntu and other Debian derivatives.
>
> Reported-by: Steven Rostedt <rostedt@goodmis.org>
> Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.loca=
l.home
> Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>

[Severity: Low]
This fixes the hardcoded -lcheck flag introduced when the libcheck
feature test was added.  Should this include:

  Fixes: 153e211fc74a ("tools/build: Add feature test for libcheck")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215153748.5203=
13-1-gmonaco@redhat.com?part=3D1
