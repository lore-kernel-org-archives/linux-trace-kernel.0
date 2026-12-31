Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721609;
	b=pCZSRGw2wnd2Y4hofMjPqpDNyEBx4ftL5KHzZf2ESmkZRdOYUfgIfwJpoCVFQE/WX0AP
	 PFCBEWPyVWRb1NP2cUaCNxVZgp5juJJhfwdyw+TS9A7UtdgEl6Y4xORNLRzspHBj6Y7HS
	 uUF0zZEO1JtDhQNYxE+usEuJU2WxKeKcl5p7zP3yjmDzqOo4aPkUCOS+plSX4qcXo3mu5
	 KiyihunLebQHbfC96Rsg5bMzHXP630RnD9XMtLs6MBVeD+tpoSQRFn0PB5JLDQiEPV+K7
	 q85FkNInWnCNOIxV7OgElJA4ngFb7CbfoQmJbuPMttYHJwov+3FD/d3Ex2Vg7e5vcfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:Subject:
	 Content-Language:From:Content-Type:Content-Transfer-Encoding;
	bh=UpiEisroVBrEx7M3FkSBPey9e0JsVCXlEzsOwr/55Cg=;
	b=fSQBe9sIjA9HlE9D4HWskpF5/4DEoa5OiBTx3N/MbexP5ATLyTK2VdNTJHfycUwleAfi
	 QRxyN5YJ/vsQfR7mpafCkfNR0gezhK9rMsabaHZmUweMfYpdXjk41gXw0N+UIQE6sISnG
	 gzNFR8oPkzQe18pcvHlJ2pKT+V+iWGBAkdoTJXdabnikCz47j6eXD2/quhAkqLkTVwjn9
	 ZXKCfkt3IBMggzfbpsyr8NHv0FpKGrDdAPHCrJyrFQmJVkfjTILa/IC5y6fRBbZDPQ2dj
	 /zCYBpOMIi0Pa4KD68h5Ccy7DtWtN2zaLjS0jdunHc4TUswALlV5v1j5WlztVgSZZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naGLIXkU;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6144B606A683
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6144B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=naGLIXkU
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7244a79e1so13057945ad.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721609; x=1799326409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UpiEisroVBrEx7M3FkSBPey9e0JsVCXlEzsOwr/55Cg=;
        b=naGLIXkU+qPM5uibepf5q3Hg/raWQNRUUUSxySg3Sq+Rq2cOpSFOOKCQEn2/GKapGF
         uUZQ+UB3Dh5OgxfzEehk4Gnzy8XUwTu/bB0fFL9nfW7eP4rjgNt3rUmg0VB95rADIBuU
         kXizA3SuP+6OzPW98nczRbb4p/LTofJasxTJIZhNF3p2d0xrI1SpO8nOeWdqNzsmy2cn
         dE5s1gvy/IECBg9DR2G5vMrrLYB6QRSV9SEmkWsFTlo0V6JxIqIn2ytuc17SK9aLqsEF
         TojtXVJ7PVpScBHEG7Ka9cqxzU+/72ysCCUTPztJMM3UfaS8MRKMXyJ+7yD49InpVMt7
         5ZmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721609; x=1799326409;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpiEisroVBrEx7M3FkSBPey9e0JsVCXlEzsOwr/55Cg=;
        b=nu2SsyX/FMPmCYcr2TyKyz7b0cU8b1+96xodGAY34OM9lnEq3TK4IH5uvhnt1NYKE+
         chAeIAmwPpycpR5VzlgnFwxO5Qm8JxYhAQqiMUlMqEn5fOIWcCYINUpeotQQnvg8KTJb
         T3UKp5qmb8jaM+97BK+/2jp5ulqhZZYHlksdpmp6aSisbtylO3HzeOpgwt7NH4s9wiis
         VP5ErzgoLhjQMChT5i5owYzUiJA7T9vlCehRDb8mBkiaol5E3QqgLr7cQw2db7Y4L9sZ
         4LkMTWDPYTVKH7eenah5WqUPH6xV9bC+te0yk22Bv2bYDoyPrtcAU3X4yMBYd8tSu6Ev
         LWrA==
