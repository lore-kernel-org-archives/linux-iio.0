Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794809;
	b=dxfqiHTZoYk+n7MP9oWwgBupHnjGn70ps7IPHrc+tvdFCLCOlZVGjC3x6YRfpc/TYxP4
	 cGoAznQdtFwbuZybtkmaDMTyqgkQaY4vfz5VS8jEed+qDFHZm4ztLI63WeZQhjHBQfaxi
	 gFHNJ0J1lP1TA0hhoYSo/uJv2iSAwZxFuTktCpn50XPJRrIMzLgefkWBDkZu/iopbda3V
	 PTv2VP9/Tn8KlLdZ8kCHzESWboyWLAleJb3oESmhbkbGe86AANvifxhNPbFt3CWGej5fD
	 Dbi80brDPJUCPy1TzgsOJbkMYZgzA1P5NE86Lf0G9GLavWFDQ4twnQqUW6bbDbVeigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794809;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sOHOz+0T8IdIB4QwmVp5VBMb2eCg1jesnLB7uOBcF1Q=;
	b=wKJ+spk5SBZll74NbUSe5fGNp0aUL0RFbPGrRDGhuZGRlOdhgPKbl6WF6yB2JyLq7uDe
	 HnItslOsf23aALubGFOjRzJPeecMNWwikc9evmAbQH3eSti3pQq7aRid54Y4o9NSEYUFg
	 8yo6AP3vy5+Jj0JQIe2Mop2yLnQ5G6GqObX26tWN617dbt5wa4j+a7JzGdniL84ZlVBcX
	 8bNeD7XU3khftShAdIxd2lNkkjRpAsThTFxFVcf/kDnNZhirkUGcnqQo/19tI0aJ6F4tM
	 SwNhDg0tSq+MOpoSPbUjp1TmCIOm/OziA6FkP48y9FA7cXQ87pl4ibdRB3R46oQNS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KcE3gLOa;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B9C2606A684;
	Fri,  1 Jan 2027 09:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9C2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KcE3gLOa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=sOHOz+0T8IdIB4QwmVp5VBMb2eCg1jesnLB7uOBcF1Q=;
	b=KcE3gLOaTdaZtHzS6t7Rrt5WPG6W2BMWVTC8t1NOPQp+4vswbzh2tKVtUVkyN3
	j7Atc8bp52kNCyvslHuov8UaMKHofr9HhiMIZiuqZSPOiKBLxN6/kU4Tkfp/ozpl
	fx2jBpea2szs6wyrTELiFfhrwQbWNS7jVRtgC9iGNBWnk=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgA3bxowbjdrAQKWAA--.3644S2;
	Fri, 01 Jan 2027 17:13:20 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.199])
	by mtasvr (Coremail) with SMTP id _____wCXn18lbjdrkH8uAQ--.9702S3;
	Fri, 01 Jan 2027 17:13:20 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] iio: accel: kionix-kx022a: disable IRQ outside data->mutex
 in kx022a_fifo_flush()
Date: Fri, 01 Jan 2027 17:13:04 +0800
Message-ID: <179879478467.8468.2534703483257677229@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgA3bxowbjdrAQKWAA--.3644S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWFyDGrWUJw1kAFWfXr1kZrb_yoWrAFWfpr
	Waga9xtrsrXF10gr18A3WUu3Wrtr47GFWxJF1kGa4fAw1YkF9agrW8GFyFqFWrArZ3Aa9F
	qa93KrWY9FsrAFJanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBYb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2kKe7AKxVWUXV
	WUAwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AI
	YIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxkIecxE
	wVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4
	AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCj
	r7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6x
	IIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAI
	w20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x
	0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUerhL5UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYTCGs2dWcTPwAAs-

kx022a_fifo_flush() acquires data->mutex and calls
__kx022a_fifo_flush(..., false), which calls disable_irq(data->irq)
while still holding data->mutex.  Meanwhile, the threaded IRQ handler
kx022a_irq_thread_handler() acquires data->mutex at entry.  If the IRQ
thread is running concurrently with a userspace FIFO flush,
disable_irq() waits for kx022a_irq_thread_handler() to finish while the
IRQ thread blocks on data->mutex, causing a deadlock.

