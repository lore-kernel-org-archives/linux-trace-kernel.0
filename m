Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584027;
	b=j+qZ+PilGEX0jQqktsBmgyvxIi3rFyePI1aOH2AjdsvjEyzQoqDTy/rnSsZRppy6iywZ
	 yDQ6vezvayuwueXMO2g12crrtAuhkDf5AxlpRtHKM39P+1GCBk1nHScWDOR8ZdmGHB49R
	 TGgSHDdpzi4rRl3r0oL88MHvhXpOWA+dgLt+X+U6TyBHKECvBGwlq9TsRR0v9rmVh9FCT
	 qwkFQ0N5+mRd4WT16l4+/6JClvAGVR7dRk/mZegu/ysgK8fiaww4hDgldZvpgX9/qnY0H
	 AuADLK1s/RmXhZIn/kUDFc979ctI0pFRnhWmQtkyooGl+oldnsiuqGQdpfpUFM213ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584027;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=owdr5iqzatwn5mDlwFdZdkv4FjKu08n8nrT+fu1OeMc=;
	b=aBOXXkpUg2cfWbTyBPdDjo8KrqFvPIoAmnIBe2IuAM60TBBZhWLAH88eVpME52MWJ3pj
	 5NY0dGsAwIvkvUxCECDYMKcNuVIYlLpq5jmIiFk8stOm4AyvUpn+av9quTUDjDNLvHWgp
	 pIbO3x09JB4JZILQ67wXKjVvaXaiCDkv4ltxzxIfocB5q6GAX+exDm90DL0fFzs28g3tJ
	 9zlZd1mJsVShCrbddbpB2d7DEY13J9hi0/jgVx0ZiLjEJW8iiUvLTSu2P5gGYaldFrDvD
	 2Q5HnAlbtllmio4Jq2dnbikrOxC+4OYYgTRv7YG2Wt3s60KF/dmD+nuM4+54SEnv10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2Tblj6Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50520606A32D;
	Fri, 18 Dec 2026 08:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2Tblj6Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9568E1F000D9;
	Fri, 18 Dec 2026 08:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584027;
	bh=owdr5iqzatwn5mDlwFdZdkv4FjKu08n8nrT+fu1OeMc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X2Tblj6Yy2/EN+hhJMkcMKRvu3atf4Tiil67L8LzUoXJzw5wzQ5CUFQqXCFPhz1fV
	 /zTwkQqSRD2p66R4LBIT2CZ5mkmFSfHlan3bteNeqF3BCzguuchOEt8xPNKQ4RInBB
	 CCz6ffGusnWmdsWDrvbnmsVFc8AX/rmWF0hHK5QPT95wTqfpKvzcDY7kAmr4sopUyB
	 s8Oq9p1rPwXxCYtbMBeQuYq8o7q37T2+xHl19MH6b2+KM+uQxzciOfPPHTByfEeoAO
	 pVID8xRX0YgBT7vKTNC+qZ29K0Pe0CuzSJ9jm2Pb9qtvlld5s0LtA3BMouG/pEUOYp
	 RanIobBSkf7lg==
Message-ID: <df448aac-8439-4a21-a644-cd48ea5c0ec7@kernel.org>
Date: Fri, 18 Dec 2026 09:53:34 +0100
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/5] partial huge: early-reserved, lossless promotion
 to huge pmd
To: zou cao <zoucaox@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
 <1d2b0181-f3a1-4799-bdf4-e6f22706b0c9@kernel.org>
 <CAMhuB339i5QhOybDh6NasBXz0b4MZAjsL_ecqw0dtKp-=Bh1cw@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAMhuB339i5QhOybDh6NasBXz0b4MZAjsL_ecqw0dtKp-=Bh1cw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On 12/18/26 03:24, zou cao wrote:
> Apologies for not having done more rigorous environment testing beforehand.
> The reason I sent this as an RFC — rather than a patch for merging —
> is precisely because the change is large. My intent was to start a
> technical discussion. The core idea is that huge memory (THP) might
> benefit from a "reserve early, allocate late" path, which I believe
> could improve overall huge memory utilization. What I mainly want to
> discuss here is the feasibility of this technical direction, not a
> finished implementation.

Just to be clear, what you implement here is really just what FreeBSD does with
its superpages. IIRC there are even papers about a comparison with both and the
idea keeps coming up.

I think there was even an earlier Linux proposal of this, an we kept discussing
it in different context; so far it was never worth the complexity and the
involved downsides.

So none of that is a new idea AFAIKT from a very quick glimpse.

> As for my not being a long-time contributor to MM, I don't think that
> should affect whether the idea itself gets considered.

Here are some of the problem:

You are asking for time and energy from people that are out of time and energy
and are already deferring important work from long-time contributors because of
lack of time and energy. Yet, you don't participate with time and energy in the
community.

Then, we have no idea about your technical abilities and understanding. It could
just well be that you are just work-schlopping us and we end up talking with an
AI agent and do all the work. There is no way we can tell, because you have no
track record at all.

Last but not least, your cover letter starts with a "solution" without even
discussing the problem in detail, without discussing the real implications
(performance, complexity), or without motivating why we, as a community, should
care.

If you run into some performance problems with the current THP support in Linux,
raise them and we can see what we can, and want to, do.

Throwing RFC code at us with ideas that are well known to the community does not
help at all, sorry.

-- 
Cheers,

David
