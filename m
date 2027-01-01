Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823565;
	b=tcfQtmdHGbZ2yDHqpDtWWal0ww8Y0VAaSkUnFTuekPogOkXySb9IfO1+mcbomQrPcXpF
	 nMvswco4clFdLec1Q3P/H11OgagGhtzd3uzS1ryC6FGJrCvcIgSL4BEw/lxNPFpM4EVIC
	 0kT0hKKPBHVRkMWU6R8ez53akaogu8PlNW8gMq55oHhqTckntT/Ex9wuT2HVnsCy6rKt6
	 SIRfPzQNhUkEhkwc72Qerq2EEdhO7zqd+XYlGFYisgvdFo5Ja3LSFFnxHTO+e4AsEUpag
	 PtC1Qr9CDK3xJ2ZjU1XrxDWPqUEBUrWVgvgT2gyiPU96w7dT03yXxjv164w7VdmK4iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+nuI7gLnXe1HJvoFpqA0wRCiqNgQ4qdB0EQJa0/kL8o=;
	b=2ryoEP1uZ5ly2da1+H4MaSwheggqrTsRMjN8DUb48bhjT+OoJ3v8S8wYvXBFJ89TRQyz
	 S6IUUISb6GMRJBaEjOSfEFZsCAsUcKbwHkCep1ky49tRPDK/TQFGEtv0XGENd/WhJEu2+
	 t5nr2wTNeJCNf41zooQ2njjSddfZIELySz26N5JVExuV3yU8Q0o3gxQcEYd47GHm8FxGR
	 OBU4VjgUCIpMHbmtlfoNcLxIAgnIKuoxp90NTWfreDsiMUVO9ExGHkfoNvlYhZGslAlke
	 Ahz9mbNekigtARedtrSsi83RabpLa0jViR9gzk+qJcU26Zi184b1IqQ2AUFIOa1Bfvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VK/52vjU";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D28606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 17:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VK/52vjU
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so4112918a91.2
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 09:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823564; x=1799428364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+nuI7gLnXe1HJvoFpqA0wRCiqNgQ4qdB0EQJa0/kL8o=;
        b=VK/52vjUqY7mtcNaCGjGgxJz3AeeQJkBf/4m2DquewRosJREzqp5yn2Jm7EEPbejh9
         +xOb9EBk0Grw/AsQNZMl2o2xmKmmeveFVWdPkz6Eir5IyLWGQaRcNrEumlCcOO8C4r/X
         3Wzjy+USZLcS91wBF55UT5dAuds+0xBJbNoxSVmBdGObwY1F47PlGOA2kqSZ5Jpl9dtw
         LDJ8cxrDNGjmH3xOhHHH6fe8Os/84ri/9FYyqyzBiXJVEIvbhVlI9ol4Dcqq0PWtZ/Lp
         mnrrVZt1xuadQ5xsS4t25ZsrFOGh75G2kypnAEf3rSyd5g7a7n6AjpMjpNqJ6gP6xlfp
         rrgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823564; x=1799428364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+nuI7gLnXe1HJvoFpqA0wRCiqNgQ4qdB0EQJa0/kL8o=;
        b=lwvZHOCnm2wrjv3uFsMywkSgJqRsMgIHZuatRkujTrvp4h4pzAZ50B+4f5ZOWFTYKg
         S7oECwKKTD29mzqHjm1PzQ1F5ZVN5d8A3owo8wOCFLoyDo1aynuLJWp8l9dv707Gu8W9
         2uitiUWonh2y6s1UM8Jf6iCVpL7JWlyuwZQtWLDAL/NxW/vEMJ+pFvYG+NKZtGMfAT5o
         zcX72qwrAt3QfDejfEMd1cv3E6Z0FwFHk0bw9OgMLZzHHk2587Ek6FvGFztDVlbZ4m6G
         GNEHGdW1FU4c33mWXqC1trF6xP9+eP5PVfdcpxNdpcG+qGr+0MCn3Vmqst9iRUmhYV/s
         nN5w==
