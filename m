Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616456;
	b=q/jlbKW1GL+6s5+b7rWqXqtq5bRKtjm3VfOBOsrkiGIwFtWctAApwSSth1znVVu4uuIv
	 YKUO9Wu9JQyj0+GxB38PNr/KCtbdg1yzXpAKuzq0cf2x+dHXVATJejooCc4kJRNHqJV9n
	 xIu1rsJjDxrIHNXr1+0+VPhxIkv2ztOEp1/6GjrHtnflQVt+jjDqLjqaPqpANzyhhu4nd
	 W/F+B4bn2sySn0wD250JO1BrT5DuWM/ROF3ac6rHLSc601yISvm75h0wIqgFLS2mk8jl6
	 vfMVmjqScP4SZw62yFqHjFiSmNNC4yT7yTHwS51WrIZw5pcQ6C/2N4CVm0+Bs1beTYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616456;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nBiPN0Uuro4f3APbklTL9ewoqKeOHd3L87oxbeclRQw=;
	b=3CTxgjwSTplfhylOQYg+2mK4gGS6sNm15Kt395kyFv5jW3WM/SeYaGv7XtOFyiplPqgo
	 131AkmdsSj2G33u9MYfdyiZJJM34Zot/xIb3hSlKRKSU3mcz6WQG6HeTI+rmvZ2c0cmRd
	 JArLVf0bfh0ZMP14VElDFy+sZa8w3FW+00bgL+CaOb4LO9aI436Em/+piecKWwx6gvJev
	 H+rGjdmpu1NmcFDiB3GJylTq9v37/P8eA5lc7De7Q/vhBYeF5up7JYufHy9RHK4FtC/PE
	 EMKXBs1L3GHO89B8CkaBcvLb5R3YuJt/1gBI15pxI8v13uZYVPaIcoFE0/Qu/HBJ9VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dqLRFsqa;
	arc=none smtp.remote-ip=91.218.175.3
Received: from mta0.migadu.com (out-3.mta0.migadu.com [91.218.175.3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E56606A331
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E56606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dqLRFsqa
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4GONGmC8lmQkmXfY0mA5PdRnODbf5pz0gMQ0BUf2gxU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797616452; v=1; x=1798221252;
 b=dqLRFsqa2MkpVQOxdTJ5LWfvLobKRvCmP2nzwTeJSfzRw/X5v9ovwNtijqbyEGKBIvEdlo5U
 03ER0l9EhnZvX82HFBLPhyUji9WSj+CwgIGWfnVMk/IARqt+3sRoaRvgwXbThu/LFj3vbVaJhBk
 qDO3cPNPQCIXqC3XV7piFl5Q=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 75f585b77447cb05;
	Fri, 18 Dec 2026 17:54:12 +0000
X-Mizu-Trace-ID: 75f585b77447cb05
X-Migadu-Flow: FLOW_OUT
Message-ID: <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
Date: Fri, 18 Dec 2026 09:54:06 -0800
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
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, jannh@google.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev> <ayVQdeotgdsx7ZI9@gremlin>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <ayVQdeotgdsx7ZI9@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 7:26 AM, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
>> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
>>> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
>>>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
>>>> I can rebase onto another tree if preferred.
>>>
>>> Once you respin the patches 1-3 should probably go via tip tree.
>>> Later selftest/bpf can be applied via bpf-next.
>>
>> Ack. Will do.
> 
> Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
> forwards.

I would say 7.5 as long as timing permits. Also, once we agree on a solution
and it eventually lands I think it could be a backport candidate. Thoughts?
I realize I should've probably added a fixes tag.

Take a look at the overall approach though and let me know if it's going
in the right direction. Aside from fixing the bot comments, the main change
is that fork() will no longer allocate fixups. I'm going to try and use
SRCU to keep unregistered uprobes needing fixup around until they get
resolved.
