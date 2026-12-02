Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=R8MVs1wC0c9WyRHA2SvOz0z5k3KKpgOuhg9uByjcsjtYUJrizEjUGe1iZnPge7xV08en
	 0rTt4yg2/Ewae4pc6x6SppUCn4ETTReZiGKIkPJSkWodKr4Ws9I7q0HmrhmgOJUesYmkm
	 gwungQcfT7jZk57IvbpNDliIWm3NQqgwNzgKtmGmKhl9dlQGWMat8F4JwgdvZkEkDZd/u
	 c0CZX8KyzZeQCn3vmMviKoEsxqAALxzIuTSBhyA7FWPgoRCxR9+KoYuinluS16f5ReqXH
	 mYaX+Be3fkP9PS2abrXeizQ5rWCQjqViuBFUY3QdupsRs+Amh4hHmCpmN5NTWc3+sOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=Bsj1BZHB51T2oKNI6t4CsDGd/o758MEf7dU8/7ZxztfbeSeo8VgXoti5Re39QU0hsWAn
	 y9ES/D6W23mYxJMqXQRr4YxnmQBu+XC8T7MS+vRs7RvYd8qUQH9WUl+Dv6ruYoVmHqcAb
	 Z8W6H8X8U79m+ny7+z1DWHF+9cprgSPK7bjrpQzbkulBgnIfVhHsOUTyfTuSGU0FX+H5B
	 WhdvRZA57XQWr5aT6FdZcvfiCT1n6YhJ4IXGW/vqRydKOtmeThvbP/WbnKMSeDqgcrBaJ
	 PtxIYVTgCAzquKvKnannvTZQXrg/pLM4R32M5tF6DynvIGbheJdNkHadYiVs1qA1TaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCECC606A325
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCECC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d427836e9so1738761666b.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=Uc94l1ohaQidSMRj+wLFc95xlFyGGHz0crsY8GiIPt6ugZoB4AL0q/G59K0I5gc9tx
         59bgCd5jFB4Evd/yIPQh6VfVSdTRWDmdewkbL+YiKMZbzcHW5M58XjTXgwXE/HpyXY6V
         UwemcsMzHZIr56yYmcW71qCr80DWb0J0PloutZN7vi1/5fXJVKe4GE08u0Iiah/aTMEx
         E9GnJbLX77SdB5bnX++p/SGpw3EuUFROfvWZEsgilOIrLjyALpdGXlKWSuVKJxvc1I7B
         lqHyZm/iZU0wgItHlTx6JOrg3O1KkaVpKCGrfA8EFOHMlWUpm3rH0OpHyRIf3YlO6sg2
         Yzag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=UwNVVS1/apaOIBkiABero/jLD6UarClEP1T45ABYnZs=;
        b=G1fq5S7Edywps19HYH/ipjVKrbWGi1ME89+FDBUQz4BV6m0+mfFEZwHlLxJv6+Kjxr
         xm64TF9iMFIFy8pHsmSA6lbPZ4JMo++aflxWADhNf9bp4sXF7a71RAYQcEUEsOgWG4Zh
         5mtjpqC8DvQbdF8zEhQo/D2J4yG4n10nhK+jZt3sc+v9LzgJ4CUsC8hVtpP3gtiFwP3w
         BPOeCL3PlQvgktOiTYhp3rh1PSrfj/XPEmgLR42ny6QB0C09dpv6Ur71e/3psKVYTo0V
         eGlDQkoT+sG3+ag230qRDfP0O4ZOz1MRPbNK+VHshl9zKoDUUTZf0bI2MLWgZSn1sda1
         81Eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=FGOsiTz9nXf1Dln0u6T5TjY38tUtn5LiCNJVzkS2dzxDRkWhUpsPbg5d+X1mYM5Gd2
         3Q1EjV7yG7shjg6++8+kMhiPGX81XqxYjfXmxisp4S5A+E3lKaLATKfL0hCyN2nIjR2i
         7/7i+Xpi8spOYklsi5oI9owrplHQE3XMC/dHyKROiyectPR/FbIjZF8YITJUr7I6a/Tr
         vGSKO0lBiJTvIBYidtf2WPlDjBTZT2fw+SKZjTHP1tBaRjFyLE+woCR20jgmJEJ/tOvX
         RKkpXY0uhoMSd/qwMBDDL5A+QBZYV9RqmNDCqm1NnWyJhPJ+v8cO7JxKABUifGOgTZuF
         04yA==
X-Forwarded-Encrypted: i=1; AL+hErGRpZDNSei9m4uAanBv+plKzJMuw58/ZrHpk/fJkDXyJjxp75afd8d276lxaDZ0om6PXpULUBK8wi52BYipdyrZZUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z84QeF1n7l3faJmAMjwyB1Yv5wr0utiyGtCQ60wh4QWwfRIaCgC
	6pY65UpwVR/o2FLUO3JpqVViSdeCz/whpgR0bLUk6MceCY+rTNjIYpIywaelLEdrZqS+ksGXb3X
	FI/HyceuIEg0L6a0A8vC/ne1k4jt7qmGY8eRf6KY5
X-Gm-Gg: AZFdTZcOb6XQkO6z0KaJ22SqTqkFedqvAMo1iia3qFRm7SFJtcM83PrJQFzFNi9OZ3o
	lXIUvEhSGp49LUpasPCSij5QS0LXRnEVy4nafR9I0RHiw6HUPWxqeSt2/dIjBt1qX5Fc+eNKe4R
	vDLmdNLbfapI6LftPCh/N2xwixfbdnu5HrYDJyREGkpcwmLqVsGSBsruGz+znN62uwEdFarIQeL
	timFLX9+PSBZOLxo+Kmc+8JdyM8Wd3m2kcVKYvID8zfowpRHrwkWzXoXTK8I/ExaElADGGyyL4A
	DN9aUyaERrA0Mh8S0BebsBIjnvFIsuIQ00LRfvgR0aHvZl9LK8WIsBp1qMUDAR3ced+eP66YOQ6
	UQ9NFNzKg2sHhMd0eCqx7zHldzC5pYAjsyvbOKqkrJcoNyJj1/Wk+9Zbdoo57xFHBniA5Ghlgzy
	SXl5+bKG5rAdHyR0Akye/xK8fE82KFChH2ia99GRCmmHj2k+8mB+ZUcYgBOOYLvG9yU0of05/X/
	c5M9oCRAxHmq34TKOXy8ELpHvWxhA==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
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
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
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
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
