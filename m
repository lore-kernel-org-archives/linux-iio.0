Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969282;
	b=MGA7K4GnTUmhAMaMQCCTsmn62VrNtHucZwVIBpjglfP1vpMB1ZaG5H37REvWwGCP5d6j
	 x0Mk6o6aDvLMDhJrBvnDg8Pu/CVY034Y5xEbCefK+jYhntSnmI8pPqdgFsBqrLjgZSS8f
	 +Fl6bOXJtF4KWdWY1J/i+WPUI5eZFFOmphImipSsLI1f2RGWExOBTSqr0s2gz8qeFoZDo
	 ckz5uC8uP05LjHzgF5MN372qTWHSjOuz95mMBGt/lzSsGT5shCy3ZCMVMDAHPTBJA+szA
	 8VoYfv1pniwkKVlgZwLvtYEmthjvGeBUM9WxLqVAUA7VUIb6D7LzfiIQqE0EuQKXfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fa1Yh9ISNm+sga9NtxruenhB6lA66V6QyquHofi/F40=;
	b=I8+orLP00D9gVbOVTjwgh0EB/r/itp/p4VfFs4fS1Ecike8RZvJsUK8EoQwUdTcGzfIZ
	 23NFxSz1b18thivHvsT8tkJ2gopZwuD94n34Zkytxi39vDCv6aAp8R775RXolyeRHPcKK
	 Y+DHudIHQHepOFmfSPrzAk/Ib9K6bet6i49hqcPH03PPtMCbRPiUGqYT4Y6dMio15gk+9
	 /0fMTofCphQJ3OspKEf1OJxpwaZXPPu3oqwZoJghv6t861ZpYDgw15o/fI+XPa9wle7XC
	 KygLzpBlFO90+m1MwyDdzBQIqWCvaJ8sxqAPP212mQI1ji+d/PWQsCLCe34FUvePFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNnBxH2v;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1654606A327
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1654606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNnBxH2v
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f020d0169eso2724775ad.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969281; x=1797574081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa1Yh9ISNm+sga9NtxruenhB6lA66V6QyquHofi/F40=;
        b=eNnBxH2vWXxYvygiZ5ozpcwoA1XMELSnWYBvHLXDkLhsUmPoIycucd1Ly/L4jq3qZv
         jZMwxnyyLegFzSO72qFkMLzOhmETD+ob+N7bx7M3F0BRVLcuJm2Rf/QChaB2qVjs5Ele
         U8ebIaJZ0R5pkRt0//HK4sTK7EENe5r2k35giG/bhA5u+oltSRi7Q6Gx4Gz44hIc/Gzd
         2IBDVuo9UhzroJAOybqNg/2CQTPkcB3DXhFYGKGIy99KeR8yEojrshaYMpjKL7WGukod
         uWyCi0xxb9KvHhQuS37QeuWiWcRTFpoy0SBM7TANznRw+oABr+GjCjER9JYI+YclLOaG
         di6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969281; x=1797574081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fa1Yh9ISNm+sga9NtxruenhB6lA66V6QyquHofi/F40=;
        b=fSPwEbQV3lvo83VhLwCDpOMdCIInYhEbY4YuvZ6ny7zir7qGBItGmJL01h+VI08+pn
         y8BS3GDhjIBTDzdJAgV1Kb3+CcrlDCZxBnlnffrMiQoc2wbW4FkP2Sqa9gv0BtYidtSJ
         zog760esy7BLnXPJOhhcHHdxAPnVqd4WcJSnr7Vl4WGs1eArT+ZfO2u7EPemm6KDtjM9
         Y4qw0zQu7t2Kg7fp+hpG9+XEDWDTPEvOJ9nWBCV+Q0CZ5RSRbazZ8b6P/kF+FGWQefax
         E6NSEQcmvsgogV1LP3M/LFPRl4NoWF7aYkv4pAO8i13xafMsIU/6czjMFt6kiB/Z6R3c
         chLw==
