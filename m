Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301098;
	b=5M0y30UpaTx+asopmL4E+qtyTJYSuxZzta8YY8Ktn3cpUKR3nap7kZfuRXOtHVDsvLEF
	 +RLAkJVWc8rsaHQRFjQGigPFIArp6omRhuTUUkPrk9d6yWyJx9RPPZJuJCw/9NcfyUoYW
	 98AiuSiNiPGA+rzPwoaBEU2jt4sjHK0TtDq/cPYzsF91Z7Kzp9bS6zPBFPHUsS34IoWyn
	 Si8+mr/m6CpzwAsaXy3vo77/VDeidXXPzE33SyJvfCAZJdH0xnnU1zzLowkrvI0X4XQKO
	 Ok4PmramyH8k0T0W9rIrBsI0JWcZWJJ8EDWWvBSiTaRIPe2LIqLNjjGXti4rdnVTB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VMoy+4u8rEVbMHPsvMAEwcVsWGpLYmvDfjT4OzRZcYA=;
	b=Nc3uo4AE2qhrti5O7dZ7znsv1y6s0WEgY0hgMgH4bVqLxQ9E8DZbj4fmNSOWWdCApQUh
	 2YfQ30N5gTihd1t4u+hNEE7pwa7+u/5xYuOIPlqEEWkfjh/ofMmek2gHaENEhw/f7UP+G
	 rw1BHwsvM2tyrpMSdyMwgbOv45kbDWbWjSpImfRkiO+nws0ad0U+rKfMrQAnMGjTat7ep
	 Ya1PF3eEBTWKd2LPBWmTfZnUadrXP3OWp4ij65FNwUpGGn+Hs09MudJg6ahAj74IKM6l5
	 IjizIpO2ZX0rWf0lInON33i7EkkZsSvIonEUFCOqSbdjRlQ9cPSCr4/hSyLx1jl7DmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVmAqqQ6;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D32606A31F
	for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 16:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVmAqqQ6
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so1874092a91.2
        for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 08:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301097; x=1798905897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VMoy+4u8rEVbMHPsvMAEwcVsWGpLYmvDfjT4OzRZcYA=;
        b=zVmAqqQ6CGHLQTsW3Cqoa8liz2MHP2Tb5GwN7eRXN9HooCdlc0zlFaHuKir593jQMH
         B0yu72l8m/wNBN/ewHFBSbpkmKFNJBq71NAmxbUt8U2qJw7iyzQ5nDfQC/7cCd9Iqy9X
         ZVlRczwtFRvXzUbG717rqoLMUyInJUkTwkWp/Nh+YxBMTAVngbhkXGV1fRwi0NCMivwr
         fU+fO9Q1YknWbI57IhHlTjcTDG6VmGwwkB4gZmsuFiAg6KWZ7N+OeQ/TGmrHzJBQ1Nzu
         wqN0VjWTs+M8ZUO2gRb0B/goUsWpykzVv90PEfSfIVM3SgxWaBFBcZXdiIHutnuxN/Vq
         zz0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301097; x=1798905897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMoy+4u8rEVbMHPsvMAEwcVsWGpLYmvDfjT4OzRZcYA=;
        b=IAZuznlfTeVhf1Tm5EtND/yj7fNd2c8iX9pVBzm/rl8GCX8TXTzIsbI/uDO4TpUjt+
         NNnyfFd3s8Jy80e/I2Dc+cSSV+meTXg6hPs3A0Tx46EEel7s5kMk2MSu1lCGYluYe8hs
         BSbBbCdtuBlMD8+hKpho+t3Qttg+i1jMpLbMNZNyXv1ZSBYfS+os00s0mEIVqXj8cqxg
         2LxgUu3klL5rbrD68Bdcw7RszT97K2QU42Nou087+X4lKkHveiSzcK0iDQMCRshHnuB9
         lF4Oow09i+Uh2FRRg7FiVxpdzMdCGlDZqni9YLko7gxzBzjvTXE0+I5hiHIJVpLCaCQj
         1/ng==
X-Forwarded-Encrypted: i=1; AL+hErHug4qavv85we+DHUfzXONUFVlEMc7s+Ywi5nLSlZ+teHADp6a98lMTmkGTyDrM3caAYT2G697eOTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhplTJaY49FkpybUOVuwF7Ur0bN2tXxz8yEnY2gHDaEopnic88
	ldnPlNXPABurhzjB7nihHvjyCqnE1qqd3s+QvBlzwwSLOGdtLoUN1OIv
