Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802656;
	b=xHtPyQeWj+d2ABe0lKIQ2ScIml9zXcnzaHLOYSXnEZxkz96OUSLrP9K1BS436Cz97c6z
	 76K+5j7RqjMEXTi+cs2l+HD5LAAPQ+tmXV83N7tqmr0TDFCw0JhxmR7qrppc0n6AjQNnV
	 xKw+jtzGy+CZbJQbqrt+fQa5fhDXtw4TqtAZZ1uQFufSag2wf8JvjfLkgWXuwhiWH/Yo7
	 H9tBAO/wUdbb/zYXAkyb5LCACft55VnOsUAyio7DtkptCzqx9EkjP2n3/ldvXNFS0ijEg
	 ZAR9Xtf3oVy7ap6WXQ0GAsZs58i6BeuWAdSJAIQfmMB5MnY1hi0CBV5olxwRzacnOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802656;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:CC:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=g9Q8wOFT9ZDUbfFQ2xGS/J7BDXLYDdEWTKpQbIn7wh8=;
	b=C+iWsGF5cj4HveV2hAxrXM9EZbVdr77vGNSVXAIR4erSctoWmekQNqTKft9RFN253UBf
	 lDbgnQeYkDgP7HGj2tUMr5x0h8+Qq7XskrETxRcWvPkNC9aKlPacsWpS/rHqsoPBgD1tQ
	 i91nXUw4nE+XnXkwRGPOcYXrWvJvFxBc5iqHSlWtoLonMrfrVQWJc9gqxxlU5RepFRf7V
	 EcHrxDMJYgDtwhNSWM5cmVOIuSCjWkmoFwF+IH2DJlTkl38r30shENBHJRX5HuY4y7nJH
	 xXgsC/aDldmQ9LL8Onh56Ce31XcHdFbfMW7GVf8vGKpLsRSpaCpWB8te/B6qxtCG9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="XmG4lu/W";
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189A2606A31D;
	Wed,  9 Dec 2026 07:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XmG4lu/W
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=g9Q8wOFT9ZDUbfFQ2xGS/J7BDXLYDdEWTKpQbIn7wh8=;
	b=XmG4lu/W9S9nS1gp2qQ5oQzvqPWEVWtsMV4ZRoL5mAZIiX8dc3pfxHw0LpEYjVppy5alkEkFQ
	2vircxrgxZ1EoEs7yOza2lXdaVArJ9vK4ituPExiQfTijOIXWU9gFSI12Db5YJzw3B9laFl6K5g
	l7iY8WW3duOe/IgwJTbV2Og=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jkp0M6RMsz12LFf;
	Wed,  9 Dec 2026 15:50:11 +0800 (CST)
Received: from whupemk100006.china.huawei.com (unknown [7.152.185.214])
	by mail.maildlp.com (Postfix) with ESMTPS id EAB4640561;
	Wed,  9 Dec 2026 15:50:51 +0800 (CST)
