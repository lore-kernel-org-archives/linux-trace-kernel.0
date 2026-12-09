Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802318;
	b=BEJLe0s5+xyfalssmntxIFWog17HMw8TPj+Qcq+WQIvOpxeTxUktXt1DhWFoXakowWGP
	 JMeiagIvNBTBr/d1SU3uuwRbyedkeQxR6uEMVyy0lLeg0O9yDCBbgksLIUptZcxd5Uc3w
	 ufk7yZ67CpjYiQSsBCXd4v6K34DUtKp5j9XK/5Skh9bjPiCkYRAEsfEYHTClbpC1GBH2B
	 8NJb17itbZwcYiQx8EUV4IYJHTXoZhmNT+BSdgOkuaq9NgFaueY0TnN2oDvVP6tf2eCDt
	 pKvpa7R95HVKTezWLTSYk7vBulSanA+mubGMKLAeOTZbv6t34N9xy04eclD9K4c+7UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802318;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:CC:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=MlE4388vofqhtRTlKZmACUqx3A2hCBKUFfV08WQTcdk=;
	b=Ls57UOhakDOw9AoFAHpWyhL6E7W1VD2NdCjAr0P87PI6e9mF+U1UNmVxENuR3dt1I1kQ
	 b3GrOKs6RFyFEIkmmuEFbERqJhNBWxTEC0kS+Kud1qQu4s+WOw0LHoXmPYeW+bykpZhCK
	 6LlVF5zLlBmraV4zw9tC0+7VMU70t0qdOG5GIru/J1nfFmxSQ4pItgfCSSzIKQ0Ivhtct
	 UxE/BahKWcfHa1c2ZPGdMndlVwxhG9le0wG0b0CgDQit5HZOnkc5TVd15RBBoaHTrlO9q
	 9J5+JeJqAI+xHnz7j5rEwNtqS9yjaFPRZjT+pZa2brG/Cdgl/muCv9Dq9yi94BJgJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SQwBF6PX;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C2A606A336;
	Wed,  9 Dec 2026 07:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C2A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SQwBF6PX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=MlE4388vofqhtRTlKZmACUqx3A2hCBKUFfV08WQTcdk=;
	b=SQwBF6PXYkPIDA1AFVz6dUC49M5a+7frXspV338HhjaSuv+vqRHxBPYaKWMN4obH1BCNoJS4w
	HaG//Ihiw4Z0VTo2AOJvoaGJVX43oey8Cgy0iKMgTPvp90l2SS3HE85/2dvCpo1+VJIBlHQu/tq
	kTmMVEl5DwtqNkxB4MOYdoE=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jknrv17FyzRhQX;
	Wed,  9 Dec 2026 15:43:43 +0800 (CST)
Received: from whupemk100006.china.huawei.com (unknown [7.152.185.214])
	by mail.maildlp.com (Postfix) with ESMTPS id 0D7274056E;
	Wed,  9 Dec 2026 15:45:12 +0800 (CST)
Received: from [10.174.176.104] (10.174.176.104) by
 whupemk100006.china.huawei.com (7.152.185.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:45:10 +0800
Message-ID: <a61d06d7-7493-43a6-95d5-29af5cfbcedb@huawei.com>
Date: Wed, 9 Dec 2026 15:45:09 +0800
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
From: "liwei (GF)" <liwei391@huawei.com>
Subject: Re: [PATCH 1/6] rv: Mark diverged child reactors with a star
To: Gabriele Monaco <gmonaco@redhat.com>, Wei Li <liwei1412@hotmail.com>,
	Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
CC: <linux-trace-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <CY8PR19MB70098BF493A3B67418C7B9ABB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB700998CE5DB06F45985926E8B7682@CY8PR19MB7009.namprd19.prod.outlook.com>
 <7715326a01e3cd906829bde394663d449241f17e.camel@redhat.com>
Content-Language: en-US
In-Reply-To: <7715326a01e3cd906829bde394663d449241f17e.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk100006.china.huawei.com (7.152.185.214)

Hi Gabriele,

Thanks for the review and sorry for the long delay, I just got back from vacation.

在 2026/11/23 16:03, Gabriele Monaco 写道:
> On Wed, 2026-11-04 at 17:21 +0800, Wei Li wrote:
>> From: Wei Li <liwei391@huawei.com>
>>
>> Each nested monitor carries its own reactor pointer. Writing a reactor
>> to a single nested monitor leaves the container view unchanged. The user
>> cannot see the divergence.
>>
>> Print a "*" after the selected reactor of a container when a nested
>> monitor uses a different one.
>>
>> Signed-off-by: Wei Li <liwei391@huawei.com>
>> ---
> 
> This type of notation is new right?
> It's a fine addition, but I wonder if the reactor in a container monitor when
> "dirty" means anything: for all we know, all nested monitors could have a
> different reactor.
>
> Wouldn't it be clearer to use something like a new line with [mixed] (or any
> other notation already used elsewhere)?

It is indeed somewhat confusing here — the "*" annotation simply indicates that
the nest monitor's reactor has been changed. However, changing it to [mixed] doesn't
seem to convey much additional information; rather, it may raise the question of
whether "mixed" itself is also a kind of reactor.

If appropriate, perhaps we could consider marking all enabled reactors with "[]"?
which might make things clearer and more intuitive.


Thanks，
Wei

> 
> Thanks,
> Gabriele
> 
>>  kernel/trace/rv/rv_reactors.c | 20 +++++++++++++++++++-
>>  1 file changed, 19 insertions(+), 1 deletion(-)
>>
>> diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
>> index 8e57a95d446b..ea52f50e6453 100644
>> --- a/kernel/trace/rv/rv_reactors.c
>> +++ b/kernel/trace/rv/rv_reactors.c
>> @@ -134,6 +134,21 @@ static const struct file_operations
>> available_reactors_ops = {
>>  	.release = seq_release
>>  };
>>  
>> +static bool monitor_reactor_is_dirty(struct rv_monitor *mon)
>> +{
>> +	struct rv_monitor *p = mon;
>> +
>> +	if (rv_is_container_monitor(mon))
>> +		list_for_each_entry_continue(p, &rv_monitors_list, list) {
>> +			if (p->parent != mon)
>> +				break;
>> +			if (p->reactor != mon->reactor)
>> +				return true;
>> +		}
>> +
>> +	return false;
>> +}
>> +
>>  /*
>>   * Monitor's reactor file.
>>   */
>> @@ -143,7 +158,10 @@ static int monitor_reactor_show(struct seq_file *m, void
>> *p)
>>  	struct rv_reactor *reactor = container_of(p, struct rv_reactor,
>> list);
>>  
>>  	if (mon->reactor == reactor)
>> -		seq_printf(m, "[%s]\n", reactor->name);
>> +		if (monitor_reactor_is_dirty(mon))
>> +			seq_printf(m, "[%s]*\n", reactor->name);
>> +		else
>> +			seq_printf(m, "[%s]\n", reactor->name);
>>  	else
>>  		seq_printf(m, "%s\n", reactor->name);
>>  	return 0;
> 
> 