X-Forwarded-Encrypted: i=1; AL+hErE+afQo5oTbox71YMY4kn+Xd5hJ364p/HH4aZ/eouGIfpwCeGDrzBAuYx5ozIhQnvHEarhsd4YCUGI+FTwTmISTpSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfdd31K+6f1T6PPWZt70WZgnO4hQmymL5d89bczbYmSYo5uPoJ
	BtkrTwvCwS06bpCpf3imHv1pkaB0c7RWOWUp1yCDzcfDhkcMd+oqjFVa
X-Gm-Gg: AZFdTZeITUj39nmx1ApDKyi4B5TDMMiKm0huR7oN74eBthXGuWWQ2mkiRl3/ytC7L0+
	j/CKd4ttdEOnHRPwau1s8kiLQvhj0EvCBABohqLsXc34m/DrgaPpaAYrrQei2egWpvmy1FQlUD1
	+5iDQLROqs58uLUawEl069MdKqtxa/btA+9FwOkUc43AdkoDTsGo1BEn+vqzP1wP9HQFhvhpDQh
	G977SFsqKuc1CCzR8+GjF0OEpvmS9+vXTuVfEfPbf+E/L+Cc5i8ZZ+GC90ggQGgmLW83AQ/QQ8g
	6vRUoXAaI4Ku5eYdUH0wR4OcRccQ8ngTYx03nGlqapD1JXZl0QmWFPROajpx2ZMxv3sR28Uo/Zm
	xdedtRngbmsa1Y4HCo8JDnHeJErZSVk+v6WkL1kRG4KT5zE1EsdyqysThjcn29SBVxYMWhx0w2K
	tUvfJCTA3MPyG26S8yBV9PkYWeyOIyoacQPuWDyAvZbJexS3TgxHhHrA2CgBjvA7qBeIWd4qIiU
	ybqzyqv8bTCaXjUGhPCQ65nuFIZXpYGtGUl6T9lsXEkA5q9J/GU9+nkVKRtIWh6mdJ09n+1PjM6
	/O5h7YeGUp4VF0wrr0i7/K+JKpxKN8dMcV+3S1JNvTo0bfAcfqDeliO+/jD6rX3kVDUbV/e2JkM
	u5mS0+aMB48gwFjNYGZ9/jOw=
X-Received: by 2002:a17:90b:39cf:b0:3bb:9fce:68f6 with SMTP id 98e67ed59e1d1-3bbbafad727mr42348325a91.2.1798721608649;
        Thu, 31 Dec 2026 04:53:28 -0800 (PST)
Received: from [192.168.29.105] ([49.36.209.215])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm59037623a91.1.2026.12.31.04.53.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:53:28 -0800 (PST)
Message-ID: <27eaa4d2-9526-4390-abe8-de50cd683a7f@gmail.com>
Date: Thu, 31 Dec 2026 18:23:24 +0530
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
To: gmonaco@redhat.com
Cc: rostedt@goodmis.org, juri.lelli@redhat.com,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: rv/nomiss: deadline miss not reported for a boosted task
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Gabriele,

nomiss doesn't report a deadline miss if somebody blocks on a PI futex
which the task holds.

The task has runtime 40ms, deadline and period 200ms. At 100ms a DL task
with an earlier deadline blocks on the futex. The holder finishes at
285ms, so it is 85ms late. On v7.4 (Ubuntu mainline build, in QEMU):

  without the waiter    reported in 5 of 5 runs
  with the waiter       reported in 0 of 5 runs

rt_mutex_setprio() uses ENQUEUE_REPLENISH for the boost. The monitor
resets clk on dl_replenish, but dl_se->deadline didn't change.

There are also two false reports, both in 10 of 10 runs:

- A boosted task which uses up its runtime is replenished without a
  sched_switch. The monitor stays in ready and complains about the next
  dl_throttle.
- sched_setattr() from 60ms/100ms to 1ms/10ms in the middle of a period.
  DEADLINE_NS() uses the new dl_deadline, but dl_se->deadline is still the
  old one.

I tried a patch which uses dl_se->deadline instead of dl_deadline, and
handles a replenish of the running task like a sched_switch_in. With it
the miss is reported in 5 of 5 runs, and both false reports are gone (0 of
10). Would you do it that way?

I can send the test program and the patch. An AI assistant (Claude Code)
helped me to find this, and with the test and the patch.

Thanks,
Rahul
