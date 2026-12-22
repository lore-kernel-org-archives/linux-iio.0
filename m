Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914564;
	b=Bv6DqWTFwJbAJqGXOf3GiRTC7vLzW2gn1u88OkDlQftkxJd1UzVM37UDhiv99N6RWEw9
	 v7U2bShyvraNugo85x1j6vksk4IvId8HwoK10EawGarbMSOJhh7bvSszjpohFWP+hKjls
	 ZTAkGsvl1JAvPeds5NAiv6pE+s2x113Nt3rLB5bRjUKXJbMz8knztD+dlImfCvxWK/2UA
	 nwXyiDT0DCU1oGLyxgFgt9DrbeYY4ug62XEODIsHdg4yKMV3pVN8o7dVXwFnamHbsyul8
	 +SGI7Sv2jjNoOK9aBoZu8JFVYMl7+/8iA7zWBveZg6UuXDMM2JLb6xb/0PDgRCpeI/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914564;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YB/fUNUOgbQPB+4Ty0E0XUZ2bdAEMXfYk6lpeSKNWLo=;
	b=SrnkAd/Fo8MuuZaCtaZHKnPvl6bRXldCJeD5LJjA4xzlVaBNk89DVE5QuIXf5/S9kqQE
	 lZd2uA4KvgsLErk0hg3h4qoaG7CtX76x/1Q47rzTvYxz10wJC70emFen+luhLvInhkLHG
	 LoTEkbcNikgzqeWzs7Fz/j+/MXhwtCgf4WfA9O69ZYcYdfsV/k16eT9KygMztbi70tslS
	 zNHg9Yips8apHgFfty9C1gVIgpOVqprrpBoverSVTL3ap2bLti3I7xaevyjvwA91yMDd1
	 dXmUHACxFvhpASKGt76lgtQlPP0vd0SJ/j5LJtj/4RNwnTdIP6bRxdYTy8Tqc1FaXmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UHFAnjX0;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61E41606A31A;
	Tue, 22 Dec 2026 04:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UHFAnjX0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=YB/fUNUOgbQPB+4Ty0E0XUZ2bdAEMXfYk6lpeSKNWLo=;
	b=UHFAnjX0VSFgZl+eRdtzfK2F0nuEsyiTYfuOvHYvnxgNbT/AnDrNQaR7MzI+hQ
	/tOEW5V75JumTGdXdwg6sNicx0LuNaxv/MUZ55PzJMTHELx33Q/KOmOKAYDO8y/f
	XlyZh38nZyrd0Wq+dEjmdeLjoxpcgt6f5BASMfxI6hdmU=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAXTxq9_ylr7kWMAA--.48683S2;
	Tue, 22 Dec 2026 12:42:37 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDXkt26_ylrnE8dAQ--.53230S2;
	Tue, 22 Dec 2026 12:42:36 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, "Nuno Sá" <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] iio: imu: inv_mpu6050: release st->lock before disable_irq()
 in suspend
Date: Tue, 22 Dec 2026 12:42:34 +0800
Message-ID: <179791455483.243262.276498704293728521@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgAXTxq9_ylr7kWMAA--.48683S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAF4DtFWrWF4Dur4DKryfWFg_yoWrZFW5pa
	y7GFWqkrWkuF4rta9xGFnFgry5Wr1ayFW7A34Ig393AF43Cay5CF18XFyFvF4Skrs8XrW3
	J3yIv3y8CF1kWaUanT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Av7VCY1x0262k0Y48FwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74
	AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17MI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IUj-Vy7UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcJCGspRmUadQAAsJ

inv_mpu_suspend() acquires st->lock via guard(mutex) and, when wake-on-
motion wakeup is enabled, calls disable_irq(st->irq) while still holding
st->lock.  Meanwhile, the threaded interrupt handler
inv_mpu6050_interrupt_handle() acquires st->lock to acknowledge the
interrupt and read status.  If the IRQ thread is running concurrently
with suspend, disable_irq() waits for the IRQ thread to finish while
the IRQ thread blocks on st->lock, causing a deadlock.

Use scoped_guard(mutex, &st->lock) for the suspend register updates and
call enable_irq_wake(st->irq) and disable_irq(st->irq) after st->lock
is released.

