Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997652;
	b=4yAXR+p4wnIwZfPi952IKdlVifYUMO4jl4mSlB1iO3mKLqtJcfE2L9UeyqTSjgOfC8E8
	 jVcPQ31KH0AepJdg9Xj4FYTdEDBDZKBdBfB1QYeu88sF9NUNs2R0bZYAFi1n8jvi00jr8
	 LSCQhr/uTKvWFRxsTnistOWUgQw9K7f8zv/xOmRQx8gXSxFfTKUqw/noiscO4JpUXb3qM
	 pN8Ws5F2tJ+H4SXVAdsqYxs14tL6DDX0wglo0CFTahF78dKnZrW75SIG4CDz0NMD/Sdxj
	 4hFnX1tkGRLvhPPeX2GT7CrWNr2A6p0rXqfd3VX8GsqELfaUKn646aoh1kdPtb9OUbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997652;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JfO6Wtf4qhpDzrQ3nisex21xXiOepYeT40IhJTlSu10=;
	b=IPcM1hBk9tWlzua8iI8WYrwilH0jglRtPtngs0UQod5FrTmHJjKFpFAg6BD6SbC4Uj0Y
	 XUh8goGVhA7RHJtbU+ZM0iB0Vk7KG/B5fBHWFyRIm3rwNOlyfqi92/qAYDRZTbp6gGxuB
	 BJPQJb592AahDwFY6vYzTUAVrgtgDBzKiz6jVdVUgj3Mt8H6/yxhfydoqEEjPfBURBXMW
	 2ktWBfT490kCwJE+XRb9DvWgv2wDUmJ2eWA/cqSKGoK67BRxyK6Q08fZ3pr8E56Ec+CEg
	 CAklnEUuVgAPH9p5MxxSQLbXW7TtgYYDNeVJP/9enB+LG0wCa0TocbrEsT3a3ZIVmIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ePgGN/1N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB453606A330
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePgGN/1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381461F00923;
	Mon, 30 Nov 2026 00:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997651;
	bh=JfO6Wtf4qhpDzrQ3nisex21xXiOepYeT40IhJTlSu10=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ePgGN/1N33oRAMMWi30v48omg21cXCt5tttpWPuoxy++ZPMUKRWbz+OuzDoYkw+te
	 Wubjah5EAhg6GHYqOjhoBWoSmTt3WGtUSDJwL2fKveBLOJww15+50jMn26DmW7tIZ0
	 FF/ahd0+B/W57nFDpM9ZZ2LrdBlHTtde1dFtYRhXEwzr3pErTcbLXlwCy/fJTRDX70
	 A2iKhhNMIa4O0ZDMO+5EIKTAizUI0BcYymc2z7V7MhYNS4MosqNjAuBOk5h49xpXwj
	 uMB9OgUMMkeuWxJ9oLpkdKEaR3wM5VvwKBM/8AUnUndsPBZ27cRVMT/4uMsuTwlAQy
	 jlRCgkS0xx1kQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:37 +0000
Subject: [PATCH 12/15] iio: imu: inv_mpu6050: use
 iio_trigger_set_default_immutable()
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-messing-immutable3323-v1-12-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3235;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=u3Qmpi+dEd8eamaQBmozbHUzm/dukf6ezHGqwQIf0Eg=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+xrhlUpUH+TwmQU/+K5cq7LsNq0Bdqtfs86
 uMQGnrSAqOJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sREcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiLwcD/4+4oJa+M2EEhe4Vo9AUlvHap27vDGAlzvOYaJI/OYDaTb
 8EQKMe+fVb/wAEq+0hty3PPIqE+036WcR0vc77hgiYnp68VXJZOwn5tDiXaJeQGbnxD84nJE26w
 NTOpo4JU7M3v0LQ0ZFd6tCOHRXTCSG2Txk/zJbvkfDg0LozCau7qaV3FuqYSqEL6dXIQGaNVoUt
 4Dr2HdThZWNrN7iIXQ0Fj9RCV10BDSsOe8VGmCkxC3+lOn3HXDbzXFkC7YnBXQMQxi80dR4iEyb
 wg+aOUdiESYN9BpqXB4uKFUOi2gh3eYYvmuOqk9LrRlObpkTal1/GBQRv7x02RGLwVa58qOTG+g
 Uc0B8PqmO9oaHhiiTYS5tzJg3RhjjhOd/glKvRp4O2+pTlmEE/Cyq8ndjMNMKelPFvqvdGJD4Re
 fgRbhK/hk5pG8uEWJpkQZzqy6+frV940IkRFDU7FDUy9SIGiZtEBw0fvCPTXFtkj8FIfE7afnaK
 TJlk1Ly54t9MsSevougzrsn5SLRovaTgYM02xbN/mp6AbFYt3y+9wYDrWzwdqoAHEndc9Wsicip
 rF7pXSgOHHd4FxEzLLUaqVxLLEmzp71N+V7m0o4VLGuVuS17DDzqiloBY1JCZBa1Y7SQbQJzb6U
 JZ2INVx7x401tQYXKamjNL7dh89jfAvPp7Wv/Qw==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Use iio_trigger_set_default_immutable() rather than taking a reference
