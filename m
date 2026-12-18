Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607575;
	b=VqO2NVUu9W1uXjK3Owefpte/Wl5iEt8gX4/oUpCqrOMw4dhceR/KSZgAiZE+C4vWvFza
	 pj/9hAWSJS5apIUix8DN7dfqlieW09JrXuNmsjqWsudVzt4J81b/pZ1CgASrojLxSsUVM
	 OrqKXNP3CSzoC1LJo1fJuDtF0Q+dmB6N4O6JLPimKC3WmgMmNUUOj9R+wIk0GiXrKpgiO
	 9R0Bov3ihVOXXh8K2uaFFf3dZvfpxDZxs82ORjb8wrGFwn4Dm/QzKXjPozxduVzRb3XIX
	 So37PUge6CR1wQBG5OfAkHxASUTt0Tiv4ggYL4Tstivv5xkAOjZOV0MuZWb+UFW8gOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607575;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uSJAnjVfu+3yLqF3GlfxX/7lgJ/9njVH6c53w2qKD/0=;
	b=D8IpLDCj7Qp3KH1vYb78uAcaMfcVvlqmx7t7L8mfemIjDDvIDgK4J9WgS38JmMxlzY2P
	 J7MLOVSos8g3zo9sJWQWPPapPJIrBpOh67C2uw4ZYIfgGfD19gvztitXUc1j8xHPmg/e5
	 9HgIGqnyPEuwCwPSofKZGoUaj/XYNObPPQ/OtG68hFruyAXd575fmbDWJpwStHx544/ln
	 GE9Mw/5WS/5VMRrGjy4VCwXuDss0CJV+3o/dkFVPWg4Ka7yGQsaWI8Os6FTOvzCds4L2I
	 gSvlTVFOA2FG1WXAVlTDB3q1dE3+R7fiyGrTrDAs4JEocGjq++ZlZP9pX00RusEw1hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSMGbLoO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AB0606A692;
	Fri, 18 Dec 2026 15:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSMGbLoO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F071F000DB;
	Fri, 18 Dec 2026 15:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607575;
	bh=uSJAnjVfu+3yLqF3GlfxX/7lgJ/9njVH6c53w2qKD/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TSMGbLoOPgXMYZ2uPCNREkbF1UdSXdLYyRo0FkEU8SPL7JYUHgGFA5KLSmjfY9ZLe
	 cng0wF+LNTfb6n1Wtkcv75QHwkPMOl+CxXadKTVfNk5hatS7s24l40vperkOdGoh83
	 Q6xov2NWgBChSwTDnbFaprg11nqzEMW95bDbUUm0/mePMb/se1xpQ0CJgE+r51wE5K
	 e3s+T3hRmPAyxDHQNnh5ONe1EWkg6MGQBRh8bzf7mR+5+wqcvwk+sdLnsM3hOz8h2H
	 mXQsvyGJdcHcP9SCfr/zqz0s5vDWs1QNUS/gzS7dUN88V6E2acY+mSUX+UGQ2zaljn
	 k7u1MThwA1ZHQ==
Date: Fri, 18 Dec 2026 15:26:05 +0000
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
Message-ID: <ayVQdeotgdsx7ZI9@gremlin>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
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
In-Reply-To: <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>

On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> > On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> >> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> >> I can rebase onto another tree if preferred.
> >
> > Once you respin the patches 1-3 should probably go via tip tree.
> > Later selftest/bpf can be applied via bpf-next.
>
> Ack. Will do.

Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
forwards.

Thanks!

--
Cheers, Lorenzo
