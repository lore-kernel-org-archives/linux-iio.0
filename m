Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401357;
	b=0YfvLDo+1NExiOqX2FuabLtiXJ7C5yZqsX6utSV8IycNfdY1YoVZoWoR8fcBvYKiDzDH
	 r8Y479JgFKBH67ekRRq8rEtrJptASI/NURZiVqbVdBkvQhoJU4yKWCkqXtluoyqLIAhH8
	 Ws1Cy0Ilsu4MxttKg5IdOT0sQGp/KlcZwiCaHQVbz4ZhV6KlnPT9x76CBR0U74E81xVgw
	 7o2QxvQq02MkseEbLqXvQZDeLstFpQCaOwYkz/oOEda5AyrBcpTqVp9N+HlapiU47lLmV
	 vIm9vR4TwO+bbPKufwiNiPIE4wUKVpOPcYXSP8mcvcPJTeHbiE3fmlmGqleXJrs9dJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kj+W82NANvfKgUyKf6IsWAM4Mpg0yQ4fSrxz7u58oqs=;
	b=o7Q9Tidy7bH71m0sEGyaYb1U9JF7mUgDbiE0zZhMUt9GCmJpJeJQ8zPPa3FujB7eBRu8
	 aNvLvdYb5sEWSpVKh8F2DsBO0APMvoBptdkBllluIu/9ORew9mAVejxrOMQzewFxQRkD4
	 0q48ZKQ0xswJ98/j1XPEVjfwTvWBtazmxfIaOQ2phC526TouJaQ2+61am+vsoooBeOwj0
	 Qit0U2+C6LfBndHfaAbCUmyj79lGF6D+Afp9PEawJf7Sq1ee/bACtfL0ns5xJYje5G3ow
	 NRKqOWILzLPplyOyRceBfkhkU6Ol6Zt4+wR54jzCT24OKrmmIDl8mdAm0x4Of5xntaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7XPEis2;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEEB606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7XPEis2
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so1490172c88.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401356; x=1797006156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kj+W82NANvfKgUyKf6IsWAM4Mpg0yQ4fSrxz7u58oqs=;
        b=Z7XPEis2cAhOhWQmJ9FLj/V+CcM+puhkDGx5Jidbi7+hJH5VJKa3fldMeVU2wKHbto
         9r4dD8FL0pIul5F61OOthmDnzzAnzCbNg1Y0Ygi47JQ9wi8ZtapMWzfcH9eSqm4UiKEe
         hMtPOsuPOXw5VeVV4VZicPaZLNS92WITFd5d4doX/n+u5U/AMXU/1BNkTmlSaF/cG5rC
         hdvw5kggn9JbxmoB7eLPIOm5irwh6pYC8DqWE0JlKHimSYCjxTZUubwONOh3rZj4fOVD
         ie6b49/UEJo+Ko28fVT5XxntixqB9b53E6AUGhdWcbofUPSWGydmJdHhsiaONeDajK8h
         o9KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401356; x=1797006156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kj+W82NANvfKgUyKf6IsWAM4Mpg0yQ4fSrxz7u58oqs=;
        b=TpjAqbeG8RkNhUWa7sBn2A7JRNHPVwWTSWIhAbece4jvn5W2g3F5va153Dm6hnWPml
         /+PB0WwH7A06QNvBaNzUmnmgD98loLfC3o4WMvwZSOVoC6wfOTbmW42Dv4X+WEK/a2i5
         8mfFhsz/uS2E81psXZ6dwus79lqZSFe2U4T+09UronIetz4Xkf/Sp0CJyjcWMwGWewPb
         U5mEmztokqRmH3E02h5RCewEdIGOG5baRDi0gu204QANmowHOW0eU56N4xpSEsUvKj1T
         xTYf0lgCPu0tJfl9UhaTX9NTKu+RY57cb7ZTAYueN3GZNY6pHr8guF9C1UCKwr88VaoD
         p8rQ==
X-Forwarded-Encrypted: i=1; AL+hErFUehwnPG9uDMMOUYDdE38FGKTUxfZKO27lCQTiN6EObLVNM3UOaVHFQFAOcG6K2pbFQDeWHvHWAmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFceyGuxWt4eF5Rd0kc5L8C0VoJVHvj0fSXeUl+/NBMq03yNBKw
	+pAstcr3arpync6PKr0DElXrMAbHlJVQDDWDhawb5ILEEQjkFDkh+iWU
