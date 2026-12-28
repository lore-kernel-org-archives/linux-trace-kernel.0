Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460476;
	b=QpqqohzPD/A3BN52rLgCxhpm8MsocyvQkrHgxs2k59lkXH1WpTrqgkEKb+Ju/VubgbiM
	 BQOHXetEk3qdwTGcXvBAYFV4Ou4JItl/fP4h6BHql7Gp+bDV72W+/QXMgdlmdw8EESKkI
	 BiGRQFkqEqnGUtZfD5ifdp42bpGLcE+fLoZhIK4A2Y80xNXqxaNjAOSzV6y1WIJVRxi0x
	 cCgGnSZ8vzNk42gXYp0JdIlmPQ615Ldlc7me4WEn+an4qR58lA3PBCNpsbqRH9HjxjEk3
	 nfz2HQ1N68KcfDf/zpWUOalU519RvvwMuE9atTkLqU7dAuTVhA5oh8BMWjL6aATQ/Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460476;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=jqQzeGf2CEXB2eVS65i5OkzAsb9Dq7H3cmLWXSimhgI=;
	b=vNVyiV1supksdxSgAZuf6EEuN+2kvddkzbKVtpOxWL2Oo5lf8w6L7HEZVKxDKjM+RbfA
	 RyH3NxepQmaJgYagVZVijyi+nAGvvF8lL9kY518k1+ji6vy3kJxlg+MhDId17wE9vW9Gp
	 69UFPytvD89MPed6OFvJ6t1fNTrupSE0E1UmIDXtG7etcLZC8qTkBqnb7bA5yXpWGKHf9
	 K69TWUqNNd1ZRzZHB3en7bUyXruC29yNsQ3T9fm8yrdAZthORMjZ4eoSoEB82HI/QMumU
	 ydWPy90Vg9gW3JYvWOL5Iq8QgaUSkdCzJEGI1/kBLQNKxvooyiccb88gJzsyGV1G07A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=DYMAD+D1;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0F9606A31F;
	Mon, 28 Dec 2026 12:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=DYMAD+D1
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=jqQzeGf2CEXB2eVS65i5OkzAsb9Dq7H3cmLWXSimhgI=;
	b=DYMAD+D1m6ReMVdwkwMYzG62pQPveaLVFHTkGUhlxqjzjVp5J4uj32FvfTe0cHngiBX9wwJJt
	BZ+aXZYFXHOGtuEkot3ik9fzG4n5jKOITQY64URXViOwJ4kQQ4nxeWYlNQrjUSbUzM+udqe4s9s
	PoBItsXDmyk4gzpReJWFyOU=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jyb4F0DN3zLlSt;
	Mon, 28 Dec 2026 20:19:25 +0800 (CST)
Received: from whupemk100006.china.huawei.com (unknown [7.152.185.214])
	by mail.maildlp.com (Postfix) with ESMTPS id 590E940580;
	Mon, 28 Dec 2026 20:21:11 +0800 (CST)
Received: from [10.174.176.104] (10.174.176.104) by
 whupemk100006.china.huawei.com (7.152.185.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 20:21:09 +0800
Message-ID: <68574700-d68f-42ef-958d-71c310164eb8@huawei.com>
Date: Mon, 28 Dec 2026 20:21:08 +0800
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
Subject: Re: [PATCH 2/6] rv: Update monitors through a quiesce helper
To: Gabriele Monaco <gmonaco@redhat.com>, Wei Li <liwei1412@hotmail.com>,
	Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
CC: <linux-trace-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <CY8PR19MB70098BF493A3B67418C7B9ABB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB7009AD3DA7BC39C8D5419B1EB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
 <adf958e52bab320a5568ae5786435979d9a904a1.camel@redhat.com>
 <9d766e1a-7800-47a9-ba6d-254d6edfb243@huawei.com>
 <f7415563f887bc57524b35f6ed1cbe34a0e5267d.camel@redhat.com>
From: "liwei (GF)" <liwei391@huawei.com>
Content-Language: en-US
In-Reply-To: <f7415563f887bc57524b35f6ed1cbe34a0e5267d.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemk100006.china.huawei.com (7.152.185.214)



在 2026/12/15 16:15, Gabriele Monaco 写道:
> Hi Wei,
> 
> On Wed, 2026-12-09 at 15:50 +0800, liwei (GF) wrote:
>> Hi Gabriele,
>>
>> It's not so much about avoiding exporting the enable/disable functions. The
>> idea was
>> to abstract this as a monitor update method, which in principle isn't limited
>> to the
>> reactor updating — I think that's a more generic and elegant design in the
>> kernel. I'd
>> greatly appreciate hearing your thoughts on this approach.
>>
> 
> I see, I'm not quite sure we need a generic monitor update method though.
> This pattern is used for APIs that have various external users (e.g. tracing,
> kthreads).
> RV core does not, monitors are the users and aren't really supposed to update
> themselves.
> 
> Using void * adds generality but loses type checking, I don't think it's worth
> it here, at least not for generality's sake alone.
> 
> Or do you have other users of this update pattern in mind?

Hi Gabriele,

Thanks for the clarification. I agree that RV core doesn't really have external users
beyond the monitors, so a generic update method may be over-engineering for now.

I'll handle this directly in rv_reactors.c in v3 as you suggested.

Thanks,
Wei

> Thanks,
> Gabriele

