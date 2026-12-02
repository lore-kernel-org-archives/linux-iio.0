Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183249;
	b=P/4p22i5cejyeLgFagkNdRQ+5kbIpJ3qrpzJZTiAK7hvX3Ru7NrqaFWXRxdpM9SKSH5g
	 toOuHWhIsiiuUn+bridKh4PB0pq04gE2eH1BOBMpGCKKHsHqmhnHzyffsrLyX8VQWTyTV
	 XFYJkM+GeHup04WSDoOEso1oK3CSG3nUUQqNIqZrt6/mzoyha9QY5mNSHqdvJY/0XlPMl
	 MT0A2x4mRMWoFQC9guQhV38WRGOFIFn5OeiP3YfcsuOwu99Fzv24ficK7GlhxPvaD7k2C
	 XFIkXGYwxW0EgzzSV2ZhVdFxWJuFPrB8D3/WbuShP0CsVka08U2pRzHfUJ4M5/PmmZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MZifnDoR4kRQeDPUAPoWCwvtNrtyXqzleBkEmnnZ2p8=;
	b=UCkl9XbU8fOFIiDI+CHFEwA6ok3TNr1o/QoQt2fSR5FV8FOrkdPA1WCbGpGZ0XLN+WhZ
	 nAaMsq8xkBt7xaPT5uGrr0xhCWMXJXgs2sJSH8mUZ+x6Z31mkm4x3HtqEDJ4V8oZ0e2o+
	 ML1M0wLNbK6OzjB/5eEV/JxgyLtrsVWpXboHVV1Yn6Ty5vTGxNECXoRVnNfXwrFQ3A1Lz
	 FBct/PV4O3NmfYrV80I2AycaHN+NqWehZtVqUtWrMiVeeY3RFm3V1q0Q96LuTqW9pFgLK
	 kDdvw4ayS2y7lvoPJ3A6uqEEOpqOj8ry8jB+1IouEIJ5i9IelHpDmEjmdO7u8WHB0xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5J2LOsH;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A85606A323
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 03:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A85606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5J2LOsH
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b904d10882so5209402b3a.0
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 19:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183249; x=1796788049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MZifnDoR4kRQeDPUAPoWCwvtNrtyXqzleBkEmnnZ2p8=;
        b=i5J2LOsH3zcU9XzU/y0MNqEFEvNFLk6S2CKLavit5SnMA2c0Z6zbhmek04VTfIYr5p
         JrhKPdpDD2ISvOuZ/goFTwdaS+SaoG+1C+Y4PbKZ1UFjYC5djhhsQoN7SYqjLKUKbNf1
         auPHbP9QrY+mxqL7hm+CBAdJ9weTrCI9PGBpUV1wPIolqEorFizFzLs6bqxMk6fH8KUt
         VbUn2WFS3SKr+Gv9tcNYdxTNcLKMy6W4WvTUA99OTHX12+gZGC0ajtdmEVkiA7KAfJo7
         DhBFKfq89ZtyBgWRwCekeWrFgogP7TIszo3UNMda1gUSKpiPaXw6Zhj0yqq899wKlfMY
         sX8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183249; x=1796788049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MZifnDoR4kRQeDPUAPoWCwvtNrtyXqzleBkEmnnZ2p8=;
        b=CIFibGUVkDeTCPFzkCeCoKPoOWF+/nS1X1ykrjx2Lz91dIyt+LOktShU81m1zXbJhS
         l/yTWnVsZ8B+yxAnU4DfvY72nwMxRw2fRxDpZl0vkwl/38KH80es/8cakw/cOU2N26GV
         O+0VqrKmyxkwi4gIjTpx/A0Jtg5FWuOilo34BVbxWO1YhuBYF1aXJdGoDo9PTC7YZV9V
         /FRkTkeS6Bs0XLRzfn5tJIiuoyLSRrSIwCtH2rfKVVy0qBLvNSznAV//ihvtScceWsP9
         oDNEI83ob2lCWvyS0ChY5lZSQ5WmGUTGLa/mcBEXFv0jWSr/GIOCAK9Y86z6PfQotSkj
         KxlQ==