X-Gm-Gg: AZFdTZdg+OIf/di4jgO/QI6MyfqOJUv3CoFSG0G9BK0daTLjF7QhFt+evXFTJID/GGJ
	PHf5cTaBx+hrrI8tvTW9YBRojQCHn0OgBkUQgbCojpPMtfkHtmMZC4z9j47Y0kh/AXcjD5y2SYK
	mDxXtWQpZPFTD7PPsMjBIkJL6q7Kz4d0a7IH9XP7Q7kILn7xUdxPOSqqLVyNV7J1hvImicu1Omc
	W6hPKhPreHrKKEwEEkqamDdjJaYTQOJ6NLsEjH/08wU9mrpGbPY2XE1jX+BYilsD5fyiQFhEFrM
	fvWWwfTM0asSUn/CFVOabpNtvJaSE45NETEJZR4EefsU4Rudd3mVDbVOkkqyDBw/1/oi9CNsfU5
	UyoEOOh8fejRnP/IrJfEzG7+3eOM83mYvK/hKpLLCxfQS8No3KoJhWpHJeYCOdBpQhopf6viR3W
	yKHe3JQPy5T3zaWt5REdVQHgnwbaLV5fcNXOMZP0uIqnz5xl5jKEpw1aee/OayxfF33mqdUs/kX
	3d7eofYqYAC2DmdNXe5xkKvx52+g5XqSbFLVEn1DSoph1kvB964JCbJs3N36D25Yd2sl/vrowYj
	Did5Vc4JsZBYu4EigFf82571xhmX/qt0cYSsKu0R0Czu+dG8oGaMWyBN1Vck5Xla4OJOksTacCn
	apUT9lbjUyY9jczXQBxKir2u40lXsIv0TSnbLeJDN+br5aXX5x9JsbWkH4lT7hL9cuiXraUKzZ0
	PRzk7c7UZdM8js6OQKfUU4BDQqHbsdUFN38NhiOPQxew==
X-Received: by 2002:a05:7300:d406:b0:386:b006:c8 with SMTP id 5a478bee46e88-387521ca799mr2281480eec.35.1796401355951;
        Fri, 04 Dec 2026 08:22:35 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:35 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4 1/6] iio: proximity: sx_common: fix raw reads while the trigger is in use
Date: Fri,  4 Dec 2026 21:52:14 +0530
Message-ID: <20261204162221.923093-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

sx_common_read_proximity() only reinitialises the completion after
waiting on it, so a complete() that arrives when no read is waiting is
consumed by the next read, which then returns old data without waiting
for a conversion that includes the channel it just enabled. This
happens in two ways:

- The device trigger has no validate_device(), so another IIO device
  can use it. While it does, set_trigger_state() keeps the CONVDONE
  interrupt enabled and the IRQ thread calls complete() for every
  conversion.
- A read interrupted by a signal reinitialises the completion and
  returns, but a CONVDONE interrupt already raised can still complete
  it once the mutex is dropped.

Also, when it is done, the read disables the CONVDONE interrupt
unconditionally, which stops the trigger for the other device.

Reinitialise the completion before enabling the interrupt, and leave
the interrupt enabled when the trigger is, as set_trigger_state()
already does for pending raw reads.

The interrupted-wait case was reported by the Sashiko AI reviewer on an
unrelated sx9324 patch.

Fixes: 72ad02b15d63 ("iio: Add SEMTECH SX9310/9311 sensor driver")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx_common.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/proximity/sx_common.c b/drivers/iio/proximity/sx_common.c
index 4d4937395d9a..66d06435da05 100644
--- a/drivers/iio/proximity/sx_common.c
+++ b/drivers/iio/proximity/sx_common.c
@@ -167,6 +167,15 @@ static int sx_common_put_event_channel(struct sx_common_data *data, int channel)
 				     data->chan_event & ~BIT(channel));
 }
 
+/* The trigger needs the CONVDONE interrupt too, leave it on while in use. */
+static int sx_common_put_convdone_irq(struct sx_common_data *data)
+{
+	if (data->trigger_enabled)
+		return 0;
+
+	return sx_common_disable_irq(data, SX_COMMON_CONVDONE_IRQ);
+}
+
 /**
  * sx_common_read_proximity() - Read raw proximity value.
  * @data:	Internal data
@@ -188,18 +197,22 @@ int sx_common_read_proximity(struct sx_common_data *data,
 	if (ret)
 		goto out;
 
+	/*
+	 * Forget conversions that completed before this read, e.g. while the
+	 * trigger was in use, so that we wait for a fresh one.
+	 */
+	reinit_completion(&data->completion);
+
 	ret = sx_common_enable_irq(data, SX_COMMON_CONVDONE_IRQ);
 	if (ret)
 		goto out_put_channel;
 
 	mutex_unlock(&data->mutex);
 
-	if (data->client->irq) {
+	if (data->client->irq)
 		ret = wait_for_completion_interruptible(&data->completion);
-		reinit_completion(&data->completion);
-	} else {
+	else
 		ret = data->chip_info->ops.wait_for_sample(data);
-	}
 
 	mutex_lock(&data->mutex);
 
@@ -212,7 +225,7 @@ int sx_common_read_proximity(struct sx_common_data *data,
 
 	*val = sign_extend32(be16_to_cpu(rawval), chan->scan_type.realbits - 1);
 
-	ret = sx_common_disable_irq(data, SX_COMMON_CONVDONE_IRQ);
+	ret = sx_common_put_convdone_irq(data);
 	if (ret)
 		goto out_put_channel;
 
@@ -225,7 +238,7 @@ int sx_common_read_proximity(struct sx_common_data *data,
 	return IIO_VAL_INT;
 
 out_disable_irq:
-	sx_common_disable_irq(data, SX_COMMON_CONVDONE_IRQ);
+	sx_common_put_convdone_irq(data);
 out_put_channel:
 	sx_common_put_read_channel(data, chan->channel);
 out:
-- 
2.53.0