Received: from [10.174.176.104] (10.174.176.104) by
 whupemk100006.china.huawei.com (7.152.185.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:50:50 +0800
Message-ID: <78c4de2e-ed84-4f77-a7cb-550bdf6c5a35@huawei.com>
Date: Wed, 9 Dec 2026 15:50:49 +0800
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
Subject: Re: [PATCH 3/6] rv: Show the mixed enable state of containers
To: Gabriele Monaco <gmonaco@redhat.com>, Wei Li <liwei1412@hotmail.com>,
	Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
CC: <linux-trace-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <CY8PR19MB70098BF493A3B67418C7B9ABB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB70099F2263C408361053B295B7682@CY8PR19MB7009.namprd19.prod.outlook.com>
 <9d23c0a68ae574f0c124da238d8ebf676d152039.camel@redhat.com>
Content-Language: en-US
In-Reply-To: <9d23c0a68ae574f0c124da238d8ebf676d152039.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk100006.china.huawei.com (7.152.185.214)



在 2026/11/21 22:43, Gabriele Monaco 写道:
> On Wed, 2026-11-04 at 17:21 +0800, Wei Li wrote:
> ...
>> +enum rv_monitor_state {
>> + RV_MON_DISABLED = 0,
>> + RV_MON_ENABLED = 1,
>> + RV_MON_MIXED = 2,
>> +};
>> +
>>  struct rv_monitor {
>>   const char *name;
>>   const char *description;
>> - bool enabled;
>> + enum rv_monitor_state enabled;
>>   int (*enable)(void);
>>   void (*disable)(void);
>>   void (*reset)(void);
>> diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
>> index 4e689d4590ae..7846e4092b9c 100644
>> --- a/kernel/trace/rv/rv.c
>> +++ b/kernel/trace/rv/rv.c
>> @@ -235,12 +235,15 @@ bool rv_is_container_monitor(struct rv_monitor *mon)
>>  static ssize_t monitor_enable_read_data(struct file *filp, char __user
>> *user_buf, size_t count,
>>   loff_t *ppos)
>>  {
>> + const char set_to_char[3] = { '0', '1', 'X' };
> 
> Real nit, but nothing ensures these match the enum fields although they should,
> you could use a designated initializer:
> 
>   { [RV_MON_DISABLED] = '0', .. [RV_MON_MIXED] = 'X' }

Hi Gabriele,

Thanks for the detailed review, i will use designated initializers in v2.

> 
>>   struct rv_monitor *mon = filp->private_data;
>> - const char *buff;
>> + char buff[2];
>>  
>> - buff = mon->enabled ? "1\n" : "0\n";
>> + guard(mutex)(&rv_interface_lock);
>> + buff[0] = set_to_char[mon->enabled];
>> + buff[1] = '\n';
>>  
>> - return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff)+1);
>> + return simple_read_from_buffer(user_buf, count, ppos, buff, 2);
> 
> Why don't you use sizeof(buf) here?

Will change it to sizeof(buff).

> 
>>  }
>>  
>>  /*
>> @@ -269,10 +272,22 @@ static int __rv_disable_monitor(struct rv_monitor *mon,
>> bool sync)
>>  
>>  static void rv_disable_single(struct rv_monitor *mon)
>>  {
>> + struct rv_monitor *cntr = mon->parent;
>> + struct rv_monitor *p = cntr;
>> +
>>   __rv_disable_monitor(mon, true);
>> + if (!cntr)
>> + return;
>> + cntr->enabled = 0;
> 
> Do you mean RV_MON_DISABLED?
> You added the enum which is nice, don't rely on magic numbers.

Will use the enum constants instead of magic numbers.

> 
>> + list_for_each_entry_continue(p, &rv_monitors_list, list) {
>> + if (p->parent != cntr)
>> + break;
>> + if (p->enabled)
>> + cntr->enabled = 2;
> 
> Do you mean RV_MON_MIXED?

Will fix.

> 
>> + }
>>  }
>>  
>> -static int rv_enable_single(struct rv_monitor *mon)
>> +static int __rv_enable_monitor(struct rv_monitor *mon)
>>  {
>>   int retval;
>>  
>> @@ -289,6 +304,27 @@ static int rv_enable_single(struct rv_monitor *mon)
>>   return retval;
>>  }
>>  
>> +static int rv_enable_single(struct rv_monitor *mon)
>> +{
>> + struct rv_monitor *cntr = mon->parent;
>> + struct rv_monitor *p = cntr;
>> + int retval;
>> +
>> + retval = __rv_enable_monitor(mon);
>> +
>> + if (!retval && cntr) {
>> + cntr->enabled = 1;
> 
> Do you mean RV_MON_ENABLED?

Will fix.

> 
>> + list_for_each_entry_continue(p, &rv_monitors_list, list) {
>> + if (p->parent != cntr)
>> + break;
>> + if (!p->enabled)
>> + cntr->enabled = 2;
> 
> Do you mean RV_MON_MIXED?

Will fix.

> 
>> + }
>> + }
>> +
>> + return retval;
>> +}
> 
> I need to test it, but at first it looks good and sounds like a nice addition.

I will address all the comments and send v2.


Thanks,
Wei

> 
> Thanks,
> Gabriele

