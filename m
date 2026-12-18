Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797560657;
	b=M82MqJHv+YDWWNxtRcPwZZzTpraT/HIphgaMVpLKGOMjnAoC3i1XNj2yV2OmStd/1sNG
	 2ly8ePjdmVEGBXfRHMfxSbvmSh15aDpDkNl82e/BguApSobYiwCGJh1MnR9qk0eH1/8MJ
	 0+0pqN2QZbShb8PSirTMMZ7RSl2v13DiR3ppfwwjAfT+FQxnh2wf+S18X0Ccqzc+phaEl
	 W5qiuYISArAIV3jgv0yHOnIIufPFhlagqRRAq7lbxMKraCUQnyUYeCiDT9gmfcIjq/THh
	 Nq6NTKC7JtqPyUOJawD4SUwE3mzfCTJeB2e649pirmSKfEY46h3TagQ94XUOmfMJQig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
	b=fA1Jw5fOKRyYQIdIpBH6up9g36qze/7BN2laLxCxI+prwU46VFTIkbXTzR2zgqFFtVt9
	 BBlDXolSzzgKeBvvWUvVCD3hhZJ68xDeBPXtFJxOT3z1FlKrFNZOSX4QlgN22Bmcq6G6m
	 XB98uiNU95HrcNHWvffMoOkn5OKpGdiwGmshz/Kq15sgp1SwslYC0S4TwbQ/2QWBzYPhS
	 3WAL7Xa/V0Frrtadocc83UGvTpRBmq9ErxjGihZOEv2jjnnkAIn0dUZkTCjeGOR7zxHD0
	 21uSTD8HPyNFBR1ainRNkMfclc7fBovfrnoHH42apfEQm8ciL3cmtveUY0+4DUu7BsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXJchxaR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C73060A2613
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C73060A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXJchxaR
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e785b41fso218988166b.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:24:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797560656; cv=none;
        d=google.com; s=arc-20260327;
        b=KbPH950gjJOFwwBMFwXlYrWu5rXoNFfDJgqbYvSUBKjtAf7WYdhVw/RT+qa+9FlyeV
         SCWYlYlSu9xZtc6aNZkiziSp2qjg5v04CVlP8SkxeCEqDFcjdWAqf/bgSoNpTMuZQYC3
         6yt79JEcLOvmIcw6m41+YUYmeHri03Em31hC+T0PHMamG8GO+PP6iA3Ez2dHFgryMYFO
         Bq3HSY0fsNs6wknOXmrBg95rFtDfCfWk1dh8cMQ+uv1H7B+IV/SRWv/C5cJdthxUf/f6
         V86VNWvxyD4lD81leoL2+Jz+9KRd/jFs0+AcVKQLED6HdNRBDa7eMnwI6+ymwUOu8IKn
         mZMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
        fh=EBvaEtMVKH6LWGVHi4UQWuQ2T/7f+mLvgmS6GjMpiPg=;
        b=r334SA/3TlHdqZn/TTEiO9BEm2atyC0pgG4iqxcenyC3Y/LEOFGeQlWhMzPsRMEqkJ
         EJePSglLY8b8SrBupX7AnLXw3lKDG3ZwMZgqqOxEsIsZwtzhuvX8denQL2AUG/XeSToU
         q9Kci6unfzh9GNEMnwaTtFDkwMwpGlxqvzV0uGWDUV+IaLlnN1JsHnQG/3cdhe3yTGwF
         47uHOZl/kEo7x2mQeDyURIunmosJCEzrH6Y0/HiVuhIzwI58zWCZ7K8uEjJqAK/O/iDI
         O4XPvYNrI2CYbx6r6k2nEqUv6Sk3ttA8iRHFTHA7Mi0+a5rVBkqERpnlEnKCYeQmWY5d
         aE5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560656; x=1798165456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
        b=vXJchxaRo8r0hCO62HL/u23AO7SDVlOQzJ2eiCtu4JLTSWFNOrtcX0fZnjCgjNDYaO
         lmQ2f2xx/tAnrJIvfsaFwXaH4EOPMW7NMHu9fAKs1opAfB5ySJz88tBJ6xRUFLDqEArD
         n1nXlSvMuVTDyz926HjJjxSqERrl3DfPPs2x8GVoxmso1QEmMCPj+uqt4HvSEBjoZaI7
         0IgFXlUMJAu/2IBMQ4rDXpeYmWw3aik2NsPG2FYBRd8DKHyO7+eawEitjyDkIoR5JWVp
         a2s90wMMcWX/XhbSpD+OQwbhf3fXgslSjPPfQrWlH0Ic+HtH9ypsQDB+dmQQ+5HbpmYh
         1YIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560656; x=1798165456;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+LjsziQGi74A4gpTWdo+9wS4mjarezIDqzoSyB9oknQ=;
        b=Vk67daw96HFOQ2x1Mps9XYPxNpCq72cf3xaFot3SBq/JxHyLFIq/nGTccWFtRsyr3u
         UsqCAaC6Vh2JhCMM/3P+XhP/yppHaPHAVq00ZuCEIHxmBjqwAN1NJYGfX/hMtjSsy03a
         Sf0GetcGeHVfv1KuQPGlNekvbQMVKtraZo3LcwzInnG4X/IrE1Ei5qfXkkxjm69Fmj+4
         +7xacmf6YUyMC1tmBtUaOZQi4vVln/rOEHsKq97PCRLeYbSFjcTF2hOBkKcKYlBc8q49
         Iji4QKy7ydICIpQbYCJEKsIdO4DXeFerP/xMRfV56/Usvaqu8cikUydFCOttzqhW3HFp
         1lVA==