Fixes: 305914d01807 ("iio: imu: inv_mpu6050: add WoM suspend wakeup with low-power mode")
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

 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c | 73 +++++++++++-----------
 1 file changed, 38 insertions(+), 35 deletions(-)

diff --git a/drivers/iio/imu/inv_mpu6050/inv_mpu_core.c b/drivers/iio/imu/inv_mpu6050/inv_mpu_core.c
index 7265a3c3de05..bf0194afe966 100644
--- a/drivers/iio/imu/inv_mpu6050/inv_mpu_core.c
+++ b/drivers/iio/imu/inv_mpu6050/inv_mpu_core.c
@@ -2229,54 +2229,57 @@ static int inv_mpu_suspend(struct device *dev)
 {
 	struct iio_dev *indio_dev = dev_get_drvdata(dev);
 	struct inv_mpu6050_state *st = iio_priv(indio_dev);
-	bool wakeup;
+	bool wakeup = false;
 	int result;
 
-	guard(mutex)(&st->lock);
+	scoped_guard(mutex, &st->lock) {
+		st->suspended_sensors = 0;
+		if (pm_runtime_suspended(dev))
+			return 0;
 
-	st->suspended_sensors = 0;
-	if (pm_runtime_suspended(dev))
-		return 0;
+		if (iio_buffer_enabled(indio_dev)) {
+			result = inv_mpu6050_prepare_fifo(st, false);
+			if (result)
+				return result;
+		}
 
-	if (iio_buffer_enabled(indio_dev)) {
-		result = inv_mpu6050_prepare_fifo(st, false);
-		if (result)
-			return result;
-	}
+		wakeup = device_may_wakeup(dev) && st->chip_config.wom_en;
 
-	wakeup = device_may_wakeup(dev) && st->chip_config.wom_en;
+		if (st->chip_config.wom_en && !wakeup) {
+			result = inv_mpu6050_set_wom_int(st, false);
+			if (result)
+				return result;
+		}
 
-	if (st->chip_config.wom_en && !wakeup) {
-		result = inv_mpu6050_set_wom_int(st, false);
+		if (st->chip_config.accl_en && !wakeup)
+			st->suspended_sensors |= INV_MPU6050_SENSOR_ACCL;
+		if (st->chip_config.gyro_en)
+			st->suspended_sensors |= INV_MPU6050_SENSOR_GYRO;
+		if (st->chip_config.temp_en)
+			st->suspended_sensors |= INV_MPU6050_SENSOR_TEMP;
+		if (st->chip_config.magn_en)
+			st->suspended_sensors |= INV_MPU6050_SENSOR_MAGN;
+		if (st->chip_config.wom_en && !wakeup)
+			st->suspended_sensors |= INV_MPU6050_SENSOR_WOM;
+		result = inv_mpu6050_switch_engine(st, false, st->suspended_sensors);
 		if (result)
 			return result;
-	}
 
-	if (st->chip_config.accl_en && !wakeup)
-		st->suspended_sensors |= INV_MPU6050_SENSOR_ACCL;
-	if (st->chip_config.gyro_en)
-		st->suspended_sensors |= INV_MPU6050_SENSOR_GYRO;
-	if (st->chip_config.temp_en)
-		st->suspended_sensors |= INV_MPU6050_SENSOR_TEMP;
-	if (st->chip_config.magn_en)
-		st->suspended_sensors |= INV_MPU6050_SENSOR_MAGN;
-	if (st->chip_config.wom_en && !wakeup)
-		st->suspended_sensors |= INV_MPU6050_SENSOR_WOM;
-	result = inv_mpu6050_switch_engine(st, false, st->suspended_sensors);
-	if (result)
-		return result;
+		if (wakeup) {
+			result = inv_mpu6050_set_wom_lp(st, true);
+			if (result)
+				return result;
+		} else {
+			result = inv_mpu6050_set_power_itg(st, false);
+			if (result)
+				return result;
+			inv_mpu_core_disable_regulator_vddio(st);
+		}
+	}
 
 	if (wakeup) {
-		result = inv_mpu6050_set_wom_lp(st, true);
-		if (result)
-			return result;
 		enable_irq_wake(st->irq);
 		disable_irq(st->irq);
-	} else {
-		result = inv_mpu6050_set_power_itg(st, false);
-		if (result)
-			return result;
-		inv_mpu_core_disable_regulator_vddio(st);
 	}
 
 	return 0;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

