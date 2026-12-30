Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612081;
	b=j6YLIgCREl5rIbse0fi15srD5vrr7WVVkD1IDE/QKtAO7pONgXaCioGfk7/lBEewVMFY
	 fWDDzZa5UiK4lGx7SEU6HShoRMelgm4X7a64VVUytjEU8nceYZvtBfAqqnM22p6ig/6Jn
	 Yphwer0ZG00FG4+D0er7VUDk+naROi6TaizoDE+018EH0oQh0aJZv8XENBkydIX5w9IBJ
	 2B3A4ymtb7NmV1MZwRtPLt2IkXcekcKyB+YwIK9d+N6NT3m3TpkNv9Dk4FqDJTKTTRKYI
	 Je/dHWmGFkFqaLd4xz76zRnHtFS0bTkroAu/LT65n1brHv18nclvksfOwPB6KBvCQ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QfUxNRXO3MAvYJhGZ/Oryv2BXLsBrLodIMJrFGzbtSM=;
	b=mGNJgX65R0bkhq8PtyChk4qkaeuLQJOlDUd4giCU5X+bzyIOr894swNY1o6evYWQgNfM
	 LnuB7QyQomX6YfndPMdui5/BV/UT+baZfI2xP5J0eWsiMCrIEY8zuhXMDab64wSq3mb+D
	 +a09h8ow/2qrtv7KjBa8yb6uR17BiD27aqMGKzVnxLoTdtnGcIv/qsnyHwex4nA13h6Jw
	 5pWF2L3iyYvF5zotVmxm8v01ah9fUIwktZitJfYujTH5hMk8JqI8uAhplufQ8Yb7CPeRA
	 h/N3/MweaVYIniZYDMiD+PiB7GS+OG0dPM8yhbYEeAUzMCi8Pl67OoIQF8eNKHVRUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzepU4Hh;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A91B606A682
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 06:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A91B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzepU4Hh
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso3190194a91.2
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 22:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612081; x=1799216881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QfUxNRXO3MAvYJhGZ/Oryv2BXLsBrLodIMJrFGzbtSM=;
        b=kzepU4HhYf2ioD9yQvze3NuNYNlQFK+o0crt/M71Ki6cpYDIcjbYVFdcOrFIFdXQIF
         i7uN0YPLQGmi/Z0vtogwDLQpg3vGEC7uAx9CpTO5S9GtSWWrbPflJ6av/iENQfThhuO7
         exmhC598Z2hxseF9+uAW/LOX6hckc2VjEndo8+EPr60nSucQIklFzFDOhkO8TqipWLww
         CPK8ChtKrkXXAxdNW6WgdquK9V8BvKXVWkS+gcoM080BIfkflZzhDL815fhsZaOQY6sU
         qXCyFcTYEpiwFk1Nbdi32thV0POWg6H8DoFsMy71Dk0k9jGDEOsCtycy9XXg1SXDdD4D
         NY1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612081; x=1799216881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QfUxNRXO3MAvYJhGZ/Oryv2BXLsBrLodIMJrFGzbtSM=;
        b=pC062s1UEH729BWzNADlzfo+80xJK2a4EZQxcJC9972AiYMhLiwMlw0obnqVMHI17E
         pCoG4gaZUnCFe4+I5VkZw3YC6FljpXMivULHDvmrMiSzMrxyLkLgQMJt7/0N9KL68tpk
         idgJlXI3+0oSPFXMG5NyWUJIAIBSz6NrACrMEQBn4ipcpriewOQDpbt35DR9qAoJSF0s
         dKkB7JhINKFWSXf6CdplMFb2lZjiJR+je+wimYHgcHavJudLFcPJfNSa4YP6J0gGs5NQ
         a9U4UiH7flrIZwrXjcj2h6izy/FzrIf6r7zKhLvV21Gb1UI284pOeyKkfVWj3kcxrZgD
         DTYQ==
X-Forwarded-Encrypted: i=1; AL+hErH6CI36aZe56KzvWgm2e4xIQBAvvWXcPKHpQ0l0JeX9SnT0pU9NnIAhEFmt9jqkCJmkfpK6doA5YZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSn/E3p3r2GFbqE8IanM+lhDR4vJq+a3D8EcbqgP2Ma5qj0uQ9
	8CZ8QkWFiv4zZ1yu+hF/DfIB5f6qrzRwiYmWPzHB0yANO0+p6n3gJ7tK
X-Gm-Gg: AZFdTZff/t8r3QpBJGs033sr5/HJG2R5EmSoEa/QOi6v2xlM+3wYdwOw4/Mei00og55
	k8vG8jKHdw2Tu5vh3kY9GUK4bmGVZznNBlGfFAf/s8rpDINqAIwiyQ7kg3G1GVRvgsQsqdDlS12
	hDH0bn7Do9CR+naWg71CiAn+hjS1nyEvWe1thKNb5I5vsdadeHGk5b4MdV/ETsQBeGTg8Di+P5q
	xKr2wToXJRdsgyf5Ro4esovCrQOta0ickSe8WeXB8/Pu8Fcg37SZ31BkYDAKA0O28949s6UHXMI
	bTN8C46j7xhQfelxSYA8BaUKyNuA0le2CsVcTW/t5laHLHwUtCq8osObUEwu1NhHsm9sErF2mh0
	euWdVLMw1RbOBW3fiWDMpuhHhI7t/icI95q9rA7cFi+FnVnUNJIG96ozJN6Ie1EjYlxNoOOzDcu
	QrJHkST65ngT35RgaoHq8faT5r1TxUmkDguDzGjKIQolWuAeYH/xJ/w6cCD85CiCNBTBs0wTAwS
	I9srJ3Re4ZhR7xzFt9oxs8urSXoHsmdUJFUQOV9seVWrA8mawL8vFh4gbsOy8DuyaArwL1zLFJD
	89n+gVIwvTZ0idH//WYfABe4IeWwzwa0Qa8=
