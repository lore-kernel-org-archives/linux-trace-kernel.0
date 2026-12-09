Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843001;
	b=kGvQ0e30NkN4sJB7TKsJvb2+O0Z9J2YQu9KhaiVSo7tFUJ80FQ/aYvcNYFopG/pT/tFD
	 tauymGdq8Up1NVhBEbnz/4aCNX9qfAV1h+5koouAP1DlywloA2qwIowq5rggXbwwp0RJX
	 lLojqpLblquoToWWRDctcsbcQZdcXP76RYrTUAB18JFHbVyioi1n7fN08sGvgPalFuTeK
	 BlBpGXpW7Bl1vk8EGiyoeaYZczsOQ4x0G+80QrlPi0F8EOj7//bC0FoVzwqHlRz3dipEL
	 BtPO+bEtldPjDdqzquu2IZ9Bx7aknhrD1rYPkt1sb7Wy6GBQQqnO/2hU3haLM0nWMGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=WcjanqFMnUbzUclwVEKTuqavYWxKVLwD8Xk46rRmViAWgLAaiEalzenLSLOuQexTsrfg
	 swfi/hv4l/eJAHxcRiUpBFtD+cqzYb9Lm2m7rZhiV9050Mx8BjefNA2hdQgD2bD5zkiJ3
	 z6vpAUbVE14lzofXjtzmkTThkBhlEICK4Y7UY0woyNEhxIZV/Z/Ej4Yiv1y7vkfMecgR1
	 VYqbKqD2rpSx9oAe9LpBjnpa2IoZGQ+0yDs/pIIH7OmaW4gzAYhVr6Ll7o59ONBRKed4p
	 mDZenpcEOR2nrlGI7ap3cYUmVHaqSnOC+9pr0itCaxcnHllL8CyleuYvqFwBOcMY+nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548DD606A68F
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548DD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a192844so181409966b.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=dMQCDOh7J69wglvOTvKnuxwP/SYAJuIPPzLPy7T9M4x8sFnKbu9VEdbpB8kxzzYSt5
         xFTHc0vTwIUGSOoHtq5u6TvzkXL9Ms3csfSOysRblRc0OXOOU+JCIEavRXRlGQVPH3FT
         OVkpIOU26uzRYnGYbjNOJa48q9fLvUZw0XBCGJeq5p86vTJS7iFjDcevtdoFZfcXSgld
         5QE7189rioYjCItH37oFvvjFQjvaLKeAcHCaqboAicmeVVJR4I6ezSyNynQIvi3k7w4a
         DZu3S94YxYwC0hALjAE8nrtDX27Ih1fds+YCYG+VYHYzEcj+9YBX8ViBTQlKyJyhV2OD
         Px4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=gaS//6V0HAEwgNrptJY0jCphWH9JhxaPdSZQnmVh9NQ=;
        b=cXAClGnW22rHX42MXhv2iISHBOuYkKgaeehP5O/XPo7ULfC8fWYTOwWeWKHosS+qBU
         K0Sy/SWYGsFRiIjKyXQiD76TJpSyjVmFL3Hl4FxpJsvSmwwoggsE4lMzFubBG9TamePF
         yR/31xz5ZofxHfOgHYtO0Ff+CDZ9vo3aZv8POQV7ALI9KwOIFoSwFsOu8Ft0VuMEZRsL
         rgg1Mys33zItW+q81qhpWCt/G11AMcYJ6Hy4sFPwPBEvd3QDrhfQFavZHMrkcesnOEol
         MTIiEqRDU23qsMnIKyJkeEVi6caCbndo6VJt2UiP9dHqtB8leCYKGuROnqhU0Lz6UPfb
         8v8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=qCFN6LAvWhyqP7NUt+qHZqVKnYeik0iJ1/o+B/pKrPT+wAqI1cHgnzYCrIWSKpgWBU
         gK8tRDZrZrQ2HPKAInsuNszUMccjD1qnOa5F25p6NWJsQMDzN9yUS2NoaeCmtWBgsPew
         l+g/k8Q9Q7jbvj5D6kccsVlwdoAH3w0XsG6DlZEyCrNqVxg/wA40hlzwAP3aBFi/leap
         +GfVufU2utjQb6hkO51+pk4+W/7d1LqGSvOJLzsyFQ2zoxAMxzguhsFRueCcAuTD6+BP
         N9plrxrYpkGHFO9IJuUopOIQjsbJpOeeBf+C/0ABtAoAvx4d5IH0qriYHDZjTTNhYq27
         mjtg==
X-Forwarded-Encrypted: i=1; AL+hErEOxNbGp9JFCTjALal7AaaKXXmGqpIMaBRzk4JvEtbfsuV7/i2I2xILso2LEYYOy4oqpocG3+cvY5/dkMi6Crn9ZaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzxjYA3tAcVm8XAxt513PotVrv030cgcdTkzRKZZgX/+FyrTxd
	aUINt29rRKDkvoHHgPK31MyJftckQ6HF6JCwUp8YV5iBAJWDlvixmhoxbk4twaWUX08eXdMfhbh
	1KO+C3mrKUsxz05wms51nYFS7/rwPUv0KUN2EKmfU
X-Gm-Gg: AZFdTZfA3Xw0XU9oDiU7nQT8ZLn2l4FfA3AtcS1lCnAMWakN/dH046Q09uKziH9MfZF
	gNz/jQNzXvFG2k+VJqdkrC9rjGZdYqokjneyPPKpowAJgmV7wyvS6pVA77SwVMm4nYZdBrHmEwZ
	0xS73qNMI2MGktvep1VC0t3jyku7dqRQ8+gRwioJUu3VdjAqd+Khzj+Vc5qUtf4aiYq2iPPIYzi
	Wo6vuQlUSSpVgX4By8+XtGjOQG00ffARzzmdlyBggPPYk+lxi6aCO3xZ9Y1x4Gic4lE6wOsUw8r
	NYh/sXyMlNPz9hoamRSUk46tz0Ne+F4tNw+GTf8gBYjqrhM/y4BwST4iXdxgATBxM7jAwPPApkv
	T+6trH9maJEFElIhgQuNYEFo0WXWybgtQWidvr4RYJlz2K7h/zdBL5cOSjbSEz4yGe40uYp/DL6
	GHZdSQCngKX3nxjY3kHJAoZQJShhkFiBKKw3ngoAO5NLTQUjM7KJacOGr/Xxw7/m5SxwToYYLCq
	dGyKDQ7OVw4GJsNaLkUe2rYJLDaj3BtDA==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.
