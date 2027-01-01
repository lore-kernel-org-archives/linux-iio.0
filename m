Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818495;
	b=aR2IvwFt53L+/7s/T46DxmRTHq3Q5s8qyubQ9EITU9iUas4tgCAZtAb9H0YjQNs2ZVdd
	 BnMGSgIDN4oaEtb3RDcnPl/nkXVQSTaL2jU1iQHLyNWRxt7SPTLvttXMP5PfGZp9kX7Lo
	 +XujDW0EeA17qZAZELMTlzN5lxiU5Mo/x4U1dfiUjYZduqmAeUWtyNa5wzTGQAlbA6LYD
	 Sp6qgBlp1+/vntVU2hs3B9f+0rdmmiHiPVLsk7NC3kHthA2IobTmAaSuilQ+o9AvSLl8w
	 Zwuqhwh0vop7ZhBu0XbQzzadqYC7HnUVb9lfGYcLTi2xQDNLkWHvYrsUnoSztBkQIzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818495;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6lCcFVgrqO72WXAn1KBAXq7LwLJj/1cA5N3fNONuxHY=;
	b=XddlWXk0SkdbTpZsFoXsVdd5Zs9KtiRmHURT56FN59Tky2etCTEE1DX60s8ah+v9GLHM
	 J2ADbMEKcCNyasSsMo4hWJHZLyqdWi9MRHQOhAKOFmcnQjauKPctIXACWEJBkw21UzFAm
	 3sWPS59gH5sm3exMqPZKsUaDxK3IoPGLuApzs32sAG05FJFVdFtuNSQzlbCLhojCAMcjf
	 OpnbxcYs2A/R3zGefCj7GcK6MMmpwNEqkMuFdvCHEAOk/FWwXmjhh3iYJvSnuXtxF2dJK
	 YvEuIRrWCsWUikJtZaw3TcpQ2t2H9JOwjJfqTlOS99CRLwXmap+oPKoyZGHzLKDgklQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="V/BDrgO1";
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 953D4606A31F;
	Fri,  1 Jan 2027 15:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=V/BDrgO1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=6lCcF
	VgrqO72WXAn1KBAXq7LwLJj/1cA5N3fNONuxHY=; b=V/BDrgO1f7oOqUIz5at0z
	rPwzwE3e0sqELEl/+T4iMxIH4pHsgLQS8x/GzxWFJP1O7O3JefNanwf6X63onALm
	3Zw6LSfJ9PJF/m4Yg97JjPKYvQTGnmQRsYzsA13eibgli2MKY0kNT+TqeE38tOm8
	+6EdiYjaygoghWx3xZjMPI=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQC3hzu4yjdrAaFTAA--.55889S2;
	Fri, 01 Jan 2027 23:48:09 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: imu: inv_icm42600: fix suspend deadlock when wakeup is enabled
Date: Fri,  1 Jan 2027 23:48:08 +0800
Message-ID: <20270101154808.5976-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:ywQGZQC3hzu4yjdrAaFTAA--.55889S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGr1DZF4UZFy7Xw1fJF4UXFb_yoWrtw1Upa
	y5GrWvk34kXFZYvFWDtr4UWa4UGF4rKFW3C347Cw1xAa13WrnY93WfWF10qFZ8J34fAry5
	KrnaqrWrC3WUJF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ryrMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_
	Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8Jr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU8C38UUUUUU==
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgITCWs21LB0lwACsC

inv_icm42600_suspend() holds st->lock via guard(mutex)(&st->lock) across
the entire function and calls disable_irq(st->irq) when Wake-on-Motion
wakeup is active (st->apex.on && device_may_wakeup(accel_dev)). Because
disable_irq() waits in synchronize_irq() for an already-active threaded
IRQ handler to finish while inv_icm42600_irq_handler() still needs to
acquire st->lock, a concurrent sensor interrupt during system suspend
deadlocks:

  inv_icm42600_suspend() [holds st->lock]
    -> disable_irq(st->irq)
      -> synchronize_irq(st->irq) [waits for threaded handler]

  inv_icm42600_irq_handler() [threaded IRQ]
    -> mutex_lock(&st->lock) [blocks]

Replace guard(mutex)(&st->lock) with scoped_guard(mutex, &st->lock) so
enable_irq_wake(st->irq) and disable_irq(st->irq) are invoked after
st->lock is released. Moving IRQ reconfiguration after
inv_icm42600_set_pwr_mgmt0() also avoids leaving the IRQ disabled and
wake-enabled if power-mode configuration fails.

A static concurrency/deadlock analysis tool flagged this issue. I
confirmed the locking dependency by inspecting the code.

