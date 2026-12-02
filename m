Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229835;
	b=KkUS4fJVZLLMiSihs1N9F4hmpUIrvQunyvN2fot40lSO1wnAeEhZF3RIaTo8ZcIWrsYN
	 8OubnSxIUNroFCNSxGvuupeXRZPcdkDItjakJWFzZGlaBvxSL/eS7C+qVEXSBOkCtRTY5
	 qNR4sHSN0eQf/5/mHMHjT0dIIpzRHwLOPSNhsYrChQnryPtMn2cvndZCLHmXn4REr/gVk
	 +Hs403CxmzL75SONI6fuont6qgjeqvXVzy1jHYr+f8MyXDVvYbWUUGvznYXzz+OgdfcKa
	 o174bWVyNBSOrQCKa4qEKeIAsU+08VK1OA91nNWGx0f6PiJhseWHc2pBQ86Vx9hdWMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=aBns5HK2DYJQcQYsnVLJf69PamxW3ifOacS3QkFDYX1XrHBD04lEF3PLBQEG8SR/mVeg
	 ZFpVQsNS/pY/pk3pmmTfKmSXnWDdKy398CbWk99QIGvw5roSgMQM9RpcaNoC/MI0+JorA
	 PqfBIUC1RoFb5oT+fFh3Rs0orlMQZ6hQESvT9lXeXmOL6ebJAPHughURyIVkIXOoU5Dkk
	 jf/QUp9QMYLYooYWq2+g1SgvzVuS34cIFfLGF7KBpLguxMfYKbUqO8w9vvhqUsD0dWWAj
	 4q1dYk0xyoUXWVN/yqte8p6WFDbrCkYLSSyUzyG1onzfbGBew10jhr0/lsGpJk1OBaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECDF606A32C
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AECDF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51d158acc6so911415866b.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=Z8XwwNld9UajrYvz3zF0jlywZQaph2f3jQ5uO+0jXWbmK1+kLivLUVKzH4R0HEjDJb
         KfXdko+TWcHyj0gaeEGbnG4rrFPoLTTjRbRGCouErj4xcBWGZVSJcckGN+jVAAniRhlV
         BA4w2/+uHHn44hJ2QzeZp31iD5mLfbyKFimF6R8qfeYFji11iLTEMDXHSa0Gvvxs2O37
         J4wmxFjJcwXjsiJO/Ya6m2gnvOSn7IhHMnGfT0kj6xV+yuq3Vf+IYdWQnfcsvEONnNG9
         uQA7XzRvtv2CPQu/woDj5T5pgqZpvxdpf8dY+W2SYdKl3RBUUg7rjZJxCnZsIqg2p1Aw
         DNuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=xCd27aKWS8rMxQ4q1GwOdbb7B92V4Ljo9U2kNrTfBBg=;
        b=RdFS7cWxmC/kz8kWu+ZjVE+egidCN7/ai9ptnKZ0OkI6q7gwFFrz5PlZ3iIZHErltu
         SfuHxtKAtpOUbc66dsciQ6DYMVxzF+igdyXbuK/vswLeTY7Lh6TEu7oSPC5fu5nKXQM/
         cgRSSHmgjcVjIjZjcjv5icuMb9ly64bTKmZW35MoVmccsuZsnkxJwo1BTSwqNaZHP2PB
         vzNkV7vHAnl1bJznb5MIul1HVYr1I0mpnZq9T/AcTEP2aTbA/pUKEJzav+IJeEUAKYCS
         duOqM++hBP/uoxG/SkZyw5tous2qqQNlyrD38boDwHgQ+CHYqTFZPY3jd3xfl1EsQ0LU
         dVbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=ka9Jr3AlU/3tnaibw1uzC+pRfxGBRkJmxhmUgnIHf3uj1eY1iXGBD3Ev8ajVtjzQ9D
         7kphnK5oMjsSekD3trTxawC8Esm57duHDHDXE9pfMreErU3gtxDD1/EiNKpM8Hd4X9HP
         yxz10ci4n2meK8T2XyFoaz8+77mGAtpaEaTro3xHoqzYgOpML/XSaBGKCulDM/yR4haL
         ZpmugUmA2aCxMg0xRr+LawcZLzwuWOgy8FYD1bOTL7DNMI99+QvlPWfmKoAbTzKPv90s
         xbyDQCPGWpXAkdJL/IDqyzM9HrVO6n1lJDuIKJej0mnSPJH2U7vc50IRc8OijGTFBLWp
         VPWQ==
X-Forwarded-Encrypted: i=1; AL+hErH1I3SORfNO5yfTWCQZgTKmZUP8Kclqu7Koc6+GWke25MonhNUIJt90YmKIf02rYuVe3rl2DkMybLfh9cER5gZV7bA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/SgaAXEJ6nexfTC5mGT3ZT6KPfsg7LkU4lFeKkRwB1FmJ04UD
	Lh87XK1re+ciVgg/sxADH2PQZY898E10udH0sBXhVQAMKgOpAziRlr6Ce1iK7OUrttZ475cQZF8
	aelpoKbhmzbtoRek/dQYcsbT8nmPVGMm+ELJ6VG1X
X-Gm-Gg: AZFdTZfNX9oUHNqbU8R+77SUb4uxtazuej+Q4otrzYogf3h0rekFj5z/1IPRmpiw7/4
	tM8PXfYNNXcXKW5g16CyQwQYjOXMImyKwVghjzbCzPnrOhsVgZd+dy4Th/J44MrvkLxj39UpsMK
	AbA1TrGhZGlnNPKQ9osBqeq6eRXkG/1IfLW7SLWSllhNgxZ2rjDfd5wgyn8hsRoG61QBjs4EVx1
	o03eVY4V7TEAB01nt9iIcsEAHW0UvmhOCcHUe8Aett2CoObg9SNz3csiBdxbtBkNCDeIKp7VWG5
	HIdE2K/jJW6IpRpGSfjrHGSi2AXdxNgaqlvPAAQOe8e1x/RvDDs+z3aH1JJi9VH3lUUD+bp5NCi
	G2j3l71UFUYnBbYKDVL/HqRmX8r3ORwOezfbRBT1OG6Hk1RAkl+7tZH6SqtxDQgE5Yw+ocr5+4r
	uD4aMFGsthu9A1AGJ/OObGh3bcs3sZb9gPEdVnNRHVkeiFLZBhKLeUco5mpB8nvkmb5nAd8S6UR
	lMv+9sH
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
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
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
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
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