X-Forwarded-Encrypted: i=1; AL+hErGcinHBAAgNbaon+hFOixvMaGuspuu1RkdNTA4AFDxRiw83q8Ac3NMx3NSSnY2mLqksKW90mBumkb8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NQx6Qnu1VUFYOw+RK0+YCVTEhQQO76kbnpKeu4MgkuKZHEvvW
	jlONQl2NtaKeBWSJQG6RbPJ3edsgWmw8A610FhD7SW0ntFt4rKi8jckG
X-Gm-Gg: AZFdTZdPIxrOJOPlReRCvoq4Muh1UFYordD6+bOkMOSbzQCIRd416Fbb/IqD48+hjn0
	CXU4Imb//2QNpKzgZMCoJQH4RhLWm1oMaNM8E3U5UgDUFj/Cqal7Ersa7LHmUWFoBGR2GpY4WYw
	gGToWVWy5zhK9JzVFQAF+8qxcgjdXOSlDJSL6lFQcJxJGrifWX8+MKZD5fOuvTiY10cM6L9M2lx
	9YoBEmqIeerqfGBlEmcvDKh5Ta7KjmgPOChLyHe2epTl5uumAYBePLRGGV+uSuXO5lfZEKusIRv
	oZtXU5UqUR1qCxHJ5YdTk2XjTgA1CLHbRoL41KEW9TjNF2Nsgc2v/MLvE3DB3WHHbNsf32YMxbP
	atuXJWbVq+0/1lqLVvE8DtAo+mOO28JPYLKSFI2lYTKa0YIyJVex5EQr8EvMtjF/l9/c47j1IqV
	L3jlQuzn86Ly0O33moIuJKHcGfhMruNUQucBoDG0R9TIHTVHDywQnLlgzYzy8U5V4zQigcvsTcA
	Qr0vo3xL517yNlHm2XhkiNeA0Iukq3/7d6ImIdvKAD+UIITNBVlqrMB03CVREusOpltfWpYh34N
	7+XES6yBN8ma/o8=
X-Received: by 2002:a05:6a00:39a3:b0:8a0:59d2:7d41 with SMTP id d2e1a72fcca58-8c87dcdf45cmr40024581b3a.56.1796183248422;
        Tue, 01 Dec 2026 19:47:28 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm9133009b3a.38.2026.12.01.19.47.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:47:28 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: trigger: loop: fix use-after-free on configfs removal
Date: Wed,  2 Dec 2026 11:47:18 +0800
Message-ID: <20261202034718.2917551-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Removing a tight-loop trigger directory via configfs while an IIO
consumer still holds a reference to its iio_trigger frees iio_loop_info
underneath the consumer:

1. iio_trig_loop_probe() allocates struct iio_loop_info (embedding
   struct iio_sw_trigger swt and storing struct task_struct *task) and
   sets it as the trigger's drvdata.
2. Attaching the trigger to a device's current_trigger acquires a
   reference on struct iio_trigger via iio_trigger_get().
3. rmdir on the configfs trigger directory invokes
   iio_trig_loop_remove(), which calls iio_trigger_unregister() and
   iio_trigger_free() (only dropping one device reference), then
   configfs drops the last config_item reference and iio_loop_release()
   frees iio_loop_info.  Any active loop kthread is also left running.
4. Disabling or re-enabling the consumer's buffer calls
   iio_loop_trigger_set_state(), which retrieves the freed
   iio_loop_info via iio_trigger_get_drvdata() and reads or writes
   loop_trig->task.

On an x86_64 KASAN QEMU guest with commit 8fb20cdf9c86 applied,
disabling the buffer after rmdir triggers:

  BUG: KASAN: slab-use-after-free in iio_loop_trigger_set_state+0x138/0x150
  Read of size 8 at addr ffff888008b25a98 by task bash/336
  Call Trace:
   iio_loop_trigger_set_state+0x138/0x150
   iio_trigger_detach_poll_func+0x23a/0x2d0
   iio_disable_buffers+0x38e/0x490
   __iio_update_buffers+0x1dfc/0x2470
   enable_store+0x1c1/0x1f0
  Allocated by task 344:
   iio_trig_loop_probe+0x47/0x1d0
   iio_sw_trigger_create+0x156/0x260
   trigger_make_group+0x33/0x90
   configfs_mkdir+0x521/0xe90
  Freed by task 354:
   kfree+0x154/0x420
   config_item_cleanup+0x143/0x1e0
   config_item_put+0x91/0xa0
   configfs_rmdir+0x881/0xac0

