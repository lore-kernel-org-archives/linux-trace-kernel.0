Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229680;
	b=cBp1JGPsCkYJ/2RgXO3/1D543/+9b6KpFdLwea6jOVBtqVqWpExF6D2i6NtnLiqlapNo
	 UeVy1dK+vHPUjDrK42rlctc+xcH01nJp6tdrCXJiBVp66qokeL28g+/rekxSFSsJhfgc6
	 82sIqLxPd7KL8Ku+8A/dlZE/rMb3KJC2cqgTk54bw3rOyrZvC8Iv416R25D6+AXrPJ6oF
	 CbELsasWGI7O7o+Eq9k/Eb34CQR8S/JK5W+FqSrqUQnTvY8LvN26Z+qV+mbcreMGU+rP9
	 bTeYS2VNh4elIfRtJfHMeOZwiu0HiSFTvh3/TkeuI4ioKjtWRBFaHVWTQcEChBJnqng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=GwyF/Dctg+7nRfo51pz5CeK5GfIDQQvXT5QLCgP7Y1R3Q+ERquBTKwLzZGrMe4/ToYyR
	 t8RLVIsoAKJUqmpCvXVP0rPu6Tjn6ofkp5n0WvJn5+WflwcohxCE+zhIykdkCeGqRE5kR
	 VV44r97wdjYRa/6l96O8UjWLEWRr0wfDDHLzp+xYY0yOs36BSjefX3CBm4tod2ynaXN3v
	 wqv4E1WHIxRgBobQOwh0TQor407Woe1i0skfbcoIn0xrdj+1r+R/04Y61u9cuVqZKuypv
	 7BcGe1/t140g7JfrT4QxCWO1+zkZbDNs0lClGTA+59P1quRLIcyjXm12go9MV6lxUuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DBE606A32C
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DBE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a1623d0so1722246966b.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=Q63ExTZOi1KPYUnav0PGzdeZctnmRuUbijtw8ghLgEbWB5qVPqsYZpj+s72jyI3q8F
         +GMl4TDGZ5GjyX6H1Ok2WNWZQ7JziwzTYbvdma+XdiJbm9YRcKmfCKdWELxOUTQSx4o6
         zd/O3WW/BIhrJhFlAnqw6ZgvKl9Z1b3+sfZPI5bqli2sJGWTbUHaY9PTLMCsEktrGFoY
         kN81VsLIxCVBxrJsV/cRl2p0N6u6F5yKyOhAT9v/Vh+NInd0J0INdL0v6uVb2MDdq4qX
         qLADapX7fOACMgimaFv7kCP2hp346ecDKAcgV4c6aUh2VUqnTOieNH3NQtrfTPhlR2S4
         hs6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=a0lw/lxalglfsM8nzdtsO/LxZD6OB/iAwhk9eeRJrjc=;
        b=gBPBTQYbVv5hc+FT02YyBviaGVrHfj93eW+iFSoRQ7XW5/kuEj1d/N0SdOIUeozn5d
         x7gnZ3oyzYEWhCTgDGnM6537skp5xW0bNVJ43E3N8tEKXQi8xbXTnqjQjYHqd2ouU4vZ
         azmvpKyYwKMD7AA3hGVarBrsZPCXDHoECeF4tQD5YXHXK+9BR0cViDaWXYuExiORnp7Z
         HOm4RgEp4CIr8Z7wlxSI8ZWfAR4oJJ4J0nIzeg2vPSmR+kMuhbjNx7B7npknq6JB4Lzd
         atisOXK4tAMlwmSXSqU31Q2L73T6Em8wL51fy7aSpwZOjKJZ47QJQjVR9dfmwrmoTT97
         kUkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=EAsvyYmvbmua9J8TYFTc+G+5u6c0iceZNkA54lz3tIb7OyJgdBEvF1rhm3qWUC1L3R
         v7a3SL4i4d/dSgOrbh3K2HOvpVkrL6y/JFCsdrWAeoaEU7Q+ZUKPlAW/JMtvMOrg6M+r
         UFExY9ZGzcEvlz1N3EfmC/5Vp/E+fg6E0VTX3Qy1XHlYR5to+R2yxnclsHI1CzKBJY7u
         AD52Ne9ETKOCHlylcJFMwQcnOA0lVGx4RxK69Glsw16ZrjOtZBOv65guIDYoWTlQfoQf
         dm59fHK+/j+glh504XXhDdotSFLc4r3/MrTcq3GWMzRcHKAqPOJ7Zd5HhwkPfh86IVlU
         CKPA==
X-Forwarded-Encrypted: i=1; AL+hErEQQHGFQTAz54dZc4U6Y4PlajceTOwSpj31aRpL8rrrSq4N+dt50wlFL/y/QHLtDSBWAIQ2cr3RA8LM59UeLrkVdXQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nPAm89XFCFBLLhAAQcKTgdTIgODkaW3f1TfWZqri4FnK1k1Zo
	Wp9HZLEYDMOwy4l7AalDu7mW2c9HDiFwakJXOsvNh0AjvkwiUBXLyPsiuESYUox5EIHgPjwQ8se
	WSEczc9D4hyxdZoUPP4HFW5WR8jDtjyI6bjD8bmNr
X-Gm-Gg: AZFdTZdg+9PGG6UnLDjxOjkPwvds9v3SBQmGyekmXA7j3+edVXk+RSkxsYuNtE1uEi5
	fGuJbZdzD3ujUJPqJRpXd8U2cXEH6VUHOZKpp3jQk+tlLyH6e+r7L8LgupDenPInhhruJ3luZVD
	txlsZLl8hYl7uE1byaj1gy85GEC2Fm0/FudUYVlP2By3d+quEplG9pP3GNg9L03DbxXQ23qKxTY
	xJmByTPv+5bYvXw/ib/t+iYEfoU15+2s6/i7XMZkMDKxsvmcuLiJJIE5WtBzrqewiSGEpmGcgGE
	aVyXA1fl2ZcFI0AzXRel8lxCeZGJoUP6xzwE5tyQEYayr2pqFrPvt7xL76/GOXh1Lyju62xhm3z
	KAtJCwoPkanJT3cuaeovP3dHtmXgc0Sg6+pT/X+TBfKLldjuYsZwHL76sk+ZcIk2Q8ramfWAt4m
	eNu2WBYtHgNx8rtyNpVfaKyoJpdHK9opMBB2ZJBqHu+iOJZcYQSucSUgWMrLgZ/DWWe92foCgNM
	QkNOpkZ
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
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
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip
