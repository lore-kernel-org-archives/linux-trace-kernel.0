Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723823;
	b=cSbO98y+1ChLaqnpjARmuu4pkJPn9A+0ZwLku22nJ9Qx+1wqd15Cl59ybFNABtmuteDp
	 FccYVwIE98VYI7SyGukewClkRinYjdRZACck+YqFSM3PMBqkzeGr6sOXWs3+o6cpj9FNv
	 UUxGOlNLh8cKeV2D0x6Z2iXtkPcIc9x8c3zjxsWHuyA7ZlBpDsf8TZrQijNzMrrbRl2/3
	 HbZZQb3ZTlc/vAwEdxKHdC2shd7jxh0bnkw9qjrv4GE8Ic7AFuxHVHEtpmFKoEx0G/WJL
	 wt4Xs3dr2UwNglk4taI/RQSnJBmuolPIB6lJqllY7vH+XSOfOBuJhW0EC6KWKV43NyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723823;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aHD05UNEmy+r0S4xVyYOLaJU5+I/gKxbzN4WX45P4gk=;
	b=VDDXCtuxpQWg9AEZ7dSuctiZwpZhJsf3GxL+yX9DnCFIYMGeNFA7xhuqHaA6HYvYxE1+
	 fKEyMtiIuuHbnQIeaTRPIg99NXv7FsyxO/Si/HEsvDcmB4/rw+UPvZLI1gbGoXkeHn3dN
	 qZyraXxCx4I8Hk4wRXE4WurwcGW7wvbhQR2amRzCaXnxDjpDHzQTVDnuXUwkxnUyBxHx8
	 T3hvjjhIOyPZa7T1Fx6N5EIfwspFmp04CUtR1A9FqPcc7JOhcCfFZzEuUCk5wv5goRnv6
	 mP58DgNVfiVefyRZ925B71nk3Sc4mJxiT/d5WugAYWsrS0pK8PAzS4LTlRfZmHhXCVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoDJZ2hR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5820C606A31D;
	Tue,  8 Dec 2026 09:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoDJZ2hR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6571F0092B;
	Tue,  8 Dec 2026 09:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723823;
	bh=aHD05UNEmy+r0S4xVyYOLaJU5+I/gKxbzN4WX45P4gk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DoDJZ2hRIh0fOXUdkcp+W+Y/pUCmVmE7d+iU2OC1V0SA+FwMyJM0y3eW1OBrKXdCT
	 pSmLOZzbDZON2Ii1Kf0j80JYJMNFL3j99LgQhgVJwlUZT6VlJuGqexrhwpQoqxj3Wm
	 jkF5YwCvEkeUL0HZPIx2cj/vgnUBkqmDaDONSO+8tBJ4TL1zcYrqUmzxeWwrnCanvn
	 7PyRq7IdDGDnHmTa17FhJiPQTg5U6qp1pKkGZN16S2ZU6cQLuS8zOj4pQfuJs5MUn7
	 9pNEnmdTOLSOvqLQLa9A9EI3qJFgkrktqfaDqDiDYoI0q6YuQB1spwVRlcDHyXeQwT
	 GZh8sKvgSbcBw==
Date: Tue, 8 Dec 2026 09:56:53 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	oleg@redhat.com, peterz@infradead.org, mhiramat@kernel.org, jolsa@kernel.org, 
	akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, david@kernel.org, 
	vbabka@kernel.org, jannh@google.com, hughd@google.com, kees@kernel.org, 
	mingo@redhat.com, tglx@kernel.org, x86@kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Martin Kelly <martin.kelly@crowdstrike.com>, 
	Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
Message-ID: <axfUOhvGOyDMDWlW@gremlin>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
 <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
 <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
 <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev>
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
In-Reply-To: <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev>

On Mon, Dec 07, 2026 at 10:34:31PM -0800, JP Kobryn (CrowdStrike) wrote:
> Sounds good. I'll pick this up.

Please make sure to address the unaddressed feedback from mm people when you do
though, thanks.

In general the mm bits don't look to be the right approach for this problem.

--
Cheers, Lorenzo
