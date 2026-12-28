Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462095;
	b=vQyaLk6EI1OO/ts77D2kzfFs9AlkKBfYRBcB3vEnoB4iwcbBMfvOyLhPq3J9ygfNufrB
	 GhLgp5dhnFyx3HrHqo7rKlBxkwlQGDjohXAPFPLWd1r/X0HVpu0RK6OwOVIwfj0wYn9B5
	 mg3w3MagWSylssRmiZicRpPDOU3TDYiX5oNgxZIRHiz/6QmvKLbu0hovPfbx5ZwdzW9Ou
	 H1WVCduqHFtJ2Q6WfPWKZ6ffrf5QXXg+1PGwt0JKEBDemGNBU7dPE4NXDPFVpmKWbHZPO
	 tBwIK+eY9dK+KDZG0vH9WVH+FDW5YnvohAYHtcuCU7qKVYA+pEy3tSelHVBs+tgOnBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462095;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=b9ahCP/ft+M83fsAxkYIDOuM6qSuKvw1Cn9l+SZZ4Vo=;
	b=Ptg4cBwnwpnTuNT6czFRsnhATOXSlEZkjj1qOkVjA28sV05xIcM7JdRLkB6eUtJOS0FN
	 zL5VDKuWTnPmHuFX1kHks92fDpLg0R8der8BpaXh572CHbc1CKITlmZiLm5IOAfMaAxyC
	 7KRX6wbmEe5EdYLms0vX7UhSyzS6PBUJU+uJfvECg6ZAS1Da1Wp4x1VgsgT8QC3t+NtBs
	 qYKEsGYav/qwF/SSIkqjWWB3R17fsX/wdOfdW+IDDkBEGpl64UT9wERFhcMxL1SfuaeUC
	 ecu0Lu8CAUMVOVDu811SwmnNhzDD4d3Qvq2qEc6IDJ2+t4xs1plPWm1U8oVNqGA2v3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Vrl6rTLn;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB421606A68D;
	Mon, 28 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB421606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Vrl6rTLn
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=b9ahCP/ft+M83fsAxkYIDOuM6qSuKvw1Cn9l+SZZ4Vo=;
	b=Vrl6rTLnOQ/4DFVa+NoNmkqODjtgocXL9K8o8wN3QgcVr1XZUskHmIJAJMONYxpdY/ATPM99M
	XWBim0JMKDBcpMsTLfhKCZxNMqJlLV5IMTEpc7dQKjVOLI4akNDxF//Mssmm6cuTzoFGYmTA2Yk
	lcG7POhVxL41r/T/cQF7cjU=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jybgP29Cjz1T4G4;
	Mon, 28 Dec 2026 20:46:25 +0800 (CST)
Received: from whupemk100006.china.huawei.com (unknown [7.152.185.214])
	by mail.maildlp.com (Postfix) with ESMTPS id 84ABE40561;
	Mon, 28 Dec 2026 20:48:02 +0800 (CST)
