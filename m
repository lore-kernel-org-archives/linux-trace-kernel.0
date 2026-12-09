Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856382;
	b=2u5iJ5oCungxaq86Ejcrd0kKjKOeEKtNgkE3/IkTBfxByFGeuQIAKP7F23/sxPGtFDTa
	 jKqMNsleP/x/04qJIEztgxU+2f/hjHLVENeTsmCNDfWy50lEROowa0j2b/FlPjtMCSQKe
	 oCch+nJeQTzL2EGF1sti0N/Zh6orfgsSJkoPxDl9Lz0nWXl84Jv/vMJ6lZd2e3/hdBNYU
	 8Tc0zIOcQh+VTbmT8fKwJnt+lS/3PdqM8/mNH8hch1i+tT7ZwdHQ3Df0/odXoQeZQmJj3
	 rXrD9KeKxQPMauHCsixd/xIp7d6CHC7LbwIJqNi6CAKGPlfRiPHknr4HFYD/DPh6Ndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856382;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wpi/4KwS4afOXeMYvJcpMZdx9CU/Ry/LzGiN1OBfKkw=;
	b=i/c9aMVnQVlr5ZELMO41PLCnCNI+OpOLBgHNNlx3q83JnneSOuWIdqzf7Dt5pV4ImKPA
	 NghyolsixJvrLs3Oo1ERmGmW768GVsPUQFAG78mXSclBHoPbXlAu+bHGDetGExHqhaUcd
	 95+0Zck7pEuofZNIlYfxok02GRckwkxNmJga8mWYHT7d6Q0JQe9ZRMIJlE4Hhib0dPAWx
	 85KXwIVeLa8xwQ38o/wl0ZD8Nos4KkmYsQ8A9PZYqdDfCNAIsHgmiAX3Qj7CG+dnvKZcg
	 Wmg8rTkf6VXMpW+3lvN+umeoXcO80T108AQLSp+n/OYtI3VCoMpXD6R1n3Vlqq/i8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=djvTRT+U;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="hao/QBov";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FAD606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=djvTRT+U;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hao/QBov
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 79739EC0462
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:46:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Wed, 09 Dec 2026 17:46:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796856381;
	 x=1796942781; bh=wpi/4KwS4afOXeMYvJcpMZdx9CU/Ry/LzGiN1OBfKkw=; b=
	djvTRT+U/WbYEDB7II53MyLekjSxBPCr0mLzRZM1Y/Kyx1i59qftkb8G0b0qCRx7
	zNP+RhqBQi+5hXQEAPs1fTC9b4WMK1KhtrfoWIF6fCyOuTHGeASRu9Jt9F/nw+gr
	/tLJUTfEBwLzAc6OPxSusihFlgVIE8F+UXLEbVBQZxWINPLEYEDEuJXq4k8u5l37
	dOeYZtSsGi3+4KLRHd8NH+lAFHSt9I9x2++890rnYC9kZBxbBPFGBJqHgyAw3JZC
	QJgeOZSlGFTo6CIq6uSYkocJNHn4sDlsGQO98liJbyjtYzfdQpuT/LT7LNnLttP/
	bEQyFMQfCPCTKvjjr76iww==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796856381; x=
	1796942781; bh=wpi/4KwS4afOXeMYvJcpMZdx9CU/Ry/LzGiN1OBfKkw=; b=h
	ao/QBoviG3K6whXwTdK/+LdSzfVgWBsSF07EQtVtjnpqqAa/m7+gQjLuNtPzo5yq
	uG+cWgvaSz9mJuzZ4RCYOdY6ZkPeh2t4HWxIsiha4VaJVcAEGQSCX0dpxj/B3+cC
	Qpev5a1vA6sUwRRlSzjKIh9xN9l+FbrFDoRaILoiYokjSEocq8APOoX+Z1vylLKy
	tp170UNdC2JvbAS60ewpbIwhLLhlko52IIKICeaXlSIkvy1reHH6hSkXGvT5wZ6G
	8nqiR2Y7yd/30mxnkHHCLMGQvFGdVmCuKSsmVr9g+6G87yXJnc9b29d5bXwlGhJE
	s0pxuZ9bToSLiWwtE1jgg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796856381; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LXRyYWNlLWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:sm6XO3KBCQsXD0LbGgXpug3X/b+jzAy4K+/99vCbDlb12FM
	XER94DZLS5JDh8H57j7CnwTF3jfj6nkGYWsI/ftxWsPxo0p0pYxwabUKdowmyrY5
	SYJ2ZjYhdhu/HL5nAgcduZm4Ysn5ZFfFsN6dnV0b9uR7x4+bSajhMV1SL1XSoPrf
	MeX0MT2iTRMutIdZfmaXZFmrxEE8m1y0k9OoN4GAae4c2clYPdzxcZjhCpBUsIvE
	iAtZFM/P+0NeXI4ghwEN3Uj9wK89SIjqv3RiUL+TWLsE/tEws6gjnaYX6nNtNzI/
	aCRgnNAA0uqpOwf/lmR01Nuvf3sEo/us6gmDKmw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:B5eC/nq/2wNHtW06OQyAJA07I/YdJkjBITkFqkbGizc=:JIBw81UJU2euWugc9G744eNIciTvidZl8UiVfh9JDEE=;
