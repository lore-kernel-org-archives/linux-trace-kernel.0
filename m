Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381274;
	b=qpWDlW6e+k4C3+iDVyrSyRxuiCtUKGyvyxFKnuhsmx3I5KRyrz2Lf7LItf0oCuSx2zlT
	 tg33DcBhyVqiG6cznQCTmeN/Ra9Ldr//AlUHy8kOm1WSSGyqh5HsZOQEoKuS7ulJ2+T8C
	 dqTG85kpftdPdg3AXthGpXTgVBMCOOFAz5TWQ8IrAb8yrWLJnvA5BgkFDVVlPFBihQFWG
	 /3J1Bd70Y2AL5KIL+Qpck3joVdyEgANjAz8uQT3N3A9vFTraYBURna5iQAetPonCs67Gz
	 9/uDw64MGg3ilHW3NUD1bIh+N7z7NeNPyJCF6sK3rfiyKq9x+cfLSdZnYbeHKCn2Nrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=ooBBUM2niTUqOiwBsEierAFrzIniFrQ0AZlI6krIA50=;
	b=sgcHngyig4SxQOWCkuyAtxoxD1IIUz2bPzNb2XXqeQu1WolfHh8DFdHY8JY7xX/kT8fq
	 ZDpMGPUQZwrqky9+rQQRmFesRE14qCzbzlj+gBBUoSdJFbe5Nueaww/KPqWj0VSW4CV+a
	 AcwltmIL6qTqgyJ2cuqulNIOTkDktr/cLQ+An3eCKBCqf+bu6qYDluuhX3VBHR6YeBDhi
	 gyKeeuZsiwpwHQ/rfXT+OyXI47yv4CbMvHVgA7YWnuWnVeE3nQ97wmRZe15OufEWVHEpS
	 yRwDsHH2zv4jVOBKHzAh7sDTTkHVOm4RSSrTmlyForV56USD8AzqUgXBnrD5nX/NUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=S9Dk68Zr;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8A9606A692
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8A9606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=S9Dk68Zr
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so481158f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381272; x=1796986072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ooBBUM2niTUqOiwBsEierAFrzIniFrQ0AZlI6krIA50=;
        b=S9Dk68ZrDajlYNwQqeX0UucrTbkFGgS106zDLVf3HVpAhrAbyJAxsLtcqyT+FaVo+O
         qKeQPfHamGFSVj6lzGOAbfFlfNcZNGcjzQHxx/EhnSZQIjFoIQDisJFQwxfw7CsUcg4O
         mES05okJjVDomzLdvFjKW3uF0krniVz5DX+8YI84vYjBg1sdw3Ph/Ck1eIvqnAfc29Nu
         EfG89v/LMLfA9NaWpg97uKi7UXV3+lLhc47O+79sEm+QDtBwf+FL1NkhC+RyGgBaOhSo
         0k5kL5yT9yjGh/KVFZ4TIc9tjGWkQuRQypxGSNmWbEl3xRmqVccdc2jeESWnBIoARZuI
         Vigw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381272; x=1796986072;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooBBUM2niTUqOiwBsEierAFrzIniFrQ0AZlI6krIA50=;
        b=uNjPSBW9g9CSX1/y/Ay3U0Znw5rj3Z84JEY/JFSca6EV7rbKtkatz9XOCYVtc5oqD0
         xuqz3e3Jtabyjjb4p/aosCTivwg5gJpo6xvazzTW0UCMJIZ/eO4a4Zi78ALl3eHtBTjy
         w89tWOU9Tknvis6UhFIFIPqwz5q1zBJ1JFR7qz+Sria84QERQHH7uzI0YAJGOFY09ymi
         G/GQtS8yJlIIqrJJYimj/9g3sbhwx1rHz8Wbm6v45B2ZG/r+A6BhD52WhAPpwC9Bf0K8
         VJSwrdGoeBA2vUxWTFexYKBhwYtGyOs9Ot0lqp1H+v+HTYNxhp7IedU4QPY2TtIcWmfm
         zPag==
X-Forwarded-Encrypted: i=1; AL+hErEHTEK0UmCvdsyCQgDkP0+TH5Lh+4qajrYWvrRErJXQZ4HJuKKA+1dtogHsVBBnIDT6OfQUoIFd6uGorHUoaw04SsI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YcLRhw5/yZQ0fFPhwn54O1f/GDk57fQQkCAjzwrzIKBsvVimH
	dS/dBf0Atu081cPNs+n/2CKqaq0VWN99FfV0DaKHZhk+s0JPrZpZgwMkS5+B3LcZYgU=
