Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612088;
	b=AIPH3qXRU4hGZxu9NptBszbHWgdtOibWC6CBj5NHUxPrY3QQ3xtj4tM5Chp8yYJk6B3p
	 rD+XE0DMnRww+lBVCqYHCU6sjn6b9m0eHVaauscq/XW0NMYYChDzaUteN4RpUz5T0Vqdz
	 DVO3NbzrhIXC9N7XSAjkKOKiEtX/CFCYn1twbZQ7fDUHMAczchyzqWKZELY+76p/x2yrD
	 +ldy2yXuhAUSDgpjmzF7AoI701zRGSI6LEmknMdNyZ+1S0KeIQP39IidqBJk1h6QHd00n
	 IdsL1cuB8PbMxHAn5zjiC7PfEmUILAXaiWqkzQVVw7T0+DgjokxIXnDJ9erRl3C6ygA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cw1Xl7nXwwS+3I0Qx+INg+TU7rKgdOkKi5l4/zg9ilE=;
	b=ZM1bL69jyxuS/404ALhTS+LmDlnEOYw8mJyxmHTpZKeeBdA4PxDk8HfA+9L+w5VaWHfM
	 /dH0VLkYVMqm60DYF5o+BAUJ6J+jnaX8VpOaG6GJg/HFr25JfBCJcj6dJFTlUbLmaKmua
	 ON4ijXnaXCjFuXoLG9nvTZz/hYJHSYTZ74W0+o9itBRsNdKE6VMj1oMwozzZLhgshPOrQ
	 DaKXR1rQxOC6kdqYRoloDJxNHRC9tE7TobWeguDtGeNafMw3gJGBGLHGBu4AnpE1ooCaw
	 bZ/bQccUvdMhOe79KfLZGEXOsWuzI5kyQ4ijo68rTAjWc1ZwN6Em/MVD1CL+4Jeh2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="myPsUm/Z";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D85606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 06:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myPsUm/Z
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso4707546b3a.0
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 22:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612087; x=1799216887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cw1Xl7nXwwS+3I0Qx+INg+TU7rKgdOkKi5l4/zg9ilE=;
        b=myPsUm/ZY7P8I8Es9XxM72pw3fbZcVT1mnFPSpLqxwQt2Rl+hAfVbErRneiNKmLleM
         T3cO1UOBmhuocuIdUjNQERZIdWnqrGvZgqSgcbz/CN5WnFFbWbsFZM/n0sIGLHDiAo1S
         rsQxMoMFMOv7c/5nbpCD9JBc9gZ7DzfWx4U6zG9nEaoe02M8ev9YqcwXonx42pEb7pm0
         0vJuLs89H1C1lFloexGzBOYHP7bp+xRIbQkbWWB+s/b5npot9D+GtvHCG27PtqPwiwlp
         suZBXogxRFaQ2+FcP9tcKjAVALtWZS7xquiASNuyyITayW8/sHhMIeiEIgKzsYSzC2yJ
         qONw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612087; x=1799216887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cw1Xl7nXwwS+3I0Qx+INg+TU7rKgdOkKi5l4/zg9ilE=;
        b=Gb6UCKmzzeSdYg2dk5VyxtwRKohIg9Y7P4cJkhzfppZnAYjSCrkr/Dm6H68jUT8xD4
         D2yMku3XDTBt9InM5d3JH26IPZ37GhdPuYaZpUrCf8nnAoq18OH4PdVJaXlSrVEQP8oj
         ugmwoLXTl1p/PNu9e78SwdznWDpOOOsRySe+q8JguIfRjuHJgqz9g6sgNhlefxE3tZrh
         CqZzYpahf1LkaJJ+ePI69lhpgj2gfBUcCfJKsI4z2BVHGV3XTO9P/16vKel3mUv0rxaF
         oM3QyEUHP6c4Ile6hb1x1EwqCTE5rmI+FN5LzQW8pL1zWx3bCkz0Z2z/ZcSa1+HOAxdd
         GEHA==
