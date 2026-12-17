Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797522870;
	b=hFwbfYfx14DL54VIA+zeellrcKHuJCvI9LZokBWmuPEvH5U1prWWyaHkzwk2DAUh411f
	 BIDeyn/9lKjJhGFV/yExHGNhkMUfxhnv9RnZERxcbSlxHJr3QiJhJrhRnjrqsUsGjk3wN
	 ttu8lkQXDhc32N9Pe6wsnrqgu45UTIPfjcwETLP5bO+cpsmTW2DlBYGPtCTrdRV1pTx+P
	 /pI3Xj9z7ssk2+4294N3U3Q0LTo3NxeJ2kmWi66pkh5EzRRCj2j/Z38mWmjuOvVq4gpXr
	 MICyC8kYDVtgY6ET0eSkU3IjPmu3ycNwEUjwCsvg3ndfz2QzYzVWOvBE07SQA6+2ddA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522870;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NMw9F1T+REhgx7wOaK6M/KLGgLsApVmxLJZZdpncNhw=;
	b=5F/jesvfaF5RvYUreXxO8mZS62KP8wXrzgjcbJHvmK3HIduzgjYumCmTahBf/b0gQoeI
	 fqEHjxGE4vtx4Nk9e/z7dR4V7liTo9tO4ekFSOmB6P5hM4nC2j99x9ZhamIRoi+K8x+V6
	 Ri02p+3CgL4f8SbC7lUzgWB/TxK3RZuRLIpgfiODR9iWRqAInUChm5OBOtR0487+6109n
	 HJjbgVFzjHDyAug10kjh0iNbJUkYHjZgfZ8a2dHWoZ34DVN1C4QyQVVMyBjkealz3Dq6v
	 T5pg1k7xbvLRrRau3Abz8Ty0GxNlmm/h7GgHf3/F4bB5kq2uq+g9SPKkz1I+gfQbWGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6dDqP4W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6E9606A32E
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 15:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6dDqP4W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797522870;
	b=dY0MkgULBHe6mK3jrVe92KMFhtTPP4QieIO+7N7pOIylcijiHcOTkxiidOzxulyBXV74
	 jeq5fSR1/ayxdFjFzR9uL3IcMHsWFw9Dw6Wg3lvmDeZQBs6SBpXi67PfocnfFgil9Pp5q
	 TGWLSxt0cRtmSXoNYV4FO8XDVwtrGgMA9cs5WjJxFwdyVA1t7KylCe6gzlLXMlOQIJ0ME
	 +xS+5phb7pdQ1VXu9Q+DEZgh6dB8lt09VAWuz0AMGQpnwAqatDBIKt2UiORTeUtL/dXSC
	 YvdULTYvlLP+X9qm8GAEd2vuU5gSYdYk7os111Foc+bpkiTDZebS8dkpDQP7IyciMVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797522870;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NMw9F1T+REhgx7wOaK6M/KLGgLsApVmxLJZZdpncNhw=;
	b=lEaHQLZTz/K9AoFDyrElP+1IkVJNXlr/0K1LMrpuUi6MK1E/Y93T2t66scFzp2kK1ECo
	 32xLPhN9SujSVIl+onsOluoPI80wa6KHoOPeZGpoB90asrhJgL8xvJu9/4ZC/DYIBraj6
	 PKpXyJ1kKdyMTB5DpP8deXi6ou5DkHEJaIdcQl5Dg8b+Po1JJLSUQNgMrn0iCW7hlEum/
	 F5Xs6TuqoXohMSOJZk5ORVDudmCkVIfz9q6S1RoJH2c8AzJCTa68tvjLdiAR+aIojrRca
	 jmTLnsmIafQ5gjejG6edfNXTnS/iCLl8EnKC8AgP/JvdV8gYGrCkYRqbtwOX4OWd96A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D438C1F000DD;
	Thu, 17 Dec 2026 15:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522870;
	bh=NMw9F1T+REhgx7wOaK6M/KLGgLsApVmxLJZZdpncNhw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=g6dDqP4WAfWHlPbIoWZZ0S2KCYP275t4vM32ZCmSqqC47SR2lA0gsSiKE1OCU2uGy
	 HC4sz8oJH+5l6oRlbIvlBeQivq8itYN0uvZ5yWJ+gQM2do1mEnetIzmOcIKAbbIxiq
	 8oKKC+UuXcAjS4HcLy0asZdE9VfQ9R4vnvwb7+IXmCdOI+Gx8ZXkN8tc3Pxx4sBgIh
	 UzA3a1SQ+30FFHJyl6az33S5AapuAbwFqkUvteGIv1CTaaNiI0G/XnfT9cQX3oiLw4
	 vuARLLQIyj0iKxFA2+7WwHcytp0bxFdsgGxsIBOZ6t6LFemKky08QX21NV/DNAYDdT
	 JNJoOhXAGGc5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3671754DA6;
	Thu, 17 Dec 2026 15:54:29 +0000 (UTC)