X-Forwarded-Encrypted: i=1; AL+hErHlhO6GGWMI9QIO+6Z1Kse0HyJqBRi3AiRDtZKIGRwRoeXsNW53eHGXQ0RbWyO4DwFy5dWkIQphTjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH11vrLttEaLWajbYZdbKzkNgkfWmexVJuDhoydXAMqeYyBffCO
	wIhqYkOV1z2TlOwCo7aux0xEgYHaFNMuIA0zmmgp8j47rVbHodLpPvZX
X-Gm-Gg: AZFdTZetkplb5IR0YYtxLfQ2SPHmjn232tjv5HUQE6jlCgN475L8enQGFabNM7BbDQx
	d08QTWJAUzMaEYhV0doXDLtxrGxQLnfvQjPUFUpijfs7IIALLMGZRSH84kFQ2MlFcYlXh7TMvta
	9w44nWQNYyrWIhqNt6JGLZ2R+8J/nq8YUM1JepEVPVCeCmQ0tAo5hn+SrrCp0yiOo9CqIP+w6R6
	Q/Um4kBHLqPTa5bjDtxPCH9bOV1SzIoYSar73L14nRnzwqfsPluUIBiEiyC8D/sJUTbTihEfIwG
	iGv5Mh+2vBde/q5FPArVeo5JyZYE6aIaWCkbr64FhdQGN+2XBwDa4CIv0oMXuB88oAkZ+zGBz4y
	a9FlEAv/4fUgwCPyJRzKBOpPLq3bhyrU3EvOHlmRvWi7ARCn8m2SbpAfv1OmYKPnWlQ7zIvaP5U
	lwgfawSrWmbknnyqS++SkuJcsT5LneenXCMWznSVc3i9dhhKfdmUSRMFhdL+fA6ySrlt2J2vSOv
	m0bT8iluWwD+LB6Rh/P5sIO1+bfyiJ5oiLd+BP5N0IXzwbWw+zEYO1z6NSzPxpIyjBVNlA6HKYy
	/HfqviG8508xVOU+nTh3AjZs+DgDtUvQZpqOTUyWvqOdG8niHnam79BOfvst
X-Received: by 2002:a17:90a:d88c:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3bbbb48b3afmr23923735a91.14.1798823564507;
        Fri, 01 Jan 2027 09:12:44 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm13194222a91.16.2027.01.01.09.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:44 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	petre.rodan@subdimension.ro,
	siratul.islam@linux.dev,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] iio: accel: bma220: notify trigger when reading data fails
Date: Fri,  1 Jan 2027 17:12:38 +0000
Message-ID: <20270101171238.1083397-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If regmap_bulk_read() fails, bma220_trigger_handler() returns IRQ_NONE
without calling iio_trigger_notify_done(). The trigger's use_count then
never drops back to zero, so iio_trigger_poll() and
iio_trigger_poll_nested() ignore every later trigger event, and buffered
capture stops after a single failed bus read.

Notify the trigger on the error path too. Keep returning IRQ_NONE, so
that repeated read failures are still visible to the spurious interrupt
detection.

Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (Andy, Jonathan):
     - Keep returning IRQ_NONE and only add the missing
       iio_trigger_notify_done() call.
     - Dropped the Reviewed-by from Siratul, as the code changed.
    
    v1: https://lore.kernel.org/r/20261213104937.232440-1-vineet789thakran@gmail.com
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    BMA220 hardware.

 drivers/iio/accel/bma220_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c0..5e3da5c0990ab 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -234,8 +234,10 @@ static irqreturn_t bma220_trigger_handler(int irq, void *p)
 	ret = regmap_bulk_read(data->regmap, BMA220_REG_ACCEL_X,
 			       &data->scan.chans,
 			       sizeof(data->scan.chans));
-	if (ret < 0)
+	if (ret < 0) {
+		iio_trigger_notify_done(indio_dev->trig);
 		return IRQ_NONE;
+	}
 
 	iio_push_to_buffers_with_ts(indio_dev, &data->scan, sizeof(data->scan),
 				    iio_get_time_ns(indio_dev));

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

