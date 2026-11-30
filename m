Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013901;
	b=Mmg1jaErbmAb4rKFj6+gZoTG23tmhNgw+TER69nD//Ylga13UGQKwug+r/3PfW+su2lH
	 b9Z1y/h3PHKjQ19hXaQ287949GQu9Bhi2nwhLnPwRbQZi6b22bcvvU+/4RQcEy3BDrqdM
	 AjevLQ6nrD2sy9e2MPfJudAhwm4Qt+IfY1GcHfCxv0kgmwKu/MGprvlzXVam3txnDEuTW
	 sBxR/Si1gIFWPQbQrolQOlJzwh/cdAD1ZqpGCdblir+uxKphnhgp9BdWQ9oMDlxRfk8Zv
	 YdZXmzQil9FMvhToSne1NauVOYIHDBcm9wDpmOVB5tuXkYaWH/xtpYGqgqqTcz6fUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ld7xvKeNjR/i49M/WewOVzAGIvmhgAm1S3yDUtYuP6g=;
	b=4BUSPuLjvMaJopbYIakfkXdOw8MohnrqwX4pQkWLQ1FZaNUZ91gASAa8/mnuK7D1yZMb
	 BH7eeJSXuxzSgnTivTrB+XZdMLJRZ99AhYq1YWu9N4JMWF7QUCPHH/SdlErotY/a/lsFB
	 cH9F9MhakZ7vj3MhySUKlWtRY4iUIs/URCabbDUzmod2iyoiud8Vaz+gChkZoIA2YwM9P
	 tVwMz7wwYk5mSt4HPp2KTlWMhEv1OBck+jefTOOEFaNWGZopOgG+jg4sbWj4uJvfaABhU
	 kTU3mHpDFW5+nJCdWxug2v5DjsTESBWujcfb94CBJ6zd/tOQ7TFo11AINYVKBxldohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cke3RXzi;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2446C606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2446C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cke3RXzi
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so58175075e9.1
        for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013898; x=1796618698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ld7xvKeNjR/i49M/WewOVzAGIvmhgAm1S3yDUtYuP6g=;
        b=cke3RXziBv5G3A+3KqKmiHHDtBWKstM6FPL5VoBS9LriO0dg/cNM4gPTiUb1Bekjp8
         cOW6uqoK2BruQnxW8yth6uVjx0TL+vkB7/HnAYSMEYODAigPbjOFKwY6LLICQNhtyNCc
         dGy2U3s9C/CK5lCYF1PT9g9ilyc3D14c3o8gdFAjf8yOqg0yKCrnOkZzCvCm9KD+q9xU
         uFquj3AdMgIOc/tZoo1DRH9OvC95+XjRd1bLnI+swOmveGqUx2PxgCtuZjVURj6Imjaq
         7Xd+CqwSeJkMDiYGMNT/2xxyfsFosOkIIdWRtyJV1Nht/I1JHn5vAXX/JMn/it1bz1FO
         7lvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013898; x=1796618698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ld7xvKeNjR/i49M/WewOVzAGIvmhgAm1S3yDUtYuP6g=;
        b=xVb5nJ8EJIkoIcdNy/AkIxuSV/cAeqNtAbX6oZDOsBMXrZ6ixE51xvK3kI9DIAQPeN
         0shqpx+tia0IXInnYl8r412MpbR2JxW7yCwWdL3wPkrSCkqzUJ8J/sSUWn6Ua6ke1Tv5
         Tsud8Lhqtv51EtHz+3qe+1MubUCvelSOHynAcTZvD5jB9KFtKitqy0weulI8rcpTii0I
         HDiZ7AKXzPoXNhoFNCH2D374wjkO7usIabdkIRrY/SGvNyDAOE00jhiEEQlZDZMz7zXu
         lyLHm3pkS1DjihQcO0pM8uS0TsXsSg8XNxUatqOxweuhHVxXS6pX7DMGBcEeGHgXdQug
         cPHQ==
X-Forwarded-Encrypted: i=1; AL+hErH+Sx5FBEjIByIjB73F57C34c4icYuCKFJcwo8w8NxrZyBQuFUZc66jjPOEkVF/dAx1oC4KlbgJTT2VTMI0tAbGY/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/22JbA/RTnZQYHTYXtDa/8GjQl/2xnP6pASTlGyKJ5EwgjCG7s
	LUZ8te6eWmhU+IVE4S/f72h0ktXqbER5+F1yoCsfYp1E8Ud7NZbZ8Ejd
