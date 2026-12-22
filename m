Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940989;
	b=pDXKfcPj8hhMPzef1AVsq4/bIOQi1BoMusk1FilMfDTIAz/4ssxGcOgnbP8NXNodrSa+
	 z7Vi//XuZKIyNaSXu099XIHaGXjmUAGahM2aVKl5bwa4DzkFmVCH2UVSXEFpFYiW3Kd2n
	 1bVuWJU8gNkSRYknCWR8Gw8eD71IwOuaiz6Brl+qAFV4oXT4w6baY034Tp+27GMdh1dRV
	 4oRE2SQ0Lwa03PqxgDpKa7aa917ASG6Rz1DbH/FFRVaa4kcAKs52e0ceVfpCEKBU6Aut4
	 nUtf9WDyb2HcuMWHcWC50vLo+yPnaYzjbFeAPoudpdIT1rK/6CBuXEYYYr0TeuTRi5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fgTMqh+ru1IFPgdlzDf7r372yg7zXBBvUM1dpfXzzP4=;
	b=YN3LOKvpuHFk4lMChK9SKGzy5FeoRjtREJstwJNH0/VgC3h9IX1ppFX7xYvYYmVsK1ir
	 AQl7fkNo7tUWvkQ7Q8AndbXW1cGbZ5qMIaM5lyDiBPXGLIjUyflRjDWwSXlpt2QN6k9eO
	 On+YPP/MZWrB/pmaMsPweJtHjhZNGZIRD1B7/pkyfLEQzHQ+WhF6e9wmtdXSUSwnypKiX
	 IaydJWVW1u4RCj1ihCgNEq2lTAwI8ef06nFF8B86gCiQLRaDVzyJ67bTU+soEg2jLsIox
	 7FrY9Q1bSVc8UexLJULWSg6JsuK16ZfWEQPqzJ0Aa0EN14zOacgq4HkUGEQLUDn//jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDLQgzFm;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4F8606A333
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDLQgzFm
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b324c772so390576a12.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940989; x=1798545789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgTMqh+ru1IFPgdlzDf7r372yg7zXBBvUM1dpfXzzP4=;
        b=gDLQgzFmNkqWRz3uJX7t5GiRQSteiCTGz0CCgBjWesimi93drsYRLwOv5lnySpcdJZ
         +T9Ip2esLmZR+yLNbkh74M7kHfIfJBeCIUZmXskhMi0Q+lWIqdv8ruP16cigOuU+JloW
         1TOJY7kRlNcfJMX6NLwJoUlHivizHu+WcZYrK/YUE5ZZrlCinVUa5QUS717Z+8ItJXee
         DdKeL2YBL8gg8v2O75GD+Y6l0SNnSekFusr7Bb8GkLcjAg5+UJuXbz4MpStb0Ut/y+cG
         4y8EjsiOiuVRAbHB8kJtVpwqqXoDj0KbH8zFLm4RNiBpAnFEsGNW2KTTcat4EtrRnIJR
         60/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940989; x=1798545789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fgTMqh+ru1IFPgdlzDf7r372yg7zXBBvUM1dpfXzzP4=;
        b=RbzBELdYMnA1ZMvmJKCvPBbtonGqK8voAEV7k9nIxomJ5q5iuIf8xFF3eSO5O2lL5G
         IpYjgsudv/BtBfEjY+zHNXecScLU8x/1nvkv8GlqEMw4Ctq9sgAQjKonZC2UsWOc4FUj
         HH2zgYpAK7g2lnXlEL+dtVGF4gXCC7Jq0WYLbnGunCWCOYMZzyT4xDCIpaY9eQYWv47R
         ajn+e4Ef65b0utgYgAR96bmmxI192c1T6iBoxs+QUDhBef1GuL/NYSoVrpnVyrGzMnCw
         3I0Rkpin9/HKiinb6NPSZqCV860+g367lR5LQFvCIJQeEo1vBRZd3aCb2UuvL5Sf083t
         fx7A==
