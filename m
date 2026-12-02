Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235286;
	b=GB709a6xM+tfNKvNj+Gqby7NPApRhO2fIStVy06ySWoQWe0SG753WFRVmrvn+iqqcW1P
	 M53KpswDtyJZva9OR3fKtpT8dd8Vst90npRgcgFaKC+iE4+78O2xVlTqSiWAZt0Y9QShe
	 dUspyjtVgbxGlYhgjADK/9F86dy63gDcaXvQxgjmtKuMqTctAGGvVeNWURAyqlPY8ZAL8
	 XjazeQtKMnHcouz6pQoViz1G5tviJtc6oG5fka2o5fc7r4ui7+jR9IESwIPn6a0pcBsAM
	 rsX1X2aW7i+kb1z7LIFudobYUcDrbnnMhwi+M6rXwsiwvRoWQkRXGvdVa6GCyJ1HJOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=fCsx4v9OaBHFaAO+Squ16sDLtrw2xEzKar5zcXIDH3uReHMhrTHApNGvz3YLhAovYXTX
	 2jAChsnzWibJ6Wk22SgYxiEQXf98q91fvZ7TAF/DP+HEwg32bY0zJRXqNNmq6KEs+mVZc
	 Vle/gZeT7DWCd4V5lSeQ8JmMO9fGyXN3XyCN0T8nhxAdQVgTQISZSYoGBkunUKHi2QwEZ
	 gWzbmvhzWQllmGoUBERZR61JVXIBq1Mr9N+LhWklj3LexGd+mrn/N9t/YD1vAbtBqzNlY
	 1IaVLI8CFXUB3U6wLDuqfGxj2QJgorCExZ0A4xZAxmCK1VrMKtzvANYHjOxrzWwsnPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DBA606A330
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DBA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2283467666b.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=qHhkOy5sixd4y8p9sa3z+M+0QbRxjN3zNyKFjyhkoOBsQxIMX0xLmywEa8i8v8SL4/
         HUVHvh9++5ssKeCsFwEyjTv9T+stqPaKxk4WcWx+UESSxelmGwW+TDUOX7X8SBzqIYb7
         rCAQerjMSt8X1ZoWfimt2/JvFZZgP2erc366YiyRjgpD6HyNazUykNzjXhYV0gCfpRCF
         WH1Ssiz04SBeQkQ59EnrRBHjNai3pSTSqwoQyYr3iWrEnKzGS/uZ3D3YWmxnYDN+5Nzv
         Bnm28qFgszXTHx5i+W2Pnd9pQqQ5KFS0N4+YTHQfGP7xRlUejgx10N5C+dRvf2HWppOo
         wvzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=aF/s47iQgIpk/FhSGq/6tfceleAWd31RAk2RyuZWJQA=;
        b=GA7d2r8/OyFkmEfXxEKyRZPYjFciAzYNqvLmOKZylcvmvY71eaU3UyUNUts2vyg2cZ
         5XzL6Y9vmPW30gj4b1M3o014LssBiCe0sWh2DQZUVxS5lJ45ZFdpBsVBpleXeIheSA+X
         u4sSyfyMghuUZyzF/RJLydg4tzTmWOQdTLFrKI8ZhNo6CAf74pzI6JHwaFpYHcVbQxe5
         3cMs+vxlTGmRwizf50yIJPdN4XmNQCggvtVOLajYWSJpc3bcczXi/4aRFSZpdwcgTili
         JRL9WP7bsiIhDNs/Z1JPtz+D6duFzN2ixjJ6uA0DtEn4SzGdob2wM42IJbGnOQxmsBIq
         PUAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=cdPlVnk4cjpuCv9m3lI+C3AFUYgAF8WjyLRSfAjjhrujoXd1zNM6NcFg586kKTWOiD
         nppbFmouR8YFk+IrJsgH4CeMHKpKHN6qGMD9N23qyuhGEigXevnh/Poxo6Kl0p+bMSCD
         NmYhwBZ6cJs0lJOiCviL2cvd0/+B5pHR5x2Wx69kUj2IKJZM2ugSqb5H38Ide1xDwQLo
         IpNbd10SRvch9w56nhB+9ZamJ6AqRmzSlOasSKsJ7g4UAm3Uy/CQxg9saOVeX1wDz5cK
         ENn2uDVR3EZxOPFA1HFeu7YRoma2RSQLjk7rp50d9Y1+WlzVldzlRgAOWSqi13SU6At8
         SXsw==
X-Forwarded-Encrypted: i=1; AL+hErHevrpIQ9ScPlDoSh0mvkv7qHfidp4QWm9UpIHOG2uEcfxbRMwmHMIAwHwttRZoP+ReyljCFOmpoC1Yv9fryxYLE4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oA2ACYs5n+V61df0HvjNzyvSE/MEYgGJgTUm1Ioq2/fkds2uN
	Yc7nQ3QFN9J+gKL41W1nMUSaCU1gnrRMHAyU+g8hXtoUohBER1JFYQAfM3Q33D9hvXnFCLtoBKZ
	bJB3no79TThNYSHl+2gJRwGBOYm6FDvEd3u7ydCgW
X-Gm-Gg: AZFdTZcU8tsgsHghbf6Q/3SQmJSsC+acglb4GTa+bExwOnOhGA7SJ2n0ZP0/IeG0ZgL
	ahrXmM2wLfJyOE0CIDeU8FPIDaTL+hyYcDLcYvLAyBViInAIGGKAsMGwE9ulwusev+yGxC8pN16
	ya8H5BWfkvTOJCeMvmWXP22Di+ub5wGBx+Hf2xDaCYFIyzbXZ+AZ1FuLqMFu89KIZUTsOuc3HyM
	tcFsjZRoVUXHDdFagU3zc15wTlXs/JxTk84c8ZLe+qDOLz2C1ytFZJFVywJMSTjU0RdLpM26Gfl
	Hb3thpE0IuBTb7/pKEDYuq40B6DpzoYqPvPK6X4+Moa1X2pGWN15qxrRnLRoDW7Cp8fusWIHSW8
	mMvPm3cQpkkE+22bRZgO159uJn7fiGH6MnRTRAV4GpacmRpJcMTUtM6RARAPPpzx/Jr2ONHbJ7d
	pzwaJsGZqLJEUVPSl2Xt29zMAuMOrAvh3H69SvZqUlIg4IPplYifsHdIG4KoSqR6P2AEHz39Kiu
	7VrBzfa
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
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
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!
