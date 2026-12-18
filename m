Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617155;
	b=TghOfnzGTv6ZwPf7EsQS2UgD968O2AgAEgxPlBonewuz7YxdQWoJ2eqgNtCDZL116c5D
	 R5Af0XuJmLELGSITk8z7Lib1KIyyr5gDwOtChktXlPFYwyhz1nsHyXo3TXWLtIWqmaePU
	 WWuBBTztfZLRfEh5wkJCRzTxJk6ACEiPVyk1GZk5ybggyYvESTM8auRCfWpv1r17abEnY
	 2uavmj9ui7BO88HLE+fyC80cX1wd4jVe/c4MIgE0GmmEvQlYaPs1ysOPcIX2kIc0ydS3T
	 MLYaLJQwjP3nd35JWid1bSXr5YKN/JKqR69NQg+73v7cIejoMqmlRATWNP0nXRI+FVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617155;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JRRmA+qayS72PYuOy5lJBXUD54c7IxZJhwRpQKRqL9E=;
	b=WvsLfzLXB47CfOnq5ecYoZcy+dZtsGsz5k0ZVGIPnk+S7CqYhlZuNkIESr02ysqmtqRg
	 RhbGmtOG5v+KUGZnlsGSuEHdyIR6dZX3ASjASt1PioZ2pd2VX3i3BK1QOFR2SxgALEGiT
	 AtrBlUr4KAz+VLlLqtEwV3cSlPNmXUo2+KFb4hM81dkD02GjQ2FGrQ4lfOKXzk5sdG/Uc
	 d6rrFP8oZmSpX1yeB1qHLiGWKC7caQABnNabY9RETFyDhpS6cipZMNyzOb1P1g0q3CjmS
	 Cqdbsjcsm0EsiEAq/tzyjSO1J23yGt9GUM5X/i7Y5Xcr3zlTt0VbLrA1dZGhEc/80WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kASHfA57;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181D7606A32D;
	Fri, 18 Dec 2026 18:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kASHfA57
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C251F000D9;
	Fri, 18 Dec 2026 18:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617154;
	bh=JRRmA+qayS72PYuOy5lJBXUD54c7IxZJhwRpQKRqL9E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kASHfA57fnaTB7iU04kG9SCBSOcG/t1QBVXVCL+7GTa+T8VQjdewV53R2h4zY8HSn
	 NAT8iDzJQwtQ+597csFazboG/Su6z8xOceQ82G5u9DuiNqO54xYVY/TZjEHxdvPn6c
	 jpzU+3SzgrgR8g06MakZ+MGSAbg/gWnSHXkzCJ3rKadV7Y7TYUXmZcv1jZD3858sJA
	 S7vWBplg/CXPpjH8IoNKVGvEebOAIhp7qCcB7ivjsOsE6R2s8LN1d5cWfVZ5lOFczB
	 OWpyYBHpCVws8QFNPT8Si0uA9Du3/8mHL5NVZ5neZgRysxlfNBTEu4vugCGaaAq1eV
	 +iik9Y1okKxCg==
Date: Fri, 18 Dec 2026 18:05:44 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com, peterz@infradead.org, 
	jannh@google.com, eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org, 
	jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, 
	david@kernel.org, vbabka@kernel.org, hughd@google.com, kees@kernel.org, 
	mingo@redhat.com, tglx@kernel.org, x86@kernel.org, gourry@gourry.net, 
	martin.kelly@crowdstrike.com, andrey.grodzovsky@crowdstrike.com, 
	linux-open-source@crowdstrike.com, linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
Message-ID: <ayV13vZnYfP-M4NO@gremlin>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
 <ayVQdeotgdsx7ZI9@gremlin>
 <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
 <ayV0ZGOfSrMpPRdE@gremlin>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayV0ZGOfSrMpPRdE@gremlin>

On Fri, Dec 18, 2026 at 06:01:09PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Fri, Dec 18, 2026 at 09:54:06AM -0800, JP Kobryn (CrowdStrike) wrote:
> > On 12/18/26 7:26 AM, Lorenzo Stoakes (ARM) wrote:
> > > On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
> > >> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> > >>> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> > >>>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> > >>>> I can rebase onto another tree if preferred.
> > >>>
> > >>> Once you respin the patches 1-3 should probably go via tip tree.
> > >>> Later selftest/bpf can be applied via bpf-next.
> > >>
> > >> Ack. Will do.
> > >
> > > Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
> > > forwards.
> >
> > I would say 7.5 as long as timing permits. Also, once we agree on a solution
> > and it eventually lands I think it could be a backport candidate. Thoughts?
> > I realize I should've probably added a fixes tag.
> >
> > Take a look at the overall approach though and let me know if it's going
> > in the right direction. Aside from fixing the bot comments, the main change
> > is that fork() will no longer allocate fixups. I'm going to try and use
> > SRCU to keep unregistered uprobes needing fixup around until they get
> > resolved.
>
> Hmm but we're talking about quite a big redesign in v3? It's last working day of
> -rc7 and you're talking about a respin right?
>
> You're also putting a bunch of work in the fork path too potentially here in
> dup_mmap().
>
> I don't want any of that merged until VMA maintainers have had a chance to
> review it, and Linus said to send early and not later.
>
> So can this wait until 7.6?
>
> I am also on holiday from, well now at least in theory :)

I have no issue with you sending patches 1 + 2 separately for 7.5 obviously.

--
Cheers, Lorenzo