X-Gm-Gg: AZFdTZfmx0Kv14Isp39OBEVfzSi4kkm3weMpG8T9XUa2y/jrvNK4S108ji280UE9289
	CvDI5yJB4TBB+EsT3UQZT2J0Y+9FpSmW4V1Mhn9VEWCCrTs1OmmtAighNddFH/c9ZrTtjUOhITT
	x/NH2tqYHW7OWfDXK/rQli53yRHOfIFAzdQvtrz69bQn1Ode07178FoKGq609zfcbSeh1Pjjogl
	Rh5psAM+gtKFiuo3oJf8zfLEkwkGA+pA0sdxnIRk8uNo7bxRDySeMct8OjYcwAhQrDF5Dw8buSs
	O1s/hYUWSad+UIf1NpTjTcnGSPK6F0dgSiYlVazZHmorX+r3wrEsAnBAvxDozoUE2tItGofRLGK
	0uzdCc53eRUIQijMHotEH34SDn7IRLhSdNSrRiSMwu0toDtfvFyfBcFdr7gG1idsrXHHzOo7zU7
	8ordx4H6u84S6ipBLAxUPtq+81/WiJlMr2APFZA2Y9Bn4i2MLmaS4DG4gVDl7+5pwUexLeaRLuJ
	LyEuQzedF0hS/ZpKLruw/9u7ZKfAInIjHd8/HEgOh61N1lVA7ZJkIrXkAnBx8a4tXzsXw82b2JL
	wJL7mBrP4c1/pCVRr58/OtU6ts4TtFCfr6Q1OdStfSN3oJvObUNRuh298x2KBbW7ikSPX8b30jl
	3GkDk/rdDgRn5dmXhypcA8NK2xefmsjVkA2kVE+6hj9NeidnOy+PQDApwKr+oEGt1hh4b+oU=
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr668706655e9.7.1796013898375;
        Sun, 29 Nov 2026 20:44:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-095-114-224-004.95.114.pool.telefonica.de. [95.114.224.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8960068fsm362875235e9.4.2026.11.29.20.44.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:44:57 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Wen Yang <wen.yang@linux.dev>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Gabriele Monaco <gmonaco@redhat.com>,
	Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 04/14] rv: Disarm HA timers on the storage free path
Date: Mon, 30 Nov 2026 05:43:35 +0100
Message-Id: <20261130044335.31832-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <0ab3632933008e028855e158b4b978881a2715dc.1793900349.git.wen.yang@linux.dev>
References: <cover.1793900349.git.wen.yang@linux.dev> <0ab3632933008e028855e158b4b978881a2715dc.1793900349.git.wen.yang@linux.dev>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 6 Nov 2026 01:49:04 +0800, Wen Yang wrote:
> @@ -607,6 +631,7 @@ static inline void da_monitor_destroy(void)
>  	 * pending, we can safely assume no concurrent user.
>  	 */
>  	hash_for_each_safe(da_monitor_ht, bkt, tmp, mon_storage, node) {
> +		da_monitor_free_hook(&mon_storage->rv.da_mon);
>  		hash_del_rcu(&mon_storage->node);
>  		kfree(mon_storage);
>  	}

da_monitor_destroy() also needs rcu_barrier() after this loop so
in-flight da_kfree_cb() callbacks finish before teardown returns.

> @@ -551,6 +553,12 @@ static inline bool ha_cancel_timer(struct ha_monitor *ha_mon)
>  static inline void ha_cancel_timer_sync(struct ha_monitor *ha_mon) { }
>  #endif
>
> +static inline void ha_monitor_free_env(struct da_monitor *da_mon)
> +{
> +	if (da_monitoring(da_mon))
> +		ha_cancel_timer_sync(to_ha_monitor(da_mon));
> +}

A handler that already passed da_monitoring() can rearm the timer after
da_destroy_storage() clears monitoring and cancels it. The RCU callback
then sees monitoring disabled, skips the final cancel, and frees the
storage with the timer still pending.

A local stress test with 800 deadline tasks hit "ODEBUG: free active"
three times in each of two runs with a 300 us delay around reset and
once without it. I tested v8 patches 1, 2 and 4 on 7.4-rc5 with KASAN
and DEBUG_OBJECTS_TIMERS (up to five debugobjects reports per run).

Could we initialize the timer at storage creation and cancel it
unconditionally before freeing storage?

Thanks,
Karl