to the trigger in inv_mpu6050_probe_trigger(). The IIO core now takes
the reference during iio_device_register(), so it is not leaked if
probe() fails after the trigger is set up.

The interrupt handler polls st->trig directly and indio_dev->trig is
only used in the trigger handler, so neither can run with it unset.

The driver only supports buffered capture with its own trigger and used
inv_mpu6050_validate_trigger() to enforce that. An immutable trigger
gives the same guarantee so use one of those instead.

Potential userspace ABI impact. Previously the trigger could be cleared
by writing an empty string, or any name that is not a registered trigger,
to current_trigger. That now fails with -EPERM, as does selecting a
different trigger, which previously failed with -EINVAL. Writing the
name of the current trigger still succeeds. There may be userspace that
relies on the tear down behavior but note that would not work with existing
immutable triggers.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c    | 21 ---------------------
 drivers/iio/imu/inv_mpu6050/inv_mpu_trigger.c |  4 +---
 2 files changed, 1 insertion(+), 24 deletions(-)

diff --git a/drivers/iio/imu/inv_mpu6050/inv_mpu_core.c b/drivers/iio/imu/inv_mpu6050/inv_mpu_core.c
index 3d2e2b5ec676..f8c375c84dbd 100644
--- a/drivers/iio/imu/inv_mpu6050/inv_mpu_core.c
+++ b/drivers/iio/imu/inv_mpu6050/inv_mpu_core.c
@@ -1526,26 +1526,6 @@ static ssize_t inv_attr_show(struct device *dev, struct device_attribute *attr,
 	}
 }
 
-/**
- * inv_mpu6050_validate_trigger() - validate_trigger callback for invensense
- *                                  MPU6050 device.
- * @indio_dev: The IIO device
- * @trig: The new trigger
- *
- * Returns: 0 if the 'trig' matches the trigger registered by the MPU6050
- * device, -EINVAL otherwise.
- */
-static int inv_mpu6050_validate_trigger(struct iio_dev *indio_dev,
-					struct iio_trigger *trig)
-{
-	struct inv_mpu6050_state *st = iio_priv(indio_dev);
-
-	if (st->trig != trig)
-		return -EINVAL;
-
-	return 0;
-}
-
 static const struct iio_mount_matrix *
 inv_get_mount_matrix(const struct iio_dev *indio_dev,
 		     const struct iio_chan_spec *chan)
@@ -1857,7 +1837,6 @@ static const struct iio_info mpu_info = {
 	.write_event_config = inv_mpu6050_write_event_config,
 	.read_event_value = inv_mpu6050_read_event_value,
 	.write_event_value = inv_mpu6050_write_event_value,
-	.validate_trigger = inv_mpu6050_validate_trigger,
 	.debugfs_reg_access = &inv_mpu6050_reg_access,
 };
 
diff --git a/drivers/iio/imu/inv_mpu6050/inv_mpu_trigger.c b/drivers/iio/imu/inv_mpu6050/inv_mpu_trigger.c
index 5b76c3a7fbd8..99f12bb9a9df 100644
--- a/drivers/iio/imu/inv_mpu6050/inv_mpu_trigger.c
+++ b/drivers/iio/imu/inv_mpu6050/inv_mpu_trigger.c
@@ -330,7 +330,5 @@ int inv_mpu6050_probe_trigger(struct iio_dev *indio_dev, int irq_type)
 	if (ret)
 		return ret;
 
-	indio_dev->trig = iio_trigger_get(st->trig);
-
-	return 0;
+	return iio_trigger_set_default_immutable(indio_dev, st->trig);
 }

-- 
2.56.1

