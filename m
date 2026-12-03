Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315266;
	b=iHNw+qYnD5nNpb4FlIZ6X48VwkT4Vw2jxzCmeFfmT16HMwCeFi/0YEffSQ2DY7KKzgpn
	 JuUSQ8QgE4mCODL5TJgAJ6GVpldV+KRmeK0RuH4pDqqPIq9NDJVS0hiuvRmr2PqQanrI+
	 ncQE16qGpR3jwObT11C8t1Ec07B8GOS4vI8eucq2B43Kyt2rnYdkzpS1BJfOAMiTTVMLi
	 Pyns0GBFlZhSBALnKbWNV3eKshvUduFtz1t5aBrVgISSV+b9NSNCzSc2TrHro7PTyFC1u
	 EpZrrmPPlbT3GQtHvVRFFVVio+9b/+4NIsREZW9NBuqn4nt6BNO9J8xjkW3w5M9GNaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
	b=3Z4OmQZ3XhDO4TLSUsuxOTA2XVARD9IVvMM8adSjJmwZG0aX6ne7dumyoWE7hss7Yvqz
	 YOo+iRM2h6ngQUUC05s/AkVvDB7tVKXvF1U2cSluTuKX+YHA/p9gMg9OsGlRnGgAmdeMz
	 NKHcP6wPmspxXQPj1cMBLn2BwfYDsvTzEnDXPM5sknDdf7w7IBU9/bQqVBw16uw8PYSrL
	 ZUuoQd/5NVdqF6UwCGY1sLtSvgqt4RrU4OddB6AaZ+vIMmLNZm7jT8GtrFTCtwqFDD0Ml
	 NwH34ZUcLRYoJ4e8EW3ITzX+BIEk7e7CdY9gI4Ip7OYneEPvwCD03+082oKHOGKyH4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALFooOBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBB8606A335
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBB8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALFooOBV
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c525857cddcso5135166b.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315265; cv=none;
        d=google.com; s=arc-20260327;
        b=icfVfKBfIBTbe2jGKqQxlrK9J0gQ/Pdv8IpI30r4qITSQjp7w3I+JZilcJFMjM4yzh
         mm43lWtFSx1ln1CVBHqWFUCmy5riC2fAB0Of3XpeaRADDavzsM7T2gRD0wI/C7D7uUxB
         4fOT6PH+Qo1o60ASX3ZAd+OSGdNxqdbYwJ6R48l9NyQn0fOlTsn33SsvGhKNWbQpi5Pw
         PUJnPwloLJq/co98PZlYWmTNSXEB3NTehF/U+wAQB10hyNslJp6Rsx2HbQvAdQXTrjww
         r3LIWPU877iMaQaWv7pidhaZxJDIPDHXEgVF7OhV3oqMoRoWQfZxi34lvel2pCqIhver
         bK0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        fh=64RbbTvLDYe+mG2q5x9KNidzUOcNLe7izR+ujW/XThU=;
        b=bEHqZj6LBcHuVNZ0HuERpjiZp6rJ9xpehH8t+mABvf+AU5Z1QK0Fj+siArUeuionFX
         MtJt6XsCljkgxD/YTQFzS7i+huY9xXPUkG+DIPTI1oipuDRCgxUMaRYXeKL0KQuN+omr
         OEQWQAB70fPEmrpVhi+I0rKLg05d+l/XGK3f36+J8UEWOQFrOccriTiWh0dl1BGmJuyv
         OriZlQOtIMPbioSCfnDmqYxPGTnHZ/2M5OMS6Y5UNkWk1Uya687gA4M1GwVs8BjqAMmH
         6yn162fysr1RJAZNo1lbhiyZWgsrffzPVXwNm9bJsE7m9pYYXotEr/gKRSbo8WDPBIxL
         YFBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796315265; x=1796920065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=ALFooOBVP/Ot6LK9cIoK2rW/c29DtFbd6tZuzJyKCJKXKBGBo1PSrhzh/y/+ypONKf
         mFOZW22t5dOAHVQhk4ietTqVUQXWWEluNmkspRIdbt4AD2R1aSyNz6mLb3HXno34xJxe
         UfpPAiWfZ3sciLgJP//Bj+N2JJ8QsfHALwVEraYenNIS0ZGubsbXE4JI2uXePPufGOCf
         OFP8flq0ruIJp5PPq9r/i0QHxg7YycfGHKoAUj9gWE172RndIrGcUhnIgpx369ltIAlF
         tNsdgFMoZ1Hd03H7tx6iBEU4XvLT3Z/VMc2CYPR74+3pQi5EsW8/TVUF2p59lIrs+AA1
         K2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315265; x=1796920065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=wERIJ42m/lPoblvdSmHDvm/9SCEZFHqdRY1JY6PIw0teSwYYVmXvh4yLNWNwqjpDos
         FU5oxLjS2Gm85rbVHOKzMS8BFyYkuYV03XXPSwYr0IFDPNdnE5neEXCYnIOWPMc/Rg0S
         u9BeP0IupBf5gAMB6GdpgK/duIvhVEvTXqyshOb7VzuYIRZqjAvWwC9KpoWIbNnVbSMG
         C0yur29YwrKylz3UXqUMgdQKQRAFOl6T3dpqs1MrGKWuH46u9wgQOjaM84+mje8Kwp0u
         38ni+0SXo4mCahcd/bfqplKc2h/3KnyFLBPgW5N6UVAmZEXO4TUR6JtnLKfS5GB9AVB4
         9Evg==
