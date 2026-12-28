Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462220;
	b=DILfF1goIq6HCoFbP4uconwcRKyfWBKBjhpDW8wzMwTnl0l/WILQhZFU0yeC4rZT7q9k
	 l326VQ73UeWBQuwIOVGS3TmxgwnR5fiYnNnpvU4p2F6G/xCeXNWAVdXybA7fOqZHXL+K2
	 WiOED5N3ubNMxkEDWFpTLveyQXdELRObm8RaEXUhlDwCVn9iPvJsaPZGfPNxFdB1BfSWl
	 a3mgGWRrhkU8bIxeXPRx0P7ECbsMtK7HeCDgaK4D4L+pWGAeowr0CJe1l7NlcwJMAFN5D
	 sA5R7iDeIcyRZdH55Li0uoV0Y63yDUQa5RQeNkWj4KhnmHxrCphESl4UXl8xl4szqYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462220;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=yddAeH91QoD6bB4o+N1a+bXz4r8AOKzmbRz59MJbWZU=;
	b=X9zH9Uz0kmGMat//4Lr/OsRjy69KBckwDohNgMhPEVOXXNu6kuDeQZOYSat1hwySIzbY
	 Bhh7KqUsi10I3c6C9dlZQMcwDnRKy21felN7RkCX3R2do+8n49F5EPW1JMhVnM3nLcnot
	 /SvPAJMWyB2Eo1yeWIGyMPhbe4331gDxyGSaKxbT1fdjZD65txc3o11AW6jkBbEriuJez
	 GfyD2eikenvPOb1x8UH16lPTFHKd0L3kc/WH4befEDt1JU5Gb5skh5CcoVUCRHOKenb/H
	 7UxpKR9r2QiGXd21cj1/QaUTGZSxeV53c8MdteFW0ba+ti8b14NF7sfXvrjnSkGoWWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IsGJ545C;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E511606A31F;
	Mon, 28 Dec 2026 12:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E511606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IsGJ545C
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=yddAeH91QoD6bB4o+N1a+bXz4r8AOKzmbRz59MJbWZU=;
	b=IsGJ545CmexthWRpQlqBnpvHlPHBIWiWCK902DYGy9p+0fQjNAWrgV4XiR+QkTFn6FhqMJ47q
	m+qXFG6bCEc7TcChuvzjPtWQ3oxmXA7LS80bwJHfuxiHbLxks7D+XO28weCjLZq7GWORWSzh7wM
	9MHjCpIPx08x93DsDYi+e54=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jybk40sHjz12LDJ;
	Mon, 28 Dec 2026 20:48:44 +0800 (CST)
Received: from whupemk100006.china.huawei.com (unknown [7.152.185.214])
	by mail.maildlp.com (Postfix) with ESMTPS id 937024058C;
	Mon, 28 Dec 2026 20:50:14 +0800 (CST)
Received: from [10.174.176.104] (10.174.176.104) by
 whupemk100006.china.huawei.com (7.152.185.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 20:50:13 +0800
Message-ID: <6635c439-5e48-4dc6-a0e6-5be33751d4ea@huawei.com>
Date: Mon, 28 Dec 2026 20:50:05 +0800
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
Subject: Re: [PATCH v2 4/6] Documentation/rv: Document the enable and reactor
 states
To: Gabriele Monaco <gmonaco@redhat.com>, Wei Li <liwei1412@hotmail.com>,
	Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
CC: <linux-trace-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB7009066D2F393B3646619C4DB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <89bf05723f0b0f61e83523e91c3f106a9b274be9.camel@redhat.com>
From: "liwei (GF)" <liwei391@huawei.com>
Content-Language: en-US
In-Reply-To: <89bf05723f0b0f61e83523e91c3f106a9b274be9.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemk100006.china.huawei.com (7.152.185.214)



在 2026/12/14 23:03, Gabriele Monaco 写道:
> On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
>>
>>  **monitors/MONITOR/reactors**
>>  
>>  - List available reactors, with the select reaction for the given *MONITOR*
>>    inside "[]". The default one is the nop (no operation) reactor.
>> +- For a container, every reactor used by its nested monitors is inside "[]".
> 
> Looks good, but I would make it very clear by adding something like "Each nested
> monitor has still only one monitor selected".
> Or "every reactor selected by at least one nested monitor is inside []".
Hi Gabriele,

Agreed, that's clearer. I'll reword it in v3

Thanks,
Wei
