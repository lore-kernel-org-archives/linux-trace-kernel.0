Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835100;
	b=dNsjbGDcaaF70fs5gBzHpAXFfFaIJgKiJQLKYxZo9lYLSNHxMoQ2fXTTebKfMHkOfsPN
	 vkZbcxL9UMUI2eMupPPHsQdnBY4oyBgONA5ZNWlDAT+JRVz8W7Pww79gBZ6fqjManT7yl
	 VmRYAC0sfbRXOSOuAWS82nuqmvBGwoniObfheYa2CN6jstsicB5iKoc8faQIJ5Qzu0WZq
	 ne8ssAONoZkav+FPCjaLFJrrFr2BxElajlW7Roo+QUBOr2OuHFPn4JLxjJx18KTJ5UmmT
	 LW6gFgBiG6xBjgvuWN7Vl3nV1FxGyVBOk65HFJ4/wVc+zs1uO9Yh3zqZHufHLke0ZDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zX1Grpyh4Kz7ZTt0CsMUHNqDNM5rIJLuDqFoQGBPhX8=;
	b=IgLbI/z1O7aAYvDUhGWAtINdCimvk2WyiLL9cM/GjNZViCI5OJV4AUNOxRE8U1rijyJ3
	 Y9fBDcTMupnTRJI6QOGwrAcsAbdvNFx7BJRLQsfYaEBG+ja68yN8LVMtrZKNaSbZDqG8I
	 hzBjP5/8fxxPG6jdvwsLNsriHewdNARMGiCl1+hxKL8Ai5txuwqCRudKie4iecIewBWK4
	 dB3H2iPZMdgT2VU0mK5D1yipBOes7RIniFZiSyLEVFLAlKNxRjAjiny+FsviHpkNwEceg
	 AuhxwDGmkxb0Dvz2axOK0mZ9zYy1wA0Jemdlm0I+cscGBeSlBZdpgcTu8TBIJSPlYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrQSaJDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDAB606A31D;
	Wed,  9 Dec 2026 16:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrQSaJDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B2931F00936;
	Wed,  9 Dec 2026 16:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835100;
	bh=zX1Grpyh4Kz7ZTt0CsMUHNqDNM5rIJLuDqFoQGBPhX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UrQSaJDVEcTCnyOw8G7ul7I0oA1vaTOP+mmGBJpceP8upitA/G4bTee+kAdjb7Ayg
	 bqh7Vpp7gqauv3voYbga5LXHaPXjSVnG5Od4j4ipPgAZn/YwDBk06AatbxUoJ4jH+N
	 61vx04YtCKmmxhtb78+C5YIL5OfjIG3F0McKho0tNmds2uigddOKbt+Dw3cnkR5EA3
	 UzCsfpycDdcEBU8gF5+u3+xXVlLDez9UAgVPU4H8pDSbRX8XnpUWxfBc9lZm5tidYi
	 atPV0OeZH8zDoCup0eLbDm7yCVqA5mbrnj2VoCakYNlK7BaDtp2Cm9LQB6fMAMj/nB
	 PbfpjfR72RdIg==
Message-ID: <sashiko-outbox-259194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] uaccess: Fail user nofault helpers quietly when
 current->mm is NULL
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Jim
 Mattson" <jmattson@google.com>, "Jens Axboe" <axboe@kernel.dk>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>, "David
 Laight" <david.laight.linux@gmail.com>, "David Hildenbrand" <david@kernel.org>, "Chris
 Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh
 Nguyen" <dinguyen@kernel.org>, "Simon Schuster" <schuster.simon@siemens-energy.com>, "David
 Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "KP
 Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
In-Reply-To: <20261209163830.476066-7-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-7-jthoughton@google.com>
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
Date: Wed, 09 Dec 2026 16:51:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing Fixes trailers for lazy-TLB and RISC-V Supm NULL mm
  bugs
--

commit fa7ff4223ca7a6ec1a07e5858dd3a9dcb1700b5a
Author: James Houghton <jthoughton@google.com>

> uaccess: Fail user nofault helpers quietly when current->mm is NULL
>
> The user nofault helpers (copy_{from,to}_user_nofault(),
> strncpy_from_user_nofault() and strnlen_user_nofault()) are meant to be
> callable from any context, e.g. from BPF programs, probes, trace event
> filters or perf, which may run on behalf of a kernel thread or of a task
> that has already gone through exit_mm(). In such a context, there is no
> user memory to access, and the right answer is simply to fail.
>
> The next patches make the uaccess helpers they use refuse, and warn
> about, any user access from a task without an mm. Without this patch,
> e.g. bpf_probe_read_user_str() from a BPF program attached to a
> function called by a kernel thread would trip the new warning in
> strncpy_from_user().
>
> Check for a NULL current->mm up front in these helpers, and fail without
> warning and without attempting the access. Doing it here, rather than in
> each caller that may run in any context, keeps the rule simple: the
> nofault helpers are safe to call from any context.
>
> On x86, copy_from_user_nofault() was already refusing such accesses, as
> nmi_uaccess_okay() returns false when current->mm is not the loaded mm.
>
> Some callers only use the nofault helpers because they can't take page
> faults, and always run with an mm, so a NULL mm there would be a bug
> that this now hides instead of warning about. They still can't access
> another task's memory, and none of them can see a NULL mm in practice:
>
>  - btrfs's tree search ioctl, and vread_iter() through
>    copy_page_to_iter_nofault(), run in process context.
>  - KVM's steal time update already returns early when current->mm is
>    not the VM's mm.
>  - riscv's and powerpc's dumping of user instructions on faults, and the
>    Freescale PCI machine check handler, only access user memory when
>    the faulting context is in user mode.
>  - The architectures' perf_callchain_user(), e.g. powerpc's, which is
>    only called by get_perf_callchain(), and only for a user task with
>    an mm.
>
> Signed-off-by: James Houghton <jthoughton@google.com>

[Severity: Low]
Even without the follow-up patches, this fixes pre-existing bugs when
current->mm is NULL: lazy-TLB accesses to another process's memory, and
a NULL pointer dereference in __untagged_addr_remote() on RISC-V with
CONFIG_RISCV_ISA_SUPM via untagged_addr().

Should this include Fixes tags for the commits that introduced these
helpers?

  Fixes: 3d7081822f7f ("uaccess: Add non-pagefault user-space read function=
s")
  Fixes: 1d1585ca0f48 ("uaccess: Add non-pagefault user-space write functio=
n")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209163830.4760=
66-1-jthoughton@google.com?part=3D6
