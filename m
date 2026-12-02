Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233072;
	b=SNYN7CYJ/Vre8sRMNnRRD+JLieDDlDVi3mkbKhRvZETggLi/UmGCXkePk5UOduWXHUIf
	 0uHmEyCdFM6PG1ZVNu1knnI2yZaTJmxLbJBQqe2PYqAgc+bzylDMGQdnGPL0kR5u523tH
	 S1kb4Vq/M4Fubk1khRuWKfGpfXE7G1QjqJMjbSjRk8XSE2jAFrnm7744PbjTNJbcQDRJX
	 ZwD5BIgwpl6ZZFO9bZJxppkmf9MTAsgnUGvbryvfdRfzOUgRPtO4u6DB217XkyI3SuYbl
	 NrRUefM3o7A7SDnYRYc2YEhjU8rNkIJa4FGFsIemKNtcR1hzEhz78zLeoPlFOcdSQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fFL1O6KUVbehrm1jQC7N/adLY83cbOPMdoxSDqhlq1Y=;
	b=WYOB4AWFVthDIXr0ZI8mONidFzTkkSnM1bVms4C+nbL8yKvqLOZCmRzLn57FCB7EL8dy
	 KZCHzInSv0Ary2sTV47e/5CNkTfCtN/OR1Swdn3ehCXCq26vJvu3a/EZUz3bfeBXHJpIu
	 CwA4UeOlk06l6mzQGK/m9fimymJAhZx2a8Yot7dTsMTJj4ZfwFMh4zlNTb0L+mvi4s4d6
	 5eUVbYpcSmuc3GL2DkgOflYugnI6F2+Z8WvX2+2e+ry4Zb+4vAZQwxs7Ji7VPLDRmd8WM
	 7EKtZqo+q9W+5iwJzWr2ap12Cxfq1wfmcoKOvHrjhiikoH09TWmHSmUfbm9M9O8LgBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VwxSFcXR;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF492606A325
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF492606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VwxSFcXR
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-844a8bf7e25so7464774a34.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796233069; x=1796837869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFL1O6KUVbehrm1jQC7N/adLY83cbOPMdoxSDqhlq1Y=;
        b=VwxSFcXRc7QiivAHeYTmkESO8e98AWG35c6iBUgwKCkxmbSFIrEnWacZOu1Y4B36hW
         eSv3om0RgVjzSP7mgIz6vTQB5QXy4qVOKhSROrGUYKTs9v5vrd8ogu2DB+Dwy9wMwWat
         Brj6+pTyqQjp6eBr5JNdeznSmSKZ3n7zdYD5M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233069; x=1796837869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFL1O6KUVbehrm1jQC7N/adLY83cbOPMdoxSDqhlq1Y=;
        b=1+Cq+UobdIvd5OxvzPoOctHYxPRePkykcZHqrKh/WWWhGWleLo/2V8AcWXf1arK8aQ
         G+zTPVrCwfKhBlMs68EEkWFQIASltTFuM45NdGYnjTL9/eMPlOjw8J3O1CwmgO1x9ysT
         lsVpoFp+npgtPMsfrX5R9mD82Uj6E911Bxm5aljeJUlJO9tiJPzW2aKhM3cMrhHy9T5Y
         w5besOqy6MFyDf+taLEXeuz0Qvx3Ic+ub+aVflyZbWZ10xhH1A0KtXOctRBNHz9Ootf6
         tzyrr37yOX3sdDA0KnppVCpjpMjk9zSSkm13UYmv2SlRfZsuBoN1k6D2mu0YkaqBzN7o
         w8dQ==
X-Forwarded-Encrypted: i=1; AL+hErEN8GkHLOI93DdIvhEdd9Asw9wMBwk/RG0GmPOO1tBW7HGB10xBQo1VAOvFRJYX+FhtXHpP3wH3pn49e6taRaVZqH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8C3jzwkuxo/WgoyPLQYylBDKoJ1nhB91+y/Bp701N/L29gMmjd
	p5sXdkVFyOjtDkF1RkO40wdzU7xPHA7uUGNK1OKXKfKxV2eSy6tnghsXWk/RZllKbbk=
X-Gm-Gg: AZFdTZcs9QFqnJY33dn/Vu4x4QjuoXCl8VJCtG60BJ9T7q9m2qBhZjuV7XrRf7cxaCs
	VWZtSNNhAe8lql2TExIVcBsYf8iStWi/+HOI1g4cxov8wGmH1Zq5VyUfw6TlHKZa7tBIanrGioT
	BoJ6G2+GjhyoZ3Ptj+GH3oa/uH+qtILlHgcJ89Q1c1JpFyBddipGRDRKCXO4hHmAl2lD0QmmJHf
	hvat7FQ0mq/+/inml1xO2v0c0gUM9IRDTTPnuWzATPs5nK6bKdWZsca9O4PyuQypcczDhfx8nxk
	9c8NxsX+BxjO4xvuDuvHgQCxUEj2O6LabbRa8cuCcN3TilrSgMruGDIfa5YONEi5U275itOLMs6
	y/cl/TJk9yAAtvmg/0vBAgOfHiSdYLFcdNsizfjU6a1PUzDtoON44XMNgCUhAtrzGd4C4jjRlAi
	zwzioXRGX7V6QsKKiWb7UImqg6JnSKzrCJ6mJ2B2/UaevzhvVeB6xUIrv7dkcnKX0FTi10BxRyr
	nf9wVAnAnlTpdQCBl9ZeTicKubSXimGEsect/cFuli8YlVMQD7dKoDAQ4RFM/cbw7lr8BFGcesU
	5nUsUHyq4q6oyj/JqYSGLzMQgBFqW2dWriChe9w=
X-Received: by 2002:a05:6830:2309:b0:7f6:ec23:7956 with SMTP id 46e09a7af769-863152f7039mr44215653a34.2.1796233069627;
        Wed, 02 Dec 2026 09:37:49 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316910337sm28533173a34.23.2026.12.02.09.37.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:37:49 -0800 (PST)
Message-ID: <7f316b69-1910-4ec6-87df-0be4db05e362@linuxfoundation.org>
Date: Wed, 2 Dec 2026 10:37:33 -0700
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
Subject: Re: [PATCH] selftests/ftrace: Remove non-existent CONFIG_RESERVE_MEM
 from config
To: Steven Rostedt <rostedt@goodmis.org>,
 "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>
References: <179547315291.329986.16935545207857031949.stgit@devnote2>
 <20261124091833.3c3d705d@gandalf.local.home>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261124091833.3c3d705d@gandalf.local.home>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 07:18, Steven Rostedt wrote:
> On Tue, 24 Nov 2026 07:32:32 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
>> From: Masami Hiramatsu <mhiramat@kernel.org>
>>
>> CONFIG_RESERVE_MEM does NEVER exist in Kconfig. The reserve_mem= boot
>> parameter and reserve_mem_find_by_name() are built unconditionally in
>> mm/memblock.c, and persistent ring buffer instances via trace_instance=
>> do not require a separate Kconfig option either.
>>
>> Remove the non-existent CONFIG_RESERVE_MEM=y entry from the ftrace
>> selftest config fragment and the boottime test README.
>>
>> Fixes: e666e6528359 ("selftests/ftrace: Add generic boot tracing test framework")
>> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
> 
Masami, are you taking this through your tree or do you want me to
pick this up?

thanks,
-- Shuah
