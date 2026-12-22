Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932516;
	b=26XnNVu3d9t5sF+M+PbpxynGl7MWiYKs61ZfdGmdEzdKnhkTfk6Q+2AlmDDJtyoR1BAy
	 SBerozyWN0r15nSub4tcGqftOmLho1BfB5Hr8n7GzSgHqgg9gMiax7Ci6OIpF8pCwzXED
	 cyyJlBOzTk/2O/7c/ZgBuadJYiZyae5H/NXq2PrhkUJZnc3i+TWDwbNz51w/5rw8k9bVc
	 MmXW1qNjyfoSkTYt2TQvF9VzL+KPI3ACUQlxk3rGJZC7C9sp1RxWwBMx6r0A+HsV32038
	 yDGqin2m4KUR+nYwoNL+t6WmxYteFkIsikdH6uCi+PCgrGlQiJr+a/dzOHCkz3NWMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+OYIgOFOQ1NoF0pdE3xZNaoC3dWMIEahdHaKjupva7Q=;
	b=PIz39Vzl9bFS0ighVt6CXY6k5xxGxK9DkxaVagLGdvd4ntsjqaOBUo92YnJePcQsgeh3
	 7UtbWTPfUj5FbMjoSELgOD5ZwVPcTwUKcJluyA97Ioab23pKl1R/tRCHEELDu7Mo90ge4
	 SkoTxWJrpVSqIY/+YqssU7ycmKWXmC5dIq79+5R2uegMknzP2TmOg9CdQyCx4IJGCXgfZ
	 qjsmMGu3AgPgYP4TtjHWqOORlXsuQ83jUmVvGwnTvVqx2VnFYj2+VGiYKnvw4WDGATa0Z
	 mou08ocSHY3Sh+WqPOfX0B18ilHlWooT+JA7CuuqAYxhsvbqzjd5DUTxQZkpO3mwwXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3z+7F5;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C60606A334
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 09:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3z+7F5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5163025e9.3
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 01:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932515; x=1798537315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+OYIgOFOQ1NoF0pdE3xZNaoC3dWMIEahdHaKjupva7Q=;
        b=Df3z+7F5j/6V4IIOGSnkpglRcPDoL8ZRcAs8YLOuFoqZ/WGIaQH3DSNrQa/RDHZue+
         AlHaDOEYcuzfgaUyQUNFZpB++3wpsm4e7z7y6Z4qe212uZrXjAs7EWu9iXqR/tcRxO8X
         ZqAv1tuMNQVvogyNcSf7SZrcyrhHw7M/b5M3Iir6poZPTwt250dAzsBlqQ775n5LRPRP
         kREJvkCjn7OKytHRz/BInlN6YM47Mk4B88iPaNUR76IdbOhI59zrn8oSu5HNtDV6KTst
         5NAFDhHRFvTq96FIGVuQsz9zRmIG44t+owUsq5MISiekctQVDtsKzl0zewrSZwCFE29J
         sD0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932515; x=1798537315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OYIgOFOQ1NoF0pdE3xZNaoC3dWMIEahdHaKjupva7Q=;
        b=m63dFfEH1yHu4DGB8AvSJ833VbJRnMacThiA2Tg+drwtAfJqJvm2Xs0rhZZDeqbp4H
         nfTTQ/hQmH1qLoVoSW02dpTc4ywKbc4VCThE4fUmklv6ps3RUiA0y7rqH5ZSTMgIGzkX
         9lngfgUBIU4vf+FzhTJYd/PZSJFwIEZ7dhGkfzLe+mceUV6VcpXkr0KCIyU6uKqrPYMg
         H/40s6vO6dRntzv37y0UHC1JxIotZUkGo/hZRNFMeV7rfMp3Q1pz67Hb+3DczBnNBz33
         N+sNyQdeZVJ+DFhcgz9FNlMQNaSueaBJXHnZ771+KpxuWDk16EyEr9NLH//76yGcyeye
         sgYA==
X-Forwarded-Encrypted: i=1; AL+hErFgWcbGsVSbQzKo6z3LObcrZs1vaDfZ7qClWaE+Ky2+X8rF38cvpDxwvU0fXkht5QibtGZaJayxBiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm3gcYMLNWU9cRyxw/6vsv6qPxtwTDkztO6Ol6BaLf4BQnUT0j
	w8FmCxikzf5xzqtV0Yd7J96dJmYcoEjPiEYpD7ZA7VGD5AND5SVHmVx/