Return early in kx022a_fifo_flush() when the device is in
INDIO_BUFFER_TRIGGERED mode (where the hardware FIFO is not in use,
matching kx022a_buffer_postenable() and kx022a_buffer_predisable()),
and move disable_irq(data->irq) before mutex_lock(&data->mutex) and
enable_irq(data->irq) after mutex_unlock(&data->mutex).  This preserves
synchronization with hardirq timestamp updates while avoiding the
deadlock and avoiding unnecessary IRQ disable during normal data-ready
triggered operation.

Found by code inspection and compile-tested only (no Kionix KX022A
hardware available).

Fixes: 7c1d1677b322 ("iio: accel: Support Kionix/ROHM KX022A accelerometer")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Changes in v2:
- Shortcut kx022a_fifo_flush() early when iio_device_get_current_mode(idev)
  == INDIO_BUFFER_TRIGGERED so the hardware FIFO is not flushed and the IRQ
  is not disabled under normal data-ready trigger usage (per Jonathan
  Cameron).
- Link to v1: https://lore.kernel.org/r/179788996581.243262.16158307742188111027@whu.edu.cn

 drivers/iio/accel/kionix-kx022a.c | 33 +++++++++++--------------------
 1 file changed, 12 insertions(+), 21 deletions(-)

diff --git a/drivers/iio/accel/kionix-kx022a.c b/drivers/iio/accel/kionix-kx022a.c
index add89512a..8f2df4b97 100644
--- a/drivers/iio/accel/kionix-kx022a.c
+++ b/drivers/iio/accel/kionix-kx022a.c
@@ -782,7 +782,6 @@ static int __kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples,
 	struct kx022a_data *data = iio_priv(idev);
 	uint64_t sample_period;
 	int count, fifo_bytes;
-	bool renable = false;
 	int64_t tstamp;
 	int ret, i;
 
@@ -804,18 +803,6 @@ static int __kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples,
 	 * case is at most one sample period.
 	 */
 	if (!irq) {
-		/*
-		 * We need to have the IRQ disabled or we risk of messing-up
-		 * the timestamps. If we are ran from IRQ, then the
-		 * IRQF_ONESHOT has us covered - but if we are ran by the
-		 * user-space read we need to disable the IRQ to be on a safe
-		 * side. We do this using synchronous disable so that if the
-		 * IRQ thread is being ran on other CPU we wait for it to be
-		 * finished.
-		 */
-		disable_irq(data->irq);
-		renable = true;
-
 		data->old_timestamp = data->timestamp;
 		data->timestamp = iio_get_time_ns(idev);
 	}
@@ -853,7 +840,7 @@ static int __kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples,
 	ret = regmap_noinc_read(data->regmap, data->chip_info->buf_read,
 				data->fifo_buffer, fifo_bytes);
 	if (ret)
-		goto renable_out;
+		return ret;
 
 	for (i = 0; i < count; i++) {
 		__le16 *sam = &data->fifo_buffer[i * 3];
@@ -870,13 +857,7 @@ static int __kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples,
 		tstamp += sample_period;
 	}
 
-	ret = count;
-
-renable_out:
-	if (renable)
-		enable_irq(data->irq);
-
-	return ret;
+	return count;
 }
 
 static int kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples)
@@ -884,9 +865,19 @@ static int kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples)
 	struct kx022a_data *data = iio_priv(idev);
 	int ret;
 
+	if (iio_device_get_current_mode(idev) == INDIO_BUFFER_TRIGGERED)
+		return 0;
+
+	/*
+	 * Disable the IRQ before acquiring data->mutex so we neither race with
+	 * hardirq timestamp updates nor deadlock with kx022a_irq_thread_handler()
+	 * waiting on data->mutex.
+	 */
+	disable_irq(data->irq);
 	mutex_lock(&data->mutex);
 	ret = __kx022a_fifo_flush(idev, samples, false);
 	mutex_unlock(&data->mutex);
+	enable_irq(data->irq);
 
 	return ret;
 }

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

