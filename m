Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692785;
	b=OZJgRt1b2evJnYppSl5e0CQkJjuhsoBvzDb+smJbWzEGaTU3VAxYNCLTGr8LqtvX++Nc
	 ajJ79w3973a1k1CBM9TjaVkdtSFYre4zIr7JMKf5j5c4KyfFlT9B900yWqSlkJZHYVVou
	 VQIyqNsTp3apcNzv/oXShFn3iHZ29AnKo1vW7m3FxPVOiLqCVFcHTS8SXWqctxyLToxCF
	 lLiTiZccCpTxqQGEKdNvsXOlNKIhJL4fsO04hgx/08pY7VZhW0v24Qcs+oXHUO+dFT+Nk
	 49oJq7FTGQfW0gNk5fTcdhPgcD0wiguPtwVOE9cJRULF1zy22P33kkisf3Y7YwdenBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
	b=R3wI/pNxi3aKSuHLl9SUnEJ0hFjfGadfFVAdJVOL0vJhhjydICrDLbIy0OUWnyrnPrCq
	 5q/896xv3Br9Dh2IMmQPAq98drpH0akw3sU94zCP8UFLlwX5vdMv4Yq4FcNZQAvhCV9uH
	 lTb4m38quP7DOgjI1gWNgmPPkucKY9s08TerOZx5jAjyphWB+mBarRW3q6Bxo/CJLPGWf
	 U/p+KUdUKXphjwcHJjuBwfW1N7Lp5vUFx+s03ZiKg5lpKkn8b3SDj1g1UZgIWpyZW/fZX
	 lJ4IEeBrw9AIUXJmaol52sWfo7IMfzyfqNjvycrujisMsPdqxT3F0j3+4FFh/r3vubw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxkjKV0w;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA3C606A332
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA3C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxkjKV0w
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so21813365e9.0
        for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797692783; x=1798297583; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
        b=mxkjKV0wV8xdLtw6ajW9Q12nRrZOfl8Y7L6UPL94qz8IUCmdLcjIrAL9aRQAfPThk6
         4Anu+RdccvzYZTq4tafQrjthxdqcZ9p76IBjPkh4qQYYRkjauJk7lsnUiT7r8F1e89oq
         dOJqrH7O1cz0hbBTB61TRszqz3qHXgM1QYUFlx3FrBOVwX8whBGqO77OopLQtn3NHjo+
         wVbbDDErC8jdHSFvXgTkN+UlUCquvo+lPj+6rb2v1FCC0rAJphhy2CBSbov6knqiclnJ
         hKPlUA3CUOf+OOgpcAe6xTwMoTLcf3HPgct7zbI1o/V9hBbI7dgb54FViq/xN6EJSngv
         BlMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797692783; x=1798297583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SGWunzKUTUOJtGajaxXaleA+GgKe2ChRpFWsxcUhBO8=;
        b=VGRyFGgTQ3d9jcxwcEpdtMx+rHWV5xcOJcBFako4V7gRr7/ORF7F9C6GWaPCP15B+X
         pxFBkxKbozRfoP/4DyiMQewcfYTS403aGFSrjhSnF5HF7aK6c3DmVOJp/cfwIiskguLS
         /8hLfxdUzflxg2Eay6JGhddZAbBk1u7f+I5J5oR+PaXXORdp7Br8W5WmJ7ZWjZd6lvo8
         rBNq6qRZ1JTtio3lzxJHlzE9tujl4zwCuOyqbzM5bCAyL1jF4O6DN5AKAboic7RTKp6P
         uRsp5DMskbzSNGdG5ID2X+1E2tuPCNcJrsyRQR3cW0AQChAsCi+guoK7IJN7jel7M/43
         05Mw==
X-Forwarded-Encrypted: i=1; AL+hErHH1NX4P3GQorfVgwD+GdjrPTXcbB9OOh85oq+57/oNmvzFbCHOzbAeppWjI2biFD71BpimdlcKr5IXwvcylMR1ywY=@vger.kernel.org
X-Gm-Message-State: AB4q+uECw/+0r4BG5uMGX8gnMSwBaT7nyDg39AQjXfJo182HCeU0d5po
	yQJs1I7ZMP9JUtYM2LqBBRa3TAM9bwC3Ul8V42nETv+HODB3Nwic1dYA
