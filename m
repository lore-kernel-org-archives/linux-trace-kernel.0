Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463568;
	b=gsL800HDQSYrSxXBE3TqhqyngyiB9TxCcco79slRZr9nH+z5175KcejLIiN1Sntpfxfx
	 xMXy+qP2iH62c4WlkImO0n0N2carTh5fdzA3ikexWUPGlGDc4xkqxFWan9WaMVkQpgSwl
	 kHXQtwYn1H7DnTWKvBLJDDp3JKyaiRLSjbtaRzLuwKVGwCC00UUQ9l3UFX1pC7/g1T6ph
	 KuzSLUfGVIRkqoxG5hDQD9mJr5A+rXvSB1DOCxM6T3hvLztLP8iQ2+RHuvw137MyF+YJx
	 oWZzGBvyAcrCcXVqijNde6rj9rdiwxbpZHuAwee0cJqek5QKVIoWwSgW5WgF/wqGWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463568;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=s+hwDoyAIkEevU3MKMRtDVCo+HYIqbzEK7+qKDH8r2M=;
	b=tLGdVoPjXFF3m5CaFDrd/cT9NotOSdWZcW+sOO7N7ryrr8STE0UOBNf/3A18B0NfBJv7
	 k11d1cG583B83jnBXesmz1y/sCRx+3KV5Z+1IuL692+EWEumkoIO/FFsitiPvR8GbdYFc
	 wczCOVKvhB8I0ei6VU0oM78guknsEsdFmeVjXI5Cf2v/zY6vbBDQ/JuLuGIHM08y4zmuH
	 hIxgNmOSGvjkbTj8sLuWaDlLHS4pN5/Gx2oazteytQya6mCywklD3/ogtc8MZJmLwuIPh
	 adASLa28X0miag+tJ8MMwqZEaz5huyL/TiKJB7lKOa39XvP/noXgWeiuh0+ZWl39mtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=KPV9z4KC;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4977B606A31F;
	Mon, 28 Dec 2026 13:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4977B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=KPV9z4KC
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=s+hwDoyAIkEevU3MKMRtDVCo+HYIqbzEK7+qKDH8r2M=;
	b=KPV9z4KCGZ4fJmup4TxthlwqEEJ6LAfLXiroxCzsWRIKwblRxHvaVXcAxuyppDNqLv+pS+0ig
	LPmEtP/Sdb5QvbkEIO5XdgEdZ5/RUiJEjrc6PS6DwjUm+cChVXCjkcF06VjlwRawujwEhBEFt0b
	Q1U3IjdFVlJIDBEeChKIQUU=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jycCq4Lw0z1T4ft;
	Mon, 28 Dec 2026 21:11:03 +0800 (CST)
Received: from whupemk100006.china.huawei.com (unknown [7.152.185.214])
	by mail.maildlp.com (Postfix) with ESMTPS id D4AD140561;
	Mon, 28 Dec 2026 21:12:40 +0800 (CST)
