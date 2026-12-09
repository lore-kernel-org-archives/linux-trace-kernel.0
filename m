Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802668;
	b=RaPNwmy8JnUS4DPDXJFbR/02xwiepoiUNlGJT1gJLlmiD+sgIXGkA4aVNuH8NCJFQv0W
	 d3CNrqi+ggdWqtiWGhh39BbuZrofYxtB6WQzFZOn97kIm/Y/iqJ61nLe11+JpnzLdguKI
	 znjY63NblTOtBdhc0WqoliSOIqHQOxAZY4ff1+0R3PigT+KP/Y4a9kh6LDzkzNXNmllEG
	 4xFDx0C9RN8fqWx6l8fKvFrznPLJrs5xxfOaEiQnMxTH1A/sp0TO3j0voVGtNAabfWxDy
	 uokrJ85BQumH9uAy1hQy2dUtk5CB4/C5U/PY6kX9eEmVhGjbbUhaHwnTUS/e0oJgOAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802668;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:CC:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=0MF/fAaQJpHVUd2On3FrIygvK8bYfDOo4AbYFiBZAyE=;
	b=jI1l08/pPaj9/YttsN1Ltq8NCR0H2uJv3D+RMWrPQZ0muda35CyZHZ/ntFEgrJDkl3Fl
	 iV/r98QYGp4ZOxMz9RuG8Ka4FmDY43bHfHce61Dy8AN12YhmUJQokdatDrI9wCAMp/XW7
	 O4IcYLCSqY9I1bppMlOhexV3+Uul+UImlU2rxv+ApA4MmBYNkoLI9oHByItTqQMZKGCyE
	 EQOJncF9tik/jF+OSxbdaY1qY/8z+ciqNNiEhN36LASlJtpJVbCygkIRLc7P9r20NBKtR
	 Ymy2c+pbQsy0Gj9pt9ft/lGA38laDky3f+sbNgNs3UUh8f36rNrmEVf0YZ2cJx2bU0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=fEJJRCcp;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6147606A31D;
	Wed,  9 Dec 2026 07:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6147606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=fEJJRCcp
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=0MF/fAaQJpHVUd2On3FrIygvK8bYfDOo4AbYFiBZAyE=;
	b=fEJJRCcpbLTUCT4887TSfDq9aub1tgpRo7y6bGkNqlFz4p0lIYcJ4XyhdFSF2E1hPmp+Bz1Li
	kChCtF+47DCXKujdBBkph+vk00CBWaSQGbjvh2Jd85LcCkiVlG1rK8cOZfpEMM0hRgjF325km5f
	s6QnTrIbkbN4bH2WZGz8Gkk=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jknzf1Jd4zcb2j;
	Wed,  9 Dec 2026 15:49:34 +0800 (CST)
Received: from whupemk100006.china.huawei.com (unknown [7.152.185.214])
	by mail.maildlp.com (Postfix) with ESMTPS id 57B6140579;
	Wed,  9 Dec 2026 15:51:05 +0800 (CST)
Received: from [10.174.176.104] (10.174.176.104) by
 whupemk100006.china.huawei.com (7.152.185.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:51:03 +0800
Message-ID: <a8414668-7c70-4bf0-b4c4-aac80735612f@huawei.com>
Date: Wed, 9 Dec 2026 15:51:02 +0800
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
Subject: Re: [PATCH 5/6] tools/rv: Parse the mixed enable state of containers
To: Gabriele Monaco <gmonaco@redhat.com>, Wei Li <liwei1412@hotmail.com>,
	Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
CC: <linux-trace-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <CY8PR19MB70098BF493A3B67418C7B9ABB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB700974075298C61A1DB70C3EB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
 <7b5bbd08396e7478b68c941f1f20e111a1623869.camel@redhat.com>
Content-Language: en-US
In-Reply-To: <7b5bbd08396e7478b68c941f1f20e111a1623869.camel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk100006.china.huawei.com (7.152.185.214)



在 2026/11/23 16:24, Gabriele Monaco 写道:
> On Wed, 2026-11-04 at 17:21 +0800, Wei Li wrote:
>> From: Wei Li <liwei391@huawei.com>
> ...
> 
>> --- a/tools/verification/rv/src/in_kernel.c
>> +++ b/tools/verification/rv/src/in_kernel.c
>> @@ -29,21 +29,38 @@ static char *config_reactor;
>>   *
>>   * __does not log errors.
>>   *
>> - * Returns the current status, or -1 if the monitor does not exist,
>> - * __hence not logging errors.
>> + * Returns 0 if disabled, 1 if enabled, 2 if a container with children
>> + * in mixed states, or -1 if the monitor does not exist, __hence not
>> + * logging errors.
> 
> Instead of documenting the meaning of integers, why don't you copy the
> enum here too?
> It doesn't necessarily need to match (that is, obviously use the same,
> but if it ever diverges, nothing is going to happen). I think it gets
> more readable.

Hi Gabriele,

OK, I will use the enum directly.

> 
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
>> +		enabled = 0;
>> +		break;
>> +	case '1':
>> +		enabled = 1;
>> +		break;
>> +	case 'X':
>> +		enabled = 2;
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
>> @@ -370,7 +387,8 @@ int ikm_list_monitors(char *container)
>>  			list_monitor = 1;
>>  			printf("%s%-*s %s %s\n", indent ? " - " : "",
>>  			       indent ? MAX_DA_NAME_LEN - 3 :
>> MAX_DA_NAME_LEN,
>> -			       ikm.name, ikm.desc, ikm.enabled ? "[ON]" :
>> "[OFF]");
>> +			       ikm.name, ikm.desc,
>> +			       ikm.enabled == 2 ? "[MIX]" : ikm.enabled ?
>> "[ON]" : "[OFF]");
> 
> This double ternary operator needs parentheses, otherwise we are relying
> on some non-trivial operator precedence rules.

Will fix in v2.


Thanks,
Wei

> 
> Thanks,
> Gabriele