X-Gm-Gg: AZFdTZeFJUDb9yB3YodnpZJsN8ot6ZI3LznMEnrIDVAgzbn5jOer3Lgzp7+Cx+9wjiG
	d+lhhEoID9wHiTUiJWPzRPbE2pczWsgr2oiTtT7UfIvc/H138Jx8c9L8nRVf4dljrtU4oxkYJ0A
	8I9fsdLpMX5dplxKpMAFFLk0uYa50bWXprSMqOLHlSuyy5egYe0aO+hJMKzGB1Dn2AWZbS5NKl3
	HjN7+sWowQyY+TQHPFVae4Oe3xdNr55GYaYkaWqpE58rKo1GHXHBJ/ymLFXsgn6hmnuNsCEY8qB
	6WikRkq9sEp2NLpDxf8YMlHenMEBWoJzOO4itjVms7ZCYfkNNRQqr2z3NU49S8/cDt5D0AsS3St
	0ej0kLoX+ezJHWuVY6/T3qTWDqnD8W0+oTZ0ehWK0cJePyhUaIp2HxnXt4y7rRV9ABwB6TgyZRN
	ETLlzB9uPg1MB4mjSnY5vXQmKK4Qv8yECa2UieYThrx/AKeVTqB1Ds/M74Eh/N3KohmVXCALKbj
	h5vscIk67nMokESDu/GfsQh5yJp1nobjtMK6tfb+Vn1E5vWAyMUj6XPOeRhuz89RvfwgzqvpDlr
	dXn4DYlY5FdqtEQWhkmw9wqyU0n0f97svSf2j83+fwIuTh5o4oHrCNp6a0kwf2Q2yeEJWxlSXeR
	Nvi3b4GCiyptWyuDP
X-Received: by 2002:adf:e004:0:20b0:4b6:2bad:776f with SMTP id ffacd0b85a97d-4d1eb030db8mr2331285f8f.33.1796381271730;
        Fri, 04 Dec 2026 02:47:51 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1724ad349sm4319769f8f.16.2026.12.04.02.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:47:51 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Luiz Capitulino <luiz.capitulino@linux.dev>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Petr Mladek <pmladek@suse.com>,
	Mete Durlu <meted@linux.ibm.com>,
	Pnina Feder <pnina.feder@mobileye.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Rio <rioo.tsukatsukii@gmail.com>,
	Feng Tang <feng.tang@linux.alibaba.com>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	linux-doc@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Armin Wolf <W_Armin@gmx.de>
Subject: [PATCH v3 01/11] driver core: Disable driver overriding by default
Date: Fri,  4 Dec 2026 11:47:19 +0100
Message-ID:  <e8d216b9c3c553dafc489be0f534046f610a4aae.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=12934; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=O2MwjVYUONUDQWtadGpqhzB+nUEDYovn1Vtc0B34Qbw=; b=owGbwMvMwMXY3/A7olbonx/jabUkhmyhWZbfqnWf2nz7/uUl7+LIXW6OLywV78Ye2Xf+kKjvk Wv7PZV+dTIaszAwcjHIiimy2DeuybSqkovsXPvvMswgViaQKQxcnAIwkXfvORj6+9ZvznWTNl6e 2bPTLPZRbP7kNUHnVgcp+dlf/1O9Q/nyuTVWt+urLMwqqkKfr5Kp3JRt9cd638Hm/7xxedZMxYb zjieH5O5qyn3ioKjDfzzfO9jQ/pqpm+u2nt3nZ5v7+cnkaajHhy9pTHVZs/aogbeQYSNbRVtc6N L6EPZWPt5dSix9jmopG4Xe2p+4kxGxl1VS/aPvQiNm70jf1a+1Pn2TO+DXmv9C8O9utS+qbLOXm 67WP2fNsu8t29TwxVONbfXnznqeZ8d6/txL6YLjiU6xC/efy7ttNsPs0vrCWO6eLhNlj13TQo1m 2ysYaQTwl1+4IP7xxvHt8jPY/M45N/D0Z0unq2hY/BYGAA==
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Driver overriding is useful only in a very limited set of situations
and then only with very few drivers that are designed to support that.

