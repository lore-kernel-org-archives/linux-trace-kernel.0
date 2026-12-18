Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590649;
	b=1FsusUxRn86MXlIkwhnk0TXGMWzqN28Ad/1zgvuJmCXmz0EHmNVdVPJzdTr/GlY6zjRg
	 lVhxELdVxq3wbIi7TAt93YP+oh61gJwZBRa9xmtA48iZEo0mfv4ZCH2l+YD9sXECOC9x2
	 7wN0vmD0Zg+W5m4OMgy3nGuq3FCPuvatn/ObSMEiZ7YILRZg9aDXRvcLRHXD1UcJ0wfYT
	 /zSH66b+HnRNupnkjHwiS8wDuCS6sWpS9OUQqcDwQLFdtyu8fbC/KSAlsRL+KRNjwNaK/
	 hFy2EDqv7gSmIi2aDwSy+prvWE+yN0KWThPem+w4hB7rWmBXGFnP6W2AC5c+/5GQbJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
	b=p9EAukxEsYmjK1aD2wA8y5Bb58QHoGa2B6E/Ed0s+oQ509BzSDSKPD3kLIHzSV2a4Ro+
	 uuhczDQeCymZBGifY7oKtCqtyRzCkYvhNYs1ykV5YyQzWxgLiyEkxd5pdJ91+SGt+v/mp
	 9ZTBeaWJFXQiAs0xD1+VHXu8LAyF1VOe/kP4fCyfved3vVVn6mkRlYFAv4mDisuYUgH9S
	 1xMZJUJmK36uJU7x8pnpCW46cw+XQKSQ+beYk6YvWP4tBhhqJP5Nty5+g6qdVLHGE3Iuy
	 m+Tu7gPC35c+FIBOAhvEmyDO8yl0KbSknKZLios1uQfNRgr5FQmTJwDgjwB+EQYmOkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/bfEJ8S";
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB5C606A68F
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB5C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/bfEJ8S
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1b61ec6e4e4so439134c88.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590648; x=1798195448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=e/bfEJ8SMBfmgYNDGlKbRqyTTyer2gl76CRvUarabd2pqHLIMohntEcSLaGg2MsPss
         ZSCWC28/OAn6lAiD9uocoi02aI5AepxI4MwBcYy/O2FSpT5GI1T0pxSyOpKsiG4x9fyX
         XZQvTZxq9iwC/M4LMh6tHDJghl3H5ScHzk3YOziLag2ykc9guTiVNZjT7pP5QxI48eeT
         CefYsAMaJWduqYMQfJrn7aAaSayXA8yczEKCMXAo4yBc8OvsUDbFlaNgIpNlPg504PKm
         /LHJLj4BPhMnWMtNi8IFV/W4th7UMJhD3wS698mxNpkPQ6dkfLl7cPp6xgSIJCssegdC
         BqVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590648; x=1798195448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=CDIchZMFxKetrIVCxnhpCfJGtLdh3K+OIerGDUYH+EH2eUfsARq4klHyWtdpgUwBKo
         m7zwuCw/L6DBbL9scff5B7nN7pP4O4U+WgXMJDyg/iTMesvraCfLzoMGxS4GxykFFQhU
         ljftvmDYYMR+zmGPincaoRQ9hfhWtOOoH1d/4fhen2lW0/HMIMwN08IEyELMHOPHHs1F
         An47akvxQ2ijXvfPxTdh1lvrFfHKlAHCDmiKZabsvRz0knxScTN4W9LWCuWOktC5nkQu
         NK8l0kI+hevNl2Gys4Xt8+EciXcp9Uh8uQYSdVKBCBwLxfjrGfJD+A+1l3P9YA6Jzm4r
         yefg==
X-Forwarded-Encrypted: i=1; AL+hErFeXr6DNaFdRW8q6JLBkbCHz5RLbXBx3oNtl2t4zmSl+FpLEbh/UxGbLyD73cn9ixbzZQ4va/3XTCpUo9pwfCdr424=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4b4bFdU+gcokQXLhhfI32+qqI/GaK7lot89UNNKxvLSNWyhTM
	3vAVytXM85zKairhafNG+c5G0EBTqNarKClZu04fivZr9BptReB89nbg
X-Gm-Gg: AZFdTZfagRRz13ViGCnToKn1o4W5ym5sGzM0d3deFDrK6zQ3sXxAjla3fIu5LmX9jRj
	6/66ey8C0y9eaOuScBM9ZTR4Dkan7T7yUcm8vdjPk1QwnJV7XDRJ425KKFQxHyNuXJ5dQhIYJmk
	T2k5UrV8GNtRWPXOzVPEUeS27WPHd0ZrFpKyvlLegXsZk4zfuWLNvdlXxKmLtNmdVTDUoKudqUX
	XGEkEHMmY62hO/oPeKWw/h5cteKtUeNycx6TELijzc91rWHG7LNIXUuVnmO7nKv4Mxsmd3Wxatd
	e7k2j6T9dHpu7NE/M2Uj3eQc3jrqYiQYsJeQQBE4RTMWI7ndJICoyRgsXefkJyuZvQdqm8V9DfI
	SmVuEgjA0Pms+xaYc4R4Fn9/CEic/Nsi3uskQQQUK9m0wrBgENq7fHXNLUzUkybmAyD21214NdS
	y77/xmCCbD4DVVg6QcZMvkrBw2ksJFdNOwwEUc4gONbkvDjDsXjH8ATpv/JSuUt91gC4HXSmCX2
	wmmXNKNG0RvZXIJxljnLaXp8ar4WA2AJd+1F5/MBR+pmMgatGxaLNHz3KyklyEkjxkWIYi8srUb
	OMScjDwUzarwimmFYZfMTl8a/LsWt0SEg/8pN8uLrhZgJeOAyDwkinBGUcC8vtxo6Iopxu/n732
	YHQFjgrFVaqrw7nRdy9LOo3eE5sQupz8Y2CLHXyQ7DzqzlhCsqRb/4CFB5k8=
X-Received: by 2002:a05:7300:fd07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a84d759b9mr2199650eec.14.1797590648457;
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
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
Subject: [PATCH v7 04/10] filelock: reject changes to delegations pending unlock
Date: Fri, 18 Dec 2026 10:43:49 +0000
Message-ID: <20261218104355.47010-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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
the removal path, which records its key before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index c812316fe207..18242eea32e4 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2099,6 +2099,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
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