X-Forwarded-Encrypted: i=1; AL+hErFyiPzKicNARjIMDmOSWki6q5SywiiEbJol7j5LrlYY/EeeFi6AnDJtmePiiLo1iibwqGYcgGtZnMbom6sE0mAmLJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNAYXo+HD4B6iK+PD16VuLo/E4tZLc8aUajcBip18lB230YNNk
	6shmTZU4j8rZRew9oB8Ejwfte3pIn/pJNJL2Cycd/o5Id58O16EWe1kPingWltJc292CoElJzBE
	CiByGQfMaBnoCGNCu3bL5sVM+oS+PZ+8=
X-Gm-Gg: AZFdTZdAmBLZZzPvkWMucasj47fviL9ElGFEzzrPRBrYPJ7YhYO4AcfG1YMaKnY8/W7
	/s7WaDCjF4gBN/pQkpDtLk2qRrLTxKHABMlBUJtWaASJIDKgcrJ5KszEPZ79IU1hoPZ3BB0sViF
	6o1VQpe3NqiL4kxOi5N5SAUrhQHiceYD6dQv8eLHvQHna+B9iK0h7Bhi21fQV+zZ2p7yg3Oym+n
	xe1OZL9t369xPIUDaQJSn9jF4cncf2DsoJLoEm/mbAGn2snPeB3V9KPDNFgz32Qz+C6JoWxqdNi
	T6KTCbHgZILGwOwlYsCN4we4UtXBRfC3Jfkq5lth93tDMapJzbjJd0n1F5E6FCgboGi3YjRY7La
	tS6sV0QD/49oJvWwwZU13N+W9XS8SK/QYJJusbPKpmEOU7kzS8GkpUymoZw==
X-Received: by 2002:a05:6938:e052:20b0:c56:a3dd:a412 with SMTP id
 a640c23a62f3a-c56a3dda5a7mr182557766b.29.1797560655499; Thu, 17 Dec 2026
 18:24:15 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com> <1d2b0181-f3a1-4799-bdf4-e6f22706b0c9@kernel.org>
In-Reply-To: <1d2b0181-f3a1-4799-bdf4-e6f22706b0c9@kernel.org>
From: zou cao <zoucaox@gmail.com>
Date: Fri, 18 Dec 2026 10:24:04 +0800
X-Gm-Features: Aa3M54oqKEd98N7XZ12yPHSzqwiwakDIDRR02uN9UEzcqPm2bLtbC6oXyYYHSuU
Message-ID: <CAMhuB339i5QhOybDh6NasBXz0b4MZAjsL_ecqw0dtKp-=Bh1cw@mail.gmail.com>
Subject: Re: [PATCH RFC 0/5] partial huge: early-reserved, lossless promotion
 to huge pmd
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, 
	Olice Zou <olicezou@tencent.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Apologies for not having done more rigorous environment testing beforehand.
The reason I sent this as an RFC =E2=80=94 rather than a patch for merging =
=E2=80=94
is precisely because the change is large. My intent was to start a
technical discussion. The core idea is that huge memory (THP) might
benefit from a "reserve early, allocate late" path, which I believe
could improve overall huge memory utilization. What I mainly want to
discuss here is the feasibility of this technical direction, not a
finished implementation.
As for my not being a long-time contributor to MM, I don't think that
should affect whether the idea itself gets considered. I don't care
about attribution =E2=80=94 the final commit doesn't need to carry my name.
What I do hope is that huge memory can get one more new direction to
explore.
Thanks.