X-Gm-Gg: AZFdTZeAGqsLuadE73NCutIvzxqJ7053ixdo7qr0D3cODUa+cE8ji1w6uN6wjaIMidN
	JUfmidVdh7hnkIKXeyxsPhw9s6s5sdw1W7N2jmoS9S0BY5hsmXpncMw9k4SLTEf0rGOSjEBXbjz
	/P7UUVHDeuSbm48Tzsnu2uCj26ZyrxaRYJCwpSLOlsV8TmD9t/2agZWelVhqwG7ELiK2iGBxchw
	uLXOo8zEqF+I0/E0v/Pq3ZlCU8oh1cHLWVJKv2cRT6dUS+DgVzr9m6DYamXvYn1y/5sZptIdbbi
	wEzKoWFAy6gkArao8uE1kTNVHr7PFFi5k5VMadedso/uYxH7awx8GPCwkRxvl8m2V5/PHnqsroQ
	E2osyn2FhMBLaKbr9u6t9DcyKPZT8dLoSF8ZsCSdUZZ71sHt91CNkwBHXBvb8T5SKKlq+KoWWFa
	xryOONaaN0Xx9gEWxPsaCuaVljjT3yhOAdi5csC7s31r8jx34FJqMH00froR1WPRZep6lWXn7Rq
	ZsFZgAy2sdPjyKqwDIRcM2J56chsLthwW5rlQDMDxdLlfKexMs5mchApbe7rMaoAtyA37qWOmnl
	QizFQqKY9OZUloEGjT6niJe9VNRW7RQkj1tGq/p8citWJn8oHEKoX4SSCf9Dh9MrM+82sVg2V1F
	ghqB1Y5CgALQIc8/+HVfkHr9fNgUUThOC61ebsFXGzrdSBuc4+M7EXJJWqzbnv8aWyBcfBSzZ/v
	qgVJ9tgHLrbEjEUQ==
X-Received: by 2002:a05:600c:8b47:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdb28e34admr31623785e9.35.1797692783230;
        Sat, 19 Dec 2026 07:06:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm15047015e9.5.2026.12.19.07.06.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:06:22 -0800 (PST)
Date: Sat, 19 Dec 2026 18:06:18 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Weiming Shi <bestswngs@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update
 failure
Message-ID: <20261219154204.BLuWZhdD-lkp@intel.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218191904.1532531-2-bestswngs@gmail.com>

Hi Weiming,

kernel test robot noticed the following build warnings:

https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Weiming-Shi/ftrace-Finish-removing-subops-after-a-hash-update-failure/20261218-111905
base:   https://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace for-next
patch link:    https://lore.kernel.org/r/20261218191904.1532531-2-bestswngs%40gmail.com
patch subject: [PATCH v7] ftrace: Finish removing subops after a hash update failure
config: loongarch-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219154204.BLuWZhdD-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261219154204.BLuWZhdD-lkp@intel.com/

smatch warnings:
kernel/trace/fprobe.c:1031 register_fprobe_ips() error: we previously assumed 'fp' could be null (see line 1021)

vim +/fp +1031 kernel/trace/fprobe.c

cad9931f64dc7f Masami Hiramatsu          2022-03-15  1013  int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1014  {
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1015) 	struct fprobe_hlist *hlist_array;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1016) 	int ret, i;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1017  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1018) 	guard(mutex)(&fprobe_mutex);
944240317711bc Weiming Shi               2026-12-18  1019  
944240317711bc Weiming Shi               2026-12-18  1020  	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
944240317711bc Weiming Shi               2026-12-18 @1021  	if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))

I don't think "fp" can be NULL.  Delete this check.

944240317711bc Weiming Shi               2026-12-18  1022  		fprobe_graph_wait_cleanup();
944240317711bc Weiming Shi               2026-12-18  1023  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1024) 	if (fprobe_registered(fp))
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1025) 		return -EEXIST;
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1026) 
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1027) 	ret = fprobe_init(fp, addrs, num);
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1028  	if (ret)
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1029  		return ret;
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1030  
2c67dc457bc673 Menglong Dong             2025-10-15 @1031  	if (fprobe_is_ftrace(fp))

If it is NULL, we're in trouble.

2c67dc457bc673 Menglong Dong             2025-10-15  1032  		ret = fprobe_ftrace_add_ips(addrs, num);
2c67dc457bc673 Menglong Dong             2025-10-15  1033  	else
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1034) 		ret = fprobe_graph_add_ips(addrs, num);
0de4c70d04a46a Menglong Dong             2025-09-25  1035  	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1036) 		fprobe_fail_cleanup(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1037) 		return ret;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1038) 	}
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1039  
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1040) 	hlist_array = fp->hlist_array;
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1041) 	ret = add_fprobe_hash(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1042) 	for (i = 0; i < hlist_array->size && !ret; i++)
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1043) 		ret = insert_fprobe_node(&hlist_array->array[i], fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1044) 
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1045) 	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1046) 		unregister_fprobe_nolock(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1047) 		/* In error case, wait for clean up safely. */
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1048) 		synchronize_rcu();
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1049) 	}
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1050) 
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1051  	return ret;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1052  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

