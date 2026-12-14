Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269476;
	b=qfBFvPWzCyUmmoJl5LE6gvtue7KRVzOdVbTK8i21J//MTyQcniqzcBdCeIBVeWfc4mTy
	 8Ax6pyUmiJm/vkfTxoAyFN2+sMT4j0fMNBXhoy//D/pouZeNqRB7rqQ/1WYx80mUEZxxg
	 q6+bLuORyoiohdzbCqqtKFdRjtYXzhydkdvX7bYQkSGJyabTujPDlncQEYjXEG2g5Lrqh
	 gzSWwkXDxXhP2DcAb9XQv2MyPNFnx/nLZJFeJA/x4N4zWf0SZDXPgHr98QrW4nORpdEmE
	 VEcTVvnW9JJyKBQsZOjW3eaoPWVGePdPaeCHOvTmB4ZLciyPpDa0cG2r4sXn4zTpYiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZbOUvTWAOPxoFCWcCks131+NFDX8JXj9AvmP8i//3YE=;
	b=Q+/kh5cq3PhMCj4iKtESSg98PYqB/Lvm9QwvqwoKBiPzD108hDQ9goTUyKuR36jJVLNU
	 ovwHcCmjwmAxM/gnHZLlbTnyO02GtUNoZ1Mv6Xl/Hp23qRoxus7prvFOXidfap26bfWTh
	 FEOUJBoXhF+8CxaH+Rpp0YyAIXFwqBZhBaJjti2YOtfFgBwbj3QvONAT9TAUDLKyup7sI
	 U3Pi2IERu4sMQV7CbXROy2h23Ru7BLlWz5DCvsPa0h66mBm7KpRFH4U7DGDAPL9f50Y83
	 sAmQPRYJiI6efE4iWFqYiI/FSVntteJ/eZPsaFy6mY93CQEP0CN4V2lr+STnphliRWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJxS4Ghq;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CE0606A33A
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CE0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJxS4Ghq
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1bc87b94aso196512a12.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269475; x=1797874275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZbOUvTWAOPxoFCWcCks131+NFDX8JXj9AvmP8i//3YE=;
        b=aJxS4GhqWBsEEZ4Y8T1l5lWo6wdD60eo9CCfbcnkGSjXMFZ1LxbW8PXcUuqdrff1WF
         IveoMnUJKD7nPyUFd9ItHripZALaNaSZz3uFr6H/OVdh29QWu+HxTL2WDoWOfqHvTAHB
         udJYNsXOQcfaXak+Z7bTe5ChPqoQTsijStx3KTQmjGfetHu9+o0Es+oOtNk7e4QtY/lD
         QI/lziFOU5lHzhAANIHJvkEC2OtgobHp0B+eIDsZn11o5pTMPDTwDBVnmUCPOnfn5Ifo
         TIqLMbFJk+Vk4rieff4zjIgARPq98cfrqH0IrS803mlyfuENzQMFEziVGAR5qvFBqrpW
         DMCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269475; x=1797874275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbOUvTWAOPxoFCWcCks131+NFDX8JXj9AvmP8i//3YE=;
        b=C89VJwCSvAOhwPgycGOsSw59Hqz+ZkyCR/mj7bzlUjO9cT8L9BqmxTxwmlCCHHcKeC
         KOTW7xnaWhn8uxvefqOKg6CTQLt6uinyMyC/TJbY3L0gDnMfVtRUyMd7qBZ2QelU3YEo
         VcihsPoKzBfPkzaRJdtLfOwJt/BF5BksbB5gEtKhkzXzo5w1xk9MGgkzL7V1ETWqRBw0
         nsve07a6P1qngJhSlXB5o+OW+pJtfGQuJN1m5oEaeA4JUEdUV9CUUsyxkEzKxEyEIeAE
         nJKiZvuYNt7JqBQoa7qN2AHy0hcEv8EkkYRw/xqEIQAYir90h/daB/VCo0E4WpXanzck
         VQ5g==
X-Gm-Message-State: AB4q+uGYyfp53CoiMhBIjYPrHgZ37Xy5SQ7HR042uA7dUKh78M8+uAqO
	pGnrhgiyaAZaSILGSgpWCMo/DAMawkfii7F2o19j5QsyBAq+34czCkG2t9ZGCZWjO8cKjf4L3mg
	=