X-Forwarded-Encrypted: i=1; AL+hErFmpZ3/Q37KSClVOx5+cZeVZDw4K1ZkO9WcyIrRpdcH6ETa9tFHcr+SgHdRzRnvCFndDnlcyXO2iMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAKoxBXtA3Kz90wXNuTz6tsLWckC1JT1LTBJFjffyX6q4x5w0W
	QgzBT0Nt1DBg4OMUkWLMocQC4iiXsLbIWTzlYNBHkd4R9nSB1NH9ZbyP
X-Gm-Gg: AZFdTZewCkdbcZvfTurr84k3wQTH0B/eC9xEKb4iONbZn4auDSYZKdqgm5u6qnEjWS1
	+fEN1WookkIakjoDqij7h9gYVnddsd2vytIBMrVoWG+kYuUxLkvcT20dV7ggPDexqEX6Q7uqEw6
	E+rgNqVMc4VqlCMsdl9fT4oUHvdDgPaS/c20YePvfVkWSncU8A6vd/reQfgIOjjHrz1BuMrWt6x
	tV1QCgiLHVYlOFJKJTLn7I5r3gXNlKFYKrMjVqSH4qLQwYyYpcd7nzFwy6fVs7nAws4+RBAQ1te
	fB1nwMybvYEUJ7q4KQVzcPz3Ckok4M8R4/+6ixTbHDOysHsz3jGjrE4EGGzGiPYvE56op+WHq3R
	i8qCrj7H7a26R+Y9YNeW3Z8UdROIBtv9kJjFtpYT2rqAodVLEPyECnrz6HY7GMszvXia52syBEv
	gjJzKaQHuXxTgLg759U87KEoKrkapNoj2zb5M478pp6ZzvXQWLuyiyBkELBdTW3R13+F6b4fXDr
	jYIUmTvoAVM2UzVoNBOtoEwQJxu2UvzCEiAyVLCp6sSlS6Hpgxt0D3CQNEj05ZKXJXNleM5rX5h
	HLujwqRaZNEsaG4fo2fObYufChtfUQYpEuGa41U4Y/pblbaEE42jUQqTXwhMu1BbiypNWG77NPp
	jug==
X-Received: by 2002:a17:903:32c8:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f47bb30129mr18171955ad.28.1796969280924;
        Thu, 10 Dec 2026 22:08:00 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:00 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 06/11] iio: adc: ti-ads1015: Remove ads1015_set_power_state()
Date: Fri, 11 Dec 2026 11:37:10 +0530
Message-Id: <20261211060715.22557-7-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

Remove the unnecessary ads1015_set_power_state() helper and
use runtime PM helpers directly at the call sites.

Use PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND() to manage the
runtime PM reference in __ads1015_read_info_raw(), ensuring
it is automatically released on function exit, including
error paths.

For event configuration and buffer operations, retain
explicit reference management as the runtime PM reference
must remain held beyond the lifetime of the respective
function.

Mark the device as last busy before putting it into
autosuspend.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 56 ++++++++++++++----------------------
 1 file changed, 21 insertions(+), 35 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 9fd07ee21ede8..2190a2cbf027c 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -366,30 +366,6 @@ static const struct iio_chan_spec tla2024_channels[] = {
 	IIO_CHAN_SOFT_TIMESTAMP(ADS1015_TIMESTAMP),
 };
 