Received: from [10.174.176.104] (10.174.176.104) by
 whupemk100006.china.huawei.com (7.152.185.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 20:47:53 +0800
Message-ID: <7df2c123-be1b-4daa-822a-0dc9a37b50c2@huawei.com>
Date: Mon, 28 Dec 2026 20:47:52 +0800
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
Subject: Re: [PATCH v2 3/6] rv: Show the mixed enable state of containers
To: Gabriele Monaco <gmonaco@redhat.com>, Wei Li <liwei1412@hotmail.com>,
	Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
CC: <linux-trace-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB700992057F5C198A2C2DCD4CB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <40dd2275548480b8ee969c0d40c0f0cf798e0e33.camel@redhat.com>
From: "liwei (GF)" <liwei391@huawei.com>
Content-Language: en-US
In-Reply-To: <40dd2275548480b8ee969c0d40c0f0cf798e0e33.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemk100006.china.huawei.com (7.152.185.214)



在 2026/12/14 22:57, Gabriele Monaco 写道:
> On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
>> From: Wei Li <liwei391@huawei.com>
>>
>> The enable file of a container reports 0 or 1 only currently. A
>> partially enabled container is indistinguishable from a fully enabled
>> one. Tracefs draws this distinction with the "X" value in
>> system_enable_read().
>>
>> Turn the enabled field into enum rv_monitor_state.  Refresh the
>> container state when a nested monitor is enabled or disabled.
>>
>> Signed-off-by: Wei Li <liwei391@huawei.com>
>> ---
>>  include/linux/rv.h   | 12 ++++++++-
>>  kernel/trace/rv/rv.c | 59 +++++++++++++++++++++++++++++++++++---------
>>  2 files changed, 59 insertions(+), 12 deletions(-)
>>
>> diff --git a/include/linux/rv.h b/include/linux/rv.h
>> index 541ba404926a..37ca94d3c4a4 100644
>> --- a/include/linux/rv.h
>> +++ b/include/linux/rv.h
>> @@ -136,10 +136,20 @@ struct rv_reactor {
>>  };
>>  #endif
>>  
>> +/*
>> + * Monitor state. A plain monitor is either disabled or enabled. A container
>> + * monitor tracks its children, may be mixed if only some are.
> 
> A bit clearer: "may be mixed if they have different states"

Hi Gabriele,

Accepted, has been taken in v3.

>> + */
>> +enum rv_monitor_state {
>> +	RV_MON_DISABLED		= 0,
>> +	RV_MON_ENABLED		= 1,
>> +	RV_MON_MIXED		= 2,
>> +};
>> +
> 
> This is a matter of preference, but technically we don't even need to define the
> values here. The compiler will assign 0,1,2 nonetheless.
> I'd say, not giving explicit values might prevent the next developer (/cough/,
> agent) from using straight numbers.
> 
> The standard mandates the first element (disabled) is 0, but if you want to be
> pedantic, you can keep that one initialised to 0 since we are still using it as
> a boolean in some places.
> (Or change these places to check for enabled != DISABLED)

Accepted, has been taken in v3.

> 
>>  struct rv_monitor {
>>  	const char		*name;
>>  	const char		*description;
>> -	bool			enabled;
>> +	enum rv_monitor_state	enabled;
>>  	int			(*enable)(void);
>>  	void			(*disable)(void);
>>  	void			(*reset)(void);
>> diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
>> index 4e689d4590ae..0cb786aa2961 100644
>> --- a/kernel/trace/rv/rv.c
>> +++ b/kernel/trace/rv/rv.c
>> @@ -235,12 +235,16 @@ bool rv_is_container_monitor(struct rv_monitor *mon)
>>  static ssize_t monitor_enable_read_data(struct file *filp, char __user
>> *user_buf, size_t count,
>>  					loff_t *ppos)
>>  {
>> +	const char set_to_char[3] = {[RV_MON_DISABLED] = '0',
>> [RV_MON_ENABLED] = '1',
>> +		[RV_MON_MIXED] = 'X'};
> 
> You don't need to specify the 3.
> Also, if you run this through clang_formatter you get a nicer:
> 
> 	const char set_to_char[] = { [RV_MON_DISABLED] = '0',
> 				     [RV_MON_ENABLED] = '1',
> 				     [RV_MON_MIXED] = 'X' };
> 

Accepted, both taken in v3.

> 
>>  	struct rv_monitor *mon = filp->private_data;
>> -	const char *buff;
>> +	char buff[2];
>>  
>> -	buff = mon->enabled ? "1\n" : "0\n";
>> +	guard(mutex)(&rv_interface_lock);
> 
> Sashiko pointed this out too, there's no need to hold the lock after reading
> mon->enabled.
> 
> Even if there's a racing change, holding the lock longer doesn't really make the
> value more meaningful to userspace.

Understood, will just hold the lock when reading mon->enabled.

Thanks,
Wei