X-Forwarded-Encrypted: i=1; AL+hErGIp1SnHf5qpvj5dlvXSLgLR109eYTvbFbpdhDnvx5lh+BZ3teWhODDTn11KGQJEJQO6rKNgHBQkWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8wAF4t7Wla/zOFrBhLbUe5XtrUH73uyk/pgF0qd50Xc4HYkGv
	juX3zm0/TJWPxj+VIoqIrw9thUSQ5lSg3nr0UO5d5H+lt3vzk8X2Cbs6
X-Gm-Gg: AZFdTZeBw2ae9Z6bVN62DSezRgeRpZlmdGgU1aM3BwsEpbP75x/5vQpjJAgJfGyWuaU
	6ClWTBAw0y3V1mSGOQ7YAydGed6EvGcAS2h0nznqqAwkDANGVSSMeE+HwU1HQdRuUaXtpsl38WA
	vKmPhmEJ5dVChuBzsaRKqduheA+BY3EK0F2Jh/Uqat+dKEl+DW7qVQ9/vE903ODMyi8W1vs5da8
	TouLqagm1Thf0gqZ6s0aMigO7H8zydqmLGhFwGnhVJwR57l16UirLoLa05ZzychvKZFxa1sNW8D
	eBYFEFaAvYN8X+qDILH8Lanw9GeEY5brwmCoVjDK6Rf68OIjFXEdda2i8qElDIAeUUMIBqh2lu2
	TeHhCqMxnPkE1lsr+iMUl0TFmmhWTwG06nUubpsnR9Kax7t27GXpKj17e9s7pJwP2YVRYB63FFk
	LiW/T6voTK/kpr/YojyGh6fYWFz1JVRW5aDsMiatKm61uHGg6C95WJQsqLG5JfX/x3RfWjYCzkd
	ynfXSR/lvD6KaJ9dlpzf2koQRGDyVa2Bo2CcOl/i0K03lgdWTdC5TJRZpD86vfgp47ClSt/9ZLm
	iK6347kviN0TuJvJz2YPGF2w0fdabS3Dm30=
X-Received: by 2002:a17:90b:4c42:b0:3bc:a1cd:2e8b with SMTP id 98e67ed59e1d1-3bca1cd30a6mr5118584a91.36.1798612087350;
        Tue, 29 Dec 2026 22:28:07 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm49909511a91.5.2026.12.29.22.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:28:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] iio: trigger: loop: fix use-after-free on configfs removal
Date: Wed, 30 Dec 2026 14:27:49 +0800
Message-ID: <20261230062749.1388607-3-0xbeac@gmail.com>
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

Removing a loop trigger via configfs frees struct iio_loop_info in
iio_loop_release() while the trigger is still referenced by an IIO
device, and leaves any running loop kthread behind. Later disabling or
re-enabling the buffer calls iio_loop_trigger_set_state(), dereferencing
the freed iio_loop_info via iio_trigger_get_drvdata():

  BUG: KASAN: slab-use-after-free in iio_loop_trigger_set_state
  Call Trace:
   iio_loop_trigger_set_state
   iio_trigger_detach_poll_func
   iio_disable_buffers
   __iio_update_buffers
   enable_store

Serialize iio_loop_trigger_set_state() and iio_trig_loop_remove() with
a mutex. In iio_trig_loop_remove(), stop any running kthread and clear
the trigger's drvdata to NULL before calling iio_trigger_free(). In
iio_loop_trigger_set_state(), return 0 on disable or -ENODEV on enable
when drvdata is NULL, and avoid storing an ERR_PTR() in loop_trig->task
if kthread_run() fails.

Fixes: bc2e1126eccb ("iio:trigger: Experimental kthread tight loop trigger (thread only)")
Cc: stable@vger.kernel.org # prereq: 8fb20cdf9c86: iio: trigger: free hrtimer and loop triggers on configfs release
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v4:
- Drop `if (loop_trig->task) return -EBUSY;` in
  iio_loop_trigger_set_state(), now that patch 1/2 serializes pollfunc
  attach and detach under trig->pool_lock.
- Move `struct iio_loop_info *trig_info` inside scoped_guard() in
  iio_trig_loop_remove() and drop the redundant NULL check on trig_info.