X-Received: by 2002:a17:90b:2f07:b0:3bc:95d5:61a4 with SMTP id 98e67ed59e1d1-3bc95d56551mr5912244a91.48.1798612080536;
        Tue, 29 Dec 2026 22:28:00 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm49909511a91.5.2026.12.29.22.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:28:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] iio: trigger: serialize pollfunc attach and detach with pool_lock
Date: Wed, 30 Dec 2026 14:27:48 +0800
Message-ID: <20261230062749.1388607-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230062749.1388607-1-0xbeac@gmail.com>
References: <20261230062749.1388607-1-0xbeac@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

iio_trigger_attach_poll_func() and iio_trigger_detach_poll_func() only
take trig->pool_lock inside iio_trigger_get_irq() and
iio_trigger_put_irq(). Checking whether the trigger pool is empty or has
a single remaining user, calling trig->ops->set_trigger_state(), and
updating trig->attached_own_device are all performed outside
trig->pool_lock.

Callers serialize per consumer device via iio_dev_opaque->mlock rather
than per trigger. When two consumer devices share a trigger and attach
or detach concurrently:

- Two attaches can both see bitmap_empty(trig->pool, ...) == true and
  call set_trigger_state(trig, true) twice (for example, leaking a
  running kthread in iio-trig-loop).
- Two detaches from the last two consumers can both see
  bitmap_weight(trig->pool, ...) == 2 and skip set_trigger_state(trig,
  false), leaving the trigger active with no consumers attached.
- Concurrent attach and detach can run set_trigger_state() transitions
  out of order with respect to trig->pool updates.

Hold trig->pool_lock across iio_trigger_attach_poll_func() and
iio_trigger_detach_poll_func(), moving the goto-based attach path into
__iio_trigger_attach_poll_func() to avoid mixing guard() with goto, and
replace the inner pool_lock guards in iio_trigger_get_irq() and
iio_trigger_put_irq() with lockdep_assert_held().

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: d96d1337e339 ("staging:iio: Add infrastructure for irq_chip based triggers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v4:
- New patch to close the pollfunc attach/detach race at the IIO trigger
  core level, removing the need for the -EBUSY check in iio-trig-loop.

Gemini was used to assist with code path verification, QEMU KASAN
testing, and drafting this patch; the final code and changelog were
reviewed and edited by me.

 drivers/iio/industrialio-trigger.c | 45 ++++++++++++++++++++----------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index edd00eeaddae..e89014a4e478 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -11,6 +11,8 @@
 #include <linux/device.h>
 #include <linux/interrupt.h>
 #include <linux/list.h>
+#include <linux/lockdep.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 
 #include <linux/iio/iio.h>
@@ -252,20 +254,21 @@ static int iio_trigger_get_irq(struct iio_trigger *trig)
 {
 	int ret;
 
-	scoped_guard(mutex, &trig->pool_lock) {
-		ret = bitmap_find_free_region(trig->pool,
-					      CONFIG_IIO_CONSUMERS_PER_TRIGGER,
-					      ilog2(1));
-		if (ret < 0)
-			return ret;
-	}
+	lockdep_assert_held(&trig->pool_lock);
+
+	ret = bitmap_find_free_region(trig->pool,
+				      CONFIG_IIO_CONSUMERS_PER_TRIGGER,
+				      ilog2(1));
+	if (ret < 0)
+		return ret;
 
 	return ret + trig->subirq_base;
 }
 
 static void iio_trigger_put_irq(struct iio_trigger *trig, int irq)
 {
-	guard(mutex)(&trig->pool_lock);
+	lockdep_assert_held(&trig->pool_lock);
+
 	clear_bit(irq - trig->subirq_base, trig->pool);
 }
 
@@ -276,14 +279,17 @@ static void iio_trigger_put_irq(struct iio_trigger *trig, int irq)
  * the relevant function is in there may be the best option.
  */
 /* Worth protecting against double additions? */
-int iio_trigger_attach_poll_func(struct iio_trigger *trig,
-				 struct iio_poll_func *pf)
+static int __iio_trigger_attach_poll_func(struct iio_trigger *trig,
+					  struct iio_poll_func *pf)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(pf->indio_dev);
-	bool notinuse =
-		bitmap_empty(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER);
+	bool notinuse;
 	int ret = 0;
 
+	lockdep_assert_held(&trig->pool_lock);
+
+	notinuse = bitmap_empty(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER);
+
 	/* Prevent the module from being removed whilst attached to a trigger */
 	__module_get(iio_dev_opaque->driver_module);
 
@@ -329,14 +335,25 @@ out_put_module:
 	return ret;
 }
 
+int iio_trigger_attach_poll_func(struct iio_trigger *trig,
+				 struct iio_poll_func *pf)
+{
+	guard(mutex)(&trig->pool_lock);
+
+	return __iio_trigger_attach_poll_func(trig, pf);
+}
+
 int iio_trigger_detach_poll_func(struct iio_trigger *trig,
 				 struct iio_poll_func *pf)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(pf->indio_dev);
-	bool no_other_users =
-		bitmap_weight(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER) == 1;
+	bool no_other_users;
 	int ret = 0;
 
+	guard(mutex)(&trig->pool_lock);
+
+	no_other_users =
+		bitmap_weight(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER) == 1;
 	if (trig->ops && trig->ops->set_trigger_state && no_other_users) {
 		ret = trig->ops->set_trigger_state(trig, false);
 		if (ret)
-- 
2.53.0
