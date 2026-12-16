Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436443;
	b=CnT01+2KFpHlzYS23sszOhCdqfT5874mXHS5DaqWGeGbxb/1h7wfMWIM3qg+/6O1wUyH
	 IVGu1E1uyO/xmFtKyi2drU2ykRnX3cYRalGThuI3cgBs+6PuCGjr0cxKikR6LMLUTkQ66
	 yLLBVv41ZN/BFeDg95P5bF1RYtRUrR0LJkq2FAqkMGpYrQGi+y77B8gFLWy44iKCo00zX
	 xCoL/trkn05zrlMJHQqVUWm5KM9/nphJ9nzfvIwUV/1Ej2GZEYSN7Cy2LqAlQlmrTB5Aq
	 2z7Wg1zhspMsVPvjswzopAvVnEeHknpqSpAAnMAwOryB/T39BQYA4JcZWPjG85HuMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cb6rV3h8e7BDogxCep4d0f5e+rL7fG1HUCWPQcqFwU4=;
	b=Y9jpXnFnBxDPG8zhLxBmj5O3uCi4mAeAJnSXmFC0cO0GZaBsA3OHRrsdURw8IYrS370t
	 WUXdS9TQ6NCVj78X2IsF0gknJXWR9v7MZ3yedCR5sJ1NBoZn5TXb5ktB5a4OucoptYDGo
	 7RivFJPvDhrEGedewrKhmz7zh2SISrqsiUF/bSNBrv67hHcziGKHaEHfpWuvx4hCSQOko
	 H165jgSX9qols+WESJntY7id4+3t2FxKqnuDxABL278KvlmBmu2CXV6DSbgEo+KeieGUA
	 YWq07GIx0ItLaac+dvtyiycyWd2AVJkbVvNnN/lbnvIoXASsK/ywfPHK61kIMldF6kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6iM1GrN;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45D0606A32D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 15:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i6iM1GrN
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1518833b3a.0
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 07:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436442; x=1798041242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cb6rV3h8e7BDogxCep4d0f5e+rL7fG1HUCWPQcqFwU4=;
        b=i6iM1GrNumIh4eZ1s+ZDf5/LIlYDDW7Ps3ngohaYzLM3zWbLnI8q9NfH6JocwkNzti
         /OQjNrjSHyiIjdLCCktfEskIOANKYlL3DIx8emeZtdd27pdTF+7m04HcV64r2En4ksb+
         GUjTye0mI4WMFcpXftuzGh1uVdSrqaOh5JyO5cA0yYoUvKI/7kblqtJDZpX6PhkR7i0B
         inBV2I04aAWN/iIN34tmRRfzS2+CtGg/uezrDgNAl0GGJbvFmREJDuKd9YWWIT9QFGV6
         R32EF2gV9YsF/8AusOLDVZumMvbvkSFLoeAJhWpJMy4aGe5a/lIbJgLYwC8T2n7fuppS
         pxtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436442; x=1798041242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cb6rV3h8e7BDogxCep4d0f5e+rL7fG1HUCWPQcqFwU4=;
        b=bCQjTnWEkn9wou3lROIT9rlK3ek//4bC7wHIriUprfMR6LpQCC07u0muiy60ujdSvO
         T9B0deCztpCL5nlCKvDiVrmGJbHft6wKEJjpjwhNtV3gYBhjuiwdok7gju3f6Q61JIAl
         /pRGE/g4hrPaKGPIakABIoidVZ/qb+7CHmvoK4F2eCADqNw59NBa7omPTz8CPOpK7P2f
         ZPFLwMm6yS1QAdLAbuscwNl1+oDbXFDwgolx9gKUw4aj3Ur9cHLlTkqgWzkiGxjByXvk
         Qv6GQfsgKWW3xdybZZ2VFeHkVmrzq1mP5VlTUw9wi6Dr2PhXnZet80ZjLuCmle0ayJOr
         xFFw==
X-Forwarded-Encrypted: i=1; AL+hErEKGio/4e3GRqXn3cWnRrhuHUuY870aJAIaTBaBmT0pnKAF8wDsaZt4OwopYKcDZYXu05jf0oPxMO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkHgqoKNfYKDC1MI5WHbwREQBvymHm7WC/DaghbrooaKmJsLyO
	tBLWugS4iDomCe32xONr05Xi21oh8LOPGaHrS7jQbLnXfF866to0yykn
X-Gm-Gg: AZFdTZdkLPwFOfdxw7WfPw3UEVw6UyI2eOdQoo1xVKyXmM4urYvtWLWWPaGi+jwzSvG
	0z7H1wpKWXXWAOZ0tgkdwMvTtmLPnIZ5jxCOxLUStA+aU22dr99DXVc3f6zXvI6Tfag1wm4FXhr
	nNJsy3lOBlLMLxI/Rd6RhZCKbeoz3yE91NRswSfYzEDAAbGOrFxdtb1h6Caak+/7OMJhK+m2AAu
	xH+3H8faDtdVMwLX4Nk1iFctbhbrtZHL3eFpHvXDhIOGAOFvdqVYM3vWwSX9X7BvNMxWdJXykWx
	+T9leGpdJjz03ZLOKUZBaHX3M2prRKGMx4juNnB94xnSXDhkBSuw+/AzDFuWNLdupXmqDnSr0YV
	cBQeifJv22iR4cpt9GNDpi352IlN+2g5f4RgZ6mh9/Oweqs8z4y5x8uEfdzJeaMB0wQIVcwaK6F
	IBw5LOjKY1dnfAFP0K07TmCD/uPO5CkTVAJUqSLaPOdIcjh6+7pqVVRoMNqSJFBMNLTf7RtH7AQ
	+6oNsgR4836g95iOpANQ75xv6hrmaiuY/E0D7qUlahNnf4yN4uyDKF2UkFUxDfm4DpQchzzvXlO
	UALVRKbVqe0BHBdHPj/+mx3phIKimHWQxH3+msFSiGKbyM+Gm7HizoA2N7V1Y61nbtm9WTdaHpE
	=
