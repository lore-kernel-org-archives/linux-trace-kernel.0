Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364299;
	b=qpcKssqtNyxdJC6A0CXpj9Dm3lkDsoWKwoI/YhbZ1JgrZPXR+2b7D5oGqAqzRWcqlpoK
	 4Ku5DZa6Vy/EfZtdFV8vvAFIto9igv29jw6eItpl0hBKU9FiNXp/oUHj9jvMcdrdVjHs0
	 B6IWAcGqjsQzcODoSOoErQTWMBb5wGgzysW0+YYeOOZZQ/wpHTTBUkcDchfIsTMsve9iN
	 35JjiEQJH5UIZiM5lAsU7+/UjoXZlw6AR/tuQZXv2H8WjBotNMLMryHJ8DAjwSb2jsiED
	 DGZmIQQMjzsNiuZ19+4w8+OWbUKAC7159d3+9zgvlznobq7vzAMdwZGsoKE26oZjYQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364299;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JtCoZmC8j/xhfLFgEGGH1BZ2wf0CsVTSFKzjXJhBdJU=;
	b=wx9D67SUxdvCeXXZcTi9D/AQkoBSr3RFkaDiUh6U/DKuHzaGUVHmXmsCrVL4RSZjVczY
	 qcdLet8klrl2HLZGwQjsqZlFA+KrGU9ReQaHD2elV+dCroR7GWzOc5wvZ2d7Q+r0UJZId
	 /D33bWH3gvYzBzayqbBG6LIZ0yWlXHTr4WzfEiQkULM6Je67Rn4uaBvARpLvv7M/cIkrk
	 YGB3O2mJTcu/AglHcixJS2t6th5AmKDxRbyz7o8AUlAIbG8wG1MgpWkFLuQ5qRpIDztgm
	 07xR/83uR770EfaF9b/joIHF/bX57MF0ev8tI6RcF/WyUa/LBcNEkxxXXkMcNVEPf/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2PKh3Gr;
	arc=none smtp.remote-ip=95.215.58.91
Received: from mta1.migadu.com (out-91.mta1.migadu.com [95.215.58.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E42606A330
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E42606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2PKh3Gr
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CMXgoKqhlpdZnJPwOlhpMDvnI5eRYt01MYWt1a3cMA4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796364296; v=1; x=1796969096;
 b=u2PKh3GrG5rQZ3qz22rHOPk17eW9D2We9EuFnCg7x2FyPW7SCObcEAjV5ZzzAHMlMfxXuW6I
 ue8VJts/mOC2hbhn4MZ+twD8yxFWjG9jZ9v9gTeCTr4K2/fUHhKdGfBUDK8D3hRDPl5qJKvvWbG
 tOXogtRgKW1Lsttm/WOJaUx8=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1ee98b970c043b50;
	Fri, 04 Dec 2026 06:04:55 +0000
X-Mizu-Trace-ID: 1ee98b970c043b50
X-Migadu-Flow: FLOW_OUT
Message-ID: <8b01fed6-7b6b-42fc-af9e-8f49cc5c5ea0@linux.dev>
Date: Fri, 4 Dec 2026 14:04:44 +0800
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
Subject: Re: [PATCH bpf-next 1/4] bpf: Add log support for perf link_create
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, KP Singh <kpsingh@kernel.org>,
 Matt Bobrowski <matt@bobrowski.net>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261202153739.57959-1-leon.hwang@linux.dev>
 <20261202153739.57959-2-leon.hwang@linux.dev>
 <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com>
 <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
 <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 12:02, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 10:20 PM Leon Hwang <leon.hwang@linux.dev> wrote:
>> Perf has no equivalent of netlink extack. I'd like to pass a 'const char
>> **errmsg' to the perf attach helper, so it can return a static error
>> msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
>> errmsg was set.
> 
> It won't help.

Okay, let me drop the change in kernel/events/core.c.

Thanks,
Leon

