Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114824;
	b=jnIbYj15bSMTCCfK9Y2pUT9lBH9hWydQ/CqwgfQEOPjSb0DD42XuJ8C6KS+50SpzBKgk
	 HdNbTfCk4P2f2ZLtBuw9PYUKTXpg+oDhfbiYaa6ocLvu+iVSJd1fT2u4uvzV5LFe/8PhV
	 dSAtJcuuz1wiZxJ4d4BR3eyOiemxHAPZSKUUdZZ1TmR/geu14360AQa9CjZqtzOf5Unv2
	 YNefqj8p63xjEzxgYkHhvS1Bkua5Q6uwZlusbLPcdqnsuvMsCY286czuHYpDr5nOQx4A6
	 Sp62UuJkYEbkCsMPPT+16Of2OHQEBWxHR3h6Rdk0hImipedJYOnUH7NMugSV/Uhfv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jU/74E41MCCEPahs941Yze6iDBWiZMxn5sp9gS+oRFQ=;
	b=SScQ+Xj9ADvfCTKnYpOi83+Q021uB1ABFRray3zt2qTvu+aHwC3B5PpDnCf1tljLjtQ1
	 2jxe6PqHc//TYQpqNqfOiLOAOYefxRhtumoaS21bbMhiDF7gwD8Lsojfv85HIBuGeLfA8
	 HSH6XyFs4PfdmiSeryc4JWVCXWJWpsBpfnnXDOMJZGS9DzON9m49bEBW7wUX2q5f+qBoL
	 TFLo0ILcP7fAp4XXwTN5ZJIvKif9sLD3Y6p59q8hqXa1+td/Xz4tr1mkgER5cbbwaRJSa
	 iG4tuy4t79VyLPLooRhmiRZ+9BOuK5tCa/V5HhL64q6wHxSjy1V/OlRnQKkWiw4exng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcDrKMrN;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A4D606A320
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A4D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcDrKMrN
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3898297c88.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798114822; x=1798719622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jU/74E41MCCEPahs941Yze6iDBWiZMxn5sp9gS+oRFQ=;
        b=wcDrKMrNgpy8EqpdNAWML+MEvj4kqGsQnyZfeNW6f6Poz+EDPz7ZtiEmW62HT5lnpe
         +KML0Pp1iu3nn/RGiy1QSMLBrwo3rR0Cw9cYAFQa6rkbzQmTvvoT3d7QMTboXiKSJHgb
         z1DFZpXY0zg9Fex0nku5lifIvVs4tTjwuYGiYRLR/gNm4/U6sw52UWevk8lxxpUKP1Qo
         gbF18ZCEd3jY2Q/7Nb4NQYKLMole8d+O3Ee6ZRMjp/V2s2fdKaIBaEVJ0rBZA49LT45s
         OaYmZwsMQi6BTFLuVVv77eT62yKJdkyl5UrikYmcaHDspPh73JVrLCQd/m0+GsQabMSq
         qCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114822; x=1798719622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jU/74E41MCCEPahs941Yze6iDBWiZMxn5sp9gS+oRFQ=;
        b=yg6B76sxOKZ4OaMDioLPfv5Qvj5j0hmhFiImyLnR0M8rkDRrlRk0mr9yV0ROIvEj2m
         NetUxAI+mFTVwYU2sLpa4Jv8DTjOIIiYq4WrMdDPizIry9sXUCbn93dHqGz+/U+3UNJf
         uAKznoA/LUCZSLMzEIVLxMetcxLQQLq8bb4uxS6JMxLvoy2WTeRQDYhYDwA7+MuyrL9S
         5F5tEaa/gXMcSmaenzyFDzLMlTc3NZ8RHm9POn8vbRLS0yJrHmKEts5diQyWr3jne8F7
         oc9V3gZsph3/lm68g1JvWLYHP6322m08P334aR7RWu9Q1urQoinmjz3iXkEVglEtZMvc
         IeCw==
X-Gm-Message-State: AB4q+uExSnuUCff3Sxo+5bp0btjq7noGJRaff0gRBcmoiGUu5MQXG7Pz
	t/35ZViWtAthNFvCqi84iEUJNlXMQ2cSOi2By+zHPqtQ6L2e+qQlcS/R
