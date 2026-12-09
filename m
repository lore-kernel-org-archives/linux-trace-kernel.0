Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802622;
	b=dhAotFGXy5IJk1Z4N4Dxvrn5udJtTKjrslX+ItBSYK1oGoakt73fD/IZh8IPJ9EwPxR+
	 14QGhIIj6Av3i7KYMLLoKmXOUV+0YhjPXmLogBC+M384dyXqU6hDVtP/+lwGyEym/hAff
	 sVm7xqt8LtedpId7u+zsbRuJcfg2y/bh95tKeMkQva4BTtAhCknLRtd5Dd/bXZ7fTVGe1
	 hXbMe2tSsvwsRytGlerAijEpQYqd6INA0aqkuTG4Ch77YVjWTMu8Wlj5I8SriODHuW6ck
	 dgBe6infBzCIudXgSrAKw823N0y31WU8uESaVAHj2tHYIDPdFqQkBQO9DHRErUe8oNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802622;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:CC:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=niAjZsOtCFwX/txpKTxq6n4F+he0TZMmOZvfUJAbm34=;
	b=ywudBRa3wyM0Zek3hDCwy0eHqXxO6kNe8xZvwcvG0/jUpOtjpQzSy5YD+HOby1iTDkux
	 nDIqWH0PJeoJTKgJ1jIVE1BglptyR4iZXfvR/US5lFQvZZxbLPFafgkiYT0SrkVjKbAEh
	 XW3B3Tjoj8mwrzcAcGY5DSgzF2PcLBxeru7txqQtgo61Idp8RAoZFykObtnMb7ajImJY/
	 gjNvaNp2dn2ILns4NEiZoqVtYe4oHTXmNq0/OAHvRrG3PlnQwCn1kxJg4t9L1lTwzT+1i
	 5E9vSTyt6mIjKXq6YeH5eTPVVdyghO6g/SCyjU9674Ac31vWGy9uP32G6Si2Gt+6z8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4YY653nb;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BFA606A32D;
	Wed,  9 Dec 2026 07:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67BFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4YY653nb
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=niAjZsOtCFwX/txpKTxq6n4F+he0TZMmOZvfUJAbm34=;
	b=4YY653nbSncG166v0iiSPrrfMlzsg+6MKvRHTDmvFzW1roWf2CY4wrohQd4ENuuVRlJVmu2kg
	g39aWLKWVA1LnPuD43l+BtIMamE+MRoeZ8s+YQDNupQ8ieaNjGwnCQs9bBNvGI65GiIvBEpAcYI
	AxzaAo4s62GxvdnX3B768cY=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jknym5LKyzKm6b;
	Wed,  9 Dec 2026 15:48:48 +0800 (CST)
Received: from whupemk100006.china.huawei.com (unknown [7.152.185.214])
	by mail.maildlp.com (Postfix) with ESMTPS id 1954740572;
	Wed,  9 Dec 2026 15:50:18 +0800 (CST)
Received: from [10.174.176.104] (10.174.176.104) by
 whupemk100006.china.huawei.com (7.152.185.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:50:16 +0800
Message-ID: <9d766e1a-7800-47a9-ba6d-254d6edfb243@huawei.com>
Date: Wed, 9 Dec 2026 15:50:15 +0800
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
Content-Language: en-US
In-Reply-To: <adf958e52bab320a5568ae5786435979d9a904a1.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk100006.china.huawei.com (7.152.185.214)



在 2026/11/23 16:19, Gabriele Monaco 写道:
> On Wed, 2026-11-04 at 17:21 +0800, Wei Li wrote:
>> From: Wei Li <liwei391@huawei.com>
>>
>> The reactor swap inlines the disable-update-re-enable pattern in
>> monitor_swap_reactors_single(). The nested flag splits one helper into
>> two behaviors. The container path re-enables every nested monitor,
>> including the ones the user left off. This abnormal logic seems to be a
>> temporary strategy from the comments.
>>
>> Add rv_update_monitor() helper with callback for generic update
>> processing. A monitor is updated with it quiesced and keeps its enabled
>> state, including the children of a container.
>>
>> Signed-off-by: Wei Li <liwei391@huawei.com>
>> ---
>>  kernel/trace/rv/rv.c          | 49 +++++++++++++++++++++++++++++++++++
>>  kernel/trace/rv/rv.h          |  2 ++
>>  kernel/trace/rv/rv_reactors.c | 34 +++++-------------------
>>  3 files changed, 58 insertions(+), 27 deletions(-)
>>
>> diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
>> index 29f155c6968b..4e689d4590ae 100644
>> --- a/kernel/trace/rv/rv.c
>> +++ b/kernel/trace/rv/rv.c
>> @@ -289,6 +289,19 @@ static int rv_enable_single(struct rv_monitor *mon)
>>  	return retval;
>>  }
>>  
>> +static int rv_update_single(struct rv_monitor *mon, rvmon_update_fn_t update,
>> void *data)
> 
> So are you passing a function and a void* only not to export enable/disable
> functions?
> It's probably simpler if you handle this directly in rv_reactors.c
> Kinda like it is right now but with your new logic.
> 

Hi Gabriele,

It's not so much about avoiding exporting the enable/disable functions. The idea was
to abstract this as a monitor update method, which in principle isn't limited to the
reactor updating — I think that's a more generic and elegant design in the kernel. I'd
greatly appreciate hearing your thoughts on this approach.


Thanks,
Wei

