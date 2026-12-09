Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838328;
	b=nFvVT18CO93IdsJuyKdlc2EmxgFOp2staBAVIV+M1/LVe3/yRXFL26rKbCRtv3C9Vvg0
	 7cFaZ+KY8rOcEkly2MRptBP9SmdsEcxAXLqHmrgz3F+ywNGJQUGf2qic5bx1z8kynR1TZ
	 A94X7ikBEo7H21NK/DDM3NeQZHADLGLyhc2aTT78FfVVONw1N6PImcj6MwVpiWsnjsfek
	 zXL+RANDQN5HzrrCPptPdcpgFcRaA+G8+eKyPuARTpTnYPzI7+PG1EMRix7Q24zei8kBV
	 kGO6dabqa8psJnqkcOYBiHHGqFBhWCXQC0wdeLYBn74Ej+jSqhdVkc5h5w4OKSMBhow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
	b=YbBWI4GaYa5xKYL9JtwdbuHl2r4ggcFqX+CNphHjjSlGI1peQnQDEENIJYgUHqfyMNAa
	 51avcXriv+6/k9tvA9S+tZV0S11NmSoBkLilPbLT4aUNd/ocDJE2ppYCmzyVWKIZDHZmf
	 yKqTVJMY2QVs7F6XYGB890Xsd5mghHILufCw9rvWauwnl/8q4RdbzVRL5mzv1/dCgkwht
	 SV+qzMeRL5rlwYt8+qlQu/UNksulcLD9+vLF9jmJelHjTZD2XQFV9NM48AMNPLnzUfUOi
	 7dtn1cVyU/0MLaecaBD346V/LjSYefIBRukaf0nR9Tigz32Ty2T3HfXuZ1nXpGxz3Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DgLu3uvx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699EC606A329
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699EC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DgLu3uvx
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552751333so184934466b.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:45:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838327; cv=none;
        d=google.com; s=arc-20260327;
        b=FFq6spd8aev2iWea4KTChZ7cM6bfiqQWNMWvq4SvWlssemfpk6QLCd6RAh10qMcMP5
         OfT5OIRDOe63T6B3G+YYYL4hmZ8MMKSSTnjy/ZlyqtyUhrfrN29DtomtLjT/m+Jh52nu
         8/WhhRGlZJXL7adGTRjF72a+iMyvdbTxqpDX5KwTBCukrGGgx/B49/bPQaND77Xt3GkF
         TfMXSg//xQtHAeI7/SEOBoyxwHhu2Ce0P/l2lSGpb19DaW2SZ6xW+r6FPxYoy7c2wNF/
         32RvC7VmNcUdYitCzXikwduAeZAUAGxfyzox3UkjkeO/pLsxeKC1HmGykEB9g/YqYosU
         uspQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        fh=8g6pav6FOslv3zJvrlqo0+66UxbpHn49YmJixehveoY=;
        b=J3v031vUWS/G5iGRFKrI1DCoFzd6Qgulv4lqBRrZwlTGwHmUCtGpXQYxD/6dQqTfzL
         sJMyvmfMzHrMJOWCZwi434v12OeEhQ/sxkusRHvG/S8t53IJGCnCoUEsCfgq4JesIjkv
         GzbY2Dm7qI6ikaz7fbUldRPvxMJ4JpP0KnxOS/G2xkXh4eZyRO4JuWmjfNERKdnUEv83
         K4LG+WnPA7U1N9k1tGHB3+Fkxv1cb8NbZLknalz3qeviqAZz42dbI3NMrFEiG/VY2HTz
         9Zd9Vt0CQN6VeshAPSs093itnb7l9/aZ0hI2UrsYV4hGdKm5xDFzPkH8nT0EdelQRXMy
         YyRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838327; x=1797443127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=DgLu3uvx/zY5tswmc335rR69zzkqCpza3RJHg+2ZeRgI6eN34SYz/OewBB+DwrKyvU
         PONQpu7zb2VcoP+oRITN57OyvLopQl5O6xAA6x4jzPA2mwgiVHGZKc5EsYgc4cR/RQ70
         hoOgUT2Aq2h98bhf8dyaWn/PgkLRa+TBxEaUJevxEEgW8/HAyRvKzEIblAchSTX7M4CP
         KFJFAhJu1lZi32T2jtIFmfH6z7Dip9sR1fM7WWchAHG3iTOaWmpsly9UVQ8i7kPH1LGp
         yGYr2z2uf06llufZT5qNJDNQLlO5+kIguyXNL/JAxHnx7qgBE2dLskPAZEIgciBRwEXk
         H3KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838327; x=1797443127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=kei9SjRJHab+IjmXx1UhdW1GbLzeSLyAFougtU02kmF2sekqyZOBWqHTGMDTfjNgV3
         RcgAK0iEIB8tWFKgww4dMedP9I7j2STQKgNzcopqrG/Z4YS4Ili2QLj9YRZ/Psyi1Xr5
         Z1ovrKk+J1ungh1u9yywrD6jSsgqsUpJmhU2+12r7dHdfkVCKvrZcYCvgeLyUfdUN7s/
         l6xGb/qTStzCY4hpqg4MFJd05x5//aJb1WYXCl6LXKlI1sPb6CyAtxV2G08VmuvBc3JQ
         iYqYMpjJuVLWtTplphIBvYG2YttNgqyK15kjN0MTLvzZcuee0zjMuS/UoDKd8TvRJdX+
         VCPA==