Disallow matching via driver_override unless the driver explicitly
allows it or the safe guard is disabled using the
"allow_driver_override" kernel parameter.

There are many drivers that don't expect to be force-bound and often
doing it anyhow results in a NULL pointer exception. To make debugging
such cases easier, add a new taint if such a forced match happens.

Implementation detail: device_match_driver_override() isn't a static
inline any more. It grew a certain complexity (e.g. a pr_info()) and so
was made a regular exported function.

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
Tested-by: Michael Kelley <mhklinux@outlook.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 .../admin-guide/kernel-parameters.txt         |  6 +++
 Documentation/admin-guide/tainted-kernels.rst | 54 ++++++++++---------
 drivers/base/bus.c                            | 51 ++++++++++++++++++
 include/linux/device.h                        | 19 +------
 include/linux/device/driver.h                 |  2 +
 include/linux/panic.h                         |  3 +-
 include/trace/events/module.h                 |  3 +-
 kernel/panic.c                                |  3 +-
 tools/debugging/kernel-chktaint               |  9 ++++
 9 files changed, 105 insertions(+), 45 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index e360b230a56d..ff9b57daca6a 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -424,6 +424,12 @@ Kernel parameters
 			do not want to use tracing_snapshot_alloc() as it needs
 			to be done where GFP_KERNEL allocations are allowed.
 
+	allow_driver_override
+			Allow matching drivers without
+			.support_driver_override = true to devices using
+			driver_override. This is a dangerous operation in
+			general allowing root to oops the kernel.
+
 	allow_mismatched_32bit_el0 [ARM64,EARLY]
 			Allow execve() of 32-bit applications and setting of the
 			PER_LINUX32 personality on systems where only a strict
diff --git a/Documentation/admin-guide/tainted-kernels.rst b/Documentation/admin-guide/tainted-kernels.rst
index fcb8b9734548..f4ddb63dc704 100644
--- a/Documentation/admin-guide/tainted-kernels.rst
+++ b/Documentation/admin-guide/tainted-kernels.rst
@@ -74,35 +74,36 @@ a particular type of taint. It's best to leave that to the aforementioned
 script, but if you need something quick you can use this shell command to check
 which bits are set::
 
-	$ for i in $(seq 0 19); do echo $i $(($(cat /proc/sys/kernel/tainted)>>$i&1));done
+	$ for i in $(seq 0 20); do echo $i $(($(cat /proc/sys/kernel/tainted)>>$i&1));done
 
 Table for decoding tainted state
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
-===  ===  ======  ========================================================
-Bit  Log  Number  Reason that got the kernel tainted
-===  ===  ======  ========================================================
-  0  G/P       1  proprietary module was loaded
-  1  _/F       2  module was force loaded
-  2  _/S       4  kernel running on an out of specification system
-  3  _/R       8  module was force unloaded
-  4  _/M      16  processor reported a Machine Check Exception (MCE)
-  5  _/B      32  bad page referenced or some unexpected page flags
-  6  _/U      64  taint requested by userspace application
-  7  _/D     128  kernel died recently, i.e. there was an OOPS or BUG
-  8  _/A     256  ACPI table overridden by user
-  9  _/W     512  kernel issued warning
- 10  _/C    1024  staging driver was loaded
- 11  _/I    2048  workaround for bug in platform firmware applied
- 12  _/O    4096  externally-built ("out-of-tree") module was loaded
- 13  _/E    8192  unsigned module was loaded
- 14  _/L   16384  soft lockup occurred
- 15  _/K   32768  kernel has been live patched
- 16  _/X   65536  auxiliary taint, defined for and used by distros
- 17  _/T  131072  kernel was built with the struct randomization plugin
- 18  _/N  262144  an in-kernel test has been run
- 19  _/J  524288  userspace used a mutating debug operation in fwctl
-===  ===  ======  ========================================================
+===  ===  =======  ========================================================
+Bit  Log   Number  Reason that got the kernel tainted
+===  ===  =======  ========================================================
+  0  G/P        1  proprietary module was loaded
+  1  _/F        2  module was force loaded
+  2  _/S        4  kernel running on an out of specification system
+  3  _/R        8  module was force unloaded
+  4  _/M       16  processor reported a Machine Check Exception (MCE)
+  5  _/B       32  bad page referenced or some unexpected page flags
+  6  _/U       64  taint requested by userspace application
+  7  _/D      128  kernel died recently, i.e. there was an OOPS or BUG
+  8  _/A      256  ACPI table overridden by user
+  9  _/W      512  kernel issued warning
+ 10  _/C     1024  staging driver was loaded
+ 11  _/I     2048  workaround for bug in platform firmware applied
+ 12  _/O     4096  externally-built ("out-of-tree") module was loaded
+ 13  _/E     8192  unsigned module was loaded
+ 14  _/L    16384  soft lockup occurred
+ 15  _/K    32768  kernel has been live patched
+ 16  _/X    65536  auxiliary taint, defined for and used by distros
+ 17  _/T   131072  kernel was built with the struct randomization plugin
+ 18  _/N   262144  an in-kernel test has been run
+ 19  _/J   524288  userspace used a mutating debug operation in fwctl
+ 20  _/Z  1048576  A device was matched using driver_override to a driver not supporting that
+===  ===  =======  ========================================================
 
 Note: The character ``_`` is representing a blank in this table to make reading
 easier.
