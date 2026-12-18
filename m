Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616881;
	b=nkO3TErKGd/sdO/tSJaS1r7EwACsSy3dCwlg7OJxmdTfKjqKCfP9q9GYK+M5BS0zrGdC
	 GFdN9GGjNvig3XQSTdH5dmXiswpIArA2ju18//S8Zbln5Dn/8kNhsLMvIOMTD8E7W+bMP
	 BCkQVmd9txZV3FCbird7/GIadxQZgboPzOOjdwSuiePNoA0ujAiPbF7lCIbCfzBANzao2
	 GXiEaj6CHll8GqvFYyya9076686qlqU4pcozSv2I3nRYnq2tHuVDH1BMoVf+wshYT1De3
	 Ewm3WDc2bo50EUPrrAJaaH0vx6yp2PVz0+MaqLzCeRbNHzTQTVblFOtH1nlQUokZPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616881;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mP2kQRxLFs32LIB6BcJ1m5GBg36/wWV+mgreCWq44mk=;
	b=P8/0ObbNKEL4IyO8i2jo0lS+3kPtHdIkL4sv8awDXZTOjnKGn8POqNXtNzGV9S7JA0eY
	 /EZHaX7ylbnOjeEHhJTSTx+oDcRZ4vCPS1mDHjqmqHGkqCiYO61laMKpNJUV2Difpmp/z
	 HCjmMcDRVKoNFhJEH1HI540yo9rupfsNItc95s6OzG3KZMs4qmdjg0IfMsEUlQaelYanT
	 n+oaroNeEfnMlJw6PfESNYAAwMLAZ6m1iTOcog2vponUbnq5JhaHfyCBfK5Kbx9GVq2aU
	 IJDuOHh65nc4ZccEOLI5AQPa8qQi7Hj9ACJ/Pvh9Wt6t5sasCX4OeW2ON93prlwQ9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJ4JI0tj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6438C606A334;
	Fri, 18 Dec 2026 18:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJ4JI0tj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08DFD1F000D9;
	Fri, 18 Dec 2026 18:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616881;
	bh=mP2kQRxLFs32LIB6BcJ1m5GBg36/wWV+mgreCWq44mk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AJ4JI0tjgjgsNdwMmCzJLWwyyKJUN2SVpPwfMjfdr3L6uY08+WgyeyDE5/NSiIrLm
	 h1GD5Z6G8wm44fl0KJ3TJ7TCozVGQFTfcPHAPPdNHEjAith1MFWdUxEYoprFuaznV1
	 5LPw52Z0ixTB/6cIl+o3le0UHdzExpH/4heY8oeBPwV+Er9wZBBXX/9/cTUs53BVIn
	 RDMUwvVHmdAHf/qsGIdlzZyjGXS1Zrz0sx2yG6FK5ZPPO+mvR0If7JGwuZma4BFSJL
	 qYWcEpNEeLWUaFdZc9X12V80S2xF/9Yiz3I5kCHJJ4SqaNS5ESPXd5h+Zv9m/cDylH
	 2qkBt2vgddeVQ==
Date: Fri, 18 Dec 2026 18:01:09 +0000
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
Message-ID: <ayV0ZGOfSrMpPRdE@gremlin>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
 <ayVQdeotgdsx7ZI9@gremlin>
 <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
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
In-Reply-To: <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>

On Fri, Dec 18, 2026 at 09:54:06AM -0800, JP Kobryn (CrowdStrike) wrote:
> On 12/18/26 7:26 AM, Lorenzo Stoakes (ARM) wrote:
> > On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
> >> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> >>> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> >>>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> >>>> I can rebase onto another tree if preferred.
> >>>
> >>> Once you respin the patches 1-3 should probably go via tip tree.
> >>> Later selftest/bpf can be applied via bpf-next.
> >>
> >> Ack. Will do.
> >
> > Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
> > forwards.
>
> I would say 7.5 as long as timing permits. Also, once we agree on a solution
> and it eventually lands I think it could be a backport candidate. Thoughts?
> I realize I should've probably added a fixes tag.
>
> Take a look at the overall approach though and let me know if it's going
> in the right direction. Aside from fixing the bot comments, the main change
> is that fork() will no longer allocate fixups. I'm going to try and use
> SRCU to keep unregistered uprobes needing fixup around until they get
> resolved.

Hmm but we're talking about quite a big redesign in v3? It's last working day of
-rc7 and you're talking about a respin right?

You're also putting a bunch of work in the fork path too potentially here in
dup_mmap().

I don't want any of that merged until VMA maintainers have had a chance to
review it, and Linus said to send early and not later.

So can this wait until 7.6?

I am also on holiday from, well now at least in theory :)

--
Cheers, Lorenzo
