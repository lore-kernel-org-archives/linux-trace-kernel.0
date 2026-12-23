Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039999;
	b=xQjEIvH2NKTTU6cU7WUS0QjXFa6pxLWxx3slaM5Iu0qCR08zC17ScGSwmHb8DSqFCk6C
	 2by148H5urQR1oi8nUf8KocyYMvc1PnxGeiPEmFV9jh2xLxemA5nZi59JuM7Iv0fFRRdG
	 xCq+pP6qj4cEeNenOSdsO2qnHPMq6k/Nyvq0sTvcA9PIYk4geLiJvVpF00xHupQDoLP5q
	 zkojYGxPbYjILFW0hTiapvLj+o0WTAHOehtN7PLC7kUHx+fYANjLK9IGCS3NYOP+KQtNB
	 XWLLeiEguufhFf2qPXLYGgyvoXQLl2igkHJlDt90lncYmh588OLu0W7CLGwB4b2p+xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039999;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vwXqZsjKKYriX5kAWCNxXNDGXUQswZjTvw8VC3+Dgdo=;
	b=CKx9C2mElu2lYRshxyS/Na1n/BfqVOND0lwxyJlAjibJSLJclo1LDOg75FpEcXPt1LZw
	 xFKBCswsgNqtj7h4NnvYIlS1PFDUb/AlLAlM2bHjhNM7af2euV0os9uCIevuGaqgFgO1q
	 ubXCFUvYKbqWuf7TRLrEyJ/VdOqdnwUgrX5bQ9cv3+weMRFUx2pKxLXi1EjjemKFjNibO
	 Eqpkl0NflhrFlyAtaZ/XvXFFS75Z2npW6NEhZf3j8hDyPXEWM0SHOqAWoVuXvrjPre9D1
	 K4dPqqNiMZsY8SA/XUFMye0Nh/k8nEzi3Iu8VUxfb71i3NJA1Ld3uDv9ym0mtCdxthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHGXiC9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC4F606A31F;
	Wed, 23 Dec 2026 15:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHGXiC9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92D821F000D9;
	Wed, 23 Dec 2026 15:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039999;
	bh=vwXqZsjKKYriX5kAWCNxXNDGXUQswZjTvw8VC3+Dgdo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IHGXiC9XKpryM/7J2wYBtJjEilSvbFJdTPjpH6SPDSYysGYEsrvGICNRis8jEitTL
	 M+QmMS4NXuhVyBHEnLxJTWCEtCvmp2dA+N/Rwtn3snGRmJUy0DGnKWK3Q8dCBrAFhJ
	 T2SXQ/uVwlP00qkvA/v1gzhyCP1RYW5wV8o1qol+hOpdr029xI4YhicdTZAnua9yzT
	 n+p2DlD46NMy5lX5AYE8xOrOuy/WkIbnG2i2FQC6YSDJ1Xm/CxKOc1YgdyaROuTQ2z
	 yw7+AOYGvCpCYXfqyI1uYLnPlCdMv0RQ0jSVIInsM+kEwwT/Lx+ugF9VMojYDX35W8
	 a9rVhTVugf+4w==
Date: Wed, 23 Dec 2026 15:33:10 +0000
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
Message-ID: <ayvpoqhS0PES-hDM@gremlin>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
 <ayVQdeotgdsx7ZI9@gremlin>
 <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
 <ayV0ZGOfSrMpPRdE@gremlin>
 <ayV13vZnYfP-M4NO@gremlin>
 <8a28bfcb-8404-459b-8ccb-c145b13b754c@linux.dev>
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
In-Reply-To: <8a28bfcb-8404-459b-8ccb-c145b13b754c@linux.dev>

On Fri, Dec 18, 2026 at 10:51:21AM -0800, JP Kobryn (CrowdStrike) wrote:
> On 12/18/26 10:05 AM, Lorenzo Stoakes (ARM) wrote:
> > On Fri, Dec 18, 2026 at 06:01:09PM +0000, Lorenzo Stoakes (ARM) wrote:
> >> Hmm but we're talking about quite a big redesign in v3? It's last working day of
> >> -rc7 and you're talking about a respin right?
> >>
> >> You're also putting a bunch of work in the fork path too potentially here in
> >> dup_mmap().
> >>
> >> I don't want any of that merged until VMA maintainers have had a chance to
> >> review it, and Linus said to send early and not later.
> >>
> >> So can this wait until 7.6?
> >>
>
> v3 might not be the final revision anyway so I think that would be ok.
>
> >> I am also on holiday from, well now at least in theory :)
>
> Enjoy. I'm going to explore the SRCU approach in parallel and I'll just respond
> to this thread letting you and others know how it goes. I'll wait though for
> your input before a v3.
>
> >
> > I have no issue with you sending patches 1 + 2 separately for 7.5 obviously.
> >
>
> Let me go ahead and split those off.

Thanks for all and happy holidays :)

--
Cheers, Lorenzo