Fixes: 7586eb9b6799 ("iio: imu: inv_icm42600: add wakeup functionality for Wake-on-Motion")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
An out-of-tree module with a simulated regmap, threaded IRQ, and a
150 ms kprobe delay on irq_set_irq_wake reproduced the two-thread hang
in a 5-vCPU SMP QEMU VM by racing inv_icm42600_suspend() with wakeup
enabled against inv_icm42600_irq_handler(). With the fix applied,
inv_icm42600_suspend() returned 0 with wakeup enabled and the IRQ
disabled without warnings, and simulated regmap write failure returned
-EIO without leaving the IRQ disabled or wake-enabled. No physical
ICM-426xx hardware was tested.

 .../iio/imu/inv_icm42600/inv_icm42600_core.c  | 69 ++++++++++---------
 1 file changed, 37 insertions(+), 32 deletions(-)

diff --git a/drivers/iio/imu/inv_icm42600/inv_icm42600_core.c b/drivers/iio/imu/inv_icm42600/inv_icm42600_core.c
index d3e7ad94e79a..a0bdd0131f8b 100644
--- a/drivers/iio/imu/inv_icm42600/inv_icm42600_core.c
+++ b/drivers/iio/imu/inv_icm42600/inv_icm42600_core.c
@@ -812,52 +812,57 @@ static int inv_icm42600_suspend(struct device *dev)
 {
 	struct inv_icm42600_state *st = dev_get_drvdata(dev);
 	struct device *accel_dev;
-	bool wakeup;
 	int accel_conf;
+	bool wakeup;
 	int ret;
 
-	guard(mutex)(&st->lock);
+	scoped_guard(mutex, &st->lock) {
+		st->suspended.gyro = st->conf.gyro.mode;
+		st->suspended.accel = st->conf.accel.mode;
+		if (pm_runtime_suspended(dev))
+			return 0;
+
+		/* disable FIFO data streaming */
+		if (st->fifo.on) {
+			ret = regmap_write(st->map,
+					   INV_ICM42600_REG_FIFO_CONFIG,
+					   INV_ICM42600_FIFO_CONFIG_BYPASS);
+			if (ret)
+				return ret;
+		}
 
-	st->suspended.gyro = st->conf.gyro.mode;
-	st->suspended.accel = st->conf.accel.mode;
-	if (pm_runtime_suspended(dev))
-		return 0;
+		/* keep chip on and wake-up capable if APEX and wakeup on */
+		accel_dev = &st->indio_accel->dev;
+		wakeup = st->apex.on && device_may_wakeup(accel_dev);
+		if (wakeup) {
+			/* keep accel on for wakeup */
+			accel_conf = st->conf.accel.mode;
+		} else {
+			/* disable APEX features and accel if wakeup disabled */
+			if (st->apex.wom.enable) {
+				ret = inv_icm42600_disable_wom(st);
+				if (ret)
+					return ret;
+			}
+			accel_conf = INV_ICM42600_SENSOR_MODE_OFF;
+		}
 
-	/* disable FIFO data streaming */
-	if (st->fifo.on) {
-		ret = regmap_write(st->map, INV_ICM42600_REG_FIFO_CONFIG,
-				   INV_ICM42600_FIFO_CONFIG_BYPASS);
+		ret = inv_icm42600_set_pwr_mgmt0(st,
+						 INV_ICM42600_SENSOR_MODE_OFF,
+						 accel_conf, NULL);
 		if (ret)
 			return ret;
+
+		/* disable vddio regulator if chip is sleeping */
+		if (!wakeup)
+			regulator_disable(st->vddio_supply);
 	}
 
-	/* keep chip on and wake-up capable if APEX and wakeup on */
-	accel_dev = &st->indio_accel->dev;
-	wakeup = st->apex.on && device_may_wakeup(accel_dev);
 	if (wakeup) {
-		/* keep accel on and setup irq for wakeup */
-		accel_conf = st->conf.accel.mode;
 		enable_irq_wake(st->irq);
 		disable_irq(st->irq);
-	} else {
-		/* disable APEX features and accel if wakeup disabled */
-		if (st->apex.wom.enable) {
-			ret = inv_icm42600_disable_wom(st);
-			if (ret)
-				return ret;
-		}
-		accel_conf = INV_ICM42600_SENSOR_MODE_OFF;
 	}
 
-	ret = inv_icm42600_set_pwr_mgmt0(st, INV_ICM42600_SENSOR_MODE_OFF,
-					 accel_conf, NULL);
-	if (ret)
-		return ret;
-
-	/* disable vddio regulator if chip is sleeping */
-	if (!wakeup)
-		regulator_disable(st->vddio_supply);
-
 	return 0;
 }
 
-- 
2.25.1

