Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835939;
	b=svT6CgOun9AR+fIfb+On10AVSV8SaqNkOHezCdR37gGWRsYjtbE256pkF0Jd4xph7187
	 lvURj99f0xQy8ypO5CUplW+agGfOjwHIiakTTzqYrcglOAvvsknWxRYUWbAZQKtWUCKB7
	 8bqbuMz0Oz8B0SVmd2YwTHNUvrx3Dlvj9c805g+b+XlC3FOd7kcKd3vMBM8aIafgUTh6z
	 X9C44Dh711QZI5G5rcaSBUmHmFmUcoLurMg+M7LrDg2AR/HKZ+QOJOvfOFc6rHim0cu07
	 rxODijdGvNfQJ7MSEkcTk+tMW6FjFX9U3ZXEhdW7ptPSdpuOJxaGcPprrjLOBqffsFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vmh1DrN3qAiREkJjCVrtqlFQzkoUC8G4M20azSKJC0o=;
	b=d24QbQmxIoSxe6b/9iF/0nEugmyYezVDcEwFLUwRWXIVlBr2NcmGr9yCvep3+Lhw30Pt
	 wykzvB56vqHvJbLp+9ExwExbK61LFBuSwPOJiuwrmqAlzMJDu64SNkvu3sWVyooxA6sm/
	 dgNUyF8o6+2po+AQzcMpp9KNa/A5tWeireZcDaz/ew8jqqwlDnEz5xOMXk+3zJVe4TWAR
	 iEaxmwMTG81Zy+qRZuh7+RgqhUQLD1jqfRGePwWe5Xe+6xNoENy8EYBUTe4jtIqB1bOkF
	 yqPM3kWtIUaXFjHkQ6PZhh7aiMdbJvlg2UGqC+c7R/QQwx0+MN9qX/CXqMqZkCehCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2gZNUXS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7485B606A31D;
	Wed,  9 Dec 2026 17:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2gZNUXS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94CC01F00936;
	Wed,  9 Dec 2026 17:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835939;
	bh=Vmh1DrN3qAiREkJjCVrtqlFQzkoUC8G4M20azSKJC0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y2gZNUXSzKAMHoLOQGkyhT7+PdqgPOcyRBXnKPk0q6krK4MESdIJLeE+trFI1+ooI
	 KDNqlxSOVEjLJKgf2ZB8qUkP16PJrEj//1LmQNrYCKCWNszdrkjQi5pIkHjCv+giDd
	 ZgoaoFfL/mGqdzJuqIMKWqzgK6LEAO0nhnXgUTLZ0i6EARugIUPLMWjt3cQEN2NGJD
	 RtJce04YKEsQQ6REXkAcHwFBh8T4nmMleop4DIU/dQqC/FI74b8Dk5BsRUtdo6hF6l
	 aMAwNVJbYiRfiedeIZxL5O+7kGxqYFuUIQS02lRJCTB3GuCMtVnd2RjC0J2dMpVNJs
	 zHXfOwIynfLeQ==
Message-ID: <sashiko-outbox-259234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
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
In-Reply-To: <20261209163830.476066-10-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com>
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
Date: Wed, 09 Dec 2026 17:05:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] uaccess: uaccess_without_mm() calls empty exported helper under
  CONFIG_BUG=3Dn
- [Low] uaccess: uaccess_warn_without_mm() lacks noinline and can be
  re-inlined
--

commit b9e25d48705306c9b8e1e4c4d2f6844e35888624
Author: James Houghton <jthoughton@google.com>

uaccess: Move the NULL mm warning out of line

This commit moves the WARN_ON_ONCE() check in uaccess_without_mm() into
a new out-of-line __cold helper, uaccess_warn_without_mm(), exported from
lib/usercopy.c.

> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 067f919e47321..bb8f5a111b3f4 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -25,9 +25,15 @@
>   * that keeps user addresses belonging to a specific mm must check
>   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
>   */
> +void __cold uaccess_warn_without_mm(void);
> +
>  static __always_inline bool uaccess_without_mm(void)
>  {
> -	return WARN_ON_ONCE(!current->mm);
> +	if (likely(current->mm))
> +		return false;
> +	/* Warn out of line to keep inlined user copies small. */
> +	uaccess_warn_without_mm();
> +	return true;
>  }

[Severity: Low]
Does this regress code size on CONFIG_BUG=3Dn kernels by emitting calls to
an empty uaccess_warn_without_mm()?

Previously WARN_ON_ONCE(!current->mm) expanded to a plain condition check
with no call when CONFIG_BUG=3Dn.  Now every inlined user copy emits a call
to uaccess_warn_without_mm(), and lib/usercopy.c still compiles and
exports a no-op function and ksymtab entry.

Gating the call with IS_ENABLED(CONFIG_BUG), like copy_overflow() in
include/linux/ucopysize.h, and wrapping the definition and export under
CONFIG_BUG would avoid this.

> diff --git a/lib/usercopy.c b/lib/usercopy.c
> index 9146c729c47ac..3d547ecb74df0 100644
> --- a/lib/usercopy.c
> +++ b/lib/usercopy.c
> @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const voi=
d *from, unsigned long n)
>  EXPORT_SYMBOL(_copy_to_user);
>  #endif
> =20
> +void __cold uaccess_warn_without_mm(void)
> +{
> +	WARN_ON_ONCE(1);
> +}
> +EXPORT_SYMBOL(uaccess_warn_without_mm);

[Severity: Low]
Can the compiler still re-inline uaccess_warn_without_mm() since it is
only marked __cold and lacks noinline?

__cold does not forbid inlining (and expands to nothing on GCC when
CONFIG_FUNCTION_ALIGNMENT > 0 without -fmin-function-alignment), and
EXPORT_SYMBOL() does not prevent direct-call inlining.

Under CONFIG_LTO_CLANG on arm64 or loongarch, where WARN_ON_ONCE(1) folds
to a single inline asm plus ret, or for same-TU callers in lib/usercopy.c,
re-inlining would duplicate __bug_table entries and defeat the size
savings.

Adding noinline to uaccess_warn_without_mm() would guarantee it stays out
of line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209163830.4760=
66-1-jthoughton@google.com?part=3D9
