Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322371;
	b=gNSuoBhtqz1Nd5CTAW+6LrgcgF+Rq+FqRl2YiLDgRO24qBZZVrONViE5jS7PgKqj3FyQ
	 UaUgcAW+UyTvEAbBdnMBwB0S38fe0oXo/Tu+svIJlWUT+y/IIYVLwfaiYlJk0mBWMnYU2
	 draHRdKRYCQ8qa4USIUB9hb7NlANXUNBshV5SW8IU/W47ApIi6n4aza1kciTgFX1ocy8n
	 NoZO/o2ayML+DvYQjJ1FZoUU8DBybSeAczQeZPXgiPQbsogQjV5UCxCywRTSPFaZI3NUy
	 2zL1QzBhNYfjxeaJn8RDVb0Rgx36G/E+oiDGHH/Ih4Ute/N6MtdAnumY9NhCWN2FKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
	b=RuH49rQV3OMDMYCqzRYe+sRq9upsOGcdKIwCA8zHMk2OI563I0WqsDGDQhcWkuVOIqPO
	 7UbMAwuJXRLlHT4d62F/PZKFt5+kVlEQnYX/ffELPdw5YpMe8pWe8tegMMQgwDPce3iG3
	 WS9jLb+pKPQYZqkXsE+Z3t/9QRm0ArZWQqekVy6sEzuag3v/+bls700gMarw4aL66tJX/
	 MxD6zAel9l993Fop2rzXPA5EE4S+Ih05s5GJoM3gGeBJhqkLzEC69KBeTvB/I2P+Au+rm
	 RJ2sDj98g/Mz/N47h5ORjgP7+QfOnT0FQwT3wgcSbPVmGFW7TpsOdJkX0LqAX79OKwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D5F606A6A2
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D5F606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so88172eec.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322370; x=1797927170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=pb635R+f6DFdABWzAguiLzqmZGd/PRCoRCNNBY80hI8buDpqqGSs3YZnE6+a6cm/s1
         tLaV3yAhc0B5PqSREo92UhjNXcjRPxdzdr2tXMdTC3zUHC0QQPCt3c5JQi45kkx9fQpI
         NcoEqEsz6JwTVOjfyj3x2m59agat/TeFamcsUFzGM5eDyGQbEzCmiYbd3TXZPJtp9r+K
         bP2Vvf4yIfNPAYb26LY25lYbz1msu6fWCuxwszd4WjPnUFcM4/R+um8+iKDSV7q+LfRd
         Jmt8Tj6RjiKumkmde1axgnTzfy7i0/W7KHR+tvOCT2lwjfYNXjotYeq3/FoR4cL16Yvy
         oSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322370; x=1797927170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=gaUAua5IPYl9ELEFllVLtMFXmFridszCp7h/WGDCZ+7zBfx6CWsEzKGsnu9wQqthQP
         Bp+/L6o8DKCkMkbUSaqXMIcRlS3IiGlQjA8m+gEQeuXCZ6an722oargQaGnS7RJGBTDu
         twvlnDpeIelVz1saTMnufCmsGR6ljz1FXwwpDtinH1Wd2e7uEN5o8qsfLzO2q3/EFm8i
         ByeXZILJWp7fF518YeMbb8N1drwPKIchrp0E3o9VjMWxlWjA9RecJ3Z1RZoUlgfjlhcM
         +e5pGSr7+Egj7rDbY+Qt8dpjKTcXwjNkJP+HyKOH2s5oNFwlNXYbeBF5rwGCgDvuEZdK
         Awig==
X-Forwarded-Encrypted: i=1; AL+hErGdWioLkQ2evuxNVx05XsxOmUzVYMkAu3MORFPmFlkt5lTFnhx38Z8XstTHE7c3z+z7hgtLBqz6T3K6ILE6RDnH1Qg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPwxBuIVIOmnP7Gbol4/w7L6y7yUG+NAYwKIhjnSurBQ3cXAww
	EA3TxgAUhYIGDys4NLMN5JvHFkNb39b+61RJkaVTvtcRsVuqP4Cu273j
X-Gm-Gg: AZFdTZeXZCHhJuqUQKe/lQEBImkp18NHoDPMCgrO+WsY9DtWszff/cQ76QdNWjQnRhu
	f63O3LG2Lx/E3L8R78ioHcnccimQE+OQIGtS6aHuvyEC+lJOvpM3gHXLGFwUgSXuuE86OtJv22c
	Xc/QPjRKpx3V3I8du1RaM6I9NJiFX47gMWRw9DMwTn5AMv+xHS1dUdzXoNJVuhqlqUkIj6khMP8
	x///cRof8XdpWYOz6YghU2+9vLzY3JFzME9AV6n7a8Kd/K24MHUkz76wrmPY/uXh/jpUKTEzue/
	0BqgXV5SYqyDp7h+A+pu4V/MSn7ubnAF+bg+lKZybI4ZneD/oH4agDZTZunHqwkRy+24LbBUbkM
	z0exx9DaEL1m3eza/jUorUhlejp1KLyW5ZdTpWi/pL8JALlqvD9FLCspFn8YXVaKc3A0hQUWtPh
	cd1QeQumt4ELP/8LeUFCMXshmncJ6rA2GfWVpcHThUlSc7nyuMPdDzjAAGVBLlLbDjoifpuZLA7
	K2vhmvgqMZCB1Cq6gh+GTl4JVkvnJZyXkRLHVu7P1X/xqW85MWrdFG2BQE5w06DMaDSnU+/Bhhi
	vIt8dyzGGTrAhRIq6DWpnCncSxE3/E/bPuNP+FCDyO2psS/flFPiHKX1F9QPLg2dfr7FCX81U2b
	zSavWv17tcPR7lzi31jFZ6hWxUt+fI4r3QyZ0+48kDwmGNyBsAEFUsCrE338=
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr11348435eec.5.1797322370124;
        Tue, 15 Dec 2026 00:12:50 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:49 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v5 4/9] filelock: reject changes to delegations pending unlock
Date: Tue, 15 Dec 2026 08:12:26 +0000
Message-ID: <20261215081231.96219-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records the inode before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 640117dad3ca..62d89d133ef7 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2085,6 +2085,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	}
 
 	if (my_fl != NULL) {
+		if ((my_fl->c.flc_flags & FL_DELEG) &&
+		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
+			goto out;
 		lease = my_fl;
 		error = lease->fl_lmops->lm_change(lease, arg, &dispose);
 		if (error)
-- 
2.43.0