X-Gm-Gg: AZFdTZe7TnDenmUHiy697uQTW4BX1mnIcwJo0xI6DRB6d5gdl6FRlpYSzVZi8USbkZO
	Ytu+KJKxV/YEVPYkcOvx1+HyFYIG0lUWKHLMEkUfRZkzztQ9HveVW2YeliDnFUpTGQ+bxRAO75v
	K+467TNEscoJdiqSrMdqd18arTAzEsek5Svx2PD8m6DAVl426oY8XqsF5NUf8wSsuFMcB1NbMfs
	pjWaYDtq364mTSTPPYLxPgk40JXICRIaldm796iGiu7rqWWq1+3dRgAI7FsCzLRh7YppT7dNSuM
	ll3oi3wFmxz14i6nsI6wZHJRBF8PAJoqhkaUyFZvZd2HCGSstWNaginQ4n1sP7lqqiBwwwxfjfK
	vYNICm0m5KMyJQVVoe8U8ICf2ihZ8Bj+5JuPhwjzu/Q5tYgR066lgka5eAQbINPF5e0LEouHZzy
	mQf3njCxxtByMKgeznUlWGKoLaP44K2If0bwEL5Rv/QZrMGTlo0JcS6p/gZYh+bbL2mJ4pQ84UB
	VA6Xwb/SA4Ja+SinE1u0RrsZkAQ1hjWCCTfaR0jGQWtSrDv61zfQNSOeplq//CH2NLuu0YItEVG
	d8ITmTHwtS3PEppG+2pi0vzTsw0jph0jkhi4pp7nTA==
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdcf8c0371mr21311525e9.12.1797932514779;
        Tue, 22 Dec 2026 01:41:54 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:41:54 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that don't fit in the field
Date: Tue, 22 Dec 2026 10:41:21 +0100
Message-ID: <20261222094123.30757-2-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222094123.30757-1-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a value is too large for an unsigned field, hid-core logs a warning
and sends the low bits. For signed fields hid_set_field() returns an error
instead.

Every value that the sensor drivers write goes through
sensor_hub_set_feature(), so this affects the report interval, the
sensitivity, the report latency and the custom sensors. For example,
writing a sensitivity of 70000 to a 16-bit field sets it to 4464 and
returns success. If the low bits are 0, the sensor gets a 0, which selects
the default in the case of the report interval.

Return an error for unsigned fields too. The check only looks at the size
of the field and not at its logical range, because there are sensors that
adjust values out of that range themselves.

Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
 drivers/hid/hid-sensor-hub.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 81c8e72..8ec0ba1 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -187,6 +187,17 @@ int sensor_hub_remove_callback(struct hid_sensor_hub_device *hsdev,
 }
 EXPORT_SYMBOL_GPL(sensor_hub_remove_callback);
 
+static int sensor_hub_set_field(struct hid_field *field, unsigned int offset,
+				__s32 value)
+{
+	/* hid-core rejects these for signed fields, but truncates the others */
+	if (field->logical_minimum >= 0 && field->report_size < 32 &&
+	    (u32)value >= BIT(field->report_size))
+		return -EINVAL;
+
+	return hid_set_field(field, offset, (__force __s32)cpu_to_le32(value));
+}
+
 int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 report_id,
 			   u32 field_index, int buffer_size, void *buffer)
 {
@@ -209,8 +220,8 @@ int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 report_id,
 	buffer_size = buffer_size / sizeof(__s32);
 	if (buffer_size) {
 		for (i = 0; i < buffer_size; ++i) {
-			ret = hid_set_field(report->field[field_index], i,
-					    (__force __s32)cpu_to_le32(*buf32));
+			ret = sensor_hub_set_field(report->field[field_index],
+						   i, *buf32);
 			if (ret)
 				goto done_proc;
 
@@ -220,8 +231,8 @@ int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 report_id,
 	if (remaining_bytes) {
 		value = 0;
 		memcpy(&value, (u8 *)buf32, remaining_bytes);
-		ret = hid_set_field(report->field[field_index], i,
-				    (__force __s32)cpu_to_le32(value));
+		ret = sensor_hub_set_field(report->field[field_index], i,
+					   value);
 		if (ret)
 			goto done_proc;
 	}
-- 
2.56.1