@@ -189,3 +190,6 @@ More detailed explanation for tainting
  19) ``J`` if userspace opened /dev/fwctl/* and performed a FWTCL_RPC_DEBUG_WRITE
      to use the devices debugging features. Device debugging features could
      cause the device to malfunction in undefined ways.
+
+ 20) ``Z`` if a device was matched using the `driver_override` sysfs property
+     to a driver that didn't explicitly allow that.
diff --git a/drivers/base/bus.c b/drivers/base/bus.c
index e7616d0ca854..844dc2c860ab 100644
--- a/drivers/base/bus.c
+++ b/drivers/base/bus.c
@@ -603,6 +603,57 @@ int bus_add_device(struct device *dev)
 	return error;
 }
 
+static bool __read_mostly allow_driver_override;
+
+static int __init allow_driver_override_setup(char *str)
+{
+	if (!str || *str != '\0')
+		return 0;
+
+	allow_driver_override = true;
+	return 1;
+}
+__setup("allow_driver_override", allow_driver_override_setup);
+
+/**
+ * device_match_driver_override() - Match a driver against the device's driver_override.
+ * @dev: device to check
+ * @drv: driver to match against
+ *
+ * Returns > 0 if a driver override is set and matches the given driver, 0 if a
+ * driver override is set but does not match or is ignored, or < 0 if a driver
+ * override is not set at all.
+ */
+int device_match_driver_override(struct device *dev,
+				 const struct device_driver *drv)
+{
+	guard(spinlock)(&dev->driver_override.lock);
+	if (dev->driver_override.name) {
+		int ret = !strcmp(dev->driver_override.name, drv->name);
+
+		if (ret && !drv->support_driver_override) {
+			if (allow_driver_override) {
+				add_taint_module(drv->owner,
+						 TAINT_DRIVER_OVERRIDE, LOCKDEP_STILL_OK);
+			} else {
+				/*
+				 * If you hit this warning and you need to
+				 * quickly workaround this check, boot with
+				 * allow_driver_override=1 on the kernel
+				 * commandline. The right fix is to set the
+				 * driver's .support_driver_override property.
+				 */
+				dev_warn(dev, "Denied matching to %s via driver override.\n", drv->name);
+				return 0;
+			}
+		}
+
+		return ret;
+	}
+	return -1;
+}
+EXPORT_SYMBOL_GPL(device_match_driver_override);
+
 static void __bus_probe_device(struct device *dev)
 {
 	struct subsys_private *sp = bus_to_subsys(dev->bus);
diff --git a/include/linux/device.h b/include/linux/device.h
index 6b082c638d45..05413c1a9454 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -907,23 +907,8 @@ static inline bool device_has_driver_override(struct device *dev)
 	return !!dev->driver_override.name;
 }
 
