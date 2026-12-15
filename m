Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294446;
	b=Xi6lNOPp/z0gXNLt8mEKd9y2cafU7RzZsp/NsEDiWbP1QFcr0+pGYMyk7KkrB3mYlW24
	 6g0R84br5aGRkcigIQuMCciOQKAIugcR8cTBDLqQkF6879HkFqiJBfVYPLrV1sfGZSIPO
	 uRjF0Q3FFsrqfYpTJByZQTh1TyzW41LON1KNzydNZIUvHFOQYaGDA/x0JhAE9SKrVvHjf
	 2HVtUYGLhAuFXv0OJs8Hzx4xkPv+wNWfU7yoihvICT2HbPjoZ5EYIpYCS6p0JoglwKsyj
	 1VJ06SeI5nLRN7EYjLaRWmoYAzPaTkG2ZaFohFDTiCkI6TEAzSUtlFmA3eEuj0qkVKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JGeebf4fWqPlTvhOGMuhRbjNqxNoOUqxTnxVO0puwrY=;
	b=DDfZUzAgnHA22+7feOsYJqdM/3OsrrElgQP0POlP9T88SNCUBQcYSmf3OjrJAw3wYyXZ
	 9H8V6zaLIqn68Jg/N0zIdbyEPOlODUM8qw9uiE7wfuAG9HCVEMksoTJOC0ygJy2QnqK33
	 pwkr/7ThAwDtsubcGwTV8FArkTQFBazSLcbUOKtPbFFcRlKnrexFp/Cg0cZN7Gl0cVc2h
	 Ra9HKK9J70C9mNy/g9mI6/zEFREpIyXd0hzryxKFKT/uNOzJvQqXFlbVwF7LLUiiHK0Qf
	 NI5J5U4kLxLP5Asmd5jTWUz0WHou752b7k8Z9qKc/YOYjacI4SR47F19dG3p0w06THg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grjU13wQ;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455C5606A31D;
	Tue, 15 Dec 2026 00:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grjU13wQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797294445; x=1828830445;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=JGeebf4fWqPlTvhOGMuhRbjNqxNoOUqxTnxVO0puwrY=;
  b=grjU13wQIeYKI/j5TGhDm2X0aMGmsG8xrh1fOfEqFfiaHom00mHqkbhd
   gjWhla6c13TJ01+gt2UZtHLNa6bFt3D9QetqGhf/foGur+5PaZ1BeVMtt
   9gS9+gnEyz8yLIViYk6WM7sgunmS3g2AyIz0heMAxZhsaYp2svaOeVROZ
   3dWebyaUZhASiygZxD6UDCe1F2nOzXrm/LwOIROCHsojcCbJ1km2891Gb
   8e68xls4/keRBNKniY1WhTbvoksAt/Ul5sRbepuac1Dk8vpvKm6mkwRHq
   14VnCVlBzn7mNbsWKYOECKxu3Ts2Oaho5GWOs78hUXqwojkcHDREhDfug
   Q==;
X-CSE-ConnectionGUID: 38a9eLJlS6euT/lILTTDyg==
X-CSE-MsgGUID: DhlTJbTZRhuNiK5rY4TJqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6350760"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6350760"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 16:27:24 -0800
X-CSE-ConnectionGUID: W1SL14nOQ9iNypNeNcCUcw==
X-CSE-MsgGUID: 1XH8a2M/RYqeZAy6AOw9lA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="17008119"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.235]) ([10.125.109.235])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 16:27:22 -0800
Message-ID: <056be5fc-30de-485f-8393-7d6ac08afba8@intel.com>
Date: Mon, 14 Dec 2026 16:27:21 -0800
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
Subject: Re: [PATCH v2] x86/tracing: Flush persistent ring buffer cache on
 panic
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 David Laight <david.laight.linux@gmail.com>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211085052.19721-1-mhiramat@kernel.org>
 <c9a49398-d00e-4dd9-8b55-03eb6610d65b@intel.com>
 <undine-1797289769047759810-fbb99a4910802191@undined.local>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <undine-1797289769047759810-fbb99a4910802191@undined.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 15:09, Masami Hiramatsu (Google) wrote:
...
>> This is missing something. Do you _need_ to flush all the CPUs caches,
>> or just the one this handler runs on? Your LLM waxes on about how
>> CLFLUSH broadcasts, but then you also do WBINVD which does not broadcast.
> 
> Yes, as Steve explained, the persistent ring buffer has per-CPU buffers
> written by every CPU, so we need dirty lines from all CPUs written back
> to DRAM before reboot.
> If the wbinvd() is misleading, I can drop that because it is just a
> best-effort fallback (and that is not recommend to use this.)
Yeah, it's super misleading. It just plain doesn't accomplish your
stated goal on an SMP system.

In other words, you _either_ need a WBINVD on ~every CPU or you can
CLFLUSH the range. A single WBINVD on a single CPU doesn't make much sense.

Please do fix the changelog to make it clear what the data structure
being flushed is and what the goals of this patch are.

BTW, the other way to accomplish this would be to actually _do_ a WBINVD
on every CPU while you're shutting it down and completely skip the CLFLUSH.

>> Also, if you *really* end up needing a >2GB clflush, fix the helper.
>> Don't hack around its type.
>>
>> Convince me that a >2GB flush is sane and we'll consider change the helper.
> 
> Indeed, it depends on user's configuration. I personally don't think making
> it bigger than 2GB, but 1) we don't have any limitation of the size, 2) If
> a machine has 256GB of memory or more, 2GB amounts to less than 1%. In such
> a case, it wouldn't be surprising for a user to want to create a ring
> buffer larger than 2GB. Anyway, if we limit this clflush size, we should
> limit the persistent ring buffer size <2GB to avoid this contradiction.

Well, I wasn't suggesting limiting the ring buffer size. I was thinking
we'd change the types on clflush_cache_range(). What you have now is a hack.