X-ME-Sender: <xms:PdoZa-8m5IPRWR2uI5YWrqpzkzx-W36EpgNAaGzLM-wxtXQORlA4GA>
    <xme:PdoZa3qnb00C3VyDzg2pXeQWIBKJdTVPiI23CWRTg6xZzdvXhQYp6Enw4Fc5H8131
    jJLFkSaBv3LqpVQYF2OWpt1mO8465OeLD2PAPvXC7alioYICdmz6OTD>
X-ME-Received: <xmr:PdoZa_kys8-_c2pfu27uvp07crr2eZhZKE7TE1DIw12-MbfFkRTOeG_Z3MStr3l-necD_Dn13e-6qc46sw>
X-ME-Proxy-Cause: dmFkZTF27Hf4n45PBwHkAFKuBbP+QIsYvmYUmXhrSZoDLVy/JC9gedjLsayIpRmxrdXCHz
    M/2ssFBPkRCDD9x+lLzMj8EuAjpqpGIaQgpX6BeEzRRY1V+qi1RAI8aX+7cE7qGScee8mi
    FJOWoKJja5f5bUP+pGxOCly+oUXL74U4qlVzG9hN2KkJtw+TMv/2G0m+8I9Qz1OlMJ81jG
    vwYEqayuGzQnZphW77smX8gZ4gCtGpa36J0wLSR8jpzxNCOctqDtKmUrzqiutb6J5WvPvb
    KQ+3SYp+vO3JHXeTfeAH35TKTOQ09+jQPnQ1R02uc6822AO3ASBmGWkiVnMlKD2ox0aJAz
    hYsyN/TyhgBsLC/2ThIP4qFYT1H3aZgWC5ttFvAIuQm0vLW5RZpjgOR0+PHYysFrOHAX5w
    7ExhODNhleldmyLsc2kdy4PvMUSOPC8ObutQ9gAtKRJpUx68+uvlFDkVqhtKHTJbD0Vnis
    YRA3e+gkFFdjs2XqRIOFr/jkOPxXN7yV58XeyRIfrMzQWoEcv27gBQDar8dkGaF5AiQ4On
    e/54trjzI/P/5sG9vF8x/4y9Zskk7BSOdu9EBJj/zAaEwUMTww/kZn8wztFIavvlBVqk75
    xzpBuEIDbmytUr5Ev5o/a31hEYjhqtndz5f1Bb+6UxaTEwOvgakszg0QW18g