X-Gm-Gg: AZFdTZf7I8QNMXIItIDKcxPGycnsN2M4ASCLOw1yQjVO1wMQXqW/h1IdeGJ31GODLRx
	tEWWX/r0iIhWZ88lxSilJc9pDK/XdfRqW02UI69Bm9IK8PWfGQLUoIKplwbkkYHo+Wc2w6FkN+V
	WKSKpx196eWQkI4M9C3oOObMusN4mFRrvXJfEFEE/kQWlu2/96dQ7V6HZAHthde7liyYE1VK5hY
	EExFh+Z89uERLNOlZhqlVwbFPUENldD6MAP2UssHU8a9jTYAB0JAYtrw7o2UeUBlTrd8LRzDT3F
	ywkD5zjWGmjQNEMvdCOYMjZocyrjBnbMq253OmlfAVKkxLctr0YaVMQA11yR4niVJYxewl7jTCb
	Itl96H+/7GSVRZWKsYFDX4aO3uV/sS0HIc+MNjF+cSKyXdE46dLv7BVgGJxO4n2CtrsyjIkLAkh
	/q/ZEd0erdwAt0kWULJ1RmqGs4Of1kCZUBg7EWUONCwVk6oHLgDddkCG88NQURaKR7Baf8V7t+N
	Rq1bviVIfFueIGgdiDBmnnYq+a7QVjSMJLObU5Zfsx5HL2ZQb6DyKj+fe41HZP3jyCy27heUjgY
	EaGWTd9EOKKgS7MUtAtgU7T2bFwieB2haqANRNVTOvBk22uEbgldcs1RBJSjjGmg0ax4Gzpe9DP
	8uYVpRflEYA8rVhUhSRvxY+X4m9d9JUls
X-Received: by 2002:a05:7300:5403:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38b1fc8a847mr11212048eec.25.1798114821686;
        Thu, 24 Dec 2026 04:20:21 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm49865324eec.21.2026.12.24.04.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:20:21 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] proc: bootconfig: Track the output length without advancing a NULL pointer
Date: Thu, 24 Dec 2026 12:20:17 +0000
Message-ID: <20261224122017.968448-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

proc_boot_config_init() calls copy_xbc_key_value_list(NULL, 0) to
measure the text for /proc/bootconfig. The formatter advances dst by
each snprintf() return value and subtracts pointers to recover the
length, even though the sizing pass has no destination buffer.

Count bytes separately, as xbc_snprint_cmdline_filter() does. Only
form a pointer into the destination while space remains. Otherwise
use snprintf(NULL, 0, ...) to keep counting.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Booted x86-64 QEMU before and after the change with no bootconfig,
mixed values, a large subtree and an init argument. /proc/bootconfig
matched the expected output byte for byte in each case. A host harness
also checked the required length and truncated output for 170 buffer
size and bootloader comment combinations.

 fs/proc/bootconfig.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/fs/proc/bootconfig.c b/fs/proc/bootconfig.c
index 87dcaae32..673eb15c6 100644
--- a/fs/proc/bootconfig.c
+++ b/fs/proc/bootconfig.c
@@ -26,8 +26,9 @@ static int boot_config_proc_show(struct seq_file *m, void *v)
 static int __init copy_xbc_key_value_list(char *dst, size_t size)
 {
 	struct xbc_node *leaf, *vnode;
-	char *key, *end = dst + size;
+	char *key;
 	const char *val;
+	size_t len = 0;
 	char q;
 	int ret = 0;
 
@@ -39,10 +40,11 @@ static int __init copy_xbc_key_value_list(char *dst, size_t size)
 		ret = xbc_node_compose_key(leaf, key, XBC_KEYLEN_MAX);
 		if (ret < 0)
 			break;
-		ret = snprintf(dst, rest(dst, end), "%s = ", key);
+		ret = snprintf(dst && len < size ? dst + len : NULL,
+			       rest(len, size), "%s = ", key);
 		if (ret < 0)
 			break;
-		dst += ret;
+		len += ret;
 		vnode = xbc_node_get_child(leaf);
 		if (vnode) {
 			xbc_array_for_each_value(vnode, val) {
@@ -50,29 +52,32 @@ static int __init copy_xbc_key_value_list(char *dst, size_t size)
 					q = '\'';
 				else
 					q = '"';
-				ret = snprintf(dst, rest(dst, end), "%c%s%c%s",
-					q, val, q, xbc_node_is_array(vnode) ? ", " : "\n");
+				ret = snprintf(dst && len < size ? dst + len : NULL,
+					       rest(len, size), "%c%s%c%s", q, val, q,
+					       xbc_node_is_array(vnode) ? ", " : "\n");
 				if (ret < 0)
 					goto out;
-				dst += ret;
+				len += ret;
 			}
 		} else {
-			ret = snprintf(dst, rest(dst, end), "\"\"\n");
+			ret = snprintf(dst && len < size ? dst + len : NULL,
+				       rest(len, size), "\"\"\n");
 			if (ret < 0)
 				break;
-			dst += ret;
+			len += ret;
 		}
 	}
 	if (cmdline_has_extra_options() && ret >= 0 && boot_command_line[0]) {
-		ret = snprintf(dst, rest(dst, end), "# Parameters from bootloader:\n# %s\n",
+		ret = snprintf(dst && len < size ? dst + len : NULL,
+			       rest(len, size), "# Parameters from bootloader:\n# %s\n",
 			       boot_command_line);
 		if (ret > 0)
-			dst += ret;
+			len += ret;
 	}
 out:
 	kfree(key);
 
-	return ret < 0 ? ret : dst - (end - size);
+	return ret < 0 ? ret : (int)len;
 }
 
 static int __init proc_boot_config_init(void)
-- 
2.47.3

