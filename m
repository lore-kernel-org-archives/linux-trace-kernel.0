Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819700;
	b=D0i3hQBs3CiLCX2i0OKCWVPJEk+ETgrejMpCVqwilwVEOQNeA/7PpARplGPMZ1ewJMhN
	 ZX+BvjhzJ2DONNoqwO0lqBk1ShIyDG7sN5AB7cyVK90UNFdNf5Q2051w2Wh4FT2t0KJfY
	 JSJ5fimoSAVOcLqKr0mRWghavdPYBnuwdJT1rhxSPMcjPvhPcj8cDw+17kB6ZDaFVvzpK
	 JdMzDjY83junDzXHwor0vWrMDiowN7igmSTWB2pggUxrY892MQY0KdvtMYc67k9h56SJI
	 vWdcnC5q7v6lTrldfOKUEpH+y3Ub9txe60xdZfxTKOGMRqiVLASmiHLGAPaAoA4wL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WiL7I2v3FvNp9YFkIYxeF5Fs03UCQkduW51QGLhc8uI=;
	b=FQdifcHJXjc8wLgW0gsz60Xo1h4zcCkODYKK2bs5F34U/+iFnh+ifOB680dKh/IWZVIN
	 p4slz1k0WwRv2MPpJaGGeeX9HpwQnicvixof9so5YOlcbXuxzc+OdJhVYANrV8Cdf5Id5
	 MGRuwZvIlrHH/Sy3WXAqpBfqCq6YA1g1qkD8l6pYKVXacxFLNpgbZSz9zZFlkdkP/l9Pu
	 Rh1dO0ItKi971An+/iF9hghHFArc5AW6cNr+O6XYrGOCl7L6mvsbIBbykP3oK9SB0Wtzy
	 SbdoWqcANtCP0B0X2oZM8RKMhoUQqdpmB+iO3ifUg+1VrnLu5POZw7IVl+ziyJJUxFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJ9AbfMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8301D606A32D;
	Wed,  9 Dec 2026 12:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJ9AbfMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B234B1F0092B;
	Wed,  9 Dec 2026 12:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819700;
	bh=WiL7I2v3FvNp9YFkIYxeF5Fs03UCQkduW51QGLhc8uI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJ9AbfMrgA+Po758neVoN1N1fixfblRcetiw+Lkc1Ntmj+xGu8uxeresejvO/bM+I
	 fxAoHuRFG9Vv9e5J8LcTHqy418klDoTZKwLqsRTWuiLakwfWYSJp1Ks3stmuhIIBrT
	 wfN+8Yi0npdrdn4S61SKomILaMN+NOKCfJEskg3c18GSZ11AVAeCnQYgFrfRyBHhuc
	 e/Ecky7FwKTK6HKMVmmGn44F5kMbfAV27qrMy0znl6IbXc+ggf59evc14koK/539nu
	 e1xd10UN5b8DAQCeWh5208MHOnbR7YnqUFJJLzbSFugmidr+gHzmrI+GpNoZpkTi3a
	 UnO/9e1Q+2Ahw==
Date: Wed, 9 Dec 2026 12:34:51 +0000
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
Message-ID: <axlK5HVMeZCXZ7i8@gremlin>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
 <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
 <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
 <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev>
 <axfUOhvGOyDMDWlW@gremlin>
 <21a583c3-2c82-456f-88a1-96b890ec8ef7@linux.dev>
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
In-Reply-To: <21a583c3-2c82-456f-88a1-96b890ec8ef7@linux.dev>

On Tue, Dec 08, 2026 at 08:20:56PM -0800, JP Kobryn (CrowdStrike) wrote:
> On 12/8/26 1:56 AM, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Dec 07, 2026 at 10:34:31PM -0800, JP Kobryn (CrowdStrike) wrote:
> >> Sounds good. I'll pick this up.
> >
> > Please make sure to address the unaddressed feedback from mm people when you do
> > though, thanks.
> >
> > In general the mm bits don't look to be the right approach for this problem.
> >
> Ack. I've been taking the mm feedback into account as I iterate on this.

Thanks, appreciate it! :)

--
Cheers, Lorenzo
