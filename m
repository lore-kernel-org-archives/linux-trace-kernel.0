Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793196;
	b=WWCRIdPW47Jo1ARUbZahCPrCrSDMWZh9KQ9do3X5+Ks4vwTe/nTTXAamRkqEHTV0ICHK
	 L+UlWEI6R98S/Hw3Ars70x6CK+TMjGK5SSqcqeVZf4iG/oCo8YjetJ1vRx4ohetFtypBa
	 0KlpYMIiGdYXz0RBP+0IPzWIvrScux7kJOiK84hgLIlWYZp7gfHrTj358IrIVoNdJJu+d
	 bM8JCqLtTlx8klH5oJzOfrAViMtxy4B0pVj9n+0AWcppMEw3YRzym1R8O3COBbbONDZas
	 u1cBg6Wi0Sre1XFO9KJgrQVWQUCMDcgRmrrXgaNah1ZsOVf7mUmebhTLlVwa7ReQIew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Al23sk2DbNEE/P7tWSvlE73+9iCs+OCRUzaNHHKlyps=;
	b=vHt3Oc8daZciTkUNKEWMPMcEtssXt05Am0p4RhnbBktpj2SlFVzCulK8C+PjrullZzOl
	 KLOrIAD6I/u5CtGhylYCCVrsOEWY/urWNj0TelBt/gtEv9nAxPHp5mo1z1pQeet7esWty
	 bMMTtMELw+Be9iveWWCLNV/BuOmF+ZsJ36QhWsFwi5MNHhkYzReGYajfgubEOXbEAQKtq
	 8W4HABDA2YNrjol73cmGs80hXPDaxVI5RS5h5AVI0eWN2AYjyFUerZqss//w9QkJnksow
	 OG4e87sVmfNxODio2FqbcEp/IUJoW3tKar41lwcTyz3LtnPXHnMysVMKFeXT1Ng3iWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhgPlvdO;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70406606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70406606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhgPlvdO
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a0b1c35eso1534902d50.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793195; x=1798397995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al23sk2DbNEE/P7tWSvlE73+9iCs+OCRUzaNHHKlyps=;
        b=rhgPlvdOO7jQD1P0nv1GANYxMfXg75+aSWeyVcN7QdRJEAJAz70vANlnIEt1UZiGSs
         3waKeDixTPsakVWThhwRy4AQnAkAbbzYicDNn6sxS8Q3WWsmWHoJoKCuIMCa0TUM6ugY
         QN+wMQCZ+95/IXZGonZUlehDv9Ek/0bNSxeW7ynXs4hxVbe0VcQBZBQN3CTPrwYSj/IY
         nK0t8eGhi6UM4r8Di1Hns15F53p74f2vtmJTxZV5kqTp4sfPptnXRCItkYcHl7u/BEmt
         KBwLnalYOuGCVqLuqKQOvY7wqD6yZF0cZo/JdgLlCZ7eKEmhkUbQhmOS9/OUWjEoVdhY
         ptGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793195; x=1798397995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al23sk2DbNEE/P7tWSvlE73+9iCs+OCRUzaNHHKlyps=;
        b=rYwTNr4ZB3mYHbfxAU0Q5ayOdVOczw2fwwlR3Qysa9hyPUumKZmJhgbMvUWtr11EO4
         rerXoh8zSfqEITvP0IMipc+z+VCPppZ5Gkv0YNVbNm7WqYp7e2M44fQKynkxzr7AdKYq
         ZbOLi4dPQuTST9BcgomC7i7MM7ZzxRmNIsOZkR+j4gdXYjVPcpgLJOcEBcmEaFmGNZ+v
         sniJ3ecz7xyVytk/DTyLBjRK84aQTEs0BVlJmwamz8PMT5VjC62Lmk1tN5LrVvDlaZsa
         7J1/dOglGEmRqnQLaGvvnJ6mn49a1vXwOLHI5Kxc/vvNb6XbgqlCaznXOKplRphqZENV
         Zwlg==
X-Forwarded-Encrypted: i=1; AL+hErGtJ59dCV0WA59AJlOsavqnk4qaMxQQEjGA/HAuvl18+zNOJee/acjbc8OeMMpqJ2IPuMZd6kXy3rNc5+3e0vpi1SQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuhsE7LCQ67prjDMiu3k/hmibP+EzsF2vEJEWkn2Jy3w0KRi0R
	nps6DAnMcIX4lb5AxwC1D0NsOZ1AoMY3HI+5WZy1RrfR6UW63p43Xe0=
X-Gm-Gg: AZFdTZeQQQrBDIxhFtrH2fCiQ0wZMJvE0/eVBsh/hmwCOYDtxP2mFiWrspNGNaCMbWm
	zATvqbmCef822Y50smkAIRYf7zWyS+xY6KpFYAu2r9ozBtm/wALaYLs0iFFb5MX9zNXQ2tMmS1Z
	nQepRV5Cvak1z08iBNBSutwEsswkhvnpc/YWS+jXt4FodkseBGJzzYu3+MInFrKFpUvrjF7QiZA
	QpJZVHFUbTn2fsHuVNPJHJczcOEt+opwi/ngiVnyIjdn48R039gLgoYMm97coAmjBcCO2PuWqwu
	VPeG02Wnh49bnxJt78HCb5BmYoSETwWr6OAP7wmSd4j3UdqqmWYVS29FONgF1TPqd+QI1c4iDU8
	qdFcAms7d7ouZAZ+FM6C8RDJbMRjecZiGXbxVw+N00iMRgg04Zvag/V27ysdj4Q0BwxFdPVWs32
	K8/8WrYsZtxZWegWKQS4Z6KTcHMFKvc9Efo804zqDpvfXGBqpmfN+zJD3thuBrRELtgjPRpJWMN
	M0BtUKkZMz9OuxQ9QuglWMeO5b1SnSXlcKfhL/Tc4RCoEfHElOfAn68GEoTlHwXBtrNpE/s5N6g
	ATnYW1bpe6dSQhtJag8nroYjJLWXSil/zktzdv4ne09ku7+9OEmpYyiUxq6oBcrwUYzGdWzeYjz
	YH6RueMLp0hvVVBIDtg==
X-Received: by 2002:a05:690c:686:b0:8b0:a37a:b1d with SMTP id 00721157ae682-8b8e338502cmr14736937b3.24.1797793195418;
        Sun, 20 Dec 2026 10:59:55 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ebf518e4sm17911887b3.9.2026.12.20.10.59.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 10:59:54 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Sun, 20 Dec 2026 10:59:52 -0800
Message-ID: <20261220185952.63398-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218052624.184380-1-sj@kernel.org>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com> <20261218052624.184380-1-sj@kernel.org>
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

Thanks. I will make these changes in the next version, which I
will share soon.

Best,
Ravi
