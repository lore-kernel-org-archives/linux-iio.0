Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882121;
	b=4WV0QA9Gqy+xHLEmBFp73wRi0FF0hSQxkiRJMuNRyYRV94TpnczkFjqMYN+cA9wwTRVN
	 Yiy8Xu3j6OsPcfUgSToImJ5n1++ao2I2SixOmwQ8P11UOLmEMPV5lEnMl33iY0j4WWo4e
	 xrttEE52bQ8Iy4r4K752B7y2R13jGkPxt7WiEmi7PgJkyWdIDIgbL/R7fw3VFjsGt89sD
	 vbH5TjQTa5svNxD3i2xAoklRpeCDsmlqGCwvJtqqihUuj79JOGyhdvuQMFlfLwFnWkpSs
	 Jn6i8vt4Zf8H+vLfa8wEh1YFGP1zOxy6UOY298R39zgCAvZ00gzQYur5JRqp/RZYHbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pa/TbJRmWKWE7pFuBWEULFZNXQ7y/AZxBUP8zygD+T0=;
	b=FRmknBmjrFmbWj99cMixn4A8Ew+O9KBasuSX1OkA9YIxGRNwHatGgi0WYc0AjapjJE7k
	 ptWWxjAG+HwEHOkeTtaJprilkHitmZ+Ux14jHXwlkGVK/yhcCKaeJ03d8K6Z85aIgRl8v
	 aywK+dEAEPWfATHeLZfh38J5/WOCPcZLFPWUm6bN1dMyqUO48Prms3xesCLV4I7bl01q2
	 v1mBMcseZtG8D3QVAQ0SBizjTuwQDNIN/uVhQvO6DU5N5H0pP+b8g6sV1fS2oEpDMXLFE
	 XNPMLpppgU+UF9/5yXPBCLC8cvIYJVxLD+TGvtKeBMTkJMkh5moIDKLp38iDz1O8SAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHtajD1A;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A99C606A689
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 09:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A99C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHtajD1A
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so445469eec.0
        for <linux-iio@vger.kernel.org>; Sat, 02 Jan 2027 01:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882120; x=1799486920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pa/TbJRmWKWE7pFuBWEULFZNXQ7y/AZxBUP8zygD+T0=;
        b=NHtajD1AhiekpeTE0Sld/SNFM/NgQvnCJoVWMVJAhrXhRoHhLxsZoXv3ixmmQco1JQ
         snCNXabBBQjso8/gA/cMENOvYueufx9lWUqtuAQvWPsyBTyVWYIBn8EzRLMrC/HsKUs4
         ZMmxVVa9qARlzzMnwRs5lioU6TON77bBfUFGioamGDdovm3U6nQw7ROmBMb2XDB4OG9L
         bZB6LZ79weVqvXfdzee+1hqLiDJr8aUPM+KWxcam8VAV7YEJLXKxlgiiKHzzN40UUQV9
         2fWa6WDFYAmpx7mkdBgkjZQ+5dLBb4cT0cJuNJzPeHofu1NJV4RgBVGcdE7pSk51C25Z
         +rOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882120; x=1799486920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pa/TbJRmWKWE7pFuBWEULFZNXQ7y/AZxBUP8zygD+T0=;
        b=JGUzUBScBrEAtThLzcCBdpmCR7Kbuk+xddGe5vL4t7O5eEaUGv0FE9eBsVhXJVzFia
         tZm+82TZUDiECgPpsIAwuIMTdLfU2JArtdf88gbz6z88lcsRX4lJgmzOXv9lqcQyc9D1
         t4+Zp493yEJrlA8OpfhTTkcxHdHb8iHAQNWb0gjBnj6Lmo9ZBssJFkGcuPDDi2AUFDCJ
         RP2ZhbK5eEYGojxBddsWkD9P3mHGvfIb1XWuIr+5qD5XsSUFU7qnbK5p+Ow4ir2gyPCb
         DDj9YZz75VwTCS1fwXLdgMvsMShVY2VrcaDa8MUvJS2GQhAZthLCL6zqhrjpvAaogid5
         l1vw==