-/**
- * device_match_driver_override() - Match a driver against the device's driver_override.
- * @dev: device to check
- * @drv: driver to match against
- *
- * Returns > 0 if a driver override is set and matches the given driver, 0 if a
- * driver override is set but does not match, or < 0 if a driver override is not
- * set at all.
- */
-static inline int device_match_driver_override(struct device *dev,
-					       const struct device_driver *drv)
-{
-	guard(spinlock)(&dev->driver_override.lock);
-	if (dev->driver_override.name)
-		return !strcmp(dev->driver_override.name, drv->name);
-	return -1;
-}
+int device_match_driver_override(struct device *dev,
+				 const struct device_driver *drv);
 
 /**
  * device_iommu_mapped - Returns true when the device DMA is translated
diff --git a/include/linux/device/driver.h b/include/linux/device/driver.h
index 29fbc01ef06f..0153cfcbe1b9 100644
--- a/include/linux/device/driver.h
+++ b/include/linux/device/driver.h
@@ -56,6 +56,7 @@ enum probe_type {
  * @bus:	The bus which the device of this driver belongs to.
  * @owner:	The module owner.
  * @mod_name:	Used for built-in modules.
+ * @support_driver_override: driver_override only works if this is true.
  * @suppress_bind_attrs: Disables bind/unbind via sysfs.
  * @probe_type:	Type of the probe (synchronous or asynchronous) to use.
  * @of_match_table: The open firmware table.
@@ -104,6 +105,7 @@ struct device_driver {
 	struct module		*owner;
 	const char		*mod_name;	/* used for built-in modules */
 
+	bool support_driver_override;
 	bool suppress_bind_attrs;	/* disables bind/unbind via sysfs */
 	enum probe_type probe_type;
 
diff --git a/include/linux/panic.h b/include/linux/panic.h
index 17e61b61c45f..009232511cc7 100644
--- a/include/linux/panic.h
+++ b/include/linux/panic.h
@@ -89,7 +89,8 @@ static inline void set_arch_panic_timeout(int timeout, int arch_default_timeout)
 #define TAINT_RANDSTRUCT		17
 #define TAINT_TEST			18
 #define TAINT_FWCTL			19
-#define TAINT_FLAGS_COUNT		20
+#define TAINT_DRIVER_OVERRIDE		20
+#define TAINT_FLAGS_COUNT		21
 #define TAINT_FLAGS_MAX			((1UL << TAINT_FLAGS_COUNT) - 1)
 
 struct taint_flag {
diff --git a/include/trace/events/module.h b/include/trace/events/module.h
index e5a006be9dc6..d54ce3c7572b 100644
--- a/include/trace/events/module.h
+++ b/include/trace/events/module.h
@@ -26,7 +26,8 @@ struct module;
 	{ (1UL << TAINT_OOT_MODULE),		"O" },		\
 	{ (1UL << TAINT_FORCED_MODULE),		"F" },		\
 	{ (1UL << TAINT_CRAP),			"C" },		\
-	{ (1UL << TAINT_UNSIGNED_MODULE),	"E" })
+	{ (1UL << TAINT_UNSIGNED_MODULE),	"E" },		\
+	{ (1UL << TAINT_DRIVER_OVERRIDE),	"Z" })
 
 TRACE_EVENT(module_load,
 
diff --git a/kernel/panic.c b/kernel/panic.c
index 39376f270a9a..055a0f021564 100644
--- a/kernel/panic.c
+++ b/kernel/panic.c
@@ -826,6 +826,7 @@ const struct taint_flag taint_flags[TAINT_FLAGS_COUNT] = {
 	TAINT_FLAG(RANDSTRUCT,			'T', ' '),
 	TAINT_FLAG(TEST,			'N', ' '),
 	TAINT_FLAG(FWCTL,			'J', ' '),
+	TAINT_FLAG(DRIVER_OVERRIDE,		'Z', ' '),
 };
 
 #undef TAINT_FLAG
@@ -862,7 +863,7 @@ static void print_tainted_seq(struct seq_buf *s, bool verbose)
  * exact size is allocated dynamically; the initial buffer remains
  * as a fallback if allocation fails.
  *
- * The verbose taint string currently requires up to 327 characters.
+ * The verbose taint string currently requires up to 348 characters.
  */
 #define INIT_TAINT_BUF_MAX 350
 
diff --git a/tools/debugging/kernel-chktaint b/tools/debugging/kernel-chktaint
index e1571c04afb5..56215e0f5112 100755
--- a/tools/debugging/kernel-chktaint
+++ b/tools/debugging/kernel-chktaint
@@ -211,6 +211,15 @@ else
 	addout "J"
 	echo " * fwctl's mutating debug interface was used (#19)"
 fi
+
+T=`expr $T / 2`
+if [ `expr $T % 2` -eq 0 ]; then
+	addout " "
+else
+	addout "Z"
+	echo " * A device was matched using driver_override to a driver not supporting that (#20)"
+fi
+
 echo "Raw taint value as int/string: $taint/'$out'"
 
 # report on any tainted loadable modules
-- 
2.47.3