X-Gm-Gg: AZFdTZf4E4gVK9xZSN5wHj61tVNjjYz0Vun+IEU7V619a1HL/aF5qFPejVO4LlVTX/0
	iNfK1tB0PX/ayUQHot8tibm3Z7th15V42eq1UoRD9l2r53f0Z4FhxqG7aUl5QLwcmeFvd24Qt/0
	Lluy5T59IxYL5L7OLPuxc7lxCQnpZjM8RM4aYe6s+xx1HnEqDk4xtQfxs8QD29VwccSxWee9UAU
	pZ19NCPSSaTJhHuFYbGP8m/OS+f+I++L5wwzuxMCrIGD3HsEL4CJwqLOh1fadeqAos5XEx/SchZ
	2zGLDE2H+m/AGYY+tItf32O6z+jnSJ1H88PzNwYUa2Sy2PE/u6YLBghdMdWMcpbHng/vy0kyfo+
	uxLoWeda634PLFXvdYccnCrkDto2C4+2eu6VUvmCkU51lwstLtX4LkspRzAmiYFElUIX50QuNLo
	ynQ0oltgH0TNUZk5auEpLNWyo8oECVgViePWE4xoDSMAeCwgn6zpStfBreRqDWuPiHS+Z70Ppzr
	CM/1w11ifrwaHlZUm+qznxRBgNUn2X5SbWCUFEMUbUqcB3FpP6S+4HVyBPRxmfsn3mJ5xoKdgUN
	+GC6OcVwRg3+ecOd50rxzUchpLnakrtofbOrk473YV/V/w==
X-Received: by 2002:a17:90b:1c09:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3bbbb8dd542mr12090781a91.52.1798301097513;
        Sat, 26 Dec 2026 08:04:57 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm39055541a91.3.2026.12.26.08.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:04:57 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: sensor-hub: validate report size in sensor_hub_raw_event()
Date: Sat, 26 Dec 2026 23:04:50 +0700
Message-Id: <20261226160450.1223764-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

sensor_hub_raw_event() advances ptr across report fields using the
descriptor-computed size sz = (report_size * report_count) / 8 and
passes (ptr, sz) to memcpy(), kmemdup(), and callback->capture_sample()
without checking that sz bytes remain in raw_data. A short HID input
report therefore causes an out-of-bounds read past raw_data + size.

Track the remaining report bytes rem and abort before accessing ptr
(skipping callback->send_event() on a truncated report) if sz < 0 or
sz > rem.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/hid-sensor-hub.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index f3592df1a8db..38a2f6807a03 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -544,7 +544,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 {
 	int i;
 	u8 *ptr;
-	int sz;
+	int sz, rem;
 	struct sensor_hub_data *pdata = hid_get_drvdata(hdev);
 	unsigned long flags;
 	struct hid_sensor_hub_callbacks *callback = NULL;
@@ -560,9 +560,15 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	if (report->type != HID_INPUT_REPORT)
 		return 1;
 
+	if (size <= 0)
+		return 1;
+
 	ptr = raw_data;
-	if (report->id)
+	rem = size;
+	if (report->id) {
 		ptr++; /* Skip report id */
+		rem--;
+	}
 
 	spin_lock_irqsave(&pdata->lock, flags);
 
@@ -574,6 +580,8 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 					report->field[i]->report_count)/8);
 		sz = (report->field[i]->report_size *
 					report->field[i]->report_count)/8;
+		if (sz < 0 || sz > rem)
+			goto err_unlock;
 		collection = &hdev->collection[
 				report->field[i]->usage->collection_index];
 		hid_dbg(hdev, "collection->usage %x\n",
@@ -586,6 +594,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 				&hsdev, &priv);
 		if (!callback) {
 			ptr += sz;
+			rem -= sz;
 			continue;
 		}
 		if (hsdev->pending.status && (hsdev->pending.attr_usage_id ==
@@ -628,10 +637,12 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 					callback->pdev);
 		}
 		ptr += sz;
+		rem -= sz;
 	}
 	if (callback && collection && callback->send_event)
 		callback->send_event(hsdev, collection->usage,
 				callback->pdev);
+err_unlock:
 	spin_unlock_irqrestore(&pdata->lock, flags);
 
 	return 1;
-- 
2.25.1

