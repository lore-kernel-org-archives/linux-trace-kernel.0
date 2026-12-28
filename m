Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461451;
	b=qKNUCoLycPPzKQvNgaY1WKWKYj0N+ACB6fovMR0nnqy/OKlG8mqd/ICdL0MdmDVgkoiz
	 lCSLp7RNaRy5YrpXqpxs5Es8/C8BsAAC8qKzrEsTIa/1V6hMF36IhvvpfHZqAHyxB5fMS
	 /vgDWED11xOQVwqnJtOKZGCt7caeTj+2LWWHuk7xwdmcmmvrtFXOutSKPFu7mj49k+pBT
	 4nC7wbDKDv/JX3KNnYVD9J7DzXOF3U/9cquZlMP7J6q0blUVeHJ7ezmiurnUU7z2cw/Pg
	 g5YYiBxR1EvQfZ5tVOhYr6He8xm7D0M0comXwu7mAtMX66WDVYVC0BOBKiWJWIhERiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461451;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=0VtKoGpIdhD6viF4PUX8dyQnxVYWbPfe5DNGXf2D0LA=;
	b=2KtOjHA5QKbz5Frl/tlWZjuvxu+7tk1AvpvDCdD5rCbjNMbWYUwDwdtVak/USO2etJop
	 eAhIKt0i/uKrakK90dZS1U6PT270G153r2HyA4HLZcLhukJI2X3ANhUekq4rWuZcoVAW8
	 /G4yQhWezX0bWGPlWczstUOxXq3b/JICRc9eD7R9D7QJIfI+7lFjvxlWLlB7quwsW+K8r
	 jHggX+tTSE9Ovyh4WIWEq7QfRoSCENwx+8L5GQ5QzWrsGapC5eMyUF0ddDHvKlmlH7iaP
	 AIArhjlIvX8aWYgbwaqxPw1TLn/aE372jP8wDmHlzT0kjb5N284D7dXrR9cENXoLPiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=3UX4fspf;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0863606A31F;
	Mon, 28 Dec 2026 12:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0863606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=3UX4fspf
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=0VtKoGpIdhD6viF4PUX8dyQnxVYWbPfe5DNGXf2D0LA=;
	b=3UX4fspfPgmufvR3DjHpgJe3zQio8L3VZR7lwjkYCJEk045gAtWfY6e8TqIQjXB5qunypXn6j
	4uJaOgU+RX/RJeqv1/YK4G+9gkIUljNYZkZ7b9l2Yzt/dPWs+NBXatPIM1X5/0YJiBOKwfNLluD
	RkMcXtG8KF8gCeBGBYnwV04=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jybR14htqz1prQ0;
	Mon, 28 Dec 2026 20:35:41 +0800 (CST)
Received: from whupemk100006.china.huawei.com (unknown [7.152.185.214])
	by mail.maildlp.com (Postfix) with ESMTPS id 27A3640579;
	Mon, 28 Dec 2026 20:37:21 +0800 (CST)
Received: from [10.174.176.104] (10.174.176.104) by
 whupemk100006.china.huawei.com (7.152.185.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 20:37:19 +0800
Message-ID: <9f60e8b4-19e5-4d38-98e7-4e81c24f6eb4@huawei.com>
Date: Mon, 28 Dec 2026 20:37:18 +0800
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
Subject: Re: [PATCH v2 1/6] rv: Mark all reactors used by nested monitors
To: Gabriele Monaco <gmonaco@redhat.com>, Wei Li <liwei1412@hotmail.com>,
	Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
CC: <linux-trace-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB700990569902E30BB4B5034AB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <0c091c456846018f96a91e9ce2e5ae284c51639f.camel@redhat.com>
From: "liwei (GF)" <liwei391@huawei.com>
Content-Language: en-US
In-Reply-To: <0c091c456846018f96a91e9ce2e5ae284c51639f.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemk100006.china.huawei.com (7.152.185.214)



在 2026/12/14 21:51, Gabriele Monaco 写道:
> On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
>> From: Wei Li <liwei391@huawei.com>
>>
>> Each nested monitor carries its own reactor pointer. Changing a single
>> nested monitor's reactor leaves the container view unchanged. The user
>> cannot see which reactors the nested monitors activate.
>>
>> Mark every reactor in use by the container's nested monitors.
>>
>> Signed-off-by: Wei Li <liwei391@huawei.com>
>> ---
> 
> Uhm, this approach may also be a bit confusing, one might think all of them are
> enabled concurrently. Which cannot work though.
> 
> Anyway I cannot think of a better way, so let's go ahead with your proposal.
> I'd be more explicit in the documentation (I'll come to that in 4/6).
> 
>>  kernel/trace/rv/rv_reactors.c | 23 ++++++++++++++++++++++-
>>  1 file changed, 22 insertions(+), 1 deletion(-)
>>
>> diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
>> index 8e57a95d446b..fdfe5cb0434f 100644
>> --- a/kernel/trace/rv/rv_reactors.c
>> +++ b/kernel/trace/rv/rv_reactors.c
>> @@ -134,6 +134,27 @@ static const struct file_operations
>> available_reactors_ops = {
>>  	.release = seq_release
>>  };
>>  
>> +static bool monitor_reactor_in_use(struct rv_monitor *mon,
>> +				   struct rv_reactor *reactor)
>> +{
>> +	struct rv_monitor *p = mon;
>> +	bool has_children = false;
>> +
>> +	if (rv_is_container_monitor(mon))
> 
> This works in C because the next thing is a single statement, but is generally
> discouraged in the kernel coding style as not much readable [1].
> 
> Use braces when the statement is multiple lines, even if a single statement:
>    
>    if (rv_is_container_monitor(mon)) {
>    	list_for_each_entry_continue(...) {
>    		...
>    	}
>    }

I apologize for having overlooked this rule previously; I have just discovered that
the Chinese version [2] I read earlier was an outdated translation that omitted precisely
this provision, which in turn led to misguidance.

> 
>> +		list_for_each_entry_continue(p, &rv_monitors_list, list) {
>> +			if (p->parent != mon)
>> +				break;
>> +			has_children = true;
>> +			if (p->reactor == reactor)
>> +				return true;
>> +		}
>> +
>> +	if (!has_children)
>> +		return mon->reactor == reactor;
>> +
>> +	return false;
>> +}
>> +
>>  /*
>>   * Monitor's reactor file.
>>   */
>> @@ -142,7 +163,7 @@ static int monitor_reactor_show(struct seq_file *m, void
>> *p)
>>  	struct rv_monitor *mon = m->private;
>>  	struct rv_reactor *reactor = container_of(p, struct rv_reactor,
>> list);
>>  
>> -	if (mon->reactor == reactor)
>> +	if (monitor_reactor_in_use(mon, reactor))
>>  		seq_printf(m, "[%s]\n", reactor->name);
>>  	else
>>  		seq_printf(m, "%s\n", reactor->name);
> 
> Rest looks alright,
> 
> Reviewed-by: Gabriele Monaco <gmonaco@redhat.com>

Thanks for your review,
Wei

> 
> Thanks,
> Gabriele
> 
> [1] -
> https://www.kernel.org/doc/html/latest/process/coding-style.html#placing-braces-and-spaces

[2] - https://www.kernel.org/doc/html/latest/translations/zh_CN/process/coding-style.html#id3