X-Forwarded-Encrypted: i=1; AL+hErHxrvUtdui0LOw58IUv80+j3YAaFseTmJhPDOyG4RxDVTMtHdwfF4RsMebzl0GeUzoC7CkhQ/83VDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEsdr/99eOzMIj1asiWc//sxlEcHcDbzgT3DsScLJP16/FL8V4
	j66vfmBujDwYV7EidO+vuCEdQwJd/UJTmmrU4ETr+mtUWlkR+1f4cZn7
X-Gm-Gg: AZFdTZc8Q+im2pZ8SAoIkPejLADQ5lXUUyFNcQ6eZ1BzH1wNwwg+X75ny5XSJ+eSoMZ
	f24q2H8sCIo/AFE9jqnEw0WmJlrP4cj3VCfVIBECbE9n7+FXb5+rgty6uLY9E/x592Q1begUmjG
	/TfgCQOHivo4O01AYTNYN8SWUqxhcuvgPiJ4OG0hM1wpdq62sRe5Nh5HVm9/TR8wgqAFq9Kk9Ik
	t20r8dE1yQi26XoARTQlDJRhLodHKv7vUTixHE7hgojrxTx9ZkG/veFc9Z1yIF9fzNoAm6eJTZy
	cUlRpfbXqoankx1zjkcGg6c89E8sgQY7/Etm/U9ZhkspEAQPRcu5OwfvRSBnB/231iYsCvElgS3
	BpxcLn7ZsCb/EAoLuckHCgzutPvTxmAYaxTjoPOqUwcOW//E/el2ngy3OuCgLSXCz0hOAiCMTn/
	WQjyN5XByCyAjQu2+ls/0xpf+CQXyNisA4GvedMqDSetwKrjnaAZR1yzPHomnNRlOg5Lrxp9bcN
	upDqiOgbBSDgxphNzdFFfUmq7l7ulm19O2IFjl0sh50VMhNYptOBcXCSMcFnKLIHVhhX3wboQt1
	OMeaKPmuf8jFm5A1sB43RWyT8R7sknzZhsU3aQpxAFQeXuudj4nDzNWz80wXwi4KAspMlHVtFU0
	gsjexgK/ROTgO9ibR0pApo7+Y9tEjx5kwNKuqKKmS+7Ir/dowSlRuv/RHsJ5g22MhGPWDi3SbNc
	aWAAUdQZbtkI18jKHNz8g=
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id 5a478bee46e88-38b181ea93dmr57076443eec.4.1798882120248;
        Sat, 02 Jan 2027 01:28:40 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:24f6:c3d:5912:f4cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm111885425eec.16.2027.01.02.01.28.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 01:28:39 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] iio: imu: kmx61: fix deadlock between runtime suspend and resume
Date: Sat,  2 Jan 2027 06:28:31 -0300
Message-ID: <20270102092833.58448-2-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102092833.58448-1-grondon@gmail.com>
References: <20270102092833.58448-1-grondon@gmail.com>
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

kmx61_set_power_state() is called with data->lock held, and resumes the
device with pm_runtime_resume_and_get(). If an autosuspend has already
started by then, the runtime PM core waits for it to finish, but
kmx61_runtime_suspend() itself waits for data->lock, so neither makes
progress. Everything that needs the lock after that hangs as well.

Take the runtime PM reference before the lock instead. The lock stays in
kmx61_runtime_suspend(), as kmx61_write_raw() changes the operating mode
without holding a reference.

acc_ps and mag_ps told kmx61_runtime_resume() which sensor to power up.
They are protected by the lock, so they can no longer be set before
resuming. Set the operating mode after that, with the lock held, if the
sensor is still in standby. This leaves nothing to do in
kmx61_runtime_resume(), so remove it together with the two flags.

Disabling an event or a trigger dropped the reference before changing the
interrupt, and once more if that failed. Drop it once, and if an event
fails to be disabled keep it, as the event is then still enabled.