X-Gm-Gg: AZFdTZcWNrsKmRQBj9ut22KPoLBq3ARsxPgJIQ+DYvUZit6MpCSem5BjUpYZobtaHvf
	bJt3grNbDSr+qIgRDSXO5SR1GoEPxa0aNtzVVtX3OMEHMHtnN+gtE0NTvoY+V9BWoppwyLqGW0G
	lqjXe/glmzN8TkWry3zkrI/3iKbyECNXC6kgPFU2UPfqSbE61L8oE57zf7Ft55vS9rXM7B+aa5E
	371j3ssI65biMnxzNYM2VmlgcMHxLlW9l6Pyix30u9yLNY/x3J91uoy4lyDxN783fL18o9e2EPU
	LxEIHD0kz7M1UjFyYfxFE2phGisS0MSYAxkqVZf9G/a8EMAk2x9416yhwh979GEccSDPgULkCWU
	c6W/RYYw/2Ng66piWqNpLvtdsqJoMxqXrM+AmXgB/Wt4NiDoLW+tOBQbK9FoSYg3Hi2Mam6Lsnx
	N1aridozfZoLOfuC4GEbPz4+zqkbp4uBlOnNMeJfC2v/FhorfuUrnA/okBUgLRXKF4SWoSJhVon
	kgW+aFlQWcx4S4cd44uFri0PxDnjoV/knLPF+yqHaCv6iMWV2k4G0UkXy9UhVNHi9yyU8/s+sGd
	1jXMgeXtqba7kbKoX3+1fl6cvfY35GI5pG/dxWuWZog2AZnahVzkesYNWU2PQorKLF5eBbIhFrv
	f4Xt6BX2I2AM=
X-Received: by 2002:a17:90a:dfcd:b0:3b5:7782:10fe with SMTP id 98e67ed59e1d1-3b8ea01143emr5317158a91.48.1797269475381;
        Mon, 14 Dec 2026 09:31:15 -0800 (PST)
Received: from mac (ec2-13-115-89-227.ap-northeast-1.compute.amazonaws.com. [13.115.89.227])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5e527fsm937872a91.5.2026.12.14.09.31.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 09:31:14 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tools/bootconfig: Return parse errors for standalone configs
Date: Tue, 15 Dec 2026 01:31:05 +0800
Message-ID: <20261214173105.84738-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

When a standalone bootconfig file fails to parse, show_xbc() reports the
error but returns the file size. If the size is a multiple of 256, the
shell sees a zero exit status. In particular, Kbuild can accept the empty
output from bootconfig -C as the generated embedded kernel command line.

Return the parser's error instead of the file size. Keep returning
success for an empty file, which can also be an initrd with no bootconfig.

Add coverage for all three display modes with a 256-byte config missing
a closing brace. The new cases fail before the change and all 115 checks
pass afterwards on arm64 Linux. Also exercised Kbuild's
lib/embedded_cmdline.bin target. With the same invalid config, make now
fails and removes the output file. A valid config produces the expected
command line.

AI assistance: OpenAI Codex identified the error path, prepared the
change and changelog, and wrote and ran the regression tests.

Fixes: d052e1c6909f ("tools/bootconfig: Show bootconfig compact tree from bootconfig file")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/bootconfig/main.c             | 5 ++++-
 tools/bootconfig/test-bootconfig.sh | 7 +++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 62d245c..5d173f5 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -372,7 +372,10 @@ static int show_xbc(const char *path, bool list, bool render_cmdline)
 			pr_err("Failed to load a boot config: %d\n", ret);
 			goto out;
 		}
-		if (init_xbc_with_error(buf, ret) < 0)
+		if (!ret)
+			goto out;
+		ret = init_xbc_with_error(buf, ret);
+		if (ret < 0)
 			goto out;
 	}
 	if (render_cmdline)
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 7e131b5..0411ba4 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -279,6 +279,13 @@ xpass grep -q "Brace.is.not.closed.at.4:1" $OUTFILE
 $BOOTCONF -a samples/bad-tree.bconf $INITRD > $OUTFILE 2>&1
 xpass grep -q "Brace.is.not.closed.at.2:1" $OUTFILE
 
+echo "Display commands must fail on invalid bootconfig files"
+# A 256-byte file size would be truncated to a zero exit status.
+printf '%-256s' 'kernel { loglevel = 4;' > "$TEMPCONF"
+xfail "$BOOTCONF" "$TEMPCONF"
+xfail "$BOOTCONF" -l "$TEMPCONF"
+xfail "$BOOTCONF" -C "$TEMPCONF"
+
 echo "Mixed value and subkey depth/length limits"
 cat > $TEMPCONF << EOF
 k1 = v1

base-commit: 8a0224da5f808694b1fd0d00e26f0c8dcad179b5
-- 
2.50.1 (Apple Git-155)