From: =?utf-8?q?Jessica_H=C3=B6ck_via_B4_Relay?= <devnull+thedirtypanda001.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 16:54:17 +0100
Subject: [PATCH] iio: humidity: htu21: use octal permissions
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
Message-Id: <20261217-b4-iio-htu21-octal-perms-v1-1-db63b0a61968@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKgFJGsC/yXMQQqDMBBA0avIrDvQjGKKVyldJHHUKdVIJpaCe
 HfTdvkW/++gnIQVumqHxG9RiUuBuVQQJreMjNIXA12pNWQs+gZFIk55I4MxZPfCldOsWPuhts7
 zjRoLJV8TD/L5re+Pv3XzTw75+4PjOAEMAWTefAAAAA==
X-Change-ID: 20261217-b4-iio-htu21-octal-perms-3bf37abe8247
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797522867; l=1201;
 i=thedirtypanda001@gmail.com; h=from:subject:message-id;
 bh=mCOsj4kH164GLTZhqbyQ07HbgXHFZ/DHWB5/CFYgFYk=;
 b=jm9uag4r4sYOC/ZBJNoc3AGOJFNkVJ0W3rgOJSVHAaM58iVP9ZFUWpPp7OrTu32H6LmNkeeg6
 G92ghoLlCPbA/4XkJNguQKu3ZpOdryutvQFXhHeBOUcrZGWCdkFmYn4
X-Developer-Key: i=thedirtypanda001@gmail.com; a=ed25519;
 pk=r3RWSQDcZ1ZPSZzOZaryoWMxxfJPBDViV6zfaRNeO6Q=
X-Endpoint-Received: by B4 Relay for thedirtypanda001@gmail.com/default
 with auth_id=1840
X-Original-From: =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
Reply-To: thedirtypanda001@gmail.com
Content-Transfer-Encoding: 8bit

From: Jessica Höck <thedirtypanda001@gmail.com>

Replace symbolic permissions (S_IRUGO and S_IRUGO | S_IWUSR) with
their octal equivalents (0444 and 0644) to follow the kernel coding
style and fix checkpatch.pl warnings.

Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
---
 drivers/iio/humidity/htu21.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/humidity/htu21.c b/drivers/iio/humidity/htu21.c
index a9dbf08b4f1a..fe7192d142ec 100644
--- a/drivers/iio/humidity/htu21.c
+++ b/drivers/iio/humidity/htu21.c
@@ -154,9 +154,9 @@ static ssize_t htu21_write_heater(struct device *dev,
 }
 
 static IIO_CONST_ATTR_SAMP_FREQ_AVAIL(htu21_show_samp_freq);
-static IIO_DEVICE_ATTR(battery_low, S_IRUGO,
+static IIO_DEVICE_ATTR(battery_low, 0444,
 		       htu21_show_battery_low, NULL, 0);
-static IIO_DEVICE_ATTR(heater_enable, S_IRUGO | S_IWUSR,
+static IIO_DEVICE_ATTR(heater_enable, 0644,
 		       htu21_show_heater, htu21_write_heater, 0);
 
 static struct attribute *htu21_attributes[] = {

---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261217-b4-iio-htu21-octal-perms-3bf37abe8247

Best regards,
--  
Jessica Höck <thedirtypanda001@gmail.com>


