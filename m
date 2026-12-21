Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889973;
	b=B8t/bC4v4ilTJZ3mRQGkkmc2xzJQKt3YeZoT6XgVnsY6Kw/PbEOrtKlB3uaBia8zPbHQ
	 n5XtY8lvKrJ/B8j1bvaNIX2jeHGSbmGmPR8lsTmZKZcvqjZkfLnpq4hrYQZqjSM+3oIHP
	 bzin/G6wy5Igmb8I8P3dYTT8lxpmf+ljt9gGi6/TRKm/Ur1wLUJ4KflU3E/BX4qyo5slZ
	 J+ZHBashaiLQQtAoKKg8vu2IsT7llpC9pANlaX5Nyb5Hi0VyM5DsdhU7pfzU2neqTFCbM
	 LQByQDvxhmWTCtDP11oYx+dx4eCqOOeegyoTsxOmZJtqiyGfxbGwD4Et0MG31Riy6Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889973;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4pZ/c5FbL/uGIMOl4IBhN7/dCqYlquGR0S27VRisYOI=;
	b=p8q2jkwuqbNwFQLZv/izfG5TV+xYNwsdz0zWjYNzKtMv4+kYXklGFaxDT6dV7c7g8a6y
	 j52SlXVqTyYgm8wz1OMuFXC9ML2EpX+S+rmzBw7UOP1+s/la2pUQ649tNgNF3OSI71pAa
	 31cKRPFzy5qL5qrLjA4NZeBbhoVvCQFa1cq6BDMK+emogm1bnMFgr038DQ9cY8Q+AV38Y
	 zxM0FPp3YWGWYpRe5sPLpXILTroF9oqueZC9tgPPhR+uKRcXJUJEg8WjOJzWgL/3XUeCc
	 SsDXqUSXDX/bl4ImKO4n1nmtEbQ4tNHZ52M0C0ExkSun0srLVMr39pxvS95wIYn7/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bJPM0uj0;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBE1A606A31A;
	Mon, 21 Dec 2026 21:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bJPM0uj0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=4pZ/c5FbL/uGIMOl4IBhN7/dCqYlquGR0S27VRisYOI=;
	b=bJPM0uj0FYwMw3ApOZda5VwVbLEWWTgUGwXnYIyP+jpMpjhx361W3ATR2PwlAD
	k1uiYCkauvL+pNxUaA3rBLNyQSffx8FFWYU/6umI5dYLDf46mUo4BG7DEFkVqU0K
	wvhg/LUBT7HhZhb7qOQSQynLZeqmV7XPhEiDqz6pRlUU8=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAXxh2wnylr_Vm_AA--.36835S2;
	Tue, 22 Dec 2026 05:52:48 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAX8rKtnylrhR4zAQ--.17554S2;
	Tue, 22 Dec 2026 05:52:47 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, "Nuno Sá" <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] iio: accel: kionix-kx022a: disable IRQ outside data->mutex in
 kx022a_fifo_flush()
Date: Tue, 22 Dec 2026 05:52:45 +0800
Message-ID: <179788996581.243262.16158307742188111027@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgAXxh2wnylr_Vm_AA--.36835S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWFyDGrWUJw1kAw1furyDZFb_yoWrJw1xpr
	Waq3sxtr4xXr40gr18Aa1Du3Wftr17GFWxJFykGa4fZw1Y9rZaqF48JFy8tFWrtrZxAanF
	qa93KrWruF4DuFJanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY
	02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUerhL5UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcICGspRzUGjgABs8

kx022a_fifo_flush() acquires data->mutex and calls
__kx022a_fifo_flush(..., false), which calls disable_irq(data->irq)
while still holding data->mutex.  Meanwhile, the threaded IRQ handler
kx022a_irq_thread_handler() acquires data->mutex at entry.  If the IRQ
thread is running concurrently with a userspace FIFO flush,
disable_irq() waits for kx022a_irq_thread_handler() to finish while the
IRQ thread blocks on data->mutex, causing a deadlock.

Move disable_irq(data->irq) before mutex_lock(&data->mutex) and
enable_irq(data->irq) after mutex_unlock(&data->mutex) in
kx022a_fifo_flush().  This preserves synchronization with hardirq
timestamp updates while avoiding the deadlock.

Fixes: 7c1d1677b322 ("iio: accel: Support Kionix/ROHM KX022A accelerometer")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/iio/accel/kionix-kx022a.c | 30 +++++++++---------------------
 1 file changed, 9 insertions(+), 21 deletions(-)

diff --git a/drivers/iio/accel/kionix-kx022a.c b/drivers/iio/accel/kionix-kx022a.c
index add89512af79..142f1a938524 100644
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
@@ -884,9 +865,16 @@ static int kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples)
 	struct kx022a_data *data = iio_priv(idev);
 	int ret;
 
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