X-Forwarded-Encrypted: i=1; AL+hErHHeIGF6NfwsERD7QhakkwrjtHAaX0Gl5t7Hy13UNde+/mivS/J2455Iapt2AI5viCkCH1ohSARe9UsrJ3wV+D4Iac=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6qS/QDldxfJQi0C2CE89NpZcLtN+fmTMAZkRKtT9reasYPvdh
	1SkowM3iUzv4xVLsyDq/7WvWk0PmBzgxIImkPEp+/aYdkRSq2/HmOJuyc9wIEg==
X-Gm-Gg: AZFdTZdBDO4hEVcMSqTQcQEPM2opkHicFxpzXxvPuGXcXgLn01w2T4kEx1n+qrHmzSG
	sdVleGl7J36Th5pNS/vJLBe6PaIHP8Na1EdwHDiGoIh3AJmO4mByBgXzCDVyBSrLeE2zRNkPJyT
	KgkQbOHhOukzBtr9vZCmbOvAgDT7idxY0duCRvH4IQLseLAJI/4/QDgk3Axj5PUY0z9KJ7tOWUs
	UJ6jaW9EGA937FqJwV4U0IgOsqz+lwNLzSjeOeTypheZjmTPetcwQBnfPor9yMOtWvD1gAsR1k0
	2pOjS5DdT+YDw1buSk9raMAzRLeTWtLhk+xwWOv252qe1LW/75v3Z3yLWZvcm9tOAQOB6pdkwEf
	eKF5cTxbcKz7hikXucz5oTQlYgzmDmCTcmHkWXElXyH2mm6mUqZ+VA+4TJHm9cG4yul00OuN3JM
	KKBiH0DZzdAfJogWRYYn18UY+r/rpj0iKHUgXe4fYkXHpgUiQ/pSEpYhQ0HbSqFqOi4HuJteLpR
	e3+utCjCcXwpukn6BIT+DQQ0xmgPBxlB8JV/S2sys+DEcRF1Ns3qRQgJudGWh8jWg7fPuhSyN+/
	Eb9tIWeBBEQ7SG2bU1qi5XiGlsWTkf03WmTTqHF+rWjSiBMlfFEHxUAD2W4=
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbbb7cceaemr1657041a91.37.1797940988598;
        Tue, 22 Dec 2026 04:03:08 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm17674399a91.4.2026.12.22.04.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:03:07 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Nam Cao <namcao@linutronix.de>,
	Wen Yang <wen.yang@linux.dev>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH] rv: cancel HA timer after RCU grace period in da_destroy_storage()
Date: Tue, 22 Dec 2026 20:02:58 +0800
Message-Id: <20261222120258.2507193-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222102227.2480342-1-xyangxi5@gmail.com>
References: <20261222102227.2480342-1-xyangxi5@gmail.com>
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

On Tue, Dec 22, 2026, Gabriele Monaco wrote:
> Thanks for the patch, I believe that's the same issue addressed by [1].
>
> Also from a quick look, you seem to be doing something strange, why
> would you call kfree_rcu() from an rcu callback instead of serialising
> everything together?
>
> What you do seems to be working by chance because rcu_barrier() waits
> for long, there's no need to delay the reset to an RCU callback unless
> you do a synchronous cancel, which is what [1] does.
>
> Or am I missing the point of your submission?
>
> [1] - https://lore.kernel.org/lkml/e55a9daee462611cc1261e067473edd0cfd175d3.1797263673.git.wen.yang@linux.dev

Hi Gabriele,

Thanks for the pointer to [1]. Yes, this is the same issue; I missed
the in-flight v9 series when checking linux-next. Please drop my patch.

I chained call_rcu() into kfree_rcu() only to avoid calling
timer_delete_sync() from RCU callback context. FWIW, the comment in [1]
also notes that timer_delete_sync() must not be called there, though
ha_monitor_free_env() still calls ha_cancel_timer_sync().

Thanks,
Yangxi

