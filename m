Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058888;
	b=qMLXjFRE2zAXinHo5ktJxg8g8eRIOgwDStjxtcOvoCUPL6mz4HRKn2EV63X3akFJW/Zv
	 2P3rLAM76D3ajZLU9sa52Aa6WpkuUClvzLZmiwFqarPgYd9Asm1mtHTT4HeIeVa0R+c8v
	 ZkpKk4+ugfGJDq5Jy5WRwiCMO+pT2H+0VQ/B50wYDH2/qW/RDDDCbcsxtyN8+tDrxQlPc
	 ukI1AhvKTlLbC4cIdcv2fEisP739sWUzV2DA/uYHiOHDI0F0kcrUdhC+YdYsBocuOWz+3
	 8pgRMT63E3P9dC43fQXAbcXtuoB6dzwUzRPkWEylYVXL+M3vhHkuroKAv+P2loozgLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058888;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uxpN9dN6fgEBA2lGDRfKXTz239yQHWTFrTfP8sWmr+0=;
	b=r9P3OC2m1C+Dw5iCXTEO7kmooS03YmsJaXHoLXdlVNbneZlB9nKd9PeQnoObWdH21+c1
	 c3NnQNcBhZs8j6z68Df/fpcC93iX+CH2mtROCTh8PKcSpAPZ2OmjT+Ra5z9AR+8Oa64k6
	 XfvOh4L43TD7xbco5YFKUp0YGyMrVqJoNhyISgRLrnZdX5qlwP4uN9CynUTo9oH4qKD+p
	 I/s2mtGZU7o1OxTtfsnjgWclRfulW7tNRrYnphDO4NNVj50086x2Fdi2visR8T4xxeNT5
	 tJCmQDmNDvOQHTxvnEJ0dYTTPSld33HBzslJe12S6zJ3GvZSGf7NkBhLUIE6bkmHvWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHaPkf5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9B8606A320
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHaPkf5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B599A1F00899
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796058887;
	bh=uxpN9dN6fgEBA2lGDRfKXTz239yQHWTFrTfP8sWmr+0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AHaPkf5XLZ5zCXt1ILwWfG3929MuU67TquXoYEVFN7Y0R8PhVKDGAfYm2Vby5SGD0
	 ufvBAIH7fJEE2Dw9mjQaiiJfzZDU4UJ7SmUEivbjaTwKgy5AYwb64mQXkk7CbNFIOn
	 YSXYvTlPotgf3PLWIyS+YyPZAiFbtVK9UfLgw9KtVm2BqTcDyYPpoOhpm+Yt4MTulz
	 NO+lYVHfjhj1WF+Z2IvSilihd402WL2Vuae9k0kGO+OCWtss+6aRKv/LFRR1G2iL4Q
	 cV/HPI1DoIZC4hJ6NrnXlAwnbE2HS1ECEMezujWOiBqI5YnU7JseHV2dYdXsX1Vh1Z
	 wCnn+xDkdHRoQ==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f2049ea7aso746480785a.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:14:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+JwYrQGmnN/nmeVP4JCAOH7/tIGIf3cEIFHizC+0h0hbFBtX/+ZyzHJ2ErVM3t8GEQAKAD4ASUIj11nEmKxbt2qw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ep3Ha2wcHN5VDvIHhGh+UmTSX35dNRPWoAcHLH7PpxMqb2+Hw
	9lXGgCpY387BrO7eV7Z2L5rsT0+ANcvMbnbPUs+0iL7hymJ+HbrHIBuU9WNG+qU2dQoDySCmj0b
	cqnH1awVRsL2GLZaV0OBR+Biuk3QFMyY=
X-Received: by 2002:a05:620a:4046:b0:949:6476:91df with SMTP id
 af79cd13be357-949ba9b395bmr6635904885a.27.1796058886918; Mon, 30 Nov 2026
 09:14:46 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023011049.1164625-1-song@kernel.org> <20261023011049.1164625-8-song@kernel.org>
 <20261023093256.20d3e300@gandalf.local.home> <CAPhsuW78w86tV3gwRWQMOdWUK7Rcc8dSsp==XypKdB5BMP6QiQ@mail.gmail.com>
 <20261028210844.105c431f@fedora> <CAPhsuW54Tco1Y_khWHeomq_ZTxvDoHFuX77w9cqojuXCrhGKWg@mail.gmail.com>
 <20261029134721.66bb584c@gandalf.local.home> <CAPhsuW5t2OqERqVm5LDCGDjae17LNpijqRgB3mbi8Mmv41P2RQ@mail.gmail.com>
 <20261116103450.4575d61b@gandalf.local.home>
In-Reply-To: <20261116103450.4575d61b@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 30 Nov 2026 09:14:34 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6p79QFdHUg6RBprTbOVPuhFmd9mNrQqFBJuadMX-bKzQ@mail.gmail.com>
X-Gm-Features: Aa3M54qtIM20F1yuFDIRYD9XdsPGotFXLkI2uYgdbQMzA-VnGlo3-8pb4B4xOi4
Message-ID: <CAPhsuW6p79QFdHUg6RBprTbOVPuhFmd9mNrQqFBJuadMX-bKzQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/16] tracepoint: Mark __do_trace_##name() notrace
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steven,

On Mon, Nov 16, 2026 at 7:35=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Fri, 13 Nov 2026 12:33:28 -0800
> Song Liu <song@kernel.org> wrote:
>
> > Hi Steven,
> >
> > On Thu, Oct 29, 2026 at 10:47=E2=80=AFAM Steven Rostedt <rostedt@goodmi=
s.org> wrote:
> > >
> > [...]
> > > >
> > > > I think this should go through the ftrace tree. It has very little =
to do with
> > > > BPF. We discovered the need for this change when building live patc=
hes.
> > > >
> > > > Regarding ACKs, it is a bit tricky. For the code we touched in this=
 set,
> > > > there is actually no behavior change at all. OTOH, the real change
> > > > happens to "inline"s that we didn't touch in this set. If such a fu=
nction
> > > > was left out-of-line by the compiler, it was not traceable before, =
but is
> > > > traceable after this set. How should we approach this? Maybe we can
> > > > just ask ACKs from the maintainers of all the code touched here.
> > > >
> > >
> > > OK, I'll just add it to Linux next around -rc2 then.
> >
> > I haven't seen this set in linux-next yet. I guess we would like to que=
ue it
> > up soon so it gets enough pre-upstream testing?
>
> Sorry, I've been traveling. I'm trying hard to catch up on all my patches=
 this week.

I just noticed that this set was not included in the for-next patchset [1].
Did we miss this patchset?

Thanks,
Song


[1] https://lore.kernel.org/lkml/20261126162423.442922469@kernel.org/