X-Forwarded-Encrypted: i=1; AL+hErHYsC6WqWwhBs0jrP1Nq5BnqJvRzNXrjyY+6xNFobbv5Q1YX9of2AplCYJQ55sC9yMz5E1LMBiXRiDcQ5a2SXJQI6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHizxue7UOqyuv9hMueQ2Sgkk1eYnZrOQ+b+C63+fRxdSEnZVey
	SpV1RresfVLQBtXGwvANuBxFf4PeH/8LTvmYuy1qFXQixWyKwpeQ1Ud1eZK95bA46JChNeMQk1i
	vY+zjFY7pYw+iIKoGGI6tBZrF8qwDnER7HTAY/kZt
X-Gm-Gg: AZFdTZd6moxHtkcdl/hfPPveM1Wiaj+jmM/WQ4by25iqKTAUU3yC5kv2gYPw78rvF2W
	9n6akFzVIxlnVMwMzoul1al9Kuc469tAmzbQOm6oo9HmKuba8PuxV9P01E0LGxHGpOfwE0EgBni
	USJ4keDjPIBCsEcp1JPzpsfBjV84KwX4wP+ECGed0Fp6+68oy+5ion4jST6A7MYT+PD4FX610yf
	QH+xS0s+JNZ3JlyCxYnhmUSxKtfPo4uQI47P0vDdn1oRKtu5vvWJMydIczVoRW0Vp8lzME5xpRg
	2lHcgnf4gxYrt8Yh6pcN0DTLXtSF3HAu+ZOxoKyL/q+7vOh2hieMllFJ8Ch+LHG+KwpbEVEKnvI
	7n91XBI9yGe06l0mVC2wKGy9d0SidMZ9DzcyocZNkNXLmHDo72fGgZLqQYGzNvCFJAlw7FzjBZC
	yo47t+5HI71X35XQ7kd54o5to7if0ARN4wiF86eyHdeBln5AVMIqw4i7jpxmFl4iB1IxcfyOfQ0
	C1IVcAXoNJCMty4SBh/13liTuMRtEnY8Q==
X-Received: by 2002:a17:907:eb06:b0:c55:8f9e:ad18 with SMTP id
 a640c23a62f3a-c55965bbc23mr187453266b.30.1796838326415; Wed, 09 Dec 2026
 09:45:26 -0800 (PST)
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
 <20261209163830.476066-9-jthoughton@google.com> <sashiko-outbox-259200@kernel.org>
In-Reply-To: <sashiko-outbox-259200@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:44:49 -0500
X-Gm-Features: Aa3M54osf88nE0Xx-jlRmz2nZRSHosyDyhZ2PmU4mD82WaMsspTVdgxFVNFbaSY
Message-ID: <CADrL8HU2XkchWg3dVFi+H4AyZhQ7FVGA9nUKc4nbJ4xf4eV=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses
 without an mm
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:54=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] uaccess: missing uaccess_without_mm() in iov_iter csum user copy
>   helpers
> --
>
> commit 8fcfcc51ba3a57d7c9ce7ad32ca5fdb886abcd66
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn on more user accesses without an mm
>
> This commit adds uaccess_without_mm() checks to strnlen_user(),
> check_zeroed_user(), and four iov_iter user copy helpers in lib/iov_iter.=
c
> so they warn and fail when current->mm is NULL.
>
> > diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> > index 61055cce3f421..1738abf9a6131 100644
> > --- a/lib/iov_iter.c
> > +++ b/lib/iov_iter.c
> > @@ -204,6 +204,8 @@ static __always_inline
> >  size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
> >                           size_t len, void *from, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       if (access_ok(iter_to, len)) {
> >               from +=3D progress;
> >               instrument_copy_to_user(iter_to, from, len);
> > @@ -277,6 +279,8 @@ static __always_inline
> >  size_t copy_from_user_iter_nocache(void __user *iter_from, size_t prog=
ress,
> >                                  size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_inatomic_nontemporal(to + progress, iter_fr=
om, len);
> >  }
> >
> > @@ -296,6 +300,8 @@ static __always_inline
> >  size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t p=
rogress,
> >                                     size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_flushcache(to + progress, iter_from, len);
> >  }
> >
> > @@ -451,6 +457,8 @@ static __always_inline
> >  size_t zero_to_user_iter(void __user *iter_to, size_t progress,
> >                        size_t len, void *priv, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return clear_user(iter_to, len);
> >  }
> >
>
> [Severity: Low]
> Should copy_to_user_iter_csum() in net/core/datagram.c and
> copy_from_user_iter_csum() in net/core/skbuff.c also check
> uaccess_without_mm()?

Yeah probably, but I'd prefer not to change net code unless I really
have to. I'll leave these untouched unless I get feedback otherwise.
