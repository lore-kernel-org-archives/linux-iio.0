Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622805;
	b=LG2LctSg+EhCz91iZ+OO7jNz6VMV0z3smmtZSRGubT8IaFTzrjvl1Uw/TajU21d797Qv
	 pkuz8QA5EJxQGAsfMyXbynQThm+GobdVOhhNxd6rY+Bt3tTRyy6kYF1t91DvAQCY7CyNg
	 W0OMTXPKoHIq5jRu7oLVlP05QfyXJgJZ+uHC3XeYeudhfVW/uwoY0knqoO9TeFMl1TXzb
	 7vGeA4fX+nFA029vkhFLIFjBEvn8JUY7jhgH4HNNQg4ylsoOKzHl+eqdebqekOQdy24P9
	 bQ9JiRnjbKnA9DC2/9F375APzA2hfmEwWf6exppFq0EwFHUbAnWkTCIDaZc5yjJOLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dDalPwnToI2jzsEdwI7tTT3WHogGrgFFeRsuLJGtR0I=;
	b=F99/CHamX56BR8gvrskFRGRwUu0FlQXanw0bG0z9BJxdKBuplwIFC5bnYdmNq/oZTB/O
	 BA75HsOMgOrUYP/HvOYcF4bR9XtsBReU9WRFA/bUySwvCyAnJS98VhnhBzvQ2ee8U/jGH
	 MzJ3We75WHlLVYD9eF//A+vYYUXHjPhjV4GrREh/+kXcElkpmAFf/QqcXV7/ohUh4VUJI
	 gXuIQfPb/YFTgdhjIS1Agy+jOYNsfwbtWTkhXJJFmXNHvJ50ps1PZ0fo6JhrR9yjnUXxv
	 vCBYAzALexb7k35RIdpsDqF1QakVfPD0Gjx0aiZmT7FEhdSyFQDsmRK1XGXr38+yhbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOGAAnYo;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2933606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2933606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOGAAnYo
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso11793533eec.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622804; x=1799227604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDalPwnToI2jzsEdwI7tTT3WHogGrgFFeRsuLJGtR0I=;
        b=xOGAAnYoaeUinAV/X2UbM079/NXzU5w8WwFc7J/4JMOHdOHihht3BJQPfOv3lTihTO
         ha9pzwJT97BlOBuuVu4aSgErpQaB/nBORe4TSZiFAqMidtciQxfmEkWkfz7ZTAPklHSN
         lNK8XmV79A56QYg7fYwYObmLOdIpKetflcrcwOpNcbu2rWe0hC2bW+hCpq5Dd7lWYIFf
         tpl18UZf1yL8NueCreeBbGcxnpiZQX951ocHnfTIfxuKhX6OlZ2Gh+PDEmuf90J1fLW0
         evaQ/Kb9PPmbqPfcmYxVM7sMq/hY1j49KtvAJPPHU5OkaciKvQP21GfKdjxC4/UmyvCj
         yPHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622804; x=1799227604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dDalPwnToI2jzsEdwI7tTT3WHogGrgFFeRsuLJGtR0I=;
        b=Hlb0pdizST6ZPjaOob3wPhHwAB/JUzhyReGuULdIxVpk+bgAsaiWpKFv/LZa45ITOP
         MTJyj8wIgRm+tpnBcglOUJ6mu4W8/lnYAQp9KTE4V8CDHcsiTWy+N7vmZBqFlL7K7UOa
         8f303Ntk3eWEtxCO0z9cXb/DVZvmXM8LrV+MiK5ZRxYIw5sS/hKVw6RA0W1k4qOpvjDL
         FtBaq67pMCmdYa5CPS0Fw3KHwAOusUdY9opa6WDfxqlmopDTeTxkfHhuwb87T284atNy
         4chwbQ3avmoP2v6UXZTK+Di0YSIjtjoy/C5dCJlT0JXLNgsJYgI0INEA7M6Mq6hItByh
         e2kw==
X-Forwarded-Encrypted: i=1; AL+hErEqgnrlrY4WFlJnGw9cw5FbpV4yVr+S4ODYk1FMntQHT0pJly+TSVL16Hq/uJKKelytq76rcFoXhEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/XLO3ip2VPEUaqOPnUqhyzcJ83aHvI1J1eRkLGgvtxFmtlxqb
	Cymkgq/rp300Sfw1JU6lpCduReqbh6UrWfhYkitLhCSC7J+c9/eu8zwF
X-Gm-Gg: AZFdTZfa/aO/gLfJNhyQm638Lg/bwrCk9+I2ERr/Q4liI4aZKoZaiKWT1WGwfoTX/7p
	LFNYS3DOG8N3CvIXceoDLR6WyZrkpJoeLQeFccBeP3gitRdoZAw3bcsmKkfCnu5CIN6myR118MO
	GLZf0RzrwBqnQ0NB0QZnMxkJuyYo9A9NT6ATvQDdc0jiy6+f0PdSXO/Y4kf6MMkdf1JKBo3YivC
	O0Y+VXCzDZVwSgOe30zPaNSLerSK9n7O5x4yiMpkuPPcRli1Hwmn8tNP4S+/WAkXnfe1Aampy4d
	eLCvUee++kwZr2Qf/qQ8YmkCgzikORyTTZvef3y5dK/kaz9/XyrUR/y51qPfkTWyKTTkMlycPGE
	2tezQ3m6MsjGyqRLRiwCnig0rhaJ1hSR+ATMf+BPOakHWOAR455zShdSBM2OzP3+iwnrEuWpBPY
	7N+iy0JFlF00UK4ruFa4/OMNvvAscopajtcZ1xX3enqepy0T4RfRTivIkX2hB0dagceMPTFAo5K
	2/s0f24g/DuGxZEpXbA9pDyQEdxs6R4noxryalrBxuPfMMU/ho7uZcoiyjV6ZAYzlKkMh7o/2Ox
	3A0oFZunEsTJvzarshOvk4aQbOUWV/LXuH2Bs7oNpsU9n+gfGaOyl7gIsHjQjYSNTMMzAawOIfy
	ei9alKSPdnuhHSmBuG5hRYvjqZE2ND/ohlVKRsDCsj65g1etrFycsS10OHIW8J5BfBlHbNWvSE9
	JUhuuAvRbDYLbE4kw=
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr27436667eec.23.1798622803786;
        Wed, 30 Dec 2026 01:26:43 -0800 (PST)
Received: from mini.taild15e12.ts.net ([177.140.106.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59638068eec.20.2026.12.30.01.26.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:43 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] iio: gyro: bmg160: fix runtime PM leak when event and trigger overlap
Date: Wed, 30 Dec 2026 06:26:15 -0300
Message-ID: <20261230092615.60433-3-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092615.60433-1-grondon@gmail.com>
References: <20261230092615.60433-1-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths.

Fixes: 22b46c45fb9b ("iio:gyro:bmg160 Gyro Sensor driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index 4246042..98027b4 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -765,6 +765,7 @@ static int bmg160_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trigger_on) {
 		data->ev_enable_state = 0;
+		bmg160_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
@@ -932,6 +933,7 @@ static int bmg160_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trigger_on) {
 		data->motion_trigger_on = false;
+		bmg160_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
-- 
2.56.1