-
-#ifdef CONFIG_PM
-static int ads1015_set_power_state(struct ads1015_data *data, bool on)
-{
-	int ret;
-	struct device *dev = regmap_get_device(data->regmap);
-
-	if (on)
-		ret = pm_runtime_resume_and_get(dev);
-	else
-		ret = pm_runtime_put_autosuspend(dev);
-
-	return ret < 0 ? ret : 0;
-}
-
-#else /* !CONFIG_PM */
-
-static int ads1015_set_power_state(struct ads1015_data *data, bool on)
-{
-	return 0;
-}
-
-#endif /* !CONFIG_PM */
-
 static
 int ads1015_get_adc_result(struct ads1015_data *data, int chan, int *val)
 {
@@ -532,26 +508,26 @@ static int ads1015_read_avail(struct iio_dev *indio_dev,
 static int __ads1015_read_info_raw(struct ads1015_data *data,
 				   struct iio_chan_spec const *chan, int *val)
 {
+	struct device *dev = regmap_get_device(data->regmap);
 	int ret;
 
 	if (ads1015_event_channel_enabled(data) &&
 	    data->event_channel != chan->address)
 		return -EBUSY;
 
-	ret = ads1015_set_power_state(data, true);
-	if (ret < 0)
+	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(dev, guard);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&guard);
+	if (ret)
 		return ret;
 
 	ret = ads1015_get_adc_result(data, chan->address, val);
-	if (ret < 0) {
-		ads1015_set_power_state(data, false);
+	if (ret < 0)
 		return ret;
-	}
 
 	*val = sign_extend32(*val >> chan->scan_type.shift,
 			     chan->scan_type.realbits - 1);
 
-	return ads1015_set_power_state(data, false);
+	return 0;
 }
 
 static int ads1015_read_raw(struct iio_dev *indio_dev,
@@ -709,6 +685,7 @@ static int ads1015_enable_event_config(struct ads1015_data *data,
 {
 	int low_thresh = data->thresh_data[chan->address].low_thresh;
 	int high_thresh = data->thresh_data[chan->address].high_thresh;
+	struct device *dev = regmap_get_device(data->regmap);
 	int ret;
 	unsigned int val;
 
@@ -735,7 +712,7 @@ static int ads1015_enable_event_config(struct ads1015_data *data,
 	if (ret)
 		return ret;
 
-	ret = ads1015_set_power_state(data, true);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0)
 		return ret;
 
@@ -744,7 +721,7 @@ static int ads1015_enable_event_config(struct ads1015_data *data,
 	ret = ads1015_get_adc_result(data, chan->address, &val);
 	if (ret) {
 		ads1015_event_channel_disable(data, chan->address);
-		ads1015_set_power_state(data, false);
+		pm_runtime_put_autosuspend(dev);
 	}
 
 	return ret;
@@ -753,6 +730,7 @@ static int ads1015_enable_event_config(struct ads1015_data *data,
 static int ads1015_disable_event_config(struct ads1015_data *data,
 	const struct iio_chan_spec *chan, int comp_mode)
 {
+	struct device *dev = regmap_get_device(data->regmap);
 	int ret;
 
 	if (!ads1015_event_channel_enabled(data))
@@ -774,7 +752,9 @@ static int ads1015_disable_event_config(struct ads1015_data *data,
 
 	ads1015_event_channel_disable(data, chan->address);
 
-	return ads1015_set_power_state(data, false);
+	pm_runtime_put_autosuspend(dev);
+
+	return 0;
 }
 
 static int ads1015_write_event_config(struct iio_dev *indio_dev,
@@ -830,17 +810,23 @@ static irqreturn_t ads1015_event_handler(int irq, void *priv)
 static int ads1015_buffer_preenable(struct iio_dev *indio_dev)
 {
 	struct ads1015_data *data = iio_priv(indio_dev);
+	struct device *dev = regmap_get_device(data->regmap);
 
 	/* Prevent from enabling both buffer and event at a time */
 	if (ads1015_event_channel_enabled(data))
 		return -EBUSY;
 
-	return ads1015_set_power_state(iio_priv(indio_dev), true);
+	return pm_runtime_resume_and_get(dev);
 }
 
 static int ads1015_buffer_postdisable(struct iio_dev *indio_dev)
 {
-	return ads1015_set_power_state(iio_priv(indio_dev), false);
+	struct ads1015_data *data = iio_priv(indio_dev);
+	struct device *dev = regmap_get_device(data->regmap);
+
+	pm_runtime_put_autosuspend(dev);
+
+	return 0;
 }
 
 static const struct iio_buffer_setup_ops ads1015_buffer_setup_ops = {
-- 
2.39.5