X-Received: by 2002:a17:90b:390c:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b94c8e5f07mr2151944a91.20.1797436441918;
        Wed, 16 Dec 2026 07:54:01 -0800 (PST)
Received: from surface-pro-9.tail7acbcf.ts.net ([2001:e60:8568:9b67:2548:14fc:875e:a2c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm3258735a12.0.2026.12.16.07.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:01 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: hid-sensor-trigger: Power active sensors back up after resume
Date: Thu, 17 Dec 2026 00:53:55 +0900
Message-ID: <20261216155355.10149-1-26rote@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When the last user of a sensor goes away, runtime PM keeps the sensor on
for the 3 s autosuspend delay. If the system suspends within that time,
hid_sensor_suspend() powers the sensor off, but its runtime PM status
stays active. On resume hid_sensor_set_power_work() does not power it
up, because user_requested_state is 0. The next user finds the device
already active, so the runtime resume callback is not called and the
sensor stays off: raw reads time out and return 0, and an enabled buffer
gets no samples. This lasts until the sensor is left alone for long
enough to autosuspend.

A desktop that releases the accelerometer when it turns the display off
for suspend, and claims it again after resume, loses automatic screen
rotation this way. A program that polls a raw value every two seconds is
affected too: it reads 0 after resume for as long as it keeps polling.

Decide by the runtime PM status instead, and hold a reference so that
the sensor cannot autosuspend while it is being powered up. If it has no
user after resume, autosuspend powers it off again. Sensors that were
never used are still not touched, as their status is suspended.

user_requested_state has no other use, remove it.

Fixes: ad7532cefd11 ("iio: hid-sensor-trigger: Don't touch sensors unless user space requests")
Cc: stable@vger.kernel.org
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Tested on a Surface Pro 9 with next-20261215. Raw reads of the
accelerometer work right after resume when its last user left just before
the suspend, when it was polled across the suspend, and when it was in
use. Without a user after resume it is powered off again, and sensors
that were never used get no power-on request.

Commit 6f92253024d9 ("iio: hid-sensor-trigger: Fix sometimes not powering
up the sensor after resume") fixed the same symptom for a sensor that was
in use, but counted as unused. Here the count is right: there is no user
at the time of the resume, only an active device.

An open report about the accelerometer of the Surface Go and the Surface
Pro 6 and 8 looks like this bug [1]: no automatic rotation after resume,
but on the Surface Go it keeps working if monitor-sensor is left running,
that is, if the sensor always has a user. I have not confirmed it on the
reporter's machine.

[1] https://github.com/linux-surface/linux-surface/issues/1681

Claude Code helped find the problem and write the patch
and the changelog.

 .../iio/common/hid-sensors/hid-sensor-trigger.c    | 14 ++++++++------
 include/linux/hid-sensor-hub.h                     |  1 -
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
index 4709f74381a7..bfd61c8c53b3 100644
--- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
@@ -187,18 +187,14 @@ int hid_sensor_power_state(struct hid_sensor_common *st, bool state)
 	if (atomic_add_unless(&st->runtime_pm_enable, 1, 1))
 		pm_runtime_enable(&st->pdev->dev);
 
-	if (state) {
-		atomic_inc(&st->user_requested_state);
+	if (state)
 		return pm_runtime_resume_and_get(&st->pdev->dev);
-	}
 
-	atomic_dec(&st->user_requested_state);
 	pm_runtime_use_autosuspend(&st->pdev->dev);
 	pm_runtime_put_autosuspend(&st->pdev->dev);
 
 	return 0;
 #else
-	atomic_set(&st->user_requested_state, state);
 	return _hid_sensor_power_state(st, state);
 #endif
 }
@@ -225,8 +221,14 @@ static void hid_sensor_set_power_work(struct work_struct *work)
 	if (attrb->latency_ms > 0)
 		hid_sensor_set_report_latency(attrb, attrb->latency_ms);
 
-	if (atomic_read(&attrb->user_requested_state))
+	/*
+	 * System suspend powers the sensor off without changing its runtime PM
+	 * status, so a sensor without users can still be active here.
+	 */
+	if (pm_runtime_get_if_active(&attrb->pdev->dev) > 0) {
 		_hid_sensor_power_state(attrb, true);
+		pm_runtime_put_autosuspend(&attrb->pdev->dev);
+	}
 }
 
 static int buffer_postenable(struct iio_dev *indio_dev)
diff --git a/include/linux/hid-sensor-hub.h b/include/linux/hid-sensor-hub.h
index aa4ff9a95d86..0506e20a9e30 100644
--- a/include/linux/hid-sensor-hub.h
+++ b/include/linux/hid-sensor-hub.h
@@ -272,7 +272,6 @@ struct hid_sensor_common {
 	struct platform_device *pdev;
 	unsigned usage_id;
 	atomic_t data_ready;
-	atomic_t user_requested_state;
 	atomic_t runtime_pm_enable;
 	int poll_interval;
 	int raw_hystersis;
-- 
2.56.1

