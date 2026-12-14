Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274108;
	b=B9cZ2v0/wKdUyQK6DNS6WFc311wXoA4eJ4md4uwLXJtj+EpZZOLVc6vobWSWdiUTmpAV
	 r2KQFABbyUfOj2v/sYZg0GoP/HjxfbPPAW//nPE85Zjb7PiGLmJyvwB0UM2FWioInklkQ
	 LiN9fNfRtE2enkub22TY/hxEgWuS7yOIU8b2CLUN/MyoR+SOfN9n9dqBizRDSB6f7oncQ
	 8/aMkh25vI5Ww4GgWmLmJSqQK2lOm16yz9iDxWTHDmPbzLfb6Jigh21aFJZ+G/IKA2XWk
	 bNLFKFDXYAPBna81FMGMHbOTezK8kSz5urVOahx+dZ8p17sDSIM8ib2osYIj1lOowBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274108;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	b=qzsdlTk5FNbMDyNqVc6ccmpddiQrtjMhaV7QkkRpyMpdDlO5ptkSz6PQ2RJMvYXQfT6h
	 6w7tQq2v1LZstUD+8WhkNSgooprLorvKTSpUHPQzfmvpb1ZVql5eC5t0Vym53D+aFG5Y3
	 NVP8MrKNWVX/XUxwG4BAvQ3dpaGjfuNpU/B7z8VQrz0bfGK+Tj1hKSat3DwSxT0MWlhHT
	 6pwlB6QnkLLQx1QWJP/phmQ3t/ZGsfRTe5+LilOjkXtvbEjTVBl7fKbACaOl8rwH/J/uN
	 u0kliwQNzbQgp6YgwUMALy0hQpTfarJIAcIDGKs/Myy6oswsx7kqb06FCQOa1Zesa5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmmybB1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFA2606A334
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmmybB1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 481CD1F01567
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274108;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gmmybB1XdjO8iN7NedPhLNa8MkV/62DgO4ytyCVpLqxd42Gixcw7xTemjoTQjDABX
	 EnCKPRMT7MvM18sGB3EDaFIWrAnixn+OyWvYSSoZeu1VRFMwrwmIwct66/lmdS4dmG
	 O382uUqMb7Bf5S191KVsKjs3zbb/LWDT5YAf8h4EpFZGBCZpH0ljJBzLFPuhTkJ4jh
	 Ci8LH3+Df78NuQgA7Q7BCuZ9Q+SesXcEG3YXT2NuVk33JkAXaHm7HV9AumX/x53Vs/
	 rZqDSidEnpazVWMtB8IZD7M7FgZ7kj6He95C4GrLprfduQWp7en4AWjCD0MkdLKx/u
	 OGFaHfPMpO7Ig==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c96db5e9aso130473085a.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:48:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHYKrW6tfgM2FTPWxKtrPl4JwDsiAxJjLLhrUiex8xevYOdEYRoSUEIRNSi00NpZhX+FiWVEVAiyfQmSIzEsv/drwk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cTqd7XRTtQ7PWFJw0aVb4k42+aB6qPBfHd9/xx8+oyGVgrbIH
	eQGg8BTlqg4fNObhNoXFe6lDf98IjqoOdXaVh4OXnwpfggTnQVRitWeYXmPW7PKeEkGDvrrgSb3
	RLOuAkalNShg6rRQ/yW840afhf9v9UV8=
X-Received: by 2002:a05:620a:470d:b0:944:dbd:8253 with SMTP id
 af79cd13be357-94afdeb2f9dmr1534340785a.59.1797274107442; Mon, 14 Dec 2026
 10:48:27 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
In-Reply-To: <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 10:48:15 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Gm-Features: Aa3M54ox9IkJoEbD2MuokoXFheEUfWjK0Ri2gVGrjvuR0lQMuXEWo_VUAoc42pM
Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, rostedt@goodmis.org
Cc: mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, 
	david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> Hi Masami,
>
> Could you please review this version?
>
> Hi Steven,
>
> How should we proceed from here? We are already at 7.4-rc6. Shall
> we add this to linux-next soon?

Hi Steven and Masami,

Could you please share your thoughts on the plan for this work? If we
decide to delay the set, maybe we should land some of these
s/inline/__always_inline/ changes soon?

Thanks,
Song
