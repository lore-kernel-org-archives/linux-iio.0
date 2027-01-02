Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891977;
	b=EnkksNdadXnUuma2wQmzoQzJ0lwTtcbMi3lxn7i2hK6BJoBA2E2JToh8sMIDz36G4VWU
	 F6EnTYyOLYcT7uzsW1i7nhijbR+tEGNZt+ECXFfpBt8EIzClOWUlGpoQB14Yy5iKfyqV/
	 Bgkl4V+F2bdDUKGbOuQ7ngHoaWViFVR7dPS7/XAcKJrigFqFClfk+g1WAkihypWBMhWz2
	 C+XxSOqMKvm1WzSVklBRj86f+Jen2PjAnEjfO3G+LuB6JGT/N4gfaO5LFcWUsNAtOED8H
	 c3C1sBEdmNZoaNBeUTUVWwAVe5jw3c4OaEdx2rMcvNT6Zixf6IM8Xvo+GjOaTDjEjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891977;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a5Kb7hZw/wX7ZNpYSy+gaLpG5zmUv2BtSa+X13frc+4=;
	b=1xS9Z4iPmEDfWdyrfLRznfa+xAIT/coVmJ0HRmYhDl3NWnhV6cwSomnAtLPR6oIN/gpc
	 imYBV1w0Ze7powxMRD0VoD/KZ5EI2cvdYU3EgHcH5tKe8PaGAYTv39HYUH1cIQ0wofcvN
	 K3f//897G7rixgUswhKDNDXae6hOpeNjmbaco9UH0FScOyO6wD7EPG4KVVQAZ8aWKhmdN
	 JKvenNFEQrXumN5fUQVAISO1dCr2PF+XMVg3320kJUDZxCr7QkOtSjs1Lqb23eiyQNdO8
	 jkcqU00ZJ9RDEjtdj8rh+Et3L2xItea+xOmsujPidr2STQcpZLrgbmKuXq9UOLa0RVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=L8MTqViZ;
	arc=none smtp.remote-ip=95.215.58.100
Received: from out-100.mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F03606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 12:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=L8MTqViZ
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MQE/Lhv2KKCeWV3fu6GllCzJNC+xbEFXIIrnZ9prPe8=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798891974; v=1; x=1799496774;
 b=L8MTqViZtBfx3RKhH2KiXaBNbNXxbziYiGO25pXIjMX2xRNDxn2eQUDwBknWblqXDLyL+1pz
 9RMJgjb6JyK/DXtkEB0H3ZtBOX6rmxXx63SW2ywR0Z0QPyMa1w/YzwphEEJ04IujR4BERAo4k2c
 F0PWOOEp5xwUR+WBa5hJimroOoXKZgtC/KaQZbcC2ONN6Zb7a3PIjID+gcw9yA3Nx7Pp3Dpj6MZ
 aXb+SgAUHElQgKQIVQuXhuUHjt0thO8x7hZWtOmta4NdWlYczCwDWacg9Gw91pUGI49XQiRuHh8
 vrQtogR9G4nireaXo0QZLsiGJqJ8RsMeO3n6ZbUqLJffw==
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4fb20cb390fbfad9;
	Sat, 02 Jan 2027 12:12:54 +0000
X-Mizu-Trace-ID: 4fb20cb390fbfad9
X-Migadu-Flow: FLOW_OUT
From: Anton Bambura <jenneron@nura.eco>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: [PATCH v2 1/2] iio: inkern: add iio_channel_has_attribute
Date: Sat,  2 Jan 2027 14:12:04 +0200
Message-ID: <20270102121205.101216-2-jenneron@nura.eco>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102121205.101216-1-jenneron@nura.eco>
References: <20270102121205.101216-1-jenneron@nura.eco>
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

iio_channel_has_attribute() checks whether a channel advertises an
attribute taking info_exist_lock to serialize with provider removal.

Signed-off-by: Anton Bambura <jenneron@nura.eco>
Tested-by: Vivek Desai <aqemail@gmail.com>
---
 drivers/iio/inkern.c         | 13 +++++++++++++
 include/linux/iio/consumer.h | 10 ++++++++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/iio/inkern.c b/drivers/iio/inkern.c
index 565beff763a8a..fbc09f258cbba 100644
--- a/drivers/iio/inkern.c
+++ b/drivers/iio/inkern.c
@@ -945,6 +945,19 @@ int iio_get_channel_type(struct iio_channel *chan, enum iio_chan_type *type)
 }
 EXPORT_SYMBOL_NS_GPL(iio_get_channel_type, "IIO_CONSUMER");
 
+int iio_channel_has_attribute(struct iio_channel *chan,
+			      enum iio_chan_info_enum attribute)
+{
+	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(chan->indio_dev);
+
+	guard(mutex)(&iio_dev_opaque->info_exist_lock);
+	if (!chan->indio_dev->info)
+		return -ENODEV;
+
+	return iio_channel_has_info(chan->channel, attribute);
+}
+EXPORT_SYMBOL_NS_GPL(iio_channel_has_attribute, "IIO_CONSUMER");
+
 static int iio_channel_write(struct iio_channel *chan, int val, int val2,
 			     enum iio_chan_info_enum info)
 {
diff --git a/include/linux/iio/consumer.h b/include/linux/iio/consumer.h
index b9593d24950cd..fc54645a825dc 100644
--- a/include/linux/iio/consumer.h
+++ b/include/linux/iio/consumer.h
@@ -356,6 +356,16 @@ int iio_read_avail_channel_attribute(struct iio_channel *chan,
 int iio_get_channel_type(struct iio_channel *channel,
 			 enum iio_chan_type *type);
 
+/**
+ * iio_channel_has_attribute() - check whether a channel advertises an attribute
+ * @chan:		The channel being queried.
+ * @attribute:		The info attribute to check.
+ *
+ * Returns 1 if advertised, 0 if absent, or an error code
+ */
+int iio_channel_has_attribute(struct iio_channel *chan,
+			      enum iio_chan_info_enum attribute);
+
 /**
  * iio_read_channel_offset() - read the offset value for a channel
  * @chan:		The channel being queried.
-- 
2.56.1

