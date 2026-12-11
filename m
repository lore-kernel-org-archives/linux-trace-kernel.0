Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003186;
	b=DFhzrjL8D/lLXmKuEtkvAyA2JJKCBJO4zWAL/cu7AlnKnFF/k4PVoPE4olJ+tjiEDKFv
	 rMuf7ctEHhDTYoffwdiYY/SPy6wlaLUN9pnCVQ+8eX2wi7uSz9KPyl4gwHVsgp/BhZ3c7
	 oY+PvJfgiEL6obdy9HcX8qXYmgm5PqtfOhRuIAza2f6l2LOYPzX64oARL/pTxUHB1jnCY
	 i2dRdV68O7Kz1Hclrjd6eP3GfB4rmoIQ8JfzkXfGNFjD2/bAag+lX7w4Y1frSEP/wYd8B
	 rQj1JgxIV4s4DM2yIi/MPIQjjz9vTF+62fO+OVHHqomYNp/f3km2fgFA9/KQacSBAkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=CEAjwDQ98EL1Kzw/1UF67brQxInWqO0wlcUGA1jU4M4T251o6VX/riKdKuojGzbQlv7f
	 ERXA/xxsC7hvFm7oAn634Qdbwbg2hwyFmF3ygT6Zd+ibMn7crbTeMKi+0QsQkXA4IN4u0
	 mUgyEj8umSbt8w1KP3OEAeeDIkvgeeUABJrr+1BwkpAj6PpYobtTE7p375LB4CEaOU4Gl
	 SAgcakIAPpCXTpdOYiTFhTmGcuHMzGf/U5tCgxsX5dSUfiOSYY4MJvbjZQ3rZB4WNRfaa
	 PgtM/R8bk6AmnI8qdzkZQ+BiQkvpwqeiOgKlPs/ITm8xIrd0hlrxFfVxKbigNVueEBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B89606A334
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B89606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c530a7692bcso154953366b.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=AZjEMKk24VBB9W3v5heZxSjYzfvYwcEnVV6MOJAk4Y4qT7bx/MY9bMk5+4tyVG97s3
         7a2yaO14UfqxD1j0itYvmMSNxRL7y78rezm9Z9YOZbQqcUTgx0Lv2Jf75myZjSxAZMDW
         sH41azjTfY2D6V8NzTjZOWF4AlnDjc1VgA3mVJv+FKCrl76kPOMgxedu9AA1d1OrBqn8
         xpb+MvE6UsJOb0BVBqF6O3mQUqEFDs2wlfZtJoEZl/9hVjgpW+N22yDwWq6l6mPqqBRm
         ONyaZ6/DGHpnRr3m8yX+g1ay7WfQEOXzDcJzOvpO8c+478dmJ6RrtGaqDlcpApZ5fwIr
         /Bsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=obzMAKkcFV4jecAXQf8rUTFXPq2cXjFyfqvo06xClL4=;
        b=QUmYKgLFdG5zDGPD4xNv/rbvK4qSVdSvSPjLsycBnx8SlKzwKCodhHpa07p38oa9FY
         lEz6P5M8CjEiPbmdiohOkjFTTXnU+cpxcKOWkcvvxmZ9i09jX5NNajiXyo67v3hI4eEF
         Dj5+dQOz4AyVQB41FYRQxyfKyS7b7irt+w1YKH6LBgAJCFKJHUYFOkbCDAOuAtM4O3/k
         IyGzqDSw3WFkqGBETNcUMvcXEpVf2JgUGd8uwnXKVQfFQESZYuhJhH6SvfP0jLQHIfMp
         wpIe7L6FDt9qH40PV/mlcbu5MtEPe7wDXU8dQB/xhAldABArwtiRjBnRNwh/s68Kr4i5
         /C8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=F1Blg80iZFR8pzuqWYTeyOja/RJafKBOt/ibgM6YLtZWOc02R247H6vKj5Fk9tzEtW
         CHTUVmTAcpMhB1XGdBPulmC+Qe9zJfZAKKd2sq3rVd35i84ZbqTVArIKpKUHUQuPYHo1
         r/zHNMNITXaZ/RX3im7f51v8L5V/e95Z/10vYykXLsHdNVzMOraBOPFU3wnlrIPY2GGo
         K4c0REyVy+Dg7DdEQfwqc5i+NUiZgauLZx/9kypA2dpSr/ZSZAjwp4MYPcC0m473GWzl
         /+F6FkgBC97eA1jETPRJ/340eTF0+tgKDz2q2tPg2GBhfx9OWZD2JzZ0A5WQvOqU4zxQ
         cbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=bqbUGhbPY1MwfUMN8m75qBi0gIMwXYPphZGrOIeaEKVVOLWF4d9x6QCX1PU9nk0BlO
         WHj0FUZli6Cyk7/7B6FNYJ8hceAYt8pMa18bbEjr2bLU/5XirhJa+OrHGDQU5Xmi1/sN
         pe7yC3SXuCWeMk+X9eIlNCteqyd9Nrjywurgcl8HHafjvS6s74KWRyMKHKUutzli2fU9
         R/wAD7mhBsGif3b/EzMHTns5zrD12AclkuTKO5p2sDA+JUOgQ9vSdOrs5v2NHviQgjnV
         HdpYDLufccXXiNgHcE+sEIK8nw9lPv6dzBevYWfHrBRwQQLdAyHbJxzLMq14xIpfp+Tv
         rb4w==
X-Forwarded-Encrypted: i=1; AL+hErF2jh3HEqMt87eIqPS0h7yWH/WRl2uKg+SkbTzVpLeOhqRentd+lSxDLOxGba1YSg2jSYoZr8cBeaUjrVmeWHfO1ls=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sOe/kjvAPuoaZphqbnBULJGIvAoytrGFDDKgBlI49LdjBPC4A
	0ROPOWU83YkRMDtjy9T9SRBSixyZQ2T2QOA+lLOvFcFPqPMOlmx/pQbBmpJDcvcu48m1oGq3BD7
	v0UGrIFWNs58Cg7HImfRG/gA/6qo+ECiqXfxVnIbD
X-Gm-Gg: AZFdTZeqF/GCakh9vGJCfiO2FCUxPucIfUhSa8m/yrlqFfzANYoVhyMlNRZiRRcD9Hk
	/o7RVMcpo0DGsJi9bWvmj4zAgT/5TErTMJ0YHTCJnDKQ03wA+3Sai0/daIQywbD8pb6Qt2lnqnf
	1/EDKI/4oXuV929+ERb6ao3mjpAMT69CMI4/idNZHThqFxVtBqOCixxTaH/gcnor5QafzfnrOUb
	93Tbv5LSi7uPDIZmLoCNmjZILp2pcYEe7kN7zVljHkcsuyYZ00vl9ChS/fSbfgIXGXbcEfDk7WH
	ZOMG3NPefjBO/XW7f4yGnDutdj3iXNeBNpg0FsruJZ5QVu/GEbxHao+uMTxpvlHQjg5eANQwGWD
	0bLjvblQiLTPFTsc6E7EI9JmZTanhoe3GL+e+W/OW00Z7OnnHz55WMaltW7qWyg4ijbnI2JzO3k
	SwzBvq3+XVhgsNVaPPtktPw4qY3XTNWVm0iV/YBU2Ec2K3qa3IT34ck3CFfQ4ZMzju8LFpcU7qY
	RfRheI1G9M1qrxSTrc9zkGTlKQYh9EUTL18iwHg8m5xV0BHTTUtNPZw
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James