Received: from [10.174.176.104] (10.174.176.104) by
 whupemk100006.china.huawei.com (7.152.185.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 21:12:38 +0800
Message-ID: <c62fd02e-8a0c-4f61-b152-3adeb819343a@huawei.com>
Date: Mon, 28 Dec 2026 21:12:37 +0800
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
Subject: Re: [PATCH v2 5/6] tools/rv: Parse the mixed enable state of
 containers
To: Gabriele Monaco <gmonaco@redhat.com>, Wei Li <liwei1412@hotmail.com>,
	Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
CC: <linux-trace-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB7009CD286453BD7F1660DAA1B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <9726d5917977df7544654d84d6882b01eaff3749.camel@redhat.com>
From: "liwei (GF)" <liwei391@huawei.com>
Content-Language: en-US
In-Reply-To: <9726d5917977df7544654d84d6882b01eaff3749.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemk100006.china.huawei.com (7.152.185.214)



在 2026/12/15 16:08, Gabriele Monaco 写道:
> On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
>> From: Wei Li <liwei391@huawei.com>
>>
>> A container reports "X" in its enable file when its children have mixed
>> states. The rv tool fails to list or start such a container.
>>
>> __ikm_read_enable() cannot parse "X" now and returns -1. 'rv list'
>> skips the container line and reports "error reading". 'rv mon' takes -1
>> as a true value and reports a spurious "already enabled" info.
> 
> Sashiko complains about this, although it misses the point.
> 
> Here you say rv mon reports a spurious "already enabled" because -1 is true,
> also 2 is true so it still reports the exact same, doesn't it?
> 
> I believe that's correct behaviour, if the rv tool skips enabled monitors, it
> should skip also mixed ones.
> The "already enabled" there isn't spurious, the error is (but rv mon doesn't
> quite care about it, and that's ok). I would simply say something like:
> "'rv mon' interprets a mixed state as a true value, so it prevents enabling
> containers in the mixed state".
> 
> But move it to the next paragraph, that's not a /problem/ your commit fixes (the
> behaviour remains the same), but rather an information on the intent of your
> commit, that fits better with the results (rv list now accepts X).
> 
>>
>> Add support of parsing the mixed enable state of containers. Show a
>> mixed container as [MIX] in 'rv list'.
>>
>> Signed-off-by: Wei Li <liwei391@huawei.com>
>> ---
>>  tools/verification/rv/src/in_kernel.c | 40 +++++++++++++++++++++++----
>>  tools/verification/rv/tests/rv_list.t |  2 +-
>>  2 files changed, 35 insertions(+), 7 deletions(-)
>>
>> diff --git a/tools/verification/rv/src/in_kernel.c
>> b/tools/verification/rv/src/in_kernel.c
>> index e6dea4040f8f..2c54a9a5c03b 100644
>> --- a/tools/verification/rv/src/in_kernel.c
>> +++ b/tools/verification/rv/src/in_kernel.c
>> @@ -24,26 +24,52 @@ static int config_trace;
>>  static char *config_initial_reactor;
>>  static char *config_reactor;
>>  
>> +/*
>> + * Monitor state. A plain monitor is either disabled or enabled. A container
>> + * monitor tracks its children, may be mixed if only some are.
>> + */
>> +enum rv_monitor_state {
>> +	RV_MON_DISABLED		= 0,
>> +	RV_MON_ENABLED		= 1,
>> +	RV_MON_MIXED		= 2,
>> +};
> 
> Same comments from 3/6 apply here, you can drop the numbers (or keep only 0, be
> consistent).

Hi Gabriele,

Accepted, has been taken in v3 too.

> 
>> +
>>  /*
>>   * __ikm_read_enable - reads monitor's enable status
>>   *
>>   * __does not log errors.
>>   *
>> - * Returns the current status, or -1 if the monitor does not exist,
>> + * Returns enum rv_monitor_state, or -1 if the monitor does not exist,
>>   * __hence not logging errors.
>>   */
>>  static int __ikm_read_enable(char *monitor_name)
>>  {
>>  	char path[MAX_PATH];
>> -	long long enabled;
>> -	int retval;
>> +	char *buffer;
>> +	int enabled;
>>  
>>  	snprintf(path, MAX_PATH, "rv/monitors/%s/enable", monitor_name);
>>  
>> -	retval = tracefs_instance_file_read_number(NULL, path, &enabled);
>> -	if (retval < 0)
>> +	buffer = tracefs_instance_file_read(NULL, path, NULL);
>> +	if (!buffer)
>>  		return -1;
>>  
>> +	switch (buffer[0]) {
>> +	case '0':
>> +		enabled = RV_MON_DISABLED;
>> +		break;
>> +	case '1':
>> +		enabled = RV_MON_ENABLED;
>> +		break;
>> +	case 'X':
>> +		enabled = RV_MON_MIXED;
>> +		break;
>> +	default:
>> +		enabled = -1;
>> +	}
>> +
>> +	free(buffer);
>> +
>>  	return enabled;
>>  }
>>  
>> @@ -343,6 +369,8 @@ static int ikm_has_id(char *monitor_name)
>>   */
>>  int ikm_list_monitors(char *container)
>>  {
>> +	const char *set_to_string[3] = {[RV_MON_DISABLED] = "[OFF]",
>> [RV_MON_ENABLED] = "[ON]",
>> +		[RV_MON_MIXED] = "[MIX]"};
> 
> And here, you can format it nicer with clang-format.

Yes, I have made it nicer in v3.

The number of set_to_string[] entries was retained, as I noticed that
removing them would trigger a checkpatch.pl warning.

Thanks,
Wei