Changes in v3:
- Fold the NULL checks on loop_trig into the existing if (state) / else
  branches while keeping iio_trigger_get_drvdata(trig) inside
  guard(mutex)(&iio_loop_lock) to avoid a TOCTOU UAF against concurrent
  iio_trig_loop_remove() and iio_loop_release().
- Move the AI-assistance note below the '---' line.
- Annotate Cc: stable with prerequisite commit 8fb20cdf9c86 and rebase
  onto mainline (which now includes 8fb20cdf9c86).

Changes in v2:
- Rewrite the commit message to be concise and document the ERR_PTR()
  handling in iio_loop_trigger_set_state().
- Trim the KASAN backtrace per Documentation/process/submitting-patches.rst.

v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Related hrtimer trigger UAF report:
  https://lore.kernel.org/lkml/20261201154946.904264-1-rongh7426@gmail.com/

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the initial patch; the final code and this
changelog were reviewed and edited by me.

Notes:
  Compile-tested with `make W=1 drivers/iio/industrialio-trigger.o
  drivers/iio/trigger/iio-trig-loop.o` (0 warnings). Verified 10/10
  iterations of the configfs mkdir/bind/enable/rmdir/disable/re-enable
  sequence plus concurrent two-consumer shared-trigger attach/detach
  stress loops in an x86_64 KASAN + PROVE_LOCKING QEMU guest with 0
  KASAN/lockdep/BUG/WARNING diagnostics.

 drivers/iio/trigger/iio-trig-loop.c | 40 ++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/trigger/iio-trig-loop.c b/drivers/iio/trigger/iio-trig-loop.c
index e6bea96cc565..fabd6ded8f58 100644
--- a/drivers/iio/trigger/iio-trig-loop.c
+++ b/drivers/iio/trigger/iio-trig-loop.c
@@ -18,8 +18,10 @@
  * element kfifo buffer.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 #include <linux/irq_work.h>
@@ -35,6 +37,12 @@ struct iio_loop_info {
 	struct task_struct *task;
 };
 
+/*
+ * Serializes set_trigger_state() and remove(): iio_loop_info may be freed on
+ * configfs release while a consumer still holds a reference to iio_trigger.
+ */
+static DEFINE_MUTEX(iio_loop_lock);
+
 static void iio_loop_release(struct config_item *item)
 {
 	struct iio_sw_trigger *swt = to_iio_sw_trigger(item);
@@ -66,18 +74,26 @@ static int iio_loop_thread(void *data)
 
 static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
 {
-	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
+	struct iio_loop_info *loop_trig;
+	struct task_struct *task;
+
+	guard(mutex)(&iio_loop_lock);
 
+	loop_trig = iio_trigger_get_drvdata(trig);
 	if (state) {
-		loop_trig->task = kthread_run(iio_loop_thread,
-					      trig, trig->name);
-		if (IS_ERR(loop_trig->task)) {
+		if (!loop_trig)
+			return -ENODEV;
+
+		task = kthread_run(iio_loop_thread, trig, trig->name);
+		if (IS_ERR(task)) {
 			dev_err(&trig->dev,
 				"failed to create trigger loop thread\n");
-			return PTR_ERR(loop_trig->task);
+			return PTR_ERR(task);
 		}
-	} else {
+		loop_trig->task = task;
+	} else if (loop_trig && loop_trig->task) {
 		kthread_stop(loop_trig->task);
+		loop_trig->task = NULL;
 	}
 
 	return 0;
@@ -124,6 +140,18 @@ err_free_trig_info:
 static int iio_trig_loop_remove(struct iio_sw_trigger *swt)
 {
 	iio_trigger_unregister(swt->trigger);
+
+	scoped_guard(mutex, &iio_loop_lock) {
+		struct iio_loop_info *trig_info =
+			iio_trigger_get_drvdata(swt->trigger);
+
+		if (trig_info->task) {
+			kthread_stop(trig_info->task);
+			trig_info->task = NULL;
+		}
+		iio_trigger_set_drvdata(swt->trigger, NULL);
+	}
+
 	iio_trigger_free(swt->trigger);
 
 	return 0;
-- 
2.53.0
