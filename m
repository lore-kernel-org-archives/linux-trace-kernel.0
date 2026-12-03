Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280592;
	b=uz/qcCrqY197+CEfpP4QVjAJmic9VERee8QOQsa9s1IR4Q9cJQGXIJLQ/hKUMw81Tcd4
	 0oibv3ATKmhu8tUdaxpv/ddB3qndRS08z+fR0uPRxwvSmuFHaYnMlh7bmbwbwTPjTNaaM
	 gpOZ7oh4+tTc3zUYFwWpvjHzLtgZpgcIfb8QPEqBtJaU1+GPbsfH09xiV59IxMtyeqPs1
	 VCXVEToD63SubevhIh6tHAj5kC5i4b8elMXP/3tBd+Io8gYAXFEYzIjOzJsZLNZiCyccP
	 8PICvlshpdBbuS2Qw+lvnRx36DnbGoh8e4XkIkchP7SZ2g3WM0IWbLUeaZ4HBML7CIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280592;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2jzuaE1bWX/6j5HY/Qd80Mpre3xGAo8PM/oLCqQdDpc=;
	b=t8hRXQh5ovWRPDij8TLvlJZSDxVnFALp39YtZBNL4ri1JnVtKJd28kvoNrbM/vGb7dvP
	 bajmMwffJWlDiVr+EmDhZAv5vQDFccAFlw5bhoO0Lz2aWqyHCPSdRdjqkZXtp7lFpLZn8
	 DHNQEaEeekWzQAb9kaLR3DASQYCI0NbzrPFbxxoSpoPUKXJ4pHOcAgS5UdzbqeJB4EBSQ
	 sjwn6BmGsZSieMrcZciwdxhmr81842JhiY72EZ2MUMDSr/1zhEQ2jJK9Xzzr9Biky5tdi
	 /fuXIrQRUHzrC+DUZvh5EvGeJlUsiJDM6diTTDz+4Hfx0DZ4dSqmtwKySKnXhOXvsdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zl4LxSjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA24606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zl4LxSjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108CD1F00932
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280587;
	bh=2jzuaE1bWX/6j5HY/Qd80Mpre3xGAo8PM/oLCqQdDpc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Zl4LxSjM+sqt7uBGElj38ej6U4fbhItNp0ExhK/agkd9ceqHddUtdcYCjwcTrs10N
	 6zPcEBETEycoh2SnaFXknsip6bg251q1lzHoTT/6+xDQqHiXFDLrYT7Ia7FPAHhEq+
	 cWU9unAgcHiFVqVcxVnH82NvZsBfIRzjARHsk49q6YcRyL1Yuc9KwwDXKDFMKCqXYh
	 yrJ4VTRjW7RqX4S22N01MMYzOGAapoZuE9YRTfmru1LHzX//mKrZh7AuVUnWOSVmg7
	 ZH75rnveoeS4p8bIMKM6e6KPH+NVAp/I5Sgp8HrCy5SJn6OvQztzU3ArRcgnsvIIt9
	 YEpIHsBirfvBA==
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9214032a2fdso117139626d6.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:49:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSq0Ix4muToFn3JDuCar180fHaAt1Xcwt3BA1E25BjlHLdEmCBJYOkAZvRzvuNKmTysDtJ3pa5OncAuW3nUpEe8ew=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e+9cudmpRIu6urxTZAbkvR9xcHdVtM/5Afm/R5WMy8yf5ASad
	Qaek+GGj7smNrxg/fHCBPFlFKrUPNmSfPkiVDAbENOOSjMoQA9C6dmZKcSZks5pa1dJMVimK2gA
	IXX4NW/ZNI2hXFuijTt5rD1K3HDWhfrE=
X-Received: by 2002:a05:6214:495:b0:921:230d:4aeb with SMTP id
 6a1803df08f44-9213497c411mr830253406d6.3.1796280586255; Wed, 02 Dec 2026
 22:49:46 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
In-Reply-To: <undine-1796261589185057774-8ff3144da289638c@undined.local>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 22:49:34 -0800
X-Gmail-Original-Message-ID: <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
X-Gm-Features: Aa3M54q6jR9x-lACfgwhVAjFNHY_u_nV6eO9coevV2Uavf09HAZDX2CQkuA5pPc
Message-ID: <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:33=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Wed, 2 Dec 2026 12:11:50 -0500, Steven Rostedt <rostedt@goodmis.org> w=
rote:
> > On Wed, 02 Dec 2026 22:49:41 +0900
> > "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> >
> > > More importantly, there is a structural maintainability problem.
> > > It is impossible to know in advance whether a `static inline` helper
> > > function will actually be inlined or generated as standalone code.
> > > Unlike `noinstr` on x86, there is no compile-time check tool
> > > (such as objtool) detecting - across different architectures -
> > > calls from a function marked `notrace` to a function that is
> > > traceable.
> > >
> > > So, I am opposed to making global semantic changes before such tools
> > > are in place.
> >
> > Could simply add a config to make all inline nops. If you really need
> > something inlined, you use __always_inline.
>
> As David mentioned, depends on the optimization level, normal
> "static" functions can be inlined silently. Maybe what Song need is
> a config option to set "-fno-inline". :(

Static functions being inlined silently is not an issue for livepatch.
The binary diff algorithm will figure out which function(s) really need
livepatching.

The issue is "inline annotation" plus "not inlined" (compiler decision)
means not livepatch-able. The proposed fix is to make inline
annotation does NOT automatically include "notrace".

Does this make sense?

Thanks,
Song