X-Forwarded-Encrypted: i=1; AL+hErEVTs2Mo7LeXLicVZkqH+DQdn6yj7bzqPctsdXg45n9OUGUqC8TJQwVQuZwf0MeTYjPcttWOcKV/TZy+DVb5ugiiqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FvkgqsmKp12fJQLdh5Wev6uNU9p22/S46vpvpn/27kJeOWaKb
	C9CJ2/IUDXTV18XzF9YGpeQn1h2YEXolNW+jkPZ/nHYS9lyCwdIRKswFjlBEuzlYAlNYcY2+/ro
	KJxas+pwvDS4KcUqWa900LkF/R8dGqVMnTZel7O0m
X-Gm-Gg: AZFdTZcLpsT5CV0C7sr29js8UVRI0nxl7PO3+ldUvVfHh+4nFlypbogEOvs9vYLOZrb
	Mv2tHn9SpRUfT2HXwOHAzQJKpKVThdXau9DBrU8OZDsmMo64V0UEza6sqM1JmVe7MUNRjWTFiyg
	6C6uN2q1ZzzzCjMjh/jHzFbJIsBDy7fukipZOsnRSJaM5PuZ2+Vh3qaFSZys/ot1T5M0GB5ORRI
	z1mx1v3gZrB3Xxs0ViA5jS+c/EIe7J/4Uj2ZUqpvs2BfYgf4kfjRwuf28BPsFXBt0r0woU648eg
	iFIGFmjULCvH/xjuOxZG3z5VB3sgqytpduVlADy/QmRwVuV9rrstm8uLPJV20eNKToCb8FzB9rz
	qa3+b/VAzTt1SvfbDic2T/7w5e8zufe5Z7A4sCCdOPFG1CoVowil6a9VHRVQzjQSkjLxrkh1SW7
	Hwf7L4yCBvXUvHJvG2KgcmiWtDvUK0k4aMKJaxXdKtuvILrZhUeASMV773MAZEYxACgdSlW3c7g
	xWZwIjMmhU=
X-Received: by 2002:a17:907:1c9c:b0:c49:df95:fd0 with SMTP id
 a640c23a62f3a-c519ac70721mr2620749566b.48.1796315264219; Thu, 03 Dec 2026
 08:27:44 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-11-jthoughton@google.com> <sashiko-outbox-244732@kernel.org>
In-Reply-To: <sashiko-outbox-244732@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 11:27:07 -0500
X-Gm-Features: Aa3M54q5v25iyqE6HGG_Z5FXsu61Sks3hdjSG-mR1ZsGJbbu9E94uOG1_ZtVkVg
Message-ID: <CADrL8HVa6Xiae3+qgJ2qQ-m-JrEwY36RPzqiVMngtSpQjZxsDg@mail.gmail.com>
Subject: Re: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
 current->mm is NULL
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: arm_brbe: false WARN and broken filtering in
>   filter_branch_privilege()
> --
>
> commit c51cfe7734b475135fde7076d5f8a8f55775551a
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn in access_ok() when current->mm is NULL
>
> This commit adds uaccess_without_mm() and updates access_ok() (and x86's
> clear_user()) to warn and fail when current->mm is NULL.
>
> > diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/=
uaccess.h
> > index 9f5bd9c69c249..6ce7d0fe3bf9c 100644
> > --- a/arch/arm64/include/asm/uaccess.h
> > +++ b/arch/arm64/include/asm/uaccess.h
> > @@ -17,6 +17,7 @@
> >  #include <linux/bitops.h>
> >  #include <linux/kasan-checks.h>
> >  #include <linux/string.h>
> > +#include <linux/uaccess_mm.h>
> >
> >  #include <asm/asm-extable.h>
> >  #include <asm/cpufeature.h>
> > @@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr,=
 unsigned long size);
> >   */
> >  static inline int access_ok(const void __user *addr, unsigned long siz=
e)
> >  {
> > +     if (uaccess_without_mm())
> > +             return 0;
>
> [Severity: Medium]
> Does this cause a false WARN_ON_ONCE(!current->mm) and break branch
> privilege filtering in arm_brbe's filter_branch_privilege() when a PMU
> interrupt fires while current->mm is NULL?

This is right. I'll most likely go back to the v1 approach for this
series, so this won't be an issue. :)