Re-enabling the buffer afterwards also triggers a slab-use-after-free
write of size 8 at iio_loop_trigger_set_state+0x149/0x150.

Commit 8fb20cdf9c86 ("iio: trigger: free hrtimer and loop triggers on
configfs release") moved kfree(trig_info) from iio_trig_loop_remove()
to iio_loop_release(), fixing the plain mkdir/rmdir config_item UAF,
but left the consumer-outlives-rmdir lifetime mismatch intact.

Serialize iio_loop_trigger_set_state() and iio_trig_loop_remove() with a
static mutex.  In iio_trig_loop_remove(), stop any running kthread
after iio_trigger_unregister() and clear the trigger's drvdata to NULL
before iio_trigger_free().  In iio_loop_trigger_set_state(), return 0 on
disable or -ENODEV on enable once drvdata has been cleared.

Discovered by manual code inspection following the sibling hrtimer
trigger UAF report, with Gemini assisting in path verification, QEMU
reproduction, and preparing this patch and changelog.

Fixes: bc2e1126eccb ("iio:trigger: Experimental kthread tight loop trigger (thread only)")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Sibling hrtimer trigger UAF report on lkml/linux-iio:
  https://lore.kernel.org/lkml/20261201154946.904264-1-rongh7426@gmail.com/

Base: next-20261201 / fixes-togreg state of drivers/iio/trigger/iio-trig-loop.c
(blob e6bea96cc565, i.e. 666539eecdf with 8fb20cdf9c86 applied).

Testing:
- drivers/iio/trigger/iio-trig-loop.o compiled with W=1 on x86_64
  (GCC 15.2.0, CONFIG_IIO_TIGHTLOOP_TRIGGER=y, CONFIG_KASAN=y) with
  0 warnings and 0 errors.
- On an x86_64 KASAN QEMU guest (iio_simple_dummy with buffer support),
  before this fix rmdir of triggers/loop/t0 while a buffer held t0
  followed by buffer disable/enable triggered KASAN slab-use-after-free
  reads and writes in iio_loop_trigger_set_state().  With this fix,
  the same sequence plus rmdir-before-enable, 10x create/bind/enable/
  disable/unbind/rmdir cycles, and active kthread teardown checks
  completed with 0 KASAN reports or warnings; post-rmdir buffer enable
  returns -ENODEV cleanly.

 drivers/iio/trigger/iio-trig-loop.c | 43 +++++++++++++++++++++++++----
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/trigger/iio-trig-loop.c b/drivers/iio/trigger/iio-trig-loop.c
index e6bea96cc56..661901ac95e 100644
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
@@ -66,18 +74,29 @@ static int iio_loop_thread(void *data)
 
 static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
 {
-	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
+	struct iio_loop_info *loop_trig;
+	struct task_struct *task;
+
+	guard(mutex)(&iio_loop_lock);
+
+	loop_trig = iio_trigger_get_drvdata(trig);
+	if (!loop_trig)
+		return state ? -ENODEV : 0;
 
 	if (state) {
-		loop_trig->task = kthread_run(iio_loop_thread,
-					      trig, trig->name);
-		if (IS_ERR(loop_trig->task)) {
+		if (loop_trig->task)
+			return -EBUSY;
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
+	} else if (loop_trig->task) {
 		kthread_stop(loop_trig->task);
+		loop_trig->task = NULL;
 	}
 
 	return 0;
@@ -123,7 +142,19 @@ static struct iio_sw_trigger *iio_trig_loop_probe(const char *name)
 
 static int iio_trig_loop_remove(struct iio_sw_trigger *swt)
 {
+	struct iio_loop_info *trig_info;
+
 	iio_trigger_unregister(swt->trigger);
+
+	scoped_guard(mutex, &iio_loop_lock) {
+		trig_info = iio_trigger_get_drvdata(swt->trigger);
+		if (trig_info && trig_info->task) {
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