X-ME-Proxy: <xmx:PdoZa2irFVLBcokgKqh8C9JeqZYUW62ee5jnJmTHr54hG5WwvaC7aw>
    <xmx:PdoZa_fF3OeBXyK2HNqogxDsS9V6g-qYnsAkHsw0VWKfOtFUrqMdpg>
    <xmx:PdoZa-ijfagYn0mMS8RBZDWNIs6oDoEZ5qyBksHuh-W7INJOwTtGxw>
    <xmx:PdoZa_wIF0-fnlxAa35rQvh40IkcULXmK2mQrmUXFynAF9YV6UJ01Q>
    <xmx:PdoZazKabHkeYQqsQ2KLE-kn6b4z9QVrai-1iwXZpVns7f1gqiQE61T2>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 17:46:20 -0500 (EST)
Message-ID: <33c334a9-5e1c-40f1-91aa-913c2315c0d0@maowtm.org>
Date: Wed, 9 Dec 2026 22:46:18 +0000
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
Subject: Re: [PATCH] landlock: Add "flags" to
 landlock_add_rule_{path_beneath,net_port} trace entry
To: =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
Cc: =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>,
 linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev
References: <20261209222158.105039-1-m@maowtm.org>
 <sashiko-outbox-259797@kernel.org>
Content-Language: en-US
From: Tingmao Wang <m@maowtm.org>
In-Reply-To: <sashiko-outbox-259797@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 22:29, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/landlock: vacuous ruleset ID check in trace_fs_test.c
> --
> 
> commit 6243daa0e224a233f61d3764f24dc9fd43ac4b55
> Author: Tingmao Wang <m@maowtm.org>
> 
> landlock: Add "flags" to landlock_add_rule_{path_beneath,net_port} trace entry
> 
> This commit adds a flags field to the landlock_add_rule_path_beneath and
> landlock_add_rule_net_port trace events so rule flags such as quiet are
> explicitly reported.  It also updates the Landlock trace selftests to
> check the new flags field and ruleset versions.
> 
>> diff --git a/tools/testing/selftests/landlock/trace_fs_test.c b/tools/testing/selftests/landlock/trace_fs_test.c
>> index 64014ade3a0e9..4a521f25e4a71 100644
>> --- a/tools/testing/selftests/landlock/trace_fs_test.c
>> +++ b/tools/testing/selftests/landlock/trace_fs_test.c
> 
> [ ... ]
> 
>> @@ -225,21 +226,85 @@ TEST_F(trace_fs, add_rule_path_beneath)
>>  	}
>>  
>>  	/* Ruleset ID should be non-zero. */
>> -	ASSERT_EQ(0, tracefs_extract_field(
>> -			     buf, REGEX_ADD_RULE_PATH_BENEATH(TRACE_TASK),
>> -			     "ruleset", field_buf, sizeof(field_buf)));
>> +	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "ruleset", field_buf,
>> +					   sizeof(field_buf)));
>>  	EXPECT_STRNE("0", field_buf);
> 
> [ ... ]
> 
>> +TEST_F(trace_fs, add_rule_path_beneath_flags)
>> +{
> 
> [ ... ]
> 
>> +	/* Ruleset ID should be non-zero. */
>> +	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "ruleset", field_buf,
>> +					   sizeof(field_buf)));
>> +	EXPECT_STRNE("0", field_buf);
> 
> [Severity: Low]
> Can this EXPECT_STRNE("0", field_buf) check ever fail when the ruleset ID is
> zero?
> 
> landlock_add_rule_path_beneath formats the ruleset field as
> ruleset=%llx.%llu, so tracefs_extract_field() extracts "<hex_id>.1" into
> field_buf.  A zero ruleset ID produces "0.1", which still passes this check
> in both add_rule_path_beneath_flags and add_rule_path_beneath.
> 
> Comparing against "0.1" (or checking the prefix before '.') would catch a
> zero ruleset ID.
> 

Good point.  It's an existing issue and is not really that much of a
problem so I'm not sending another one before review just to correct it,
but if I am to send a v2 I will change this to "0.1" in both places.