Fixes: aff8609addd0 ("iio: imu: kmx61: Add PM runtime support")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 120 +++++++++++++++++-----------------------
 1 file changed, 52 insertions(+), 68 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index b181484..30c173e 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -120,10 +120,6 @@ struct kmx61_data {
 	bool acc_stby;
 	bool mag_stby;
 
-	/* power state */
-	bool acc_ps;
-	bool mag_ps;
-
 	/* config bits */
 	u8 range;
 	u8 odr_bits;
@@ -715,49 +711,38 @@ static int kmx61_setup_any_motion_interrupt(struct kmx61_data *data,
 }
 
 /**
- * kmx61_set_power_state() - set power state for kmx61 @device
+ * kmx61_power_on() - resume the chip and set @device to OPERATION mode
  * @data: kmx61 device private pointer
- * @on: power state to be set for @device
- * @device: bitmask indicating device for which @on state needs to be set
+ * @device: bitmask indicating device to be set to OPERATION mode
+ *
+ * Must be called without holding the lock. kmx61_runtime_suspend takes it, and
+ * resuming waits for a suspend in progress to finish.
  *
- * Notice that when ACC power state needs to be set to ON and MAG is in
- * OPERATION then we know that kmx61_runtime_resume was already called
- * so we must set ACC OPERATION mode here. The same happens when MAG power
- * state needs to be set to ON and ACC is in OPERATION.
+ * On success the caller has to drop the runtime PM reference when done with
+ * @device. The chip goes back to STANDBY when it is suspended.
  */
-static int kmx61_set_power_state(struct kmx61_data *data, bool on, u8 device)
+static int kmx61_power_on(struct kmx61_data *data, u8 device)
 {
-#ifdef CONFIG_PM
 	int ret;
 
-	if (device & KMX61_ACC) {
-		if (on && !data->acc_ps && !data->mag_stby) {
-			ret = kmx61_set_mode(data, 0, KMX61_ACC, true);
-			if (ret < 0)
-				return ret;
-		}
-		data->acc_ps = on;
-	}
-	if (device & KMX61_MAG) {
-		if (on && !data->mag_ps && !data->acc_stby) {
-			ret = kmx61_set_mode(data, 0, KMX61_MAG, true);
-			if (ret < 0)
-				return ret;
-		}
-		data->mag_ps = on;
+	ret = pm_runtime_resume_and_get(&data->client->dev);
+	if (ret < 0) {
+		dev_err(&data->client->dev,
+			"%s: failed to resume: %d\n", __func__, ret);
+		return ret;
 	}
 
-	if (on) {
-		ret = pm_runtime_resume_and_get(&data->client->dev);
+	guard(mutex)(&data->lock);
+
+	if ((device & KMX61_ACC && data->acc_stby) ||
+	    (device & KMX61_MAG && data->mag_stby)) {
+		ret = kmx61_set_mode(data, 0, device, true);
 		if (ret < 0) {
-			dev_err(&data->client->dev,
-				"%s: failed to resume: %d\n", __func__, ret);
+			pm_runtime_put_autosuspend(&data->client->dev);
 			return ret;
 		}
-	} else {
-		pm_runtime_put_autosuspend(&data->client->dev);
 	}
-#endif
+
 	return 0;
 }
 
@@ -793,14 +778,15 @@ static int kmx61_read_raw(struct iio_dev *indio_dev,
 		default:
 			return -EINVAL;
 		}
-		guard(mutex)(&data->lock);
 
-		ret = kmx61_set_power_state(data, true, chan->address);
+		ret = kmx61_power_on(data, chan->address);
 		if (ret)
 			return ret;
 
-		ret = kmx61_read_measurement(data, base_reg, chan->scan_index);
-		kmx61_set_power_state(data, false, chan->address);
+		scoped_guard(mutex, &data->lock)
+			ret = kmx61_read_measurement(data, base_reg,
+						     chan->scan_index);
+		pm_runtime_put_autosuspend(&data->client->dev);
 		if (ret < 0)
 			return ret;
 		*val = sign_extend32(ret >> chan->scan_type.shift,
@@ -937,6 +923,12 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 	if (state == data->ev_enable_state)
 		return 0;
 
+	if (state) {
+		ret = kmx61_power_on(data, KMX61_ACC);
+		if (ret < 0)
+			return ret;
+	}
+
 	guard(mutex)(&data->lock);
 
 	if (!state && data->motion_trig_on) {
@@ -944,18 +936,18 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 		return ret;
 	}
 
-	ret = kmx61_set_power_state(data, state, KMX61_ACC);
-	if (ret < 0)
-		return ret;
-
 	ret = kmx61_setup_any_motion_interrupt(data, state);
 	if (ret < 0) {
-		kmx61_set_power_state(data, false, KMX61_ACC);
+		if (state)
+			pm_runtime_put_autosuspend(&data->client->dev);
 		return ret;
 	}
 
 	data->ev_enable_state = state;
 
+	if (!state)
+		pm_runtime_put_autosuspend(&data->client->dev);
+
 	return 0;
 }
 
@@ -1009,28 +1001,30 @@ static int kmx61_data_rdy_trigger_set_state(struct iio_trigger *trig,
 	struct iio_dev *indio_dev = iio_trigger_get_drvdata(trig);
 	struct kmx61_data *data = kmx61_get_data(indio_dev);
 
-	guard(mutex)(&data->lock);
-
-	if (!state && data->ev_enable_state && data->motion_trig_on) {
-		data->motion_trig_on = false;
-		return ret;
-	}
-
 	if (data->acc_dready_trig == trig || data->motion_trig == trig)
 		device = KMX61_ACC;
 	else
 		device = KMX61_MAG;
 
-	ret = kmx61_set_power_state(data, state, device);
-	if (ret < 0)
+	if (state) {
+		ret = kmx61_power_on(data, device);
+		if (ret < 0)
+			return ret;
+	}
+
+	guard(mutex)(&data->lock);
+
+	if (!state && data->ev_enable_state && data->motion_trig_on) {
+		data->motion_trig_on = false;
 		return ret;
+	}
 
 	if (data->acc_dready_trig == trig || data->mag_dready_trig == trig)
 		ret = kmx61_setup_new_data_interrupt(data, state, device);
 	else
 		ret = kmx61_setup_any_motion_interrupt(data, state);
 	if (ret < 0) {
-		kmx61_set_power_state(data, false, device);
+		pm_runtime_put_autosuspend(&data->client->dev);
 		return ret;
 	}
 
@@ -1041,6 +1035,9 @@ static int kmx61_data_rdy_trigger_set_state(struct iio_trigger *trig,
 	else
 		data->motion_trig_on = state;
 
+	if (!state)
+		pm_runtime_put_autosuspend(&data->client->dev);
+
 	return 0;
 }
 
@@ -1460,22 +1457,9 @@ static int kmx61_runtime_suspend(struct device *dev)
 	return kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
 }
 
-static int kmx61_runtime_resume(struct device *dev)
-{
-	struct kmx61_data *data = i2c_get_clientdata(to_i2c_client(dev));
-	u8 stby = 0;
-
-	if (!data->acc_ps)
-		stby |= KMX61_ACC_STBY_BIT;
-	if (!data->mag_ps)
-		stby |= KMX61_MAG_STBY_BIT;
-
-	return kmx61_set_mode(data, stby, KMX61_ACC | KMX61_MAG, true);
-}
-
 static const struct dev_pm_ops kmx61_pm_ops = {
 	SYSTEM_SLEEP_PM_OPS(kmx61_suspend, kmx61_resume)
-	RUNTIME_PM_OPS(kmx61_runtime_suspend, kmx61_runtime_resume, NULL)
+	RUNTIME_PM_OPS(kmx61_runtime_suspend, NULL, NULL)
 };
 
 static const struct i2c_device_id kmx61_id[] = {
-- 
2.56.1