David Hildenbrand (Arm) <david@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8817=E6=97=A5=E5=91=A8=E5=9B=9B 21:14=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/17/26 13:17, Olice Zou wrote:
> > This patchset implements early allocation of 2M huge pages with deferre=
d
> > promotion. It was motivated by vLLM workloads where large amounts of me=
mory
> > get pinned, leading to severe memory fragmentation and eventually OOM. =
To
> > address this problem, the following approach is taken:
> >
> > 1. Aggregate huge pages early, instead of waiting until the khugepaged
> >    conditions are met and then doing migration. When all 4K pages on th=
e
> >    machine are heavily consumed, khugepaged can no longer allocate 2M h=
uge
> >    pages.
> > 2. Promote to a 2M huge page losslessly, without sending TLB flush IPI
> >    broadcasts, while still guaranteeing TLB coherency across multiple C=
PUs.
> > 3. When the machine is short on huge pages, perform a huge split after
> >    memory shrink to reduce intra-page fragmentation.
> > 4. Compact multiple partial huge pages that are in a half-filled state =
to
> >    free up 2M huge pages (TODO).
> >
> > Real-world test results in production:
> > 1. The supply rate of 2M huge pages increased by 30%.
> > 2. Machine-wide memory fragmentation dropped by 50%.
> >
> > Core implementation:
> >
> >     write(0x200000, 0, 14)
> >            |
> >            V
> >       ------------
> >       | pmd none | ---> partial fault -> 1. allocate pmd with partial f=
lag
> >       ------------                       2. allocate huge folio
> >            |                             3. set pte0 with swap partial =
and
> >            V                                map folio index 0 page
> >       other fault
> >     -------------------------------------
> >     |pte0 swap| null | null | ... | null| <=3D  512 ptes
> >     -------------------------------------
> >                   |   page fault in index 2
> >                   V   folio_page()
> >     ------------------------------------
> >     |pte0 swap| null | pte | ... | null|  <=3D  partial folio fault map
> >     ------------------------------------
> >                   |   page fault in index 2
> >                   V   map the offset page by folio_page(folio, index);
> >     ------------------------------------
> >     |pte0|pte1|pte2||pte3| ... | pte511| <=3D  512 pages of huge folio =
mapped
> >     ------------------------------------
> >                   |
> >                   V  later it will be lazy transferred into a huge pmd
> >                 ----------
> >                 |huge pmd|
> >                 ----------
> >
> > Olice Zou (5):
> >   mm: thp: add PARTIAL_THP base operation and configuration
> >   mm:thp:partial: add partial large folio fault and partial huge pmd
> >     transfer
> >   mm:thp:partial: support transfer huge pmd
> >   mm: thp: partial: support deferr split partial huge
> >   mm: thp: partial: fixed some pte leaks of partial folio
> >
> > arch/x86/include/asm/pgalloc.h       |  18 +
> >  arch/x86/include/asm/pgtable.h       |  21 +
> >  arch/x86/include/asm/pgtable_types.h |   5 +
> >  include/linux/huge_mm.h              |  31 ++
> >  include/linux/page-flags.h           |  16 +
> >  include/linux/rmap.h                 |   8 +
> >  include/linux/swap.h                 |  10 +-
> >  include/linux/swapops.h              |  20 +
> >  include/trace/events/mmflags.h       |   9 +-
> >  mm/Kconfig                           |  17 +
> >  mm/huge_memory.c                     | 764 +++++++++++++++++++++++++++
> >  mm/madvise.c                         |  14 +
> >  mm/memory.c                          | 113 ++++
> >  mm/mremap.c                          |  11 +
> >  mm/rmap.c                            |  74 ++-
> >  15 files changed, 1127 insertions(+), 4 deletions(-)
>
> Hi,
>
> please explain to me why THP maintainers and reviewers should dedicate ev=
en a
> second in these busy times in looking a hacked up, way to big RFC impleme=
ntation
> from some random person that never contributed to MM before?
>
> Especially just before a well earned break?
>
> You are correct, it doesn't make any sense.
>
> So happy holidays and /me marks thread as read.
>
> --
> Cheers,
>
> David