> Thanks,
> Gabriele
> 
>> +{
>> +	int retval = 0;
>> +	int enabled;
>> +
>> +	enabled = __rv_disable_monitor(mon, true);
>> +	update(mon, data);
>> +	if (enabled)
>> +		retval = rv_enable_single(mon);
>> +
>> +	return retval;
>> +}
>> +
>>  static void rv_disable_container(struct rv_monitor *mon)
>>  {
>>  	struct rv_monitor *p = mon;
>> @@ -321,6 +334,22 @@ static int rv_enable_container(struct rv_monitor *mon)
>>  	return retval;
>>  }
>>  
>> +static int rv_update_container(struct rv_monitor *mon, rvmon_update_fn_t
>> update, void *data)
>> +{
>> +	struct rv_monitor *p = mon;
>> +	int retval = 0;
>> +
>> +	list_for_each_entry_continue(p, &rv_monitors_list, list) {
>> +		if (retval || p->parent != mon)
>> +			break;
>> +		retval = rv_update_single(p, update, data);
>> +	}
>> +	if (retval)
>> +		rv_disable_container(mon);
>> +	update(mon, data);
>> +	return retval;
>> +}
>> +
>>  /**
>>   * rv_disable_monitor - disable a given runtime monitor
>>   * @mon: Pointer to the monitor definition structure.
>> @@ -355,6 +384,26 @@ int rv_enable_monitor(struct rv_monitor *mon)
>>  	return retval;
>>  }
>>  
>> +/**
>> + * rv_update_monitor - update and reenable a given runtime monitor
>> + * @mon: Pointer to the monitor definition structure.
>> + * @update: Pointer to the monitor update callback.
>> + * @data: Context data passed to the update().
>> + *
>> + * Returns 0 on success, error otherwise.
>> + */
>> +int rv_update_monitor(struct rv_monitor *mon, rvmon_update_fn_t update, void
>> *data)
>> +{
>> +	int retval;
>> +
>> +	if (rv_is_container_monitor(mon))
>> +		retval = rv_update_container(mon, update, data);
>> +	else
>> +		retval = rv_update_single(mon, update, data);
>> +
>> +	return retval;
>> +}
>> +
>>  /*
>>   * interface for enabling/disabling a monitor.
>>   */
>> diff --git a/kernel/trace/rv/rv.h b/kernel/trace/rv/rv.h
>> index 2c0f51ff9d5c..d0e89b8a66ac 100644
>> --- a/kernel/trace/rv/rv.h
>> +++ b/kernel/trace/rv/rv.h
>> @@ -26,8 +26,10 @@ extern struct mutex rv_interface_lock;
>>  extern struct list_head rv_monitors_list;
>>  
>>  struct dentry *get_monitors_root(void);
>> +typedef void (rvmon_update_fn_t)(struct rv_monitor *mon, void *data);
>>  int rv_disable_monitor(struct rv_monitor *mon);
>>  int rv_enable_monitor(struct rv_monitor *mon);
>> +int rv_update_monitor(struct rv_monitor *mon, rvmon_update_fn_t update, void
>> *data);
>>  bool rv_is_container_monitor(struct rv_monitor *mon);
>>  bool rv_is_nested_monitor(struct rv_monitor *mon);
>>  
>> diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
>> index ea52f50e6453..06f21bcdd6cf 100644
>> --- a/kernel/trace/rv/rv_reactors.c
>> +++ b/kernel/trace/rv/rv_reactors.c
>> @@ -177,45 +177,25 @@ static const struct seq_operations
>> monitor_reactors_seq_ops = {
>>  	.show	= monitor_reactor_show
>>  };
>>  
>> -static void monitor_swap_reactors_single(struct rv_monitor *mon,
>> -					 struct rv_reactor *reactor,
>> -					 bool nested)
>> +static void monitor_update_reactor(struct rv_monitor *mon, void *data)
>>  {
>> -	bool monitor_enabled;
>> +	struct rv_reactor *reactor = data;
>>  
>> -	/* nothing to do */
>> -	if (mon->reactor == reactor)
>> +	if (mon->reactor == data)
>>  		return;
>>  
>> -	monitor_enabled = mon->enabled;
>> -	if (monitor_enabled)
>> -		rv_disable_monitor(mon);
>> -
>>  	mon->reactor = reactor;
>>  	mon->react = reactor->react;
>> -
>> -	/* enable only once if iterating through a container */
>> -	if (monitor_enabled && !nested)
>> -		rv_enable_monitor(mon);
>>  }
>>  
>>  static void monitor_swap_reactors(struct rv_monitor *mon, struct rv_reactor
>> *reactor)
>>  {
>> -	struct rv_monitor *p = mon;
>> -
>> -	if (rv_is_container_monitor(mon))
>> -		list_for_each_entry_continue(p, &rv_monitors_list, list) {
>> -			if (p->parent != mon)
>> -				break;
>> -			monitor_swap_reactors_single(p, reactor, true);
>> -		}
>>  	/*
>> -	 * This call enables and disables the monitor if they were active.
>> -	 * In case of a container, we already disabled all and will enable
>> all.
>> -	 * All nested monitors are enabled also if they were off, we may
>> refine
>> -	 * this logic in the future.
>> +	 * Update the reactor with the monitor quiesced: enabled monitors are
>> +	 * disabled, updated and re-enabled, disabled ones are only updated.
>> +	 * Children of a container keep their enabled state.
>>  	 */
>> -	monitor_swap_reactors_single(mon, reactor, false);
>> +	rv_update_monitor(mon, monitor_update_reactor, reactor);
>>  }
>>  
>>  static ssize_t
> 

